# -*- coding: utf-8 -*-
"""
一键安装依赖并训练模型脚本
在PyCharm中运行此脚本即可完成依赖安装和模型训练
"""

import subprocess
import sys
import os

def install_requirements():
    """安装依赖"""
    print("=" * 60)
    print("步骤1: 安装Python依赖包")
    print("=" * 60)
    
    requirements_file = os.path.join(os.path.dirname(__file__), 'requirements.txt')
    
    if not os.path.exists(requirements_file):
        print(f"错误：找不到 {requirements_file}")
        return False
    
    try:
        # 使用pip安装依赖
        result = subprocess.run(
            [sys.executable, '-m', 'pip', 'install', '-r', requirements_file],
            capture_output=True,
            text=True,
            check=True
        )
        print(result.stdout)
        print("✓ 依赖安装成功！")
        return True
    except subprocess.CalledProcessError as e:
        print(f"✗ 依赖安装失败：{e.stderr}")
        print("\n请手动执行以下命令安装依赖：")
        print(f"pip install -r {requirements_file}")
        return False

def train_model():
    """训练模型"""
    print("\n" + "=" * 60)
    print("步骤2: 训练逻辑回归模型")
    print("=" * 60)
    
    model_script = os.path.join(os.path.dirname(__file__), 'models', 'turnover_logistic_regression.py')
    
    if not os.path.exists(model_script):
        print(f"错误：找不到 {model_script}")
        return False
    
    try:
        # 运行训练脚本
        result = subprocess.run(
            [sys.executable, model_script],
            capture_output=True,
            text=True,
            check=True
        )
        print(result.stdout)
        if result.stderr:
            print("警告：", result.stderr)
        print("✓ 模型训练完成！")
        return True
    except subprocess.CalledProcessError as e:
        print(f"✗ 模型训练失败：{e.stderr}")
        print("\n请检查：")
        print("1. 数据库连接配置是否正确（python-ml/config/database.py）")
        print("2. 数据库中是否有足够的员工数据")
        print("3. 数据库服务是否正在运行")
        return False

def check_database_config():
    """检查数据库配置"""
    print("\n" + "=" * 60)
    print("步骤0: 检查数据库配置")
    print("=" * 60)
    
    try:
        from config.database import DB_CONFIG
        print(f"数据库地址: {DB_CONFIG['host']}:{DB_CONFIG['port']}")
        print(f"数据库名称: {DB_CONFIG['database']}")
        print(f"用户名: {DB_CONFIG['user']}")
        print(f"密码: {'*' * len(DB_CONFIG['password'])}")
        
        # 测试数据库连接
        from sqlalchemy import create_engine, text
        from config.database import SQLALCHEMY_DATABASE_URI
        
        engine = create_engine(SQLALCHEMY_DATABASE_URI)
        with engine.connect() as conn:
            result = conn.execute(text("SELECT 1"))
            print("✓ 数据库连接成功！")
        return True
    except ImportError as e:
        print(f"✗ 导入配置失败：{e}")
        return False
    except Exception as e:
        print(f"✗ 数据库连接失败：{e}")
        print("\n请检查：")
        print("1. 数据库服务是否正在运行")
        print("2. python-ml/config/database.py 中的配置是否正确")
        return False

if __name__ == '__main__':
    print("\n" + "=" * 60)
    print("离职风险预测模型 - 一键安装和训练")
    print("=" * 60)
    print("\n此脚本将：")
    print("1. 检查数据库配置")
    print("2. 安装Python依赖包")
    print("3. 训练逻辑回归模型")
    print("\n开始执行...\n")
    
    # 检查数据库配置
    if not check_database_config():
        print("\n请先修复数据库配置问题，然后重新运行此脚本")
        sys.exit(1)
    
    # 安装依赖
    if not install_requirements():
        print("\n依赖安装失败，但可以继续尝试训练模型（如果依赖已安装）")
        response = input("是否继续训练模型？(y/n): ")
        if response.lower() != 'y':
            sys.exit(1)
    
    # 训练模型
    if not train_model():
        print("\n模型训练失败，请检查错误信息并修复后重新运行")
        sys.exit(1)
    
    print("\n" + "=" * 60)
    print("✓ 全部完成！模型已训练并保存")
    print("=" * 60)
    print("\n模型文件保存在：python-ml/models/saved_models/")
    print("现在可以在系统中使用离职风险预测功能了！")

