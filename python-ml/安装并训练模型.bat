@echo off
chcp 65001 >nul
echo ========================================
echo 离职风险预测模型 - 一键安装和训练
echo ========================================
echo.

echo [步骤1] 检查Python环境...
python --version
if errorlevel 1 (
    echo [错误] 未找到Python，请先安装Python 3.x
    pause
    exit /b 1
)
echo [成功] Python环境正常
echo.

echo [步骤2] 安装Python依赖包...
cd /d %~dp0
pip install -r requirements.txt
if errorlevel 1 (
    echo [警告] 依赖安装可能失败，请检查网络连接
    echo 可以手动执行: pip install -r requirements.txt
    pause
)
echo.

echo [步骤3] 检查数据库配置...
echo 请确认 python-ml\config\database.py 中的数据库配置正确
echo.
pause

echo [步骤4] 开始训练模型...
cd models
python turnover_logistic_regression.py
if errorlevel 1 (
    echo [错误] 模型训练失败
    echo 请检查：
    echo 1. 数据库连接配置是否正确
    echo 2. 数据库中是否有足够的员工数据
    echo 3. MySQL服务是否正在运行
    pause
    exit /b 1
)

echo.
echo ========================================
echo [完成] 模型训练成功！
echo ========================================
echo 模型文件保存在: python-ml\models\saved_models\
echo 现在可以在系统中使用离职风险预测功能了！
echo.
pause

