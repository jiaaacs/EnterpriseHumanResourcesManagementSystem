# 员工智能画像分析 - Python ML模块

## 项目结构

```
python-ml/
├── requirements.txt          # Python依赖包
├── README.md                 # 本文件
├── config/
│   ├── __init__.py
│   └── database.py          # 数据库配置
├── data/
│   ├── __init__.py
│   ├── collector.py         # 数据采集模块
│   └── preprocessor.py      # 数据预处理模块
├── models/
│   ├── __init__.py
│   ├── clustering.py        # K-means聚类模块
│   ├── decision_tree.py     # C4.5决策树模块
│   ├── trainer.py           # 模型训练主程序
│   └── saved_models/        # 保存的模型文件（运行后自动创建）
└── utils/                    # 工具模块（可选）
```

## 环境配置步骤

### 1. 创建Python虚拟环境（推荐）

在PyCharm中：
1. 打开项目根目录
2. File -> Settings -> Project -> Python Interpreter
3. 点击齿轮图标 -> Add
4. 选择 "New environment" -> 选择Python版本（建议3.8+）
5. 点击OK

或者使用命令行：
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Mac/Linux
python3 -m venv venv
source venv/bin/activate
```

### 2. 安装依赖包

在PyCharm中：
1. 打开 Terminal（View -> Tool Windows -> Terminal）
2. 确保虚拟环境已激活（命令行前有 `(venv)` 标识）
3. 运行：
```bash
pip install -r python-ml/requirements.txt
```

或者使用PyCharm的包管理器：
1. File -> Settings -> Project -> Python Interpreter
2. 点击 `+` 号
3. 搜索并安装：pandas, numpy, scikit-learn, pymysql, sqlalchemy, joblib, matplotlib

### 3. 配置数据库连接

编辑 `python-ml/config/database.py` 文件，修改数据库连接信息：

```python
DB_CONFIG = {
    'host': '127.0.0.1',           # 数据库地址
    'port': 3306,                  # 端口
    'user': 'root',                # 用户名
    'password': '123456',          # 密码（请修改为你的实际密码）
    'database': 'EnterpriseHumanResourcesManagementSystem',  # 数据库名
    'charset': 'utf8mb4'
}
```

### 4. 测试数据采集

运行数据采集测试：
```bash
cd python-ml
python data/collector.py
```

如果看到数据采集成功，说明数据库连接正常。

### 5. 训练模型

运行模型训练：
```bash
cd python-ml
python models/trainer.py
```

训练完成后，模型会保存在 `python-ml/models/saved_models/` 目录下。

## 使用说明

### 数据采集
```python
from data.collector import EmployeeDataCollector
from datetime import datetime, timedelta

collector = EmployeeDataCollector()
end_date = datetime.now().strftime('%Y-%m-%d')
start_date = (datetime.now() - timedelta(days=180)).strftime('%Y-%m-%d')

df = collector.collect_features(start_date, end_date)
```

### 模型训练
```python
from models.trainer import ModelTrainer

trainer = ModelTrainer()
result = trainer.train(months_back=6)  # 使用最近6个月的数据
```

### 模型预测
```python
import joblib
import pandas as pd
from data.preprocessor import DataPreprocessor

# 加载模型
scaler = joblib.load('models/saved_models/scaler.pkl')
clustering_model = joblib.load('models/saved_models/clustering_model.pkl')
decision_tree_model = joblib.load('models/saved_models/decision_tree_model.pkl')
feature_cols = joblib.load('models/saved_models/feature_cols.pkl')

# 准备新数据
new_data = pd.DataFrame({...})  # 你的数据

# 预处理
preprocessor = DataPreprocessor()
preprocessor.scaler = scaler
preprocessor.feature_cols = feature_cols
processed_data = preprocessor.transform(new_data)

# 预测
labels = decision_tree_model.predict(processed_data[feature_cols].values)
```

## 常见问题

### 1. 数据库连接失败
- 检查数据库是否启动
- 检查用户名、密码是否正确
- 检查数据库名是否正确
- 检查防火墙设置

### 2. 模块导入错误
- 确保在项目根目录运行脚本
- 检查 `__init__.py` 文件是否存在
- 确保虚拟环境已激活

### 3. 数据为空
- 检查数据库中是否有数据
- 检查日期范围是否正确
- 检查SQL查询是否正确

### 4. 模型训练失败
- 确保数据量足够（建议至少50条记录）
- 检查特征列是否完整
- 检查数据质量（是否有过多缺失值）

## 下一步

训练好模型后，需要：
1. 在Spring Boot中调用Python脚本进行预测
2. 将预测结果保存到数据库
3. 在前端展示员工画像

详细的后端和前端实现请参考 `员工智能画像分析功能实现方案.md`。



