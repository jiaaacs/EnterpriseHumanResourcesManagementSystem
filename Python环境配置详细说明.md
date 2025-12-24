# Python环境配置详细说明

## 一、在PyCharm中配置Python项目

### 步骤1：打开项目
1. 打开PyCharm
2. File -> Open
3. 选择项目根目录：`EnterpriseHumanResourcesManagementSystem_1-master`
4. 点击OK

### 步骤2：配置Python解释器
1. File -> Settings（或按 `Ctrl+Alt+S`）
2. 左侧选择：Project -> Python Interpreter
3. 如果显示"No interpreter"，点击右侧的齿轮图标 -> Add
4. 在弹出的窗口中：
   - 选择 "New environment"
   - Location: 选择项目根目录下的 `venv` 文件夹（如果没有会自动创建）
   - Base interpreter: 选择你安装的Python（建议Python 3.8或更高版本）
   - 勾选 "Make available to all projects"（可选）
5. 点击OK

### 步骤3：安装依赖包

**方法A：使用requirements.txt（推荐）**
1. 在PyCharm底部打开 Terminal（View -> Tool Windows -> Terminal）
2. 确保虚拟环境已激活（命令行前应该有 `(venv)` 标识）
3. 如果没有激活，运行：
   ```bash
   # Windows
   venv\Scripts\activate
   
   # Mac/Linux
   source venv/bin/activate
   ```
4. 运行安装命令：
   ```bash
   pip install -r python-ml/requirements.txt
   ```

**方法B：使用PyCharm包管理器**
1. File -> Settings -> Project -> Python Interpreter
2. 点击右侧的 `+` 号（Install Package）
3. 逐个搜索并安装以下包：
   - pandas
   - numpy
   - scikit-learn
   - pymysql
   - sqlalchemy
   - joblib
   - matplotlib
   - flask（可选，如果要用Flask API）

### 步骤4：配置数据库连接
1. 打开文件：`python-ml/config/database.py`
2. 修改数据库配置（根据你的实际配置）：
   ```python
   DB_CONFIG = {
       'host': '127.0.0.1',           # 数据库地址
       'port': 3306,                  # 端口
       'user': 'root',                # 用户名
       'password': '你的数据库密码',    # 请修改这里！
       'database': 'EnterpriseHumanResourcesManagementSystem',
       'charset': 'utf8mb4'
   }
   ```
3. 保存文件

### 步骤5：测试配置
1. 在PyCharm中打开 `python-ml/data/collector.py`
2. 右键点击文件 -> Run 'collector'
3. 查看输出，如果看到"数据采集完成"，说明配置成功
4. 如果有错误，检查：
   - 数据库是否启动
   - 数据库连接信息是否正确
   - 依赖包是否安装完整

## 二、运行模型训练

### 方法1：在PyCharm中运行
1. 打开 `python-ml/models/trainer.py`
2. 右键点击文件 -> Run 'trainer'
3. 等待训练完成（可能需要几分钟）
4. 训练完成后，模型会保存在 `python-ml/models/saved_models/` 目录

### 方法2：使用命令行
1. 打开Terminal
2. 确保虚拟环境已激活
3. 运行：
   ```bash
   cd python-ml
   python models/trainer.py
   ```

## 三、项目结构说明

创建完成后，你的项目结构应该是这样的：

```
EnterpriseHumanResourcesManagementSystem_1-master/
├── python-ml/                    # Python ML模块（新创建）
│   ├── requirements.txt          # 依赖包列表
│   ├── README.md                 # Python模块说明
│   ├── config/
│   │   ├── __init__.py
│   │   └── database.py          # 数据库配置
│   ├── data/
│   │   ├── __init__.py
│   │   ├── collector.py         # 数据采集
│   │   └── preprocessor.py      # 数据预处理
│   ├── models/
│   │   ├── __init__.py
│   │   ├── clustering.py        # K-means聚类
│   │   ├── decision_tree.py     # C4.5决策树
│   │   ├── trainer.py           # 训练主程序
│   │   └── saved_models/        # 模型保存目录（运行后自动创建）
│   └── .gitignore
├── src/                          # Java Spring Boot代码
├── db/                           # 数据库脚本
└── ...其他文件
```

## 四、常见问题解决

### 问题1：PyCharm找不到Python解释器
**解决**：
1. 确保已安装Python（从python.org下载）
2. 在PyCharm中手动指定Python路径：
   - Settings -> Python Interpreter -> Add
   - 选择 "System Interpreter"
   - 浏览到Python安装目录（如：`C:\Python38\python.exe`）

### 问题2：pip安装失败
**解决**：
1. 升级pip：`python -m pip install --upgrade pip`
2. 使用国内镜像源：
   ```bash
   pip install -r python-ml/requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
   ```

### 问题3：数据库连接失败
**解决**：
1. 检查MySQL是否启动
2. 检查数据库名是否正确：`EnterpriseHumanResourcesManagementSystem`
3. 检查用户名密码是否正确
4. 检查防火墙是否阻止连接

### 问题4：模块导入错误
**解决**：
1. 确保在项目根目录运行脚本
2. 检查 `__init__.py` 文件是否存在
3. 在PyCharm中：右键项目 -> Mark Directory as -> Sources Root

### 问题5：数据采集为空
**解决**：
1. 检查数据库中是否有数据
2. 检查日期范围（可能需要调整 `months_back` 参数）
3. 检查SQL查询中的表名是否正确

## 五、验证安装

运行以下测试脚本验证环境：

```python
# test_environment.py
import sys
print(f"Python版本: {sys.version}")

try:
    import pandas as pd
    print("✓ pandas 安装成功")
except ImportError:
    print("✗ pandas 未安装")

try:
    import numpy as np
    print("✓ numpy 安装成功")
except ImportError:
    print("✗ numpy 未安装")

try:
    import sklearn
    print("✓ scikit-learn 安装成功")
except ImportError:
    print("✗ scikit-learn 未安装")

try:
    import pymysql
    print("✓ pymysql 安装成功")
except ImportError:
    print("✗ pymysql 未安装")

try:
    from sqlalchemy import create_engine
    print("✓ sqlalchemy 安装成功")
except ImportError:
    print("✗ sqlalchemy 未安装")

try:
    import joblib
    print("✓ joblib 安装成功")
except ImportError:
    print("✗ joblib 未安装")
```

## 六、下一步操作

环境配置完成后：
1. ✅ 运行 `python-ml/data/collector.py` 测试数据采集
2. ✅ 运行 `python-ml/models/trainer.py` 训练模型
3. ✅ 查看训练结果和模型准确率
4. ✅ 准备集成到Spring Boot后端

如果遇到任何问题，请检查：
- Python版本（建议3.8+）
- 依赖包版本是否兼容
- 数据库连接是否正常
- 数据是否充足（至少50条员工记录）



