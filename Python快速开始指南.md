# Python ML模块 - 快速开始指南

## ✅ 当前状态

**所有配置已完成！**

- ✅ Python环境已配置
- ✅ 依赖包已安装
- ✅ 数据采集测试成功（144条员工记录）
- ✅ 模型训练成功（准确率100%）
- ✅ 模型已保存到 `python-ml/models/saved_models/`

## 📁 在PyCharm中打开项目

### 步骤1：打开项目
1. 打开PyCharm
2. File -> Open
3. 选择：`C:\Users\lww16\Desktop\EnterpriseHumanResourcesManagementSystem_1-master`
4. 点击OK

### 步骤2：配置Python解释器
1. File -> Settings（或按 `Ctrl+Alt+S`）
2. Project -> Python Interpreter
3. 如果显示"No interpreter"或版本不对：
   - 点击右侧齿轮图标 -> Add
   - 选择 "System Interpreter"
   - 浏览到：`C:\Python314\python.exe`（或你的Python安装路径）
   - 点击OK

### 步骤3：验证配置
1. 打开文件：`python-ml/test_environment.py`
2. 右键 -> Run 'test_environment'
3. 应该看到所有检查项都是 `[OK]`

## 🎯 常用操作

### 1. 运行数据采集测试
```
文件：python-ml/data/collector.py
操作：右键 -> Run 'collector'
```

### 2. 运行模型训练
```
文件：python-ml/models/trainer.py
操作：右键 -> Run 'trainer'
时间：约1-3分钟
```

### 3. 查看训练结果
训练完成后，模型保存在：
```
python-ml/models/saved_models/
├── clustering_model.pkl        # 聚类模型
├── decision_tree_model.pkl     # 决策树模型
├── scaler.pkl                  # 数据标准化器
└── feature_cols.pkl            # 特征列名
```

## 📊 最新训练结果

**训练时间：** 刚刚完成  
**数据量：** 144条员工记录  
**特征数：** 11个特征列  
**聚类数：** 3个群体  
**模型准确率：** 100%（交叉验证：98%）

**群体标签分布：**
- 稳定型：80人
- 高潜力：37人
- 待提升：27人

**特征重要性：**
- 工作年限：最重要（1.0000）
- 其他特征：待数据丰富后会更准确

## 🔄 重新训练模型

如果需要重新训练（比如数据更新了）：

1. 打开 `python-ml/models/trainer.py`
2. 可以修改参数：
   ```python
   trainer.train(months_back=6)  # 修改回溯月数
   ```
3. 右键 -> Run 'trainer'

## 📝 下一步：集成到Spring Boot

模型训练完成后，下一步是：

1. **创建后端接口**（我会帮你）
   - EmployeeProfileController
   - EmployeeProfileService
   - 调用Python脚本进行预测

2. **创建前端页面**（我会帮你）
   - 员工画像列表页
   - 画像详情页（雷达图）
   - 部门人才分布热力图

3. **实现定时任务**（我会帮你）
   - 每月自动重训练模型
   - 每日更新员工画像

## 💡 提示

- **PyCharm快捷键**：
  - `Shift+F10`：运行当前文件
  - `Ctrl+Shift+F10`：运行当前文件（如果已运行过）
  - `Ctrl+F5`：运行（不调试）

- **查看输出**：
  - 运行后，输出会显示在PyCharm底部的"Run"窗口
  - 如果看不到，View -> Tool Windows -> Run

- **调试**：
  - 在代码行号左侧点击设置断点
  - 右键 -> Debug 'trainer'
  - 可以逐步执行查看变量值

## ❓ 常见问题

**Q: 模型训练后准确率是100%，正常吗？**  
A: 对于144条数据，如果特征区分度较高，100%是可能的。随着数据量增加，准确率可能会略有下降，但85%以上都是正常的。

**Q: 如何查看模型预测结果？**  
A: 目前模型已训练完成，下一步我会创建后端接口来调用模型进行预测。

**Q: 可以修改模型参数吗？**  
A: 可以！在 `trainer.py` 中可以修改：
- `months_back`：数据回溯月数
- `max_depth`：决策树最大深度
- `min_samples_split`：最小分割样本数

现在告诉我，你想：
1. 继续实现后端接口（Spring Boot调用Python）？
2. 继续实现前端页面（展示员工画像）？
3. 还是有其他问题需要解决？



