# -*- coding: utf-8 -*-
"""
离职风险预测特征采集模块
从数据库采集员工特征数据用于离职风险预测
"""

import pandas as pd
import numpy as np
from datetime import datetime, timedelta
from sqlalchemy import create_engine, text
import sys
import os

# 添加项目根目录到路径
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from config.database import DB_CONFIG, SQLALCHEMY_DATABASE_URI


class TurnoverFeatureCollector:
    """离职风险预测特征采集器"""
    
    def __init__(self, db_config=None):
        if db_config is None:
            db_config = DB_CONFIG
        self.db_config = db_config
        self.engine = create_engine(SQLALCHEMY_DATABASE_URI)
    
    def collect_turnover_features(self, yuangong_ids=None, months_back=6, include_resigned=False):
        """
        采集员工离职风险预测特征
        :param yuangong_ids: 员工ID列表，如果为None则采集所有在职员工
        :param months_back: 回溯月数，用于计算历史特征
        :param include_resigned: 是否包含已离职员工（用于训练数据）
        :return: DataFrame，包含所有特征
        """
        print(f"开始采集离职风险预测特征（回溯{months_back}个月）...")
        
        end_date = datetime.now()
        start_date = end_date - timedelta(days=months_back * 30)
        
        # 构建状态过滤条件
        if include_resigned:
            status_filter = ""  # 包含所有员工
        else:
            status_filter = "WHERE (y.status = '在职' OR y.status IS NULL OR y.status = '')"
        
        # 构建基础查询条件
        if yuangong_ids:
            yuangong_filter = f"AND y.id IN ({','.join(map(str, yuangong_ids))})"
        else:
            yuangong_filter = ""
        
        # 构建状态过滤条件
        if include_resigned:
            status_filter = ""  # 包含所有员工（包括已离职）
        else:
            status_filter = "WHERE (y.status = '在职' OR y.status IS NULL OR y.status = '')"
        
        # 1. 基础员工信息
        print("采集基础员工信息...")
        base_sql = f"""
        SELECT 
            y.id as yuangong_id,
            y.yuangonggonghao,
            y.yuangongxingming,
            y.bumen,
            y.zhiwei,
            y.xingbie,
            COALESCE(DATEDIFF(CURDATE(), y.chushengriqi) / 365.0, 0) as nianling,
            COALESCE(DATEDIFF(CURDATE(), COALESCE(y.ruzhiriqi, CURDATE())) / 365.0, 0) as ruzhi_nianxian,
            CASE 
                WHEN DATEDIFF(CURDATE(), COALESCE(y.ruzhiriqi, CURDATE())) / 365.0 < 1 THEN '1年以内'
                WHEN DATEDIFF(CURDATE(), COALESCE(y.ruzhiriqi, CURDATE())) / 365.0 < 3 THEN '1-3年'
                WHEN DATEDIFF(CURDATE(), COALESCE(y.ruzhiriqi, CURDATE())) / 365.0 < 5 THEN '3-5年'
                ELSE '5年以上'
            END as ruzhi_nianxian_label
        FROM yuangong y
        {status_filter if status_filter else 'WHERE 1=1'}
        {yuangong_filter if yuangong_filter else ''}
        """
        
        try:
            base_df = pd.read_sql(base_sql, self.engine)
            print(f"基础信息采集完成，共 {len(base_df)} 条记录")
        except Exception as e:
            print(f"基础信息采集失败：{e}")
            return pd.DataFrame()
        
        if base_df.empty:
            return pd.DataFrame()
        
        # 2. 薪资涨幅特征（近6个月薪资变化）
        print("采集薪资涨幅特征...")
        salary_sql = f"""
        SELECT 
            y.yuangonggonghao,
            g1.avg_salary as current_salary,
            g2.avg_salary as previous_salary,
            CASE 
                WHEN g2.avg_salary > 0 THEN ((g1.avg_salary - g2.avg_salary) / g2.avg_salary * 100)
                ELSE 0
            END as salary_increase_rate
        FROM (
            SELECT yuangonggonghao, AVG(jibengongzi) as avg_salary
            FROM gongzixinxi
            WHERE dengjishijian >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
            GROUP BY yuangonggonghao
        ) g1
        LEFT JOIN (
            SELECT yuangonggonghao, AVG(jibengongzi) as avg_salary
            FROM gongzixinxi
            WHERE dengjishijian >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
                AND dengjishijian < DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
            GROUP BY yuangonggonghao
        ) g2 ON g1.yuangonggonghao = g2.yuangonggonghao
        RIGHT JOIN yuangong y ON g1.yuangonggonghao = y.yuangonggonghao
        {status_filter if status_filter else 'WHERE 1=1'}
        {yuangong_filter if yuangong_filter else ''}
        """
        
        try:
            salary_df = pd.read_sql(salary_sql, self.engine)
            salary_df['salary_increase_rate'] = salary_df['salary_increase_rate'].fillna(0)
            print(f"薪资特征采集完成")
        except Exception as e:
            print(f"薪资特征采集失败：{e}")
            salary_df = pd.DataFrame()
            salary_df['yuangonggonghao'] = base_df['yuangonggonghao']
            salary_df['salary_increase_rate'] = 0
        
        # 3. 岗位变动频率（近6个月岗位变动次数）
        print("采集岗位变动特征...")
        position_change_sql = f"""
        SELECT 
            y.yuangonggonghao,
            COUNT(DISTINCT rd.diaodonghouzhiwei) as position_change_count
        FROM yuangong y
        LEFT JOIN renshidiaodong rd ON y.yuangonggonghao = rd.yuangonggonghao
            AND rd.diaodongriqi >= DATE_SUB(CURDATE(), INTERVAL {months_back} MONTH)
        {status_filter}
        {yuangong_filter if yuangong_filter else ''}
        GROUP BY y.yuangonggonghao
        """
        
        try:
            position_df = pd.read_sql(position_change_sql, self.engine)
            print(f"岗位变动特征采集完成")
        except Exception as e:
            print(f"岗位变动特征采集失败：{e}")
            position_df = pd.DataFrame()
            position_df['yuangonggonghao'] = base_df['yuangonggonghao']
            position_df['position_change_count'] = 0
        
        # 4. 考勤达标率（近6个月）
        print("采集考勤特征...")
        attendance_sql = f"""
        SELECT 
            y.yuangonggonghao,
            COUNT(DISTINCT DATE(k.dengjishijian)) as attendance_days,
            COALESCE(SUM(CAST(IFNULL(k.chidaocishu, '0') AS UNSIGNED)), 0) as late_count,
            COALESCE(SUM(CAST(IFNULL(k.zaotuicishu, '0') AS UNSIGNED)), 0) as early_leave_count,
            COALESCE(SUM(CAST(IFNULL(k.queqintianshu, '0') AS UNSIGNED)), 0) as absent_days,
            COALESCE(SUM(CAST(IFNULL(k.pingshijiaban, '0') AS DECIMAL(10,2)) + 
                        CAST(IFNULL(k.zhoumojiaban, '0') AS DECIMAL(10,2)) + 
                        CAST(IFNULL(k.jiejiarijiaban, '0') AS DECIMAL(10,2))), 0) as overtime_hours
        FROM yuangong y
        LEFT JOIN kaoqinxinxi k ON y.yuangonggonghao = k.yuangonggonghao
            AND k.dengjishijian >= DATE_SUB(CURDATE(), INTERVAL {months_back} MONTH)
        {status_filter}
        {yuangong_filter if yuangong_filter else ''}
        GROUP BY y.yuangonggonghao
        """
        
        try:
            attendance_df = pd.read_sql(attendance_sql, self.engine)
            # 计算考勤达标率（假设每月22个工作日）
            work_days_expected = months_back * 22
            attendance_df['attendance_rate'] = (attendance_df['attendance_days'] / work_days_expected * 100).clip(0, 100)
            attendance_df['attendance_rate'] = attendance_df['attendance_rate'].fillna(0)
            print(f"考勤特征采集完成")
        except Exception as e:
            print(f"考勤特征采集失败：{e}")
            attendance_df = pd.DataFrame()
            attendance_df['yuangonggonghao'] = base_df['yuangonggonghao']
            attendance_df['attendance_rate'] = 85
            attendance_df['late_count'] = 0
            attendance_df['early_leave_count'] = 0
            attendance_df['absent_days'] = 0
            attendance_df['overtime_hours'] = 0
        
        # 5. 绩效评级（近6个月平均绩效）
        print("采集绩效特征...")
        performance_sql = f"""
        SELECT 
            y.yuangonggonghao,
            COALESCE(AVG(k.kaohelv), 0) as avg_performance_score,
            COUNT(k.id) as performance_count,
            MAX(CASE 
                WHEN k.kaohejieguo = '优秀' THEN 4
                WHEN k.kaohejieguo = '良好' THEN 3
                WHEN k.kaohejieguo = '及格' THEN 2
                WHEN k.kaohejieguo = '不及格' THEN 1
                ELSE 2
            END) as performance_level
        FROM yuangong y
        LEFT JOIN yuangongkaohe k ON y.yuangonggonghao = k.yuangonggonghao
            AND k.kaoheriqi >= DATE_SUB(CURDATE(), INTERVAL {months_back} MONTH)
        {status_filter}
        {yuangong_filter if yuangong_filter else ''}
        GROUP BY y.yuangonggonghao
        """
        
        try:
            performance_df = pd.read_sql(performance_sql, self.engine)
            performance_df['avg_performance_score'] = performance_df['avg_performance_score'].fillna(60)
            performance_df['performance_level'] = performance_df['performance_level'].fillna(2)
            print(f"绩效特征采集完成")
        except Exception as e:
            print(f"绩效特征采集失败：{e}")
            performance_df = pd.DataFrame()
            performance_df['yuangonggonghao'] = base_df['yuangonggonghao']
            performance_df['avg_performance_score'] = 60
            performance_df['performance_level'] = 2
            performance_df['performance_count'] = 0
        
        # 6. 培训机会（近6个月培训参与次数）
        print("采集培训特征...")
        training_sql = f"""
        SELECT 
            y.yuangonggonghao,
            COUNT(DISTINCT p.id) as training_count
        FROM yuangong y
        LEFT JOIN peixunjihua p ON y.bumen = p.peixunduixiang
            AND p.peixunshijian >= DATE_SUB(CURDATE(), INTERVAL {months_back} MONTH)
        {status_filter}
        {yuangong_filter if yuangong_filter else ''}
        GROUP BY y.yuangonggonghao
        """
        
        try:
            training_df = pd.read_sql(training_sql, self.engine)
            training_df['training_count'] = training_df['training_count'].fillna(0)
            print(f"培训特征采集完成")
        except Exception as e:
            print(f"培训特征采集失败：{e}")
            training_df = pd.DataFrame()
            training_df['yuangonggonghao'] = base_df['yuangonggonghao']
            training_df['training_count'] = 0
        
        # 7. 请假次数（近6个月）
        print("采集请假特征...")
        leave_sql = f"""
        SELECT 
            y.yuangonggonghao,
            COUNT(q.id) as leave_count,
            COALESCE(SUM(DATEDIFF(q.qingjiatian, q.qingjiari)), 0) as leave_days
        FROM yuangong y
        LEFT JOIN qingjiashenqing q ON y.yuangonggonghao = q.yuangonggonghao
            AND q.qingjiari >= DATE_SUB(CURDATE(), INTERVAL {months_back} MONTH)
            AND q.sfsh = '是'
        {status_filter}
        {yuangong_filter if yuangong_filter else ''}
        GROUP BY y.yuangonggonghao
        """
        
        try:
            leave_df = pd.read_sql(leave_sql, self.engine)
            leave_df['leave_count'] = leave_df['leave_count'].fillna(0)
            leave_df['leave_days'] = leave_df['leave_days'].fillna(0)
            print(f"请假特征采集完成")
        except Exception as e:
            print(f"请假特征采集失败：{e}")
            leave_df = pd.DataFrame()
            leave_df['yuangonggonghao'] = base_df['yuangonggonghao']
            leave_df['leave_count'] = 0
            leave_df['leave_days'] = 0
        
        # 8. 薪资竞争力（与同岗位平均薪资比较）
        print("采集薪资竞争力特征...")
        salary_competitiveness_sql = f"""
        SELECT 
            y.yuangonggonghao,
            y.zhiwei,
            COALESCE(AVG(g.jibengongzi), 0) as current_salary,
            (SELECT AVG(g2.jibengongzi) 
             FROM gongzixinxi g2 
             JOIN yuangong y2 ON g2.yuangonggonghao = y2.yuangonggonghao
             WHERE y2.zhiwei = y.zhiwei 
               AND g2.dengjishijian >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
               AND (y2.status = '在职' OR y2.status IS NULL OR y2.status = '')) as avg_position_salary
        FROM yuangong y
        LEFT JOIN gongzixinxi g ON y.yuangonggonghao = g.yuangonggonghao
            AND g.dengjishijian >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
        {status_filter}
        {yuangong_filter if yuangong_filter else ''}
        GROUP BY y.yuangonggonghao, y.zhiwei
        """
        
        try:
            salary_comp_df = pd.read_sql(salary_competitiveness_sql, self.engine)
            salary_comp_df['salary_competitiveness'] = np.where(
                salary_comp_df['avg_position_salary'] > 0,
                (salary_comp_df['current_salary'] / salary_comp_df['avg_position_salary'] - 1) * 100,
                0
            )
            salary_comp_df = salary_comp_df[['yuangonggonghao', 'salary_competitiveness']]
            print(f"薪资竞争力特征采集完成")
        except Exception as e:
            print(f"薪资竞争力特征采集失败：{e}")
            salary_comp_df = pd.DataFrame()
            salary_comp_df['yuangonggonghao'] = base_df['yuangonggonghao']
            salary_comp_df['salary_competitiveness'] = 0
        
        # 9. 合并所有特征
        print("合并所有特征...")
        features_df = base_df.copy()
        
        # 依次合并各个特征表
        for df_name, df in [
            ('salary', salary_df),
            ('position', position_df),
            ('attendance', attendance_df),
            ('performance', performance_df),
            ('training', training_df),
            ('leave', leave_df),
            ('salary_comp', salary_comp_df)
        ]:
            if not df.empty and 'yuangonggonghao' in df.columns:
                features_df = features_df.merge(df, on='yuangonggonghao', how='left')
                print(f"  已合并 {df_name} 特征")
        
        # 10. 计算派生特征
        print("计算派生特征...")
        
        # 工作压力指标（加班时长/出勤天数）
        if 'overtime_hours' in features_df.columns and 'attendance_days' in features_df.columns:
            features_df['work_pressure'] = np.where(
                features_df['attendance_days'] > 0,
                features_df['overtime_hours'] / features_df['attendance_days'],
                0
            )
        else:
            features_df['work_pressure'] = 0
        
        # 工作稳定性指标（请假天数/出勤天数）
        if 'leave_days' in features_df.columns and 'attendance_days' in features_df.columns:
            features_df['work_stability'] = np.where(
                features_df['attendance_days'] > 0,
                1 - (features_df['leave_days'] / features_df['attendance_days']).clip(0, 1),
                1
            )
        else:
            features_df['work_stability'] = 1
        
        # 工作内容匹配度（基于绩效和考勤）
        if 'performance_level' in features_df.columns and 'attendance_rate' in features_df.columns:
            features_df['job_match'] = (features_df['performance_level'] / 4.0 * 0.6 + 
                                       features_df['attendance_rate'] / 100.0 * 0.4)
        else:
            features_df['job_match'] = 0.5
        
        # 福利满意度（基于培训机会和薪资竞争力）
        if 'training_count' in features_df.columns and 'salary_competitiveness' in features_df.columns:
            # 归一化培训次数（假设最多6次）
            training_normalized = (features_df['training_count'] / 6.0).clip(0, 1)
            # 薪资竞争力归一化（假设-20%到+20%）
            salary_normalized = ((features_df['salary_competitiveness'] + 20) / 40.0).clip(0, 1)
            features_df['welfare_satisfaction'] = (training_normalized * 0.4 + salary_normalized * 0.6)
        else:
            features_df['welfare_satisfaction'] = 0.5
        
        # 晋升机会（基于岗位变动和绩效）
        if 'position_change_count' in features_df.columns and 'performance_level' in features_df.columns:
            # 岗位变动次数越多，晋升机会越大（但变动太频繁也不好）
            position_score = np.where(features_df['position_change_count'] > 0, 0.7, 0.3)
            performance_score = features_df['performance_level'] / 4.0
            features_df['promotion_opportunity'] = (position_score * 0.3 + performance_score * 0.7)
        else:
            features_df['promotion_opportunity'] = 0.5
        
        # 团队氛围（基于考勤和请假）
        if 'attendance_rate' in features_df.columns and 'late_count' in features_df.columns:
            attendance_score = features_df['attendance_rate'] / 100.0
            late_penalty = (features_df['late_count'] / 10.0).clip(0, 0.3)  # 迟到次数惩罚
            features_df['team_atmosphere'] = (attendance_score - late_penalty).clip(0, 1)
        else:
            features_df['team_atmosphere'] = 0.7
        
        # 工作环境（基于加班和考勤）
        if 'work_pressure' in features_df.columns and 'attendance_rate' in features_df.columns:
            # 工作压力越小，工作环境越好
            pressure_score = 1 - (features_df['work_pressure'] / 10.0).clip(0, 1)
            attendance_score = features_df['attendance_rate'] / 100.0
            features_df['work_environment'] = (pressure_score * 0.5 + attendance_score * 0.5)
        else:
            features_df['work_environment'] = 0.7
        
        # 填充缺失值
        numeric_cols = features_df.select_dtypes(include=[np.number]).columns
        for col in numeric_cols:
            features_df[col] = features_df[col].fillna(features_df[col].median() if features_df[col].notna().any() else 0)
        
        print(f"特征采集完成，共 {len(features_df)} 条记录，{len(features_df.columns)} 个特征")
        return features_df
    
    def get_feature_names(self):
        """返回特征名称列表"""
        return [
            'ruzhi_nianxian',
            'salary_increase_rate',
            'position_change_count',
            'attendance_rate',
            'late_count',
            'early_leave_count',
            'absent_days',
            'overtime_hours',
            'avg_performance_score',
            'performance_level',
            'performance_count',
            'training_count',
            'leave_count',
            'leave_days',
            'salary_competitiveness',
            'work_pressure',
            'work_stability',
            'job_match',
            'welfare_satisfaction',
            'promotion_opportunity',
            'team_atmosphere',
            'work_environment'
        ]


if __name__ == '__main__':
    # 测试特征采集
    collector = TurnoverFeatureCollector()
    df = collector.collect_turnover_features(months_back=6)
    
    if not df.empty:
        print(f"\n特征数据预览：")
        print(df.head())
        print(f"\n数据形状：{df.shape}")
        print(f"\n特征列：{collector.get_feature_names()}")

