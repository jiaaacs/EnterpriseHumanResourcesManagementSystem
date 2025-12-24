# -*- coding: utf-8 -*-
"""
模型训练主程序
整合数据采集、预处理、聚类、决策树训练
"""

import pandas as pd
import joblib
from datetime import datetime, timedelta
import sys
import os

# 添加项目根目录到路径
project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.append(project_root)

from data.collector import EmployeeDataCollector
from data.preprocessor import DataPreprocessor
from models.clustering import EmployeeClustering
from models.decision_tree import C45DecisionTree


class ModelTrainer:
    """模型训练器"""
    
    def __init__(self, db_config=None):
        """
        初始化训练器
        :param db_config: 数据库配置，如果为None则使用默认配置
        """
        self.collector = EmployeeDataCollector(db_config)
        self.preprocessor = DataPreprocessor()
        self.clustering_model = None
        self.decision_tree_model = None
        self.models_dir = os.path.join(project_root, 'models', 'saved_models')
        
        # 创建模型保存目录
        os.makedirs(self.models_dir, exist_ok=True)
    
    def train(self, months_back=6):
        """
        训练模型
        :param months_back: 回溯月数
        :return: 训练结果字典
        """
        print("=" * 60)
        print("开始模型训练流程")
        print("=" * 60)
        
        # 1. 数据采集
        end_date = datetime.now()
        start_date = end_date - timedelta(days=months_back * 30)
        
        print(f"\n步骤1：数据采集（{start_date.strftime('%Y-%m-%d')} 至 {end_date.strftime('%Y-%m-%d')}）")
        features_df = self.collector.collect_features(
            start_date.strftime('%Y-%m-%d'),
            end_date.strftime('%Y-%m-%d')
        )
        
        if features_df.empty:
            print("错误：数据采集失败，无法继续训练")
            return None
        
        print(f"数据采集完成，共 {len(features_df)} 条员工记录")
        
        # 2. 数据预处理
        print(f"\n步骤2：数据预处理")
        processed_df, feature_cols = self.preprocessor.preprocess(features_df.copy())
        
        if not feature_cols:
            print("错误：没有可用特征，无法继续训练")
            return None
        
        # 3. K-means聚类
        print(f"\n步骤3：K-means聚类")
        X_cluster = processed_df[feature_cols].values
        
        self.clustering_model = EmployeeClustering()
        optimal_k, inertias = self.clustering_model.find_optimal_clusters(X_cluster, max_clusters=6)
        
        # 确保聚类数在合理范围内
        optimal_k = max(2, min(optimal_k, 6))
        
        self.clustering_model.fit(X_cluster, n_clusters=optimal_k)
        group_labels = self.clustering_model.predict(X_cluster)
        processed_df['group_label'] = group_labels
        
        # 统计各标签数量
        label_counts = pd.Series(group_labels).value_counts()
        print(f"\n群体标签分布：")
        for label, count in label_counts.items():
            print(f"  {label}: {count} 人")
        
        # 4. C4.5决策树训练
        print(f"\n步骤4：C4.5决策树训练")
        X_train, X_test, y_train, y_test = self.preprocessor.split_data(
            processed_df, target_col='group_label'
        )
        
        self.decision_tree_model = C45DecisionTree()
        self.decision_tree_model.fit(
            X_train.values,
            y_train.values,
            max_depth=10,
            min_samples_split=5,
            feature_names=feature_cols
        )
        
        # 5. 评估模型
        test_accuracy = self.decision_tree_model.get_accuracy(X_test.values, y_test.values)
        print(f"\n步骤5：模型评估")
        print(f"测试集准确率: {test_accuracy:.2%}")
        
        # 6. 保存模型
        print(f"\n步骤6：保存模型")
        clustering_path = os.path.join(self.models_dir, 'clustering_model.pkl')
        decision_tree_path = os.path.join(self.models_dir, 'decision_tree_model.pkl')
        scaler_path = os.path.join(self.models_dir, 'scaler.pkl')
        feature_cols_path = os.path.join(self.models_dir, 'feature_cols.pkl')
        
        joblib.dump(self.clustering_model, clustering_path)
        joblib.dump(self.decision_tree_model, decision_tree_path)
        joblib.dump(self.preprocessor.scaler, scaler_path)
        joblib.dump(feature_cols, feature_cols_path)
        
        print(f"模型已保存到：{self.models_dir}")
        
        # 7. 输出特征重要性
        feature_importance = self.decision_tree_model.get_feature_importance()
        print(f"\n特征重要性排序：")
        for feature, importance in sorted(feature_importance.items(), 
                                         key=lambda x: x[1], reverse=True):
            print(f"  {feature}: {importance:.4f}")
        
        print("\n" + "=" * 60)
        print("模型训练完成！")
        print("=" * 60)
        
        return {
            'accuracy': test_accuracy,
            'n_clusters': optimal_k,
            'feature_cols': feature_cols,
            'label_distribution': label_counts.to_dict(),
            'feature_importance': feature_importance
        }


if __name__ == '__main__':
    # 训练模型
    trainer = ModelTrainer()
    result = trainer.train(months_back=6)
    
    if result:
        print(f"\n训练结果摘要：")
        print(f"  准确率: {result['accuracy']:.2%}")
        print(f"  聚类数: {result['n_clusters']}")
        print(f"  特征数: {len(result['feature_cols'])}")



