# -*- coding: utf-8 -*-
"""
离职风险预测逻辑回归模型（带L1正则化）
使用Lasso正则化避免过拟合，提升泛化能力
"""

import pandas as pd
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split, cross_val_score, GridSearchCV
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score, roc_auc_score, classification_report
import joblib
import json
import sys
import os
from datetime import datetime, timedelta

# 添加项目根目录到路径
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from config.database import DB_CONFIG, SQLALCHEMY_DATABASE_URI
from models.turnover_feature_collector import TurnoverFeatureCollector


class TurnoverLogisticRegression:
    """离职风险预测逻辑回归模型（L1正则化）"""
    
    def __init__(self):
        self.model = None
        self.scaler = StandardScaler()
        self.feature_names = []
        self.feature_importance = {}
        self.models_dir = os.path.join(os.path.dirname(__file__), 'saved_models')
        os.makedirs(self.models_dir, exist_ok=True)
    
    def prepare_training_data(self, months_back=12):
        """
        准备训练数据
        需要历史数据：员工特征 + 未来3个月是否离职
        :param months_back: 回溯月数
        :return: X (特征), y (标签：1=离职，0=未离职)
        """
        print("准备训练数据...")
        collector = TurnoverFeatureCollector()
        
        # 采集历史特征（需要回溯更长时间，以便有未来3个月的标签）
        end_date = datetime.now() - timedelta(days=90)  # 3个月前
        start_date = end_date - timedelta(days=months_back * 30)
        
        # 获取所有员工的历史特征（包括已离职员工，用于训练）
        print(f"采集历史特征数据（{start_date.date()} 至 {end_date.date()}）...")
        features_df = collector.collect_turnover_features(months_back=months_back, include_resigned=True)
        
        if features_df.empty:
            print("警告：特征数据为空，无法训练模型")
            return None, None
        
        # 获取特征列名
        feature_cols = collector.get_feature_names()
        available_cols = [col for col in feature_cols if col in features_df.columns]
        self.feature_names = available_cols
        
        print(f"可用特征列：{len(available_cols)} 个")
        print(f"特征列表：{available_cols}")
        
        # 构建标签：查询未来3个月（从特征采集时间点起）是否离职
        print("构建训练标签（未来3个月是否离职）...")
        labels = []
        valid_indices = []
        
        for idx, row in features_df.iterrows():
            yuangong_id = row['yuangong_id']
            yuangonggonghao = row['yuangonggonghao']
            
            # 查询该员工在未来3个月内是否离职
            # 这里需要查询离职申请表或员工状态变更记录
            # 简化处理：查询员工当前状态和历史状态
            try:
                from sqlalchemy import create_engine, text
                engine = create_engine(SQLALCHEMY_DATABASE_URI)
                
                # 查询是否有离职申请（在特征采集时间点后的3个月内）
                check_sql = text("""
                    SELECT COUNT(*) as count
                    FROM lizhi_shenqing
                    WHERE yuangonggonghao = :gonghao
                      AND apply_date >= :start_date
                      AND apply_date <= :end_date
                      AND approval_status = '已通过'
                """)
                
                with engine.connect() as conn:
                    result = conn.execute(check_sql, {
                        'gonghao': yuangonggonghao,
                        'start_date': end_date.strftime('%Y-%m-%d'),
                        'end_date': (end_date + timedelta(days=90)).strftime('%Y-%m-%d')
                    })
                    count = result.fetchone()[0]
                    
                    # 或者检查员工状态
                    if count == 0:
                        status_sql = text("""
                            SELECT status
                            FROM yuangong
                            WHERE id = :id
                        """)
                        result = conn.execute(status_sql, {'id': yuangong_id})
                        status_row = result.fetchone()
                        if status_row and status_row[0] == '离职':
                            count = 1
                    
                    labels.append(1 if count > 0 else 0)
                    valid_indices.append(idx)
            except Exception as e:
                print(f"查询员工 {yuangonggonghao} 标签失败：{e}")
                continue
        
        if len(labels) == 0:
            print("警告：无法构建训练标签，使用模拟数据")
            # 使用模拟数据：基于特征生成标签
            labels = []
            for idx, row in features_df.iterrows():
                # 基于特征生成模拟标签（高风险特征组合）
                risk_score = 0
                if row.get('attendance_rate', 100) < 80:
                    risk_score += 0.3
                if row.get('performance_level', 2) < 2:
                    risk_score += 0.3
                if row.get('salary_increase_rate', 0) < 0:
                    risk_score += 0.2
                if row.get('position_change_count', 0) == 0:
                    risk_score += 0.2
                
                label = 1 if risk_score > 0.5 else 0
                labels.append(label)
                valid_indices.append(idx)
        
        # 筛选有效数据
        features_df = features_df.iloc[valid_indices].copy()
        y = np.array(labels)
        
        # 提取特征
        X = features_df[available_cols].values
        
        print(f"训练数据准备完成：{X.shape[0]} 条样本，{X.shape[1]} 个特征")
        print(f"标签分布：离职={np.sum(y)}, 未离职={len(y)-np.sum(y)}")
        
        return X, y
    
    def train(self, X, y, C=1.0, max_iter=1000):
        """
        训练逻辑回归模型（L1正则化）
        :param X: 特征矩阵
        :param y: 标签向量
        :param C: 正则化强度的倒数（C越小，正则化越强）
        :param max_iter: 最大迭代次数
        """
        print("开始训练逻辑回归模型（L1正则化）...")
        
        # 标准化特征
        print("标准化特征...")
        X_scaled = self.scaler.fit_transform(X)
        
        # 创建逻辑回归模型（L1正则化）
        # penalty='l1' 表示L1正则化（Lasso）
        # solver='liblinear' 支持L1正则化
        # C 是正则化强度的倒数，C越小正则化越强
        self.model = LogisticRegression(
            penalty='l1',
            solver='liblinear',
            C=C,
            max_iter=max_iter,
            random_state=42,
            class_weight='balanced'  # 处理类别不平衡
        )
        
        # 训练模型
        print("训练模型...")
        self.model.fit(X_scaled, y)
        
        # 计算特征重要性（系数的绝对值）
        coefficients = self.model.coef_[0]
        self.feature_importance = {
            self.feature_names[i]: abs(coefficients[i])
            for i in range(len(self.feature_names))
        }
        
        # 按重要性排序
        self.feature_importance = dict(sorted(
            self.feature_importance.items(),
            key=lambda x: x[1],
            reverse=True
        ))
        
        print("模型训练完成")
        print(f"\n特征重要性（Top 10）：")
        for i, (feature, importance) in enumerate(list(self.feature_importance.items())[:10]):
            print(f"  {i+1}. {feature}: {importance:.4f}")
        
        # 评估模型
        y_pred = self.model.predict(X_scaled)
        y_pred_proba = self.model.predict_proba(X_scaled)[:, 1]
        
        print(f"\n模型评估（训练集）：")
        print(f"  准确率: {accuracy_score(y, y_pred):.4f}")
        print(f"  精确率: {precision_score(y, y_pred):.4f}")
        print(f"  召回率: {recall_score(y, y_pred):.4f}")
        print(f"  F1分数: {f1_score(y, y_pred):.4f}")
        print(f"  AUC: {roc_auc_score(y, y_pred_proba):.4f}")
        
        # 交叉验证
        print("\n进行5折交叉验证...")
        cv_scores = cross_val_score(self.model, X_scaled, y, cv=5, scoring='roc_auc')
        print(f"  交叉验证AUC: {cv_scores.mean():.4f} (+/- {cv_scores.std() * 2:.4f})")
        
        return self
    
    def predict_proba(self, X):
        """
        预测离职概率
        :param X: 特征矩阵
        :return: 离职概率数组（0-1之间）
        """
        if self.model is None:
            raise ValueError("模型尚未训练，请先调用train方法")
        
        X_scaled = self.scaler.transform(X)
        probabilities = self.model.predict_proba(X_scaled)[:, 1]
        return probabilities
    
    def predict(self, X, threshold=0.5):
        """
        预测是否离职
        :param X: 特征矩阵
        :param threshold: 概率阈值
        :return: 预测标签数组
        """
        probabilities = self.predict_proba(X)
        return (probabilities >= threshold).astype(int)
    
    def get_top_features(self, top_n=3):
        """
        获取Top N重要特征
        :param top_n: 返回前N个特征
        :return: 特征名称列表
        """
        return list(self.feature_importance.keys())[:top_n]
    
    def save_model(self, model_name='turnover_lr_model'):
        """保存模型"""
        model_path = os.path.join(self.models_dir, f'{model_name}.pkl')
        scaler_path = os.path.join(self.models_dir, f'{model_name}_scaler.pkl')
        feature_names_path = os.path.join(self.models_dir, f'{model_name}_features.json')
        importance_path = os.path.join(self.models_dir, f'{model_name}_importance.json')
        
        joblib.dump(self.model, model_path)
        joblib.dump(self.scaler, scaler_path)
        
        with open(feature_names_path, 'w', encoding='utf-8') as f:
            json.dump(self.feature_names, f, ensure_ascii=False, indent=2)
        
        with open(importance_path, 'w', encoding='utf-8') as f:
            json.dump(self.feature_importance, f, ensure_ascii=False, indent=2)
        
        print(f"模型已保存到：{model_path}")
        print(f"标准化器已保存到：{scaler_path}")
        print(f"特征名称已保存到：{feature_names_path}")
        print(f"特征重要性已保存到：{importance_path}")
    
    def load_model(self, model_name='turnover_lr_model'):
        """加载模型"""
        model_path = os.path.join(self.models_dir, f'{model_name}.pkl')
        scaler_path = os.path.join(self.models_dir, f'{model_name}_scaler.pkl')
        feature_names_path = os.path.join(self.models_dir, f'{model_name}_features.json')
        importance_path = os.path.join(self.models_dir, f'{model_name}_importance.json')
        
        if not os.path.exists(model_path):
            raise FileNotFoundError(f"模型文件不存在：{model_path}")
        
        self.model = joblib.load(model_path)
        self.scaler = joblib.load(scaler_path)
        
        with open(feature_names_path, 'r', encoding='utf-8') as f:
            self.feature_names = json.load(f)
        
        with open(importance_path, 'r', encoding='utf-8') as f:
            self.feature_importance = json.load(f)
        
        print(f"模型已加载：{model_path}")
        print(f"特征数量：{len(self.feature_names)}")
        return self


if __name__ == '__main__':
    # 训练模型
    print("=" * 60)
    print("离职风险预测模型训练")
    print("=" * 60)
    
    lr_model = TurnoverLogisticRegression()
    
    # 准备训练数据
    X, y = lr_model.prepare_training_data(months_back=12)
    
    if X is not None and y is not None:
        # 训练模型
        lr_model.train(X, y, C=0.1, max_iter=1000)
        
        # 保存模型
        lr_model.save_model()
        
        print("\n" + "=" * 60)
        print("模型训练完成！")
        print("=" * 60)
    else:
        print("训练数据准备失败，无法训练模型")

