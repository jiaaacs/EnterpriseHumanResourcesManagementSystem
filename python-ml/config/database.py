# -*- coding: utf-8 -*-
"""
数据库配置文件
请根据实际情况修改数据库连接信息
"""

DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3306,
    'user': 'root',
    'password': 'root',  # 请修改为你的数据库密码
    'database': 'EnterpriseHumanResourcesManagementSystem',
    'charset': 'utf8mb4'
}

# SQLAlchemy连接字符串
SQLALCHEMY_DATABASE_URI = (
    f"mysql+pymysql://{DB_CONFIG['user']}:{DB_CONFIG['password']}"
    f"@{DB_CONFIG['host']}:{DB_CONFIG['port']}/{DB_CONFIG['database']}"
    f"?charset={DB_CONFIG['charset']}"
)



