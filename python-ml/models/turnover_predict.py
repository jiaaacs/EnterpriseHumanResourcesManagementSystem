# -*- coding: utf-8 -*-
"""
离职风险预测脚本
使用训练好的逻辑回归模型预测员工未来3个月的离职概率
并基于特征重要性生成个性化干预方案
"""

import pandas as pd
import numpy as np
import json
import sys
import os
import argparse
from datetime import datetime
from sqlalchemy import create_engine, text

# 添加项目根目录到路径
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from config.database import DB_CONFIG, SQLALCHEMY_DATABASE_URI
from models.turnover_feature_collector import TurnoverFeatureCollector
from models.turnover_logistic_regression import TurnoverLogisticRegression


class TurnoverPredictor:
    """离职风险预测器"""
    
    def __init__(self):
        self.models_dir = os.path.join(os.path.dirname(__file__), 'saved_models')
        self.lr_model = TurnoverLogisticRegression()
        self.feature_collector = TurnoverFeatureCollector()
        self.engine = create_engine(SQLALCHEMY_DATABASE_URI)
        
        # 加载模型
        try:
            self.lr_model.load_model('turnover_lr_model')
            print("模型加载成功")
        except FileNotFoundError:
            print("警告：模型文件不存在，将使用默认模型")
            self.lr_model = None
    
    def predict_single(self, yuangong_id):
        """
        预测单个员工的离职风险
        :param yuangong_id: 员工ID
        :return: 预测结果字典
        """
        print(f"预测员工 {yuangong_id} 的离职风险...")
        
        # 采集特征（只采集在职员工）
        features_df = self.feature_collector.collect_turnover_features(
            yuangong_ids=[yuangong_id],
            months_back=6,
            include_resigned=False  # 只预测在职员工
        )
        
        if features_df.empty:
            print(f"未找到员工 {yuangong_id} 的特征数据")
            return None
        
        # 提取特征
        feature_cols = self.feature_collector.get_feature_names()
        available_cols = [col for col in feature_cols if col in features_df.columns]
        
        if not available_cols:
            print("警告：没有可用特征")
            return None
        
        X = features_df[available_cols].values
        
        # 预测
        if self.lr_model and self.lr_model.model:
            probability = self.lr_model.predict_proba(X)[0]
        else:
            # 使用规则引擎作为后备方案
            probability = self._rule_based_prediction(features_df.iloc[0], available_cols)
        
        # 确定风险等级
        risk_level = self._determine_risk_level(probability)
        
        # 获取Top3关键特征
        top_features = self._get_top_features(features_df.iloc[0], available_cols)
        
        # 生成干预方案建议
        intervention_suggestions = self._generate_intervention_suggestions(
            features_df.iloc[0],
            probability,
            top_features
        )
        
        result = {
            'yuangong_id': yuangong_id,
            'yuangonggonghao': features_df.iloc[0]['yuangonggonghao'],
            'xingming': features_df.iloc[0]['yuangongxingming'],
            'bumen': features_df.iloc[0]['bumen'],
            'gangwei': features_df.iloc[0]['zhiwei'],
            'ruzhi_nianxian': features_df.iloc[0].get('ruzhi_nianxian_label', '未知'),
            'lizhi_gailv': round(probability * 100, 2),
            'fengxian_dengji': risk_level,
            'tezheng_info': json.dumps(top_features, ensure_ascii=False),
            'intervention_suggestions': intervention_suggestions
        }
        
        return result
    
    def predict_batch(self, yuangong_ids=None, filter_params=None):
        """
        批量预测员工离职风险
        :param yuangong_ids: 员工ID列表，如果为None则预测所有在职员工
        :param filter_params: 筛选参数（部门、岗位、入职年限等）
        :return: 预测结果列表
        """
        print("开始批量预测...")
        
        # 首先查询在职员工ID列表
        if yuangong_ids is None:
            try:
                query_sql = text("""
                    SELECT id FROM yuangong 
                    WHERE status = '在职' OR status IS NULL OR status = ''
                """)
                with self.engine.connect() as conn:
                    result = conn.execute(query_sql)
                    yuangong_ids = [row[0] for row in result]
                print(f"找到 {len(yuangong_ids)} 个在职员工")
            except Exception as e:
                print(f"查询在职员工失败：{e}")
                yuangong_ids = []
        
        if not yuangong_ids:
            print("未找到在职员工")
            return []
        
        # 采集特征（只采集在职员工，include_resigned=False）
        features_df = self.feature_collector.collect_turnover_features(
            yuangong_ids=yuangong_ids,
            months_back=6,
            include_resigned=False  # 只预测在职员工
        )
        
        if features_df.empty:
            print("未找到符合条件的员工")
            return []
        
        # 应用筛选条件
        if filter_params:
            if filter_params.get('bumen'):
                features_df = features_df[features_df['bumen'] == filter_params['bumen']]
            if filter_params.get('gangwei'):
                features_df = features_df[features_df['zhiwei'] == filter_params['gangwei']]
            if filter_params.get('ruzhi_nianxian'):
                features_df = features_df[features_df['ruzhi_nianxian_label'] == filter_params['ruzhi_nianxian']]
        
        if features_df.empty:
            print("筛选后无符合条件的员工")
            return []
        
        # 提取特征
        feature_cols = self.feature_collector.get_feature_names()
        available_cols = [col for col in feature_cols if col in features_df.columns]
        
        if not available_cols:
            print("警告：没有可用特征")
            return []
        
        X = features_df[available_cols].values
        
        # 批量预测
        if self.lr_model and self.lr_model.model:
            probabilities = self.lr_model.predict_proba(X)
        else:
            # 使用规则引擎
            probabilities = np.array([
                self._rule_based_prediction(row, available_cols)
                for _, row in features_df.iterrows()
            ])
        
        # 构建结果
        results = []
        for idx, (_, row) in enumerate(features_df.iterrows()):
            probability = probabilities[idx]
            risk_level = self._determine_risk_level(probability)
            top_features = self._get_top_features(row, available_cols)
            
            result = {
                'yuangong_id': row['yuangong_id'],
                'yuangonggonghao': row['yuangonggonghao'],
                'xingming': row['yuangongxingming'],
                'bumen': row['bumen'],
                'gangwei': row['zhiwei'],
                'ruzhi_nianxian': row.get('ruzhi_nianxian_label', '未知'),
                'lizhi_gailv': round(probability * 100, 2),
                'fengxian_dengji': risk_level,
                'tezheng_info': json.dumps(top_features, ensure_ascii=False),
                'yuce_shijian': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            }
            results.append(result)
        
        print(f"批量预测完成，共 {len(results)} 条记录")
        return results
    
    def _rule_based_prediction(self, row, feature_cols):
        """
        基于规则的预测（后备方案）
        :param row: 员工特征行
        :param feature_cols: 特征列名
        :return: 离职概率
        """
        base_probability = 0.3
        
        # 考勤达标率
        if 'attendance_rate' in feature_cols:
            attendance_rate = row.get('attendance_rate', 100)
            if attendance_rate < 80:
                base_probability += 0.15
            elif attendance_rate < 90:
                base_probability += 0.08
        
        # 绩效评级
        if 'performance_level' in feature_cols:
            performance_level = row.get('performance_level', 2)
            if performance_level < 2:
                base_probability += 0.15
            elif performance_level < 3:
                base_probability += 0.05
        
        # 薪资涨幅
        if 'salary_increase_rate' in feature_cols:
            salary_increase = row.get('salary_increase_rate', 0)
            if salary_increase < 0:
                base_probability += 0.12
            elif salary_increase < 5:
                base_probability += 0.06
        
        # 岗位变动频率
        if 'position_change_count' in feature_cols:
            position_change = row.get('position_change_count', 0)
            if position_change == 0:
                base_probability += 0.10
        
        # 工作压力
        if 'work_pressure' in feature_cols:
            work_pressure = row.get('work_pressure', 0)
            if work_pressure > 5:
                base_probability += 0.08
        
        # 薪资竞争力
        if 'salary_competitiveness' in feature_cols:
            salary_comp = row.get('salary_competitiveness', 0)
            if salary_comp < -10:
                base_probability += 0.10
        
        return min(base_probability, 0.95)  # 限制在95%以内
    
    def _determine_risk_level(self, probability):
        """
        确定风险等级
        :param probability: 离职概率（0-1）
        :return: 风险等级
        """
        prob_percent = probability * 100
        if prob_percent >= 70:
            return '高风险'
        elif prob_percent >= 30:
            return '中风险'
        else:
            return '低风险'
    
    def _get_top_features(self, row, feature_cols):
        """
        获取Top3关键特征
        :param row: 员工特征行
        :param feature_cols: 特征列名
        :return: Top3特征字典
        """
        # 如果模型已加载，使用模型的特征重要性
        if self.lr_model and self.lr_model.feature_importance:
            top_features_list = list(self.lr_model.feature_importance.keys())[:3]
        else:
            # 使用默认特征
            top_features_list = ['attendance_rate', 'performance_level', 'salary_increase_rate']
        
        # 构建特征信息
        feature_info = {}
        feature_names_map = {
            'attendance_rate': '考勤达标率',
            'performance_level': '绩效评级',
            'salary_increase_rate': '薪资涨幅',
            'position_change_count': '岗位变动频率',
            'work_pressure': '工作压力',
            'salary_competitiveness': '薪资竞争力',
            'job_match': '工作内容匹配度',
            'welfare_satisfaction': '福利满意度',
            'promotion_opportunity': '晋升机会',
            'team_atmosphere': '团队氛围',
            'work_environment': '工作环境'
        }
        
        for i, feature in enumerate(top_features_list[:3]):
            if feature in feature_cols:
                value = row.get(feature, 0)
                feature_name = feature_names_map.get(feature, feature)
                feature_info[f'top{i+1}'] = f"{feature_name}: {value:.2f}"
            else:
                feature_info[f'top{i+1}'] = feature_names_map.get(feature, feature)
        
        return feature_info
    
    def _generate_intervention_suggestions(self, row, probability, top_features):
        """
        基于特征重要性和员工画像生成个性化干预方案建议
        :param row: 员工特征行
        :param probability: 离职概率
        :param top_features: Top特征信息
        :return: 干预方案建议字典
        """
        suggestions = {
            'fangan_type': '',
            'fangan_neirong': '',
            'yuqi_mubiao': ''
        }
        
        prob_percent = probability * 100
        
        # 分析关键问题
        issues = []
        solutions = []
        
        # 薪资问题
        if row.get('salary_increase_rate', 0) < 0:
            issues.append('薪资竞争力不足')
            solutions.append('建议上调薪资15-20%，提升市场竞争力')
        
        if row.get('salary_competitiveness', 0) < -10:
            issues.append('薪资低于同岗位平均水平')
            solutions.append('建议调整薪资至同岗位平均水平以上')
        
        # 绩效问题
        if row.get('performance_level', 2) < 2:
            issues.append('绩效表现不佳')
            solutions.append('安排绩效辅导，制定改进计划，设置阶段性目标')
        
        # 考勤问题
        if row.get('attendance_rate', 100) < 80:
            issues.append('考勤达标率低')
            solutions.append('了解考勤异常原因，提供支持与帮助')
        
        # 岗位发展问题
        if row.get('position_change_count', 0) == 0:
            issues.append('缺乏岗位变动和晋升机会')
            solutions.append('明确职业发展路径，提供晋升机会或岗位轮换')
        
        # 工作压力问题
        if row.get('work_pressure', 0) > 5:
            issues.append('工作压力过大')
            solutions.append('优化工作分配，减少加班，改善工作环境')
        
        # 工作匹配度问题
        if row.get('job_match', 0.5) < 0.5:
            issues.append('工作内容匹配度低')
            solutions.append('调整工作内容，匹配员工能力和兴趣')
        
        # 福利满意度问题
        if row.get('welfare_satisfaction', 0.5) < 0.5:
            issues.append('福利满意度低')
            solutions.append('优化福利政策，增加培训机会，提升员工满意度')
        
        # 生成方案
        if prob_percent >= 70:
            # 高风险：综合干预
            suggestions['fangan_type'] = '综合干预'
            suggestions['fangan_neirong'] = '；'.join(solutions[:3]) if solutions else '建议进行深度沟通，了解离职原因，制定综合留存方案'
            suggestions['yuqi_mubiao'] = f'降低离职概率至30%以下（当前{prob_percent:.1f}%）'
        elif prob_percent >= 30:
            # 中风险：针对性干预
            suggestions['fangan_type'] = '针对性干预'
            suggestions['fangan_neirong'] = '；'.join(solutions[:2]) if solutions else '建议进行沟通，了解员工需求，制定改进计划'
            suggestions['yuqi_mubiao'] = f'稳定员工状态，离职概率降至30%以下（当前{prob_percent:.1f}%）'
        else:
            # 低风险：预防性措施
            suggestions['fangan_type'] = '预防性措施'
            suggestions['fangan_neirong'] = '保持现有状态，定期沟通，关注员工发展需求'
            suggestions['yuqi_mubiao'] = '保持低风险状态'
        
        return suggestions
    
    def save_predictions_to_db(self, predictions):
        """
        保存预测结果到数据库
        :param predictions: 预测结果列表
        """
        if not predictions:
            return
        
        print(f"保存 {len(predictions)} 条预测结果到数据库...")
        
        try:
            with self.engine.connect() as conn:
                for pred in predictions:
                    # 检查是否已存在记录
                    check_sql = text("""
                        SELECT id FROM lizhifengxian
                        WHERE yuangong_id = :yuangong_id
                        ORDER BY yuce_shijian DESC
                        LIMIT 1
                    """)
                    
                    result = conn.execute(check_sql, {'yuangong_id': pred['yuangong_id']})
                    existing = result.fetchone()
                    
                    if existing:
                        # 更新现有记录
                        update_sql = text("""
                            UPDATE lizhifengxian
                            SET lizhi_gailv = :lizhi_gailv,
                                fengxian_dengji = :fengxian_dengji,
                                yuce_shijian = :yuce_shijian,
                                ruzhi_nianxian = :ruzhi_nianxian,
                                tezheng_info = :tezheng_info,
                                beizhu = :beizhu
                            WHERE id = :id
                        """)
                        
                        conn.execute(update_sql, {
                            'id': existing[0],
                            'lizhi_gailv': pred['lizhi_gailv'],
                            'fengxian_dengji': pred['fengxian_dengji'],
                            'yuce_shijian': pred['yuce_shijian'],
                            'ruzhi_nianxian': pred['ruzhi_nianxian'],
                            'tezheng_info': pred['tezheng_info'],
                            'beizhu': json.dumps(pred.get('intervention_suggestions', {}), ensure_ascii=False)
                        })
                    else:
                        # 插入新记录
                        insert_sql = text("""
                            INSERT INTO lizhifengxian
                            (yuangong_id, xingming, bumen, gangwei, ruzhi_nianxian,
                             lizhi_gailv, fengxian_dengji, yuce_shijian, yujing_status,
                             tezheng_info, beizhu)
                            VALUES
                            (:yuangong_id, :xingming, :bumen, :gangwei, :ruzhi_nianxian,
                             :lizhi_gailv, :fengxian_dengji, :yuce_shijian, '未干预',
                             :tezheng_info, :beizhu)
                        """)
                        
                        conn.execute(insert_sql, {
                            'yuangong_id': pred['yuangong_id'],
                            'xingming': pred['xingming'],
                            'bumen': pred['bumen'],
                            'gangwei': pred['gangwei'],
                            'ruzhi_nianxian': pred['ruzhi_nianxian'],
                            'lizhi_gailv': pred['lizhi_gailv'],
                            'fengxian_dengji': pred['fengxian_dengji'],
                            'yuce_shijian': pred['yuce_shijian'],
                            'tezheng_info': pred['tezheng_info'],
                            'beizhu': json.dumps(pred.get('intervention_suggestions', {}), ensure_ascii=False)
                        })
                
                conn.commit()
                print("预测结果已保存到数据库")
        except Exception as e:
            print(f"保存预测结果失败：{e}")
            raise


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='离职风险预测')
    parser.add_argument('--mode', choices=['single', 'batch'], default='batch', help='预测模式')
    parser.add_argument('--yuangong_id', type=int, help='员工ID（single模式需要）')
    parser.add_argument('--bumen', type=str, help='部门筛选')
    parser.add_argument('--gangwei', type=str, help='岗位筛选')
    parser.add_argument('--ruzhi_nianxian', type=str, help='入职年限筛选')
    
    args = parser.parse_args()
    
    predictor = TurnoverPredictor()
    
    filter_params = {}
    if args.bumen:
        filter_params['bumen'] = args.bumen
    if args.gangwei:
        filter_params['gangwei'] = args.gangwei
    if args.ruzhi_nianxian:
        filter_params['ruzhi_nianxian'] = args.ruzhi_nianxian
    
    if args.mode == 'single':
        if args.yuangong_id is None:
            print("错误：single模式需要提供--yuangong_id参数")
            sys.exit(1)
        
        result = predictor.predict_single(args.yuangong_id)
        if result:
            print(f"\n预测结果：")
            print(json.dumps(result, ensure_ascii=False, indent=2))
            predictor.save_predictions_to_db([result])
        else:
            print(f"员工 {args.yuangong_id} 预测失败")
    else:
        results = predictor.predict_batch(filter_params=filter_params)
        if results:
            print(f"\n批量预测完成，共 {len(results)} 条记录")
            predictor.save_predictions_to_db(results)
        else:
            print("批量预测失败")

