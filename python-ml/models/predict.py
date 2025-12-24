# -*- coding: utf-8 -*-
"""
员工画像预测脚本
使用已训练的模型对员工进行画像预测
"""

import pandas as pd
import joblib
import json
import sys
import os
import argparse
from datetime import datetime
from sqlalchemy import create_engine, text

# 添加项目根目录到路径
project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.append(project_root)

from config.database import DB_CONFIG, SQLALCHEMY_DATABASE_URI
from data.collector import EmployeeDataCollector
from data.preprocessor import DataPreprocessor


class EmployeeProfilePredictor:
    """员工画像预测器"""
    
    def __init__(self):
        self.models_dir = os.path.join(project_root, 'models', 'saved_models')
        self.engine = create_engine(SQLALCHEMY_DATABASE_URI)
        self.collector = EmployeeDataCollector()
        self.preprocessor = DataPreprocessor()
        
        # 加载模型
        self.load_models()
    
    def load_models(self):
        """加载已训练的模型"""
        try:
            clustering_path = os.path.join(self.models_dir, 'clustering_model.pkl')
            decision_tree_path = os.path.join(self.models_dir, 'decision_tree_model.pkl')
            scaler_path = os.path.join(self.models_dir, 'scaler.pkl')
            feature_cols_path = os.path.join(self.models_dir, 'feature_cols.pkl')
            
            if not all(os.path.exists(p) for p in [clustering_path, decision_tree_path, scaler_path, feature_cols_path]):
                raise FileNotFoundError("模型文件不存在，请先运行trainer.py训练模型")
            
            self.clustering_model = joblib.load(clustering_path)
            self.decision_tree_model = joblib.load(decision_tree_path)
            self.preprocessor.scaler = joblib.load(scaler_path)
            self.feature_cols = joblib.load(feature_cols_path)
            
            print("模型加载成功")
        except Exception as e:
            print(f"模型加载失败：{e}")
            raise
    
    def predict_single(self, yuangong_id):
        """
        预测单个员工画像
        :param yuangong_id: 员工ID
        :return: 预测结果字典
        """
        # 采集该员工的特征数据（最近6个月）
        end_date = datetime.now().strftime('%Y-%m-%d')
        start_date = (datetime.now() - pd.Timedelta(days=180)).strftime('%Y-%m-%d')
        
        features_df = self.collector.collect_features(start_date, end_date)
        if features_df.empty:
            return None
        
        # 筛选该员工的数据
        employee_data = features_df[features_df['yuangong_id'] == yuangong_id]
        if employee_data.empty:
            print(f"未找到员工ID {yuangong_id} 的数据")
            return None
        
        # 预处理
        processed_df, _ = self.preprocessor.preprocess(employee_data.copy())
        
        # 预测
        X = processed_df[self.feature_cols].values
        group_tag = self.decision_tree_model.predict(X)[0]
        probabilities = self.decision_tree_model.predict_proba(X)[0]
        
        # 生成细分标签和权重
        detail_tags, tag_weights = self.generate_detail_tags(employee_data.iloc[0], group_tag, probabilities)
        
        # 计算能力得分
        competency_scores = self.calculate_competency_scores(employee_data.iloc[0])
        
        return {
            'yuangong_id': yuangong_id,
            'group_tag': group_tag,
            'detail_tags': ','.join(detail_tags),
            'tag_weights': ','.join([str(w) for w in tag_weights]),
            'competency_scores': json.dumps(competency_scores, ensure_ascii=False)
        }
    
    def predict_all(self):
        """
        预测所有员工画像
        :return: 预测结果列表
        """
        # 采集所有员工的特征数据
        end_date = datetime.now().strftime('%Y-%m-%d')
        start_date = (datetime.now() - pd.Timedelta(days=180)).strftime('%Y-%m-%d')
        
        print(f"开始采集数据：{start_date} 至 {end_date}")
        features_df = self.collector.collect_features(start_date, end_date)
        if features_df.empty:
            print("数据采集失败")
            return []
        
        print(f"数据采集完成，共 {len(features_df)} 条记录")
        
        # 预处理
        print("开始数据预处理...")
        processed_df, _ = self.preprocessor.preprocess(features_df.copy())
        
        # 批量预测
        print("开始批量预测...")
        X = processed_df[self.feature_cols].values
        group_tags = self.decision_tree_model.predict(X)
        probabilities_list = self.decision_tree_model.predict_proba(X)
        
        # 生成预测结果
        results = []
        for idx, row in features_df.iterrows():
            yuangong_id = row['yuangong_id']
            group_tag = group_tags[idx]
            probabilities = probabilities_list[idx]
            
            # 生成细分标签和权重
            detail_tags, tag_weights = self.generate_detail_tags(row, group_tag, probabilities)
            
            # 计算能力得分
            competency_scores = self.calculate_competency_scores(row)
            
            results.append({
                'yuangong_id': yuangong_id,
                'group_tag': group_tag,
                'detail_tags': ','.join(detail_tags),
                'tag_weights': ','.join([str(w) for w in tag_weights]),
                'competency_scores': json.dumps(competency_scores, ensure_ascii=False)
            })
        
        print(f"预测完成，共 {len(results)} 条结果")
        return results
    
    def generate_detail_tags(self, employee_data, group_tag, probabilities):
        """
        生成细分标签和权重
        :param employee_data: 员工数据
        :param group_tag: 群体标签
        :param probabilities: 预测概率
        :return: (标签列表, 权重列表)
        """
        tags = []
        weights = []
        
        # 根据特征生成标签
        if employee_data.get('avg_performance_score', 0) >= 85:
            tags.append('高绩效')
            weights.append(0.9)
        elif employee_data.get('avg_performance_score', 0) >= 70:
            tags.append('良好绩效')
            weights.append(0.7)
        
        if employee_data.get('attendance_rate', 0) >= 95:
            tags.append('全勤标兵')
            weights.append(0.85)
        elif employee_data.get('attendance_rate', 0) >= 90:
            tags.append('出勤良好')
            weights.append(0.75)
        
        if employee_data.get('training_count', 0) > 0:
            tags.append('培训积极')
            weights.append(0.8)
        
        if employee_data.get('overtime_hours', 0) > 20:
            tags.append('加班积极')
            weights.append(0.75)
        
        if employee_data.get('work_years', 0) >= 5:
            tags.append('资深员工')
            weights.append(0.8)
        elif employee_data.get('work_years', 0) < 1:
            tags.append('新员工')
            weights.append(0.7)
        
        # 如果没有标签，使用群体标签
        if not tags:
            tags.append(group_tag)
            weights.append(max(probabilities) if len(probabilities) > 0 else 0.8)
        
        return tags, weights
    
    def calculate_competency_scores(self, employee_data):
        """
        计算能力得分
        :param employee_data: 员工数据
        :return: 能力得分字典
        """
        scores = {}
        
        # 技术能力（基于绩效和培训）
        tech_score = (employee_data.get('avg_performance_score', 0) * 0.6 + 
                     min(employee_data.get('training_count', 0) * 10, 100) * 0.4)
        scores['技术能力'] = int(tech_score)
        
        # 沟通能力（基于绩效）
        comm_score = employee_data.get('avg_performance_score', 0) * 0.8
        scores['沟通能力'] = int(comm_score)
        
        # 团队协作（基于出勤和绩效）
        team_score = (employee_data.get('attendance_rate', 0) * 0.5 + 
                     employee_data.get('avg_performance_score', 0) * 0.5)
        scores['团队协作'] = int(team_score)
        
        # 工作稳定性（基于出勤和工作年限）
        stability_score = (employee_data.get('attendance_rate', 0) * 0.6 + 
                          min(employee_data.get('work_years', 0) * 10, 100) * 0.4)
        scores['工作稳定性'] = int(stability_score)
        
        # 学习能力（基于培训）
        learning_score = min(employee_data.get('training_count', 0) * 15, 100)
        scores['学习能力'] = int(learning_score)
        
        return scores
    
    def save_to_database(self, results):
        """
        保存预测结果到数据库
        :param results: 预测结果列表
        """
        print("开始保存到数据库...")
        
        for result in results:
            try:
                # 检查是否已存在
                check_sql = text("SELECT id FROM employee_profile WHERE yuangong_id = :yuangong_id")
                with self.engine.connect() as conn:
                    existing = conn.execute(check_sql, {"yuangong_id": result['yuangong_id']}).fetchone()
                
                if existing:
                    # 更新
                    update_sql = text("""
                        UPDATE employee_profile 
                        SET group_tag = :group_tag,
                            detail_tags = :detail_tags,
                            tag_weights = :tag_weights,
                            competency_scores = :competency_scores,
                            last_update_time = NOW(),
                            update_time = NOW()
                        WHERE yuangong_id = :yuangong_id
                    """)
                    with self.engine.connect() as conn:
                        conn.execute(update_sql, {
                            "yuangong_id": result['yuangong_id'],
                            "group_tag": result['group_tag'],
                            "detail_tags": result['detail_tags'],
                            "tag_weights": result['tag_weights'],
                            "competency_scores": result['competency_scores']
                        })
                        conn.commit()
                else:
                    # 插入
                    insert_sql = text("""
                        INSERT INTO employee_profile 
                        (yuangong_id, group_tag, detail_tags, tag_weights, competency_scores, 
                         update_cycle, last_update_time, create_time, update_time)
                        VALUES 
                        (:yuangong_id, :group_tag, :detail_tags, :tag_weights, :competency_scores,
                         '月度', NOW(), NOW(), NOW())
                    """)
                    with self.engine.connect() as conn:
                        conn.execute(insert_sql, {
                            "yuangong_id": result['yuangong_id'],
                            "group_tag": result['group_tag'],
                            "detail_tags": result['detail_tags'],
                            "tag_weights": result['tag_weights'],
                            "competency_scores": result['competency_scores']
                        })
                        conn.commit()
            except Exception as e:
                print(f"保存员工 {result['yuangong_id']} 的画像失败：{e}")
        
        print(f"保存完成，共处理 {len(results)} 条记录")


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='员工画像预测')
    parser.add_argument('--mode', choices=['all', 'single'], default='all', help='预测模式：all=所有员工, single=单个员工')
    parser.add_argument('--yuangong_id', type=int, help='员工ID（single模式需要）')
    
    args = parser.parse_args()
    
    predictor = EmployeeProfilePredictor()
    
    if args.mode == 'single':
        if args.yuangong_id is None:
            print("错误：single模式需要提供--yuangong_id参数")
            sys.exit(1)
        
        result = predictor.predict_single(args.yuangong_id)
        if result:
            predictor.save_to_database([result])
            print(f"员工 {args.yuangong_id} 画像预测完成")
        else:
            print(f"员工 {args.yuangong_id} 画像预测失败")
    else:
        results = predictor.predict_all()
        if results:
            predictor.save_to_database(results)
            print("所有员工画像预测完成")
        else:
            print("员工画像预测失败")



