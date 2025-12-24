# -*- coding: utf-8 -*-
"""
C4.5决策树模块
用于员工标签分类
"""

from sklearn.tree import DecisionTreeClassifier, export_text, plot_tree
from sklearn.model_selection import cross_val_score
import numpy as np
import sys
import os

# 添加项目根目录到路径
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


class C45DecisionTree:
    """C4.5决策树模型"""
    
    def __init__(self):
        self.model = None
        self.feature_names = None
    
    def fit(self, X, y, max_depth=10, min_samples_split=5, feature_names=None):
        """
        训练决策树模型
        :param X: 特征数据
        :param y: 目标标签
        :param max_depth: 最大深度
        :param min_samples_split: 最小分割样本数
        :param feature_names: 特征名称列表
        :return: self
        """
        self.feature_names = feature_names
        
        print("开始训练C4.5决策树...")
        self.model = DecisionTreeClassifier(
            criterion='entropy',  # 使用信息熵（C4.5算法）
            max_depth=max_depth,
            min_samples_split=min_samples_split,
            random_state=42
        )
        
        self.model.fit(X, y)
        print("决策树训练完成")
        
        # 交叉验证评估
        print("进行交叉验证...")
        scores = cross_val_score(self.model, X, y, cv=5, scoring='accuracy')
        print(f"交叉验证准确率: {scores.mean():.2%} (+/- {scores.std() * 2:.2%})")
        
        return self
    
    def predict(self, X):
        """
        预测标签
        :param X: 特征数据
        :return: 预测标签数组
        """
        if self.model is None:
            raise ValueError("模型尚未训练，请先调用fit方法")
        
        return self.model.predict(X)
    
    def predict_proba(self, X):
        """
        预测标签概率（置信度）
        :param X: 特征数据
        :return: 预测概率数组
        """
        if self.model is None:
            raise ValueError("模型尚未训练")
        
        return self.model.predict_proba(X)
    
    def get_feature_importance(self):
        """
        获取特征重要性
        :return: 特征重要性字典
        """
        if self.model is None:
            raise ValueError("模型尚未训练")
        
        importances = self.model.feature_importances_
        
        if self.feature_names and len(self.feature_names) == len(importances):
            return dict(zip(self.feature_names, importances))
        else:
            return {f'feature_{i}': imp for i, imp in enumerate(importances)}
    
    def get_rules(self):
        """
        获取决策规则（用于解释）
        :return: 决策规则文本
        """
        if self.model is None:
            raise ValueError("模型尚未训练")
        
        if self.feature_names:
            tree_rules = export_text(self.model, feature_names=self.feature_names)
        else:
            tree_rules = export_text(self.model)
        
        return tree_rules
    
    def get_accuracy(self, X, y):
        """
        计算模型准确率
        :param X: 特征数据
        :param y: 真实标签
        :return: 准确率
        """
        if self.model is None:
            raise ValueError("模型尚未训练")
        
        return self.model.score(X, y)


if __name__ == '__main__':
    # 测试决策树
    from sklearn.datasets import make_classification
    
    # 生成测试数据
    X, y = make_classification(n_samples=100, n_features=4, n_classes=3, random_state=42)
    
    feature_names = ['feature_0', 'feature_1', 'feature_2', 'feature_3']
    
    dt = C45DecisionTree()
    dt.fit(X, y, feature_names=feature_names)
    
    predictions = dt.predict(X)
    accuracy = dt.get_accuracy(X, y)
    print(f"\n模型准确率：{accuracy:.2%}")
    
    feature_importance = dt.get_feature_importance()
    print(f"\n特征重要性：")
    for feature, importance in sorted(feature_importance.items(), key=lambda x: x[1], reverse=True):
        print(f"  {feature}: {importance:.4f}")



