# -*- coding: utf-8 -*-
"""
员工数据采集模块
从MySQL数据库采集员工特征数据
"""

import pandas as pd
import pymysql
from datetime import datetime, timedelta
from sqlalchemy import create_engine
import sys
import os

# 添加项目根目录到路径
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from config.database import DB_CONFIG, SQLALCHEMY_DATABASE_URI


class EmployeeDataCollector:
    """员工数据采集器"""
    
    def __init__(self, db_config=None):
        """
        初始化数据采集器
        :param db_config: 数据库配置字典，如果为None则使用默认配置
        """
        if db_config is None:
            db_config = DB_CONFIG
        
        self.db_config = db_config
        self.engine = create_engine(SQLALCHEMY_DATABASE_URI)
    
    def collect_features(self, start_date, end_date):
        """
        采集员工特征数据
        :param start_date: 开始日期，格式：'YYYY-MM-DD'
        :param end_date: 结束日期，格式：'YYYY-MM-DD'
        :return: DataFrame，包含所有员工的特征数据
        """
        print(f"开始采集数据：{start_date} 至 {end_date}")
        
        # 1. 采集考勤数据
        print("正在采集考勤数据...")
        attendance_sql = """
        SELECT 
            y.id as yuangong_id,
            y.yuangonggonghao,
            y.yuangongxingming,
            y.bumen,
            COUNT(DISTINCT DATE(k.dengjishijian)) as attendance_days,
            COALESCE(SUM(CAST(IFNULL(k.chidaocishu, '0') AS UNSIGNED)), 0) as late_count,
            COALESCE(SUM(CAST(IFNULL(k.zaotuicishu, '0') AS UNSIGNED)), 0) as early_leave_count,
            COALESCE(SUM(CAST(IFNULL(k.queqintianshu, '0') AS UNSIGNED)), 0) as leave_count,
            COALESCE(SUM(CAST(IFNULL(k.pingshijiaban, '0') AS DECIMAL(10,2)) + 
                        CAST(IFNULL(k.zhoumojiaban, '0') AS DECIMAL(10,2)) + 
                        CAST(IFNULL(k.jiejiarijiaban, '0') AS DECIMAL(10,2))), 0) as overtime_hours
        FROM yuangong y
        LEFT JOIN kaoqinxinxi k ON y.yuangonggonghao = k.yuangonggonghao
            AND k.dengjishijian BETWEEN %s AND %s
        WHERE (y.status = '在职' OR y.status IS NULL OR y.status = '')
        GROUP BY y.id, y.yuangonggonghao, y.yuangongxingming, y.bumen
        """
        
        try:
            attendance_df = pd.read_sql(attendance_sql, self.engine, params=(start_date, end_date))
            print(f"考勤数据采集完成，共 {len(attendance_df)} 条记录")
        except Exception as e:
            print(f"考勤数据采集失败：{e}")
            attendance_df = pd.DataFrame()
        
        # 2. 采集绩效数据
        print("正在采集绩效数据...")
        performance_sql = """
        SELECT 
            y.yuangonggonghao,
            COALESCE(AVG(k.kaohelv), 0) as avg_performance_score,
            MAX(CASE 
                WHEN k.kaohejieguo = '优秀' THEN 4
                WHEN k.kaohejieguo = '良好' THEN 3
                WHEN k.kaohejieguo = '及格' THEN 2
                WHEN k.kaohejieguo = '不及格' THEN 1
                ELSE 2
            END) as performance_level,
            COUNT(k.id) as performance_count
        FROM yuangong y
        LEFT JOIN yuangongkaohe k ON y.yuangonggonghao = k.yuangonggonghao
            AND k.kaoheriqi BETWEEN %s AND %s
        WHERE (y.status = '在职' OR y.status IS NULL OR y.status = '')
        GROUP BY y.yuangonggonghao
        """
        
        try:
            performance_df = pd.read_sql(performance_sql, self.engine, params=(start_date, end_date))
            print(f"绩效数据采集完成，共 {len(performance_df)} 条记录")
        except Exception as e:
            print(f"绩效数据采集失败：{e}")
            performance_df = pd.DataFrame()
        
        # 3. 采集培训数据
        # 注意：peixunjihua表没有直接关联员工工号，暂时设为0
        # 后续可以通过其他方式关联（如通过培训对象字段匹配）
        print("正在采集培训数据...")
        # 简化处理：从考勤数据中获取员工列表，培训数据暂时设为0
        if not attendance_df.empty:
            training_df = attendance_df[['yuangonggonghao']].copy()
            training_df['training_count'] = 0
            training_df['training_days'] = 0
            print(f"培训数据采集完成（暂设为0），共 {len(training_df)} 条记录")
        else:
            training_df = pd.DataFrame()
        
        # 4. 采集薪资数据
        print("正在采集薪资数据...")
        salary_sql = """
        SELECT 
            y.yuangonggonghao,
            COALESCE(AVG(g.jibengongzi), 0) as avg_salary,
            COALESCE(AVG(g.shifagongzi), 0) as avg_actual_salary
        FROM yuangong y
        LEFT JOIN gongzixinxi g ON y.yuangonggonghao = g.yuangonggonghao
            AND g.dengjishijian BETWEEN %s AND %s
        WHERE (y.status = '在职' OR y.status IS NULL OR y.status = '')
        GROUP BY y.yuangonggonghao
        """
        
        try:
            salary_df = pd.read_sql(salary_sql, self.engine, params=(start_date, end_date))
            print(f"薪资数据采集完成，共 {len(salary_df)} 条记录")
        except Exception as e:
            print(f"薪资数据采集失败：{e}")
            salary_df = pd.DataFrame()
        
        # 5. 合并数据
        print("正在合并数据...")
        if attendance_df.empty:
            print("警告：考勤数据为空，无法继续处理")
            return pd.DataFrame()
        
        features_df = attendance_df.copy()
        
        if not performance_df.empty:
            features_df = features_df.merge(performance_df, on='yuangonggonghao', how='left')
        else:
            features_df['avg_performance_score'] = 0
            features_df['performance_level'] = 2
            features_df['performance_count'] = 0
        
        if not training_df.empty:
            features_df = features_df.merge(training_df, on='yuangonggonghao', how='left')
        else:
            features_df['training_count'] = 0
            features_df['training_days'] = 0
        
        if not salary_df.empty:
            features_df = features_df.merge(salary_df, on='yuangonggonghao', how='left')
        else:
            features_df['avg_salary'] = 0
            features_df['avg_actual_salary'] = 0
        
        # 6. 计算派生特征
        print("正在计算派生特征...")
        # 计算出勤率（假设每月22个工作日）
        days_in_period = (datetime.strptime(end_date, '%Y-%m-%d') - 
                         datetime.strptime(start_date, '%Y-%m-%d')).days
        work_days = max(days_in_period * 22 / 30, 1)  # 估算工作日
        features_df['attendance_rate'] = (features_df['attendance_days'] / work_days * 100).clip(0, 100)
        
        # 计算培训参与率（如果有培训计划）
        if 'training_count' in features_df.columns:
            max_training = features_df['training_count'].max()
            if max_training > 0:
                features_df['training_rate'] = (features_df['training_count'] / max_training * 100).clip(0, 100)
            else:
                features_df['training_rate'] = 0
        
        # 计算工作年限
        print("正在计算工作年限...")
        work_years_sql = """
        SELECT 
            yuangonggonghao, 
            COALESCE(DATEDIFF(CURDATE(), COALESCE(ruzhiriqi, entry_date, CURDATE())) / 365.0, 0) as work_years
        FROM yuangong 
        WHERE (status = '在职' OR status IS NULL OR status = '')
        """
        try:
            work_years_df = pd.read_sql(work_years_sql, self.engine)
            features_df = features_df.merge(work_years_df, on='yuangonggonghao', how='left')
            features_df['work_years'] = features_df['work_years'].fillna(0)
        except Exception as e:
            print(f"工作年限计算失败：{e}")
            features_df['work_years'] = 0
        
        # 技能标签数量（暂时设为0，后续可以从其他表获取）
        features_df['skill_tags_count'] = 0
        
        print(f"数据采集完成，共 {len(features_df)} 条员工记录")
        return features_df
    
    def save_features_to_db(self, features_df, table_name='employee_features'):
        """
        将特征数据保存到数据库
        :param features_df: 特征数据DataFrame
        :param table_name: 表名
        """
        try:
            features_df.to_sql(table_name, self.engine, if_exists='replace', index=False)
            print(f"特征数据已保存到表 {table_name}")
        except Exception as e:
            print(f"保存特征数据失败：{e}")


if __name__ == '__main__':
    # 测试数据采集
    collector = EmployeeDataCollector()
    end_date = datetime.now().strftime('%Y-%m-%d')
    start_date = (datetime.now() - timedelta(days=180)).strftime('%Y-%m-%d')
    
    df = collector.collect_features(start_date, end_date)
    if not df.empty:
        print(f"\n采集到的数据预览：")
        print(df.head())
        print(f"\n数据形状：{df.shape}")
        print(f"\n数据列：{df.columns.tolist()}")

