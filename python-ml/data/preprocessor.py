# -*- coding: utf-8 -*-
"""
数据预处理模块
清洗数据、处理缺失值、异常值、标准化
"""

import pandas as pd
import numpy as np
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import train_test_split


class DataPreprocessor:
    """数据预处理器"""
    
    def __init__(self):
        self.scaler = StandardScaler()
        self.feature_cols = []
    
    def preprocess(self, df):
        """
        数据预处理
        :param df: 原始数据DataFrame
        :return: 处理后的DataFrame和特征列名列表
        """
        if df.empty:
            print("警告：输入数据为空")
            return df, []
        
        print("开始数据预处理...")
        df = df.copy()
        
        # 1. 处理缺失值
        print("处理缺失值...")
        numeric_cols = [
            'attendance_rate', 'late_count', 'early_leave_count', 'leave_count',
            'overtime_hours', 'avg_performance_score', 'performance_level',
            'training_count', 'training_rate', 'work_years', 'skill_tags_count'
        ]
        
        for col in numeric_cols:
            if col in df.columns:
                # 用中位数填充缺失值
                median_val = df[col].median()
                if pd.isna(median_val):
                    median_val = 0
                df[col] = df[col].fillna(median_val)
                print(f"  {col}: 缺失值已用中位数 {median_val:.2f} 填充")
        
        # 2. 处理异常值（使用IQR方法）
        print("处理异常值...")
        for col in numeric_cols:
            if col in df.columns:
                Q1 = df[col].quantile(0.25)
                Q3 = df[col].quantile(0.75)
                IQR = Q3 - Q1
                lower_bound = Q1 - 1.5 * IQR
                upper_bound = Q3 + 1.5 * IQR
                
                # 记录异常值数量
                outliers_before = ((df[col] < lower_bound) | (df[col] > upper_bound)).sum()
                if outliers_before > 0:
                    df = df.copy()  # 确保操作在副本上进行
                    df[col] = df[col].clip(lower=lower_bound, upper=upper_bound)
                    print(f"  {col}: 处理了 {outliers_before} 个异常值")
        
        # 3. 特征编码
        print("特征编码...")
        if 'performance_level' in df.columns:
            # 确保performance_level是数值型
            if df['performance_level'].dtype == 'object':
                level_mapping = {'优秀': 4, '良好': 3, '及格': 2, '不及格': 1}
                df['performance_level_encoded'] = df['performance_level'].map(level_mapping)
                df['performance_level_encoded'] = df['performance_level_encoded'].fillna(2)  # 默认值
            else:
                df['performance_level_encoded'] = df['performance_level']
        
        # 4. 选择特征列
        feature_cols = [
            'attendance_rate', 'late_count', 'early_leave_count', 'leave_count',
            'overtime_hours', 'avg_performance_score', 'performance_level_encoded',
            'training_count', 'training_rate', 'work_years', 'skill_tags_count'
        ]
        
        # 只保留存在的列
        available_cols = [col for col in feature_cols if col in df.columns]
        self.feature_cols = available_cols
        
        print(f"可用特征列：{available_cols}")
        
        # 5. 标准化（只对特征列进行标准化）
        if available_cols:
            print("标准化特征...")
            df[available_cols] = self.scaler.fit_transform(df[available_cols])
            print("标准化完成")
        
        print(f"数据预处理完成，最终数据形状：{df.shape}")
        return df, available_cols
    
    def transform(self, df):
        """
        使用已训练的scaler转换新数据
        :param df: 新数据DataFrame
        :return: 转换后的DataFrame
        """
        if not self.feature_cols:
            raise ValueError("请先调用preprocess方法训练scaler")
        
        df = df.copy()
        available_cols = [col for col in self.feature_cols if col in df.columns]
        
        if available_cols:
            df[available_cols] = self.scaler.transform(df[available_cols])
        
        return df
    
    def split_data(self, df, target_col='group_label', test_size=0.3, random_state=42):
        """
        划分训练集和测试集
        :param df: 数据DataFrame
        :param target_col: 目标列名
        :param test_size: 测试集比例
        :param random_state: 随机种子
        :return: X_train, X_test, y_train, y_test
        """
        if target_col not in df.columns:
            raise ValueError(f"目标列 {target_col} 不存在")
        
        X = df[self.feature_cols]
        y = df[target_col]
        
        return train_test_split(X, y, test_size=test_size, random_state=random_state)


if __name__ == '__main__':
    # 测试数据预处理
    from collector import EmployeeDataCollector
    from datetime import datetime, timedelta
    
    collector = EmployeeDataCollector()
    end_date = datetime.now().strftime('%Y-%m-%d')
    start_date = (datetime.now() - timedelta(days=180)).strftime('%Y-%m-%d')
    
    df = collector.collect_features(start_date, end_date)
    
    if not df.empty:
        preprocessor = DataPreprocessor()
        processed_df, feature_cols = preprocessor.preprocess(df)
        print(f"\n预处理后的数据预览：")
        print(processed_df[feature_cols].head())

