-- ============================================
-- 员工画像表结构优化SQL
-- ============================================
-- 说明：如果表已存在，执行以下SQL来优化字段长度
-- 如果表不存在，直接使用 enterprisehumanresourcesmanagementsystem.sql 中的建表语句即可

-- 1. 优化 competency_scores 字段长度（JSON数据可能较长）
ALTER TABLE `employee_profile` 
MODIFY COLUMN `competency_scores` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '能力得分（JSON格式）';

-- 2. 优化 detail_tags 字段长度（标签可能较多）
ALTER TABLE `employee_profile` 
MODIFY COLUMN `detail_tags` VARCHAR(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '细分标签（如"高绩效,培训积极,全勤标兵"）';

-- 3. 优化 tag_weights 字段长度（权重数量与标签对应）
ALTER TABLE `employee_profile` 
MODIFY COLUMN `tag_weights` VARCHAR(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签权重（如"0.9,0.8,0.7"）';

-- 4. 添加唯一索引，确保每个员工只有一条最新画像记录（可选）
-- 如果需要每个员工只保留一条记录，可以添加唯一索引
-- ALTER TABLE `employee_profile` ADD UNIQUE INDEX `uk_yuangong_id` (`yuangong_id`);

-- 5. 添加外键约束（可选，如果数据库支持）
-- ALTER TABLE `employee_profile` 
-- ADD CONSTRAINT `fk_employee_profile_yuangong` 
-- FOREIGN KEY (`yuangong_id`) REFERENCES `yuangong` (`id`) 
-- ON DELETE CASCADE ON UPDATE CASCADE;



