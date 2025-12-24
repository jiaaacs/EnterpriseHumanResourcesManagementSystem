# -*- coding: utf-8 -*-
"""
K-means聚类模块
用于员工群体划分
"""

from sklearn.cluster import KMeans
import numpy as np
import matplotlib.pyplot as plt
import sys
import os

# 添加项目根目录到路径
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


class EmployeeClustering:
    """员工聚类模型"""
    
    def __init__(self):
        self.model = None
        self.n_clusters = None
        self.label_mapping = {
            0: '高潜力',
            1: '技术骨干',
            2: '稳定型',
            3: '待提升',
            4: '新员工',
            5: '资深员工'
        }
    
    def find_optimal_clusters(self, X, max_clusters=8, min_clusters=2):
        """
        使用肘部法则找到最优聚类数
        :param X: 特征数据
        :param max_clusters: 最大聚类数
        :param min_clusters: 最小聚类数
        :return: 最优聚类数, 惯性值列表
        """
        print("使用肘部法则寻找最优聚类数...")
        inertias = []
        K_range = range(min_clusters, max_clusters + 1)
        
        for k in K_range:
            kmeans = KMeans(n_clusters=k, random_state=42, n_init=10)
            kmeans.fit(X)
            inertias.append(kmeans.inertia_)
            print(f"  K={k}, 惯性值={kmeans.inertia_:.2f}")
        
        # 计算肘部（简化版：选择变化率最大的点）
        if len(inertias) > 1:
            # 计算相邻点的变化率
            changes = []
            for i in range(1, len(inertias)):
                change = (inertias[i-1] - inertias[i]) / inertias[i-1]
                changes.append(change)
            
            # 选择变化率最大的点（肘部）
            if changes:
                optimal_idx = np.argmax(changes) + 1
                optimal_k = list(K_range)[optimal_idx]
            else:
                optimal_k = 4  # 默认值
        else:
            optimal_k = 4
        
        print(f"最优聚类数：{optimal_k}")
        return optimal_k, inertias
    
    def fit(self, X, n_clusters=4):
        """
        训练聚类模型
        :param X: 特征数据
        :param n_clusters: 聚类数
        :return: self
        """
        self.n_clusters = n_clusters
        print(f"开始K-means聚类，聚类数：{n_clusters}")
        self.model = KMeans(n_clusters=n_clusters, random_state=42, n_init=10)
        self.model.fit(X)
        print("K-means聚类完成")
        return self
    
    def predict(self, X):
        """
        预测群体标签
        :param X: 特征数据
        :return: 标签列表
        """
        if self.model is None:
            raise ValueError("模型尚未训练，请先调用fit方法")
        
        labels = self.model.predict(X)
        # 映射到有意义的标签
        mapped_labels = []
        for label in labels:
            if label < len(self.label_mapping):
                mapped_labels.append(self.label_mapping[label])
            else:
                mapped_labels.append('其他')
        
        return mapped_labels
    
    def get_cluster_centers(self):
        """
        获取聚类中心
        :return: 聚类中心数组
        """
        if self.model is None:
            raise ValueError("模型尚未训练")
        return self.model.cluster_centers_
    
    def get_cluster_info(self, X, feature_names=None):
        """
        获取每个聚类的详细信息
        :param X: 特征数据
        :param feature_names: 特征名称列表
        :return: 聚类信息字典
        """
        if self.model is None:
            raise ValueError("模型尚未训练")
        
        labels = self.model.predict(X)
        cluster_info = {}
        
        for i in range(self.n_clusters):
            cluster_mask = labels == i
            cluster_data = X[cluster_mask]
            
            info = {
                'label': self.label_mapping.get(i, f'聚类{i}'),
                'count': cluster_mask.sum(),
                'center': self.model.cluster_centers_[i].tolist()
            }
            
            if feature_names and len(feature_names) == X.shape[1]:
                info['center_features'] = dict(zip(feature_names, info['center']))
            
            cluster_info[i] = info
        
        return cluster_info


if __name__ == '__main__':
    # 测试聚类
    from sklearn.datasets import make_blobs
    
    # 生成测试数据
    X, _ = make_blobs(n_samples=100, centers=4, random_state=42)
    
    clustering = EmployeeClustering()
    optimal_k, inertias = clustering.find_optimal_clusters(X)
    clustering.fit(X, n_clusters=optimal_k)
    
    labels = clustering.predict(X)
    print(f"\n预测标签示例：{labels[:10]}")
    
    cluster_info = clustering.get_cluster_info(X)
    print(f"\n聚类信息：")
    for k, v in cluster_info.items():
        print(f"  {v['label']}: {v['count']} 个样本")



