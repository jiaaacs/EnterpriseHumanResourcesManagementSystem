# -*- coding: utf-8 -*-
"""
环境测试脚本
用于验证Python环境和依赖包是否正确安装
"""

import sys
import os
import io

# 设置输出编码为UTF-8
if sys.platform == 'win32':
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

print("=" * 60)
print("Python环境测试")
print("=" * 60)

# 1. 检查Python版本
print(f"\n1. Python版本: {sys.version}")
if sys.version_info < (3, 7):
    print("   警告：建议使用Python 3.7或更高版本")
else:
    print("   [OK] Python版本符合要求")

# 2. 检查依赖包
print("\n2. 检查依赖包：")
packages = {
    'pandas': 'pandas',
    'numpy': 'numpy',
    'scikit-learn': 'sklearn',
    'pymysql': 'pymysql',
    'sqlalchemy': 'sqlalchemy',
    'joblib': 'joblib',
    'matplotlib': 'matplotlib'
}

all_ok = True
for package_name, import_name in packages.items():
    try:
        __import__(import_name)
        print(f"   [OK] {package_name} 安装成功")
    except ImportError:
        print(f"   [FAIL] {package_name} 未安装")
        all_ok = False

# 3. 检查项目结构
print("\n3. 检查项目结构：")
required_dirs = [
    'config',
    'data',
    'models'
]

for dir_name in required_dirs:
    dir_path = os.path.join(os.path.dirname(__file__), dir_name)
    if os.path.exists(dir_path):
        print(f"   [OK] {dir_name}/ 目录存在")
    else:
        print(f"   [FAIL] {dir_name}/ 目录不存在")
        all_ok = False

# 4. 检查配置文件
print("\n4. 检查配置文件：")
config_file = os.path.join(os.path.dirname(__file__), 'config', 'database.py')
if os.path.exists(config_file):
    print("   [OK] database.py 存在")
    # 尝试读取配置
    try:
        sys.path.insert(0, os.path.dirname(__file__))
        from config.database import DB_CONFIG
        print(f"   [OK] 数据库配置读取成功")
        print(f"     数据库: {DB_CONFIG['database']}")
        print(f"     地址: {DB_CONFIG['host']}:{DB_CONFIG['port']}")
    except Exception as e:
        print(f"   [WARN] 配置文件读取失败: {e}")
else:
    print("   [FAIL] database.py 不存在")
    all_ok = False

# 5. 测试数据库连接（可选）
print("\n5. 测试数据库连接（可选）：")
try:
    from sqlalchemy import create_engine
    from config.database import SQLALCHEMY_DATABASE_URI
    
    from sqlalchemy import text
    engine = create_engine(SQLALCHEMY_DATABASE_URI)
    with engine.connect() as conn:
        result = conn.execute(text("SELECT 1"))
        print("   [OK] 数据库连接成功")
except Exception as e:
    print(f"   [WARN] 数据库连接失败: {e}")
    print("      请检查数据库配置和MySQL服务是否启动")

print("\n" + "=" * 60)
if all_ok:
    print("[OK] 环境配置检查通过！")
    print("  可以开始运行数据采集和模型训练了")
else:
    print("[WARN] 部分检查未通过，请根据上述提示修复问题")
print("=" * 60)

