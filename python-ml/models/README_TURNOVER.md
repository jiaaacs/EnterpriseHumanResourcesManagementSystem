# 离职风险预测模型使用说明

## 概述

离职风险预警模块采用逻辑回归模型（带L1正则化/Lasso）作为核心预测算法，用于量化预测员工未来3个月的离职概率，并输出分级风险与个性化干预方案。

## 模型特点

1. **逻辑回归 + L1正则化（Lasso）**：避免过拟合，提升泛化能力
2. **特征重要性分析**：输出各特征的系数大小，识别关键风险因素
3. **个性化干预方案**：基于特征重要性和员工画像生成针对性建议
4. **未来3个月预测**：预测员工在未来3个月内的离职概率

## 文件说明

- `turnover_feature_collector.py`: 特征采集模块，从数据库提取10+员工特征
- `turnover_logistic_regression.py`: 逻辑回归模型训练脚本
- `turnover_predict.py`: 预测脚本，用于预测员工离职风险并生成干预方案

## 特征列表

模型使用以下22个特征进行预测：

1. **基础特征**：
   - `ruzhi_nianxian`: 入职年限
   - `salary_increase_rate`: 薪资涨幅
   - `position_change_count`: 岗位变动频率
   - `attendance_rate`: 考勤达标率
   - `late_count`: 迟到次数
   - `early_leave_count`: 早退次数
   - `absent_days`: 缺勤天数
   - `overtime_hours`: 加班时长

2. **绩效特征**：
   - `avg_performance_score`: 平均绩效得分
   - `performance_level`: 绩效等级
   - `performance_count`: 绩效评估次数

3. **培训与发展**：
   - `training_count`: 培训参与次数
   - `leave_count`: 请假次数
   - `leave_days`: 请假天数

4. **薪资竞争力**：
   - `salary_competitiveness`: 薪资竞争力（与同岗位平均薪资比较）

5. **派生特征**：
   - `work_pressure`: 工作压力指标
   - `work_stability`: 工作稳定性指标
   - `job_match`: 工作内容匹配度
   - `welfare_satisfaction`: 福利满意度
   - `promotion_opportunity`: 晋升机会
   - `team_atmosphere`: 团队氛围
   - `work_environment`: 工作环境

## 使用步骤

### 1. 训练模型

首次使用或需要重新训练模型时，运行：

```bash
cd python-ml/models
python turnover_logistic_regression.py
```

模型将保存到 `python-ml/models/saved_models/` 目录：
- `turnover_lr_model.pkl`: 训练好的模型
- `turnover_lr_model_scaler.pkl`: 特征标准化器
- `turnover_lr_model_features.json`: 特征名称列表
- `turnover_lr_model_importance.json`: 特征重要性排序

### 2. 预测单个员工

```bash
python turnover_predict.py --mode single --yuangong_id 1
```

### 3. 批量预测

```bash
# 预测所有员工
python turnover_predict.py --mode batch

# 按部门筛选
python turnover_predict.py --mode batch --bumen 技术部

# 按岗位筛选
python turnover_predict.py --mode batch --gangwei 后端开发工程师

# 按入职年限筛选
python turnover_predict.py --mode batch --ruzhi_nianxian 1-3年

# 组合筛选
python turnover_predict.py --mode batch --bumen 技术部 --gangwei 后端开发工程师
```

### 4. 从Java后端调用

Java后端Controller会自动调用Python脚本进行预测。如果Python脚本执行失败，会自动降级到Java规则引擎。

## 风险等级划分

- **高风险**：离职概率 ≥ 70%
- **中风险**：离职概率 30% - 70%
- **低风险**：离职概率 < 30%

## 干预方案生成规则

模型会根据以下因素生成个性化干预方案：

1. **特征重要性**：优先解决影响最大的特征问题
2. **风险等级**：
   - 高风险：综合干预（薪资调整、职业发展、工作环境等）
   - 中风险：针对性干预（绩效辅导、福利优化等）
   - 低风险：预防性措施（定期沟通、关注发展需求）

3. **Top特征分析**：
   - 如果Top特征包含"薪资"：建议上调薪资15-20%
   - 如果Top特征包含"绩效"：安排绩效辅导
   - 如果Top特征包含"考勤"：了解考勤异常原因
   - 如果Top特征包含"岗位变动"：提供晋升机会或岗位轮换

## 注意事项

1. **首次使用**：需要先训练模型，否则会使用规则引擎作为后备方案
2. **数据要求**：模型需要至少6个月的历史数据才能进行有效预测
3. **Python环境**：确保已安装所需依赖（见 `requirements.txt`）
4. **数据库配置**：检查 `python-ml/config/database.py` 中的数据库连接配置

## 依赖安装

```bash
pip install -r python-ml/requirements.txt
```

主要依赖：
- pandas
- numpy
- scikit-learn
- pymysql
- sqlalchemy
- joblib

## 模型评估指标

训练完成后，模型会输出以下评估指标：
- **准确率（Accuracy）**
- **精确率（Precision）**
- **召回率（Recall）**
- **F1分数**
- **AUC（ROC曲线下面积）**
- **5折交叉验证AUC**

## 特征重要性解读

模型训练完成后，会输出特征重要性排序。重要性越高，说明该特征对离职风险的影响越大。可以根据特征重要性来：
1. 识别关键风险因素
2. 制定针对性干预措施
3. 优化特征工程

## 故障排查

1. **模型文件不存在**：运行训练脚本生成模型
2. **Python脚本执行失败**：检查Python环境、依赖安装、数据库连接
3. **预测结果异常**：检查数据质量、特征完整性
4. **特征缺失**：确保数据库中有足够的历史数据

## 后续优化建议

1. **定期重训练**：建议每季度重新训练模型，以适应数据分布变化
2. **特征工程**：根据业务需求添加新的特征
3. **模型调优**：调整L1正则化参数C，优化模型性能
4. **A/B测试**：对比不同干预方案的效果

