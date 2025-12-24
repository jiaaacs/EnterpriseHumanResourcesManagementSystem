package com.task;

import com.service.EmployeeProfileService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * 模型重训练定时任务
 * 每月自动重训练模型，适配人才结构变化
 */
@Component
public class ModelRetrainTask {
    
    private static final Logger logger = LoggerFactory.getLogger(ModelRetrainTask.class);
    
    @Autowired
    private EmployeeProfileService employeeProfileService;
    
    /**
     * 每月1号凌晨2点自动重训练模型
     * cron表达式：秒 分 时 日 月 周
     */
    @Scheduled(cron = "0 0 2 1 * ?")
    public void retrainModel() {
        logger.info("开始自动重训练模型...");
        try {
            boolean success = employeeProfileService.trainModel();
            if (success) {
                logger.info("模型重训练完成，开始更新员工画像...");
                employeeProfileService.updateAllProfiles();
                logger.info("员工画像更新完成");
            } else {
                logger.error("模型重训练失败");
            }
        } catch (Exception e) {
            logger.error("模型重训练异常", e);
        }
    }
    
    /**
     * 每天凌晨3点更新员工画像（使用现有模型预测）
     * 只更新最近有数据变化的员工
     */
    @Scheduled(cron = "0 0 3 * * ?")
    public void updateProfiles() {
        logger.info("开始更新员工画像...");
        try {
            boolean success = employeeProfileService.updateAllProfiles();
            if (success) {
                logger.info("员工画像更新完成");
            } else {
                logger.error("员工画像更新失败");
            }
        } catch (Exception e) {
            logger.error("员工画像更新异常", e);
        }
    }
}



