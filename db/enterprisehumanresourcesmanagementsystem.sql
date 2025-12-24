/*
 Navicat Premium Dump SQL

 Source Server         : data
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : enterprisehumanresourcesmanagementsystem

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 20/12/2025 15:22:43
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `address` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '地址',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收货人',
  `phone` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '电话',
  `isdefault` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '地址' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (1, '2024-03-06 17:49:21', 11, '宇宙银河系金星1号', '金某', '13823888881', '是');
INSERT INTO `address` VALUES (2, '2024-03-06 17:49:21', 12, '宇宙银河系木星1号', '木某', '13823888882', '是');
INSERT INTO `address` VALUES (3, '2024-03-06 17:49:21', 13, '宇宙银河系水星1号', '水某', '13823888883', '是');
INSERT INTO `address` VALUES (4, '2024-03-06 17:49:21', 14, '宇宙银河系火星1号', '火某', '13823888884', '是');
INSERT INTO `address` VALUES (5, '2024-03-06 17:49:21', 15, '宇宙银河系土星1号', '土某', '13823888885', '是');
INSERT INTO `address` VALUES (6, '2024-03-06 17:49:21', 16, '宇宙银河系月球1号', '月某', '13823888886', '是');
INSERT INTO `address` VALUES (7, '2024-03-06 17:49:21', 17, '宇宙银河系黑洞1号', '黑某', '13823888887', '是');
INSERT INTO `address` VALUES (8, '2024-03-06 17:49:21', 18, '宇宙银河系地球1号', '地某', '13823888888', '是');

-- ----------------------------
-- Table structure for attrition_risk
-- ----------------------------
DROP TABLE IF EXISTS `attrition_risk`;
CREATE TABLE `attrition_risk`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '风险ID（主键）',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong表）',
  `risk_probability` decimal(5, 3) NULL DEFAULT NULL COMMENT '离职概率（0-1）',
  `risk_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '风险等级（高/中/低）',
  `warning_triggers` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '预警触发因素',
  `intervention_suggest` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '干预建议',
  `predict_cycle` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3个月' COMMENT '预测周期',
  `predict_time` datetime NOT NULL COMMENT '预测时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
  INDEX `idx_risk_level`(`risk_level` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '离职风险表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of attrition_risk
-- ----------------------------
INSERT INTO `attrition_risk` VALUES (1, 37, 0.720, '高', '近3月迟到3次,绩效低于均值,无晋升记录', '安排1对1沟通，提供职业发展规划', '3个月', '2024-12-05 09:00:00', '2025-12-10 20:54:37', '2025-12-10 20:54:37');
INSERT INTO `attrition_risk` VALUES (2, 63, 0.350, '低', '绩效稳定,参与培训,团队融入良好', '持续关注，保持激励', '3个月', '2024-12-05 09:05:00', '2025-12-10 20:54:37', '2025-12-10 20:54:37');
INSERT INTO `attrition_risk` VALUES (3, 25, 0.280, '低', '技术骨干,项目核心成员', '提供技术晋升通道', '3个月', '2024-12-05 09:10:00', '2025-12-10 20:54:37', '2025-12-10 20:54:37');
INSERT INTO `attrition_risk` VALUES (4, 45, 0.610, '中', '近期请假频繁,加班减少', '了解个人困难，调整工作负荷', '3个月', '2024-12-05 09:15:00', '2025-12-10 20:54:37', '2025-12-10 20:54:37');
INSERT INTO `attrition_risk` VALUES (5, 77, 0.520, '中', '同岗位薪资偏低', '考虑调薪或轮岗激励', '3个月', '2024-12-05 09:20:00', '2025-12-10 20:54:37', '2025-12-10 20:54:37');

-- ----------------------------
-- Table structure for bumen
-- ----------------------------
DROP TABLE IF EXISTS `bumen`;
CREATE TABLE `bumen`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '部门名称',
  `renshu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '人数',
  `zhuguan` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '主管',
  `jingli` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '经理',
  `bumendianhua` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门电话',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bumen`(`bumen` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 132 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '部门' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bumen
-- ----------------------------
INSERT INTO `bumen` VALUES (41, '2024-03-06 17:49:21', '人事部', '8', '李明', '罗南扬', '15766668881');
INSERT INTO `bumen` VALUES (42, '2024-03-06 17:49:21', '运营部', '8', '张莉', '杨恭乔', '15766668882');
INSERT INTO `bumen` VALUES (43, '2024-03-06 17:49:21', '财务部', '5', '李斯', '李如睿', '15766668883');
INSERT INTO `bumen` VALUES (44, '2024-03-06 17:49:21', '销售部', '11', '刘康', '崔志颖', '15766668884');
INSERT INTO `bumen` VALUES (45, '2024-03-06 17:49:21', '技术部', '8', '王坤', '刘怡雨', '15766668885');
INSERT INTO `bumen` VALUES (46, '2024-03-06 17:49:21', '后勤部', '11', '张静怡', '袁宗翰', '15766668886');
INSERT INTO `bumen` VALUES (47, '2024-03-06 17:49:21', '品控部', '7', '林文彦', '廖凯英', '15766668887');
INSERT INTO `bumen` VALUES (48, '2024-03-06 17:49:21', '客服部', '7', '许梦恩', '郭佑霖', '15766668888');
INSERT INTO `bumen` VALUES (50, '2024-06-03 17:57:45', '物流部', '1', '', '', '18323881112');
INSERT INTO `bumen` VALUES (111, '2025-12-20 11:00:36', '市场部', '14', '黄相杰', '龚小虎', '020-88880010');
INSERT INTO `bumen` VALUES (112, '2025-12-20 11:00:36', '研发部', '20', '张萌', '陆展博', '020-88880011');
INSERT INTO `bumen` VALUES (113, '2025-12-20 11:00:36', '行政部', '8', '赖鸿华', '车少飞', '020-88880012');
INSERT INTO `bumen` VALUES (114, '2025-12-20 11:00:36', '采购部', '11', '连俊勤', '齐明星', '020-88880013');
INSERT INTO `bumen` VALUES (115, '2025-12-20 11:00:36', '法务部', '5', '龙家锐', '齐新燕', '020-88880014');
INSERT INTO `bumen` VALUES (116, '2025-12-20 11:00:36', '公关部', '7', '龚尧莞', '龙家铸', '020-88880015');
INSERT INTO `bumen` VALUES (117, '2025-12-20 11:00:36', '设计部', '13', '张猛', '章小艾', '020-88880016');
INSERT INTO `bumen` VALUES (118, '2025-12-20 11:00:36', '培训部', '6', '李华', '叶静漪', '020-88880017');
INSERT INTO `bumen` VALUES (119, '2025-12-20 11:00:36', '质检部', '9', '李德馨', '胡宇文', '020-88880018');
INSERT INTO `bumen` VALUES (120, '2025-12-20 11:00:36', '项目部', '17', '王宝泉', '连传杰', '020-88880019');
INSERT INTO `bumen` VALUES (121, '2025-12-20 11:00:36', '数据部', '12', '李华祥', '黄益泉', '020-88880020');
INSERT INTO `bumen` VALUES (122, '2025-12-20 11:00:36', '风控部', '4', '刘泽涛', '黄益波', '020-88880021');
INSERT INTO `bumen` VALUES (123, '2025-12-20 11:00:36', '人力发展部', '8', '张静怡', '李翰林', '020-88880022');
INSERT INTO `bumen` VALUES (124, '2025-12-20 11:00:36', '品牌部', '6', '林文彦', '杨蒙', '020-88880023');
INSERT INTO `bumen` VALUES (125, '2025-12-20 11:00:36', '渠道部', '19', '许梦恩', '吕士奇', '020-88880024');
INSERT INTO `bumen` VALUES (126, '2025-12-20 11:00:36', '大客户部', '15', '刘康', '刘晨', '020-88880025');
INSERT INTO `bumen` VALUES (127, '2025-12-20 11:00:36', '新零售部', '23', '王坤', '李德刚', '020-88880026');
INSERT INTO `bumen` VALUES (128, '2025-12-20 11:00:36', '海外业务部', '10', '张莉', '王小敏', '020-88880027');
INSERT INTO `bumen` VALUES (129, '2025-12-20 11:00:36', '创新业务部', '7', '李斯', '黄小琥', '020-88880028');
INSERT INTO `bumen` VALUES (130, '2025-12-20 11:00:36', '供应链部', '14', '张静怡', '张六红', '020-88880029');
INSERT INTO `bumen` VALUES (131, '2025-12-20 11:00:36', '审计部', '5', '林文彦', '陈俊铭', '020-88880030');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '配置文件' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'upload/picture1.jpg', NULL);
INSERT INTO `config` VALUES (2, 'picture2', 'upload/picture2.jpg', NULL);
INSERT INTO `config` VALUES (3, 'picture3', 'upload/picture3.jpg', NULL);

-- ----------------------------
-- Table structure for dakadengji
-- ----------------------------
DROP TABLE IF EXISTS `dakadengji`;
CREATE TABLE `dakadengji`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `tiwen` double(10, 0) NULL DEFAULT NULL COMMENT '体温',
  `qiandaoleixing` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '签到类型',
  `dengjishijian` datetime NULL DEFAULT NULL COMMENT '登记时间',
  `beizhu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '备注',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '部门',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 305 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '打卡登记' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dakadengji
-- ----------------------------
INSERT INTO `dakadengji` VALUES (91, '2024-03-06 17:49:21', '20001', '张三', 36, '请假', '2024-03-06 17:49:21', '有事', '人事部');
INSERT INTO `dakadengji` VALUES (92, '2024-03-06 17:49:21', '20002', '王宝泉', 37, '签到', '2024-03-06 17:49:21', '有事', '运营部');
INSERT INTO `dakadengji` VALUES (93, '2024-03-06 17:49:21', '20003', '李华祥', 37, '签到', '2024-03-06 17:49:21', '', '财务部');
INSERT INTO `dakadengji` VALUES (94, '2024-03-06 17:49:21', '20004', '张猛', 37, '请假', '2024-03-06 17:49:21', '有事', '销售部');
INSERT INTO `dakadengji` VALUES (95, '2024-03-06 17:49:21', '20005', '张萌', 38, '请假', '2024-03-06 17:49:21', '生病', '技术部');
INSERT INTO `dakadengji` VALUES (96, '2024-03-06 17:49:21', '20006', '刘泽涛', 36, '请假', '2024-03-06 17:49:21', '无', '后勤部');
INSERT INTO `dakadengji` VALUES (97, '2024-03-06 17:49:21', '20007', '李华', 36, '请假', '2024-03-06 17:49:21', '无', '品控部');
INSERT INTO `dakadengji` VALUES (98, '2024-03-06 17:49:21', '20008', '李德馨', 37, '请假', '2024-03-06 17:49:21', '无', '客服部');
INSERT INTO `dakadengji` VALUES (103, '2024-04-21 10:38:19', '20010', '龚尧莞', 36, '签到', '2024-04-21 10:38:04', '', '人事部');
INSERT INTO `dakadengji` VALUES (104, '2024-06-03 17:55:12', '20001', '张三', 36, '签到', '2024-06-03 17:55:03', '', '人事部');
INSERT INTO `dakadengji` VALUES (105, '2025-12-10 21:04:51', '20001', '张三', 36, '签到', '2024-04-01 09:00:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (106, '2025-12-10 21:04:51', '20001', '张三', 37, '签到', '2024-04-15 09:05:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (107, '2025-12-10 21:04:51', '20001', '张三', 38, '请假', '2024-04-20 08:50:00', '发烧', '人事部');
INSERT INTO `dakadengji` VALUES (108, '2025-12-10 21:04:51', '20001', '张三', 36, '签到', '2024-05-05 09:00:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (109, '2025-12-10 21:04:51', '20001', '张三', 37, '签到', '2024-06-10 09:02:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (110, '2025-12-10 21:07:12', '20001', '张三', 38, '请假', '2024-04-14 08:55:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (111, '2025-12-10 21:07:12', '20002', '王宝泉', 38, '请假', '2024-04-18 11:38:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (112, '2025-12-10 21:07:12', '20003', '李华祥', 38, '签到', '2024-04-22 13:10:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (113, '2025-12-10 21:07:12', '20004', '张猛', 38, '签到', '2024-04-26 10:25:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (114, '2025-12-10 21:07:12', '20005', '张萌', 37, '请假', '2024-04-17 19:53:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (115, '2025-12-10 21:07:12', '20006', '刘泽涛', 38, '签到', '2024-04-06 17:28:00', '体温偏高', '后勤部');
INSERT INTO `dakadengji` VALUES (116, '2025-12-10 21:07:12', '20007', '李华', 37, '签到', '2024-04-05 19:07:00', '体温偏高', '品控部');
INSERT INTO `dakadengji` VALUES (117, '2025-12-10 21:07:12', '20008', '李德馨', 38, '签到', '2024-04-06 11:59:00', '体温偏高', '客服部');
INSERT INTO `dakadengji` VALUES (118, '2025-12-10 21:07:12', '10001', '李明', 38, '请假', '2024-04-15 18:52:00', '体温偏高', '人事部');
INSERT INTO `dakadengji` VALUES (119, '2025-12-10 21:07:12', '10002', '张莉', 37, '签到', '2024-04-17 08:38:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (120, '2025-12-10 21:07:12', '10003', '李斯', 37, '签到', '2024-04-17 10:18:00', '体温偏高', '财务部');
INSERT INTO `dakadengji` VALUES (121, '2025-12-10 21:07:12', '10004', '刘康', 38, '签到', '2024-04-06 19:15:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (122, '2025-12-10 21:07:12', '10005', '王坤', 37, '签到', '2024-04-05 17:19:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (123, '2025-12-10 21:07:12', '10006', '张静怡', 38, '签到', '2024-04-19 19:06:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (124, '2025-12-10 21:07:12', '10007', '林文彦', 38, '签到', '2024-04-29 15:19:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (125, '2025-12-10 21:07:12', '10008', '许梦恩', 37, '签到', '2024-04-13 10:58:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (126, '2025-12-10 21:07:12', '20009', '龙家锐', 38, '签到', '2024-04-11 17:56:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (127, '2025-12-10 21:07:12', '20010', '龚尧莞', 38, '签到', '2024-04-09 12:51:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (128, '2025-12-10 21:07:12', '20011', '齐新燕', 38, '签到', '2024-04-16 10:16:00', '体温偏高', '人事部');
INSERT INTO `dakadengji` VALUES (129, '2025-12-10 21:07:12', '20012', '车少飞', 38, '签到', '2024-04-17 08:19:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (130, '2025-12-10 21:07:12', '20013', '龙家铸', 37, '签到', '2024-04-30 17:03:00', '体温偏高', '人事部');
INSERT INTO `dakadengji` VALUES (131, '2025-12-10 21:07:12', '20014', '赖鸿华', 37, '请假', '2024-04-23 08:57:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (132, '2025-12-10 21:07:12', '20015', '龙宣霖', 37, '签到', '2024-04-19 14:01:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (133, '2025-12-10 21:07:12', '20016', '齐晓巍', 38, '签到', '2024-04-30 19:42:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (134, '2025-12-10 21:07:12', '20017', '连俊勤', 38, '签到', '2024-04-05 19:27:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (135, '2025-12-10 21:07:12', '20018', '齐明星', 37, '签到', '2024-04-02 09:18:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (136, '2025-12-10 21:07:12', '20019', '黄相杰', 38, '签到', '2024-04-03 18:04:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (137, '2025-12-10 21:07:12', '20020', '龚小虎', 37, '签到', '2024-04-13 14:23:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (138, '2025-12-10 21:07:12', '20021', '连传杰', 38, '签到', '2024-04-27 11:37:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (139, '2025-12-10 21:07:12', '20022', '龙川凤', 38, '签到', '2024-04-28 18:48:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (140, '2025-12-10 21:07:12', '20023', '黄益泉', 37, '签到', '2024-04-09 09:35:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (141, '2025-12-10 21:07:12', '20024', '黄益波', 38, '签到', '2024-04-30 08:08:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (142, '2025-12-10 21:07:12', '20025', '米培燕', 38, '签到', '2024-04-12 15:10:00', '体温偏高', '销售部');
INSERT INTO `dakadengji` VALUES (143, '2025-12-10 21:07:12', '20026', '连保健', 36, '签到', '2024-04-13 15:40:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (144, '2025-12-10 21:07:12', '20027', '齐旺梅', 38, '签到', '2024-04-16 13:37:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (145, '2025-12-10 21:07:12', '20028', '章小艾', 36, '签到', '2024-04-25 09:02:00', '体温偏高', '销售部');
INSERT INTO `dakadengji` VALUES (146, '2025-12-10 21:07:12', '20029', '刘晨', 37, '请假', '2024-04-21 15:19:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (147, '2025-12-10 21:07:12', '20030', '李德刚', 36, '签到', '2024-04-17 16:03:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (148, '2025-12-10 21:07:12', '20031', '王小敏', 37, '签到', '2024-04-16 17:11:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (149, '2025-12-10 21:07:12', '20032', '黄小琥', 38, '签到', '2024-04-09 18:30:00', '体温偏高', '销售部');
INSERT INTO `dakadengji` VALUES (150, '2025-12-10 21:07:12', '20033', '张六红', 37, '签到', '2024-04-22 16:33:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (151, '2025-12-10 21:07:12', '20034', '黄文望', 36, '请假', '2024-04-20 12:03:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (152, '2025-12-10 21:07:12', '20035', '陆展博', 37, '签到', '2024-04-27 18:57:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (153, '2025-12-10 21:07:12', '20036', '刘凯', 37, '签到', '2024-04-10 08:00:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (154, '2025-12-10 21:07:12', '20037', '李杰', 36, '签到', '2024-04-26 10:36:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (155, '2025-12-10 21:07:12', '20038', '张夏', 38, '签到', '2024-04-11 14:49:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (156, '2025-12-10 21:07:12', '20039', '张梦', 37, '签到', '2024-04-24 14:32:00', '体温偏高', '技术部');
INSERT INTO `dakadengji` VALUES (157, '2025-12-10 21:07:12', '20040', '吴若', 36, '签到', '2024-04-21 16:29:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (158, '2025-12-10 21:07:12', '20041', '吴雨霏', 37, '签到', '2024-04-27 09:57:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (159, '2025-12-10 21:07:12', '20042', '张山', 36, '签到', '2024-04-16 10:32:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (160, '2025-12-10 21:07:12', '20043', '张东八', 37, '签到', '2024-04-01 19:40:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (161, '2025-12-10 21:07:12', '20044', '陈春', 38, '签到', '2024-04-05 14:17:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (162, '2025-12-10 21:07:12', '20045', '陈飞翔', 38, '签到', '2024-04-09 13:34:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (163, '2025-12-10 21:07:12', '20046', '王大诺', 37, '请假', '2024-04-03 10:55:00', '体温偏高', '后勤部');
INSERT INTO `dakadengji` VALUES (164, '2025-12-10 21:07:12', '20047', '王小菜', 38, '请假', '2024-04-08 12:08:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (165, '2025-12-10 21:07:12', '20048', '张佳佳', 37, '签到', '2024-04-29 13:19:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (166, '2025-12-10 21:07:12', '20049', '张佳暖', 38, '签到', '2024-04-27 13:47:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (167, '2025-12-10 21:07:12', '20050', '叶静漪', 38, '签到', '2024-04-26 10:40:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (168, '2025-12-10 21:07:12', '20052', '陈俊铭', 36, '签到', '2024-04-04 11:56:00', '体温偏高', '品控部');
INSERT INTO `dakadengji` VALUES (169, '2025-12-10 21:07:12', '20053', '胡宇文', 38, '签到', '2024-04-23 18:11:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (170, '2025-12-10 21:07:12', '20054', '刘培', 38, '签到', '2024-04-08 18:36:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (171, '2025-12-10 21:07:12', '20055', '李翰林', 37, '请假', '2024-04-12 10:44:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (172, '2025-12-10 21:07:12', '20056', '杨蒙', 38, '签到', '2024-04-06 12:15:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (173, '2025-12-10 21:07:12', '20057', '吕士奇', 36, '签到', '2024-04-19 17:01:00', '体温偏高', '客服部');
INSERT INTO `dakadengji` VALUES (174, '2025-12-10 21:07:12', '90001', '小明', 36, '异常', '2024-04-08 12:03:00', '', '物流部');
INSERT INTO `dakadengji` VALUES (175, '2025-12-10 21:07:12', '20001', '张三', 38, '签到', '2024-05-28 13:41:00', '网络故障', '人事部');
INSERT INTO `dakadengji` VALUES (176, '2025-12-10 21:07:12', '20002', '王宝泉', 38, '签到', '2024-05-27 18:49:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (177, '2025-12-10 21:07:12', '20003', '李华祥', 38, '签到', '2024-05-08 15:30:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (178, '2025-12-10 21:07:12', '20004', '张猛', 38, '签到', '2024-05-26 17:33:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (179, '2025-12-10 21:07:12', '20005', '张萌', 36, '签到', '2024-05-09 17:58:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (180, '2025-12-10 21:07:12', '20006', '刘泽涛', 36, '签到', '2024-05-06 14:11:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (181, '2025-12-10 21:07:12', '20007', '李华', 38, '签到', '2024-05-20 14:49:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (182, '2025-12-10 21:07:12', '20008', '李德馨', 38, '签到', '2024-05-15 19:26:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (183, '2025-12-10 21:07:12', '10001', '李明', 36, '签到', '2024-05-30 14:57:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (184, '2025-12-10 21:07:12', '10002', '张莉', 37, '签到', '2024-05-18 15:24:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (185, '2025-12-10 21:07:12', '10003', '李斯', 38, '签到', '2024-05-10 16:35:00', '网络故障', '财务部');
INSERT INTO `dakadengji` VALUES (186, '2025-12-10 21:07:12', '10004', '刘康', 37, '请假', '2024-05-17 10:16:00', '网络故障', '销售部');
INSERT INTO `dakadengji` VALUES (187, '2025-12-10 21:07:12', '10005', '王坤', 36, '签到', '2024-05-05 09:17:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (188, '2025-12-10 21:07:12', '10006', '张静怡', 36, '请假', '2024-05-21 18:14:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (189, '2025-12-10 21:07:12', '10007', '林文彦', 37, '签到', '2024-05-01 08:57:00', '网络故障', '品控部');
INSERT INTO `dakadengji` VALUES (190, '2025-12-10 21:07:12', '10008', '许梦恩', 36, '签到', '2024-05-20 15:06:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (191, '2025-12-10 21:07:12', '20009', '龙家锐', 36, '请假', '2024-05-21 17:00:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (192, '2025-12-10 21:07:12', '20010', '龚尧莞', 38, '签到', '2024-05-22 11:19:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (193, '2025-12-10 21:07:12', '20011', '齐新燕', 38, '请假', '2024-05-10 14:50:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (194, '2025-12-10 21:07:12', '20012', '车少飞', 36, '请假', '2024-05-28 10:29:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (195, '2025-12-10 21:07:12', '20013', '龙家铸', 36, '签到', '2024-05-24 19:18:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (196, '2025-12-10 21:07:12', '20014', '赖鸿华', 38, '签到', '2024-05-10 17:56:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (197, '2025-12-10 21:07:12', '20015', '龙宣霖', 36, '签到', '2024-05-24 11:12:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (198, '2025-12-10 21:07:12', '20016', '齐晓巍', 36, '异常', '2024-05-06 09:00:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (199, '2025-12-10 21:07:12', '20017', '连俊勤', 37, '签到', '2024-05-29 11:33:00', '网络故障', '运营部');
INSERT INTO `dakadengji` VALUES (200, '2025-12-10 21:07:12', '20018', '齐明星', 38, '签到', '2024-05-24 18:09:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (201, '2025-12-10 21:07:12', '20019', '黄相杰', 38, '签到', '2024-05-24 19:26:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (202, '2025-12-10 21:07:12', '20020', '龚小虎', 38, '请假', '2024-05-18 11:43:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (203, '2025-12-10 21:07:12', '20021', '连传杰', 37, '签到', '2024-05-15 09:15:00', '网络故障', '运营部');
INSERT INTO `dakadengji` VALUES (204, '2025-12-10 21:07:12', '20022', '龙川凤', 38, '签到', '2024-05-05 18:00:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (205, '2025-12-10 21:07:12', '20023', '黄益泉', 38, '签到', '2024-05-01 18:22:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (206, '2025-12-10 21:07:12', '20024', '黄益波', 38, '签到', '2024-05-01 11:29:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (207, '2025-12-10 21:07:12', '20025', '米培燕', 36, '签到', '2024-05-09 08:24:00', '网络故障', '销售部');
INSERT INTO `dakadengji` VALUES (208, '2025-12-10 21:07:12', '20026', '连保健', 36, '签到', '2024-05-22 18:05:00', '网络故障', '销售部');
INSERT INTO `dakadengji` VALUES (209, '2025-12-10 21:07:12', '20027', '齐旺梅', 36, '请假', '2024-05-21 14:38:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (210, '2025-12-10 21:07:12', '20028', '章小艾', 36, '签到', '2024-05-11 19:34:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (211, '2025-12-10 21:07:12', '20029', '刘晨', 38, '签到', '2024-05-21 19:43:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (212, '2025-12-10 21:07:12', '20030', '李德刚', 38, '签到', '2024-05-07 19:10:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (213, '2025-12-10 21:07:12', '20031', '王小敏', 37, '签到', '2024-05-19 18:30:00', '网络故障', '销售部');
INSERT INTO `dakadengji` VALUES (214, '2025-12-10 21:07:12', '20032', '黄小琥', 36, '签到', '2024-05-26 09:58:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (215, '2025-12-10 21:07:12', '20033', '张六红', 38, '签到', '2024-05-20 11:37:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (216, '2025-12-10 21:07:12', '20034', '黄文望', 38, '签到', '2024-05-29 11:28:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (217, '2025-12-10 21:07:12', '20035', '陆展博', 38, '签到', '2024-05-27 15:20:00', '网络故障', '技术部');
INSERT INTO `dakadengji` VALUES (218, '2025-12-10 21:07:12', '20036', '刘凯', 38, '请假', '2024-05-06 13:37:00', '网络故障', '技术部');
INSERT INTO `dakadengji` VALUES (219, '2025-12-10 21:07:12', '20037', '李杰', 37, '请假', '2024-05-24 10:40:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (220, '2025-12-10 21:07:12', '20038', '张夏', 38, '签到', '2024-05-06 12:32:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (221, '2025-12-10 21:07:12', '20039', '张梦', 38, '签到', '2024-05-30 17:58:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (222, '2025-12-10 21:07:12', '20040', '吴若', 38, '请假', '2024-05-24 09:09:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (223, '2025-12-10 21:07:12', '20041', '吴雨霏', 38, '签到', '2024-05-27 11:48:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (224, '2025-12-10 21:07:12', '20042', '张山', 38, '异常', '2024-05-09 15:22:00', '网络故障', '后勤部');
INSERT INTO `dakadengji` VALUES (225, '2025-12-10 21:07:12', '20043', '张东八', 37, '签到', '2024-05-28 08:13:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (226, '2025-12-10 21:07:12', '20044', '陈春', 38, '签到', '2024-05-24 10:49:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (227, '2025-12-10 21:07:12', '20045', '陈飞翔', 38, '签到', '2024-05-05 12:29:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (228, '2025-12-10 21:07:12', '20046', '王大诺', 36, '签到', '2024-05-20 09:37:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (229, '2025-12-10 21:07:12', '20047', '王小菜', 36, '请假', '2024-05-20 18:13:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (230, '2025-12-10 21:07:12', '20048', '张佳佳', 37, '请假', '2024-05-27 10:11:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (231, '2025-12-10 21:07:12', '20049', '张佳暖', 38, '签到', '2024-05-07 14:09:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (232, '2025-12-10 21:07:12', '20050', '叶静漪', 36, '签到', '2024-05-28 13:36:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (233, '2025-12-10 21:07:12', '20052', '陈俊铭', 37, '请假', '2024-05-13 13:11:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (234, '2025-12-10 21:07:12', '20053', '胡宇文', 36, '签到', '2024-05-12 17:39:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (235, '2025-12-10 21:07:12', '20054', '刘培', 36, '签到', '2024-05-29 09:44:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (236, '2025-12-10 21:07:12', '20055', '李翰林', 37, '签到', '2024-05-09 16:45:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (237, '2025-12-10 21:07:12', '20056', '杨蒙', 38, '签到', '2024-05-10 14:34:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (238, '2025-12-10 21:07:12', '20057', '吕士奇', 38, '签到', '2024-05-11 14:35:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (239, '2025-12-10 21:07:12', '90001', '小明', 37, '签到', '2024-05-20 19:46:00', '', '物流部');
INSERT INTO `dakadengji` VALUES (240, '2025-12-10 21:07:12', '20001', '张三', 38, '签到', '2024-06-15 16:06:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (241, '2025-12-10 21:07:12', '20002', '王宝泉', 38, '请假', '2024-06-03 18:00:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (242, '2025-12-10 21:07:12', '20003', '李华祥', 37, '签到', '2024-06-08 09:57:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (243, '2025-12-10 21:07:12', '20004', '张猛', 38, '异常', '2024-06-11 17:00:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (244, '2025-12-10 21:07:12', '20005', '张萌', 36, '签到', '2024-06-01 08:02:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (245, '2025-12-10 21:07:12', '20006', '刘泽涛', 38, '请假', '2024-06-22 18:06:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (246, '2025-12-10 21:07:12', '20007', '李华', 38, '签到', '2024-06-18 19:53:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (247, '2025-12-10 21:07:12', '20008', '李德馨', 38, '请假', '2024-06-15 19:30:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (248, '2025-12-10 21:07:12', '10001', '李明', 37, '签到', '2024-06-24 16:01:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (249, '2025-12-10 21:07:12', '10002', '张莉', 37, '签到', '2024-06-04 10:40:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (250, '2025-12-10 21:07:12', '10003', '李斯', 38, '签到', '2024-06-25 18:47:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (251, '2025-12-10 21:07:12', '10004', '刘康', 38, '签到', '2024-06-20 18:17:00', '设备故障', '销售部');
INSERT INTO `dakadengji` VALUES (252, '2025-12-10 21:07:12', '10005', '王坤', 38, '签到', '2024-06-06 15:39:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (253, '2025-12-10 21:07:12', '10006', '张静怡', 38, '签到', '2024-06-05 18:04:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (254, '2025-12-10 21:07:12', '10007', '林文彦', 36, '签到', '2024-06-14 17:49:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (255, '2025-12-10 21:07:12', '10008', '许梦恩', 38, '签到', '2024-06-04 15:42:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (256, '2025-12-10 21:07:12', '20009', '龙家锐', 38, '签到', '2024-06-22 14:23:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (257, '2025-12-10 21:07:12', '20010', '龚尧莞', 38, '签到', '2024-06-25 18:03:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (258, '2025-12-10 21:07:12', '20011', '齐新燕', 38, '签到', '2024-06-10 11:22:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (259, '2025-12-10 21:07:12', '20012', '车少飞', 37, '请假', '2024-06-10 14:47:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (260, '2025-12-10 21:07:12', '20013', '龙家铸', 36, '签到', '2024-06-10 17:50:00', '设备故障', '人事部');
INSERT INTO `dakadengji` VALUES (261, '2025-12-10 21:07:12', '20014', '赖鸿华', 36, '签到', '2024-06-17 16:51:00', '', '人事部');
INSERT INTO `dakadengji` VALUES (262, '2025-12-10 21:07:12', '20015', '龙宣霖', 37, '签到', '2024-06-04 15:46:00', '设备故障', '人事部');
INSERT INTO `dakadengji` VALUES (263, '2025-12-10 21:07:12', '20016', '齐晓巍', 37, '签到', '2024-06-09 17:56:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (264, '2025-12-10 21:07:12', '20017', '连俊勤', 37, '请假', '2024-06-08 10:17:00', '设备故障', '运营部');
INSERT INTO `dakadengji` VALUES (265, '2025-12-10 21:07:12', '20018', '齐明星', 36, '签到', '2024-06-05 10:21:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (266, '2025-12-10 21:07:12', '20019', '黄相杰', 36, '签到', '2024-06-13 13:01:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (267, '2025-12-10 21:07:12', '20020', '龚小虎', 38, '请假', '2024-06-10 19:59:00', '设备故障', '运营部');
INSERT INTO `dakadengji` VALUES (268, '2025-12-10 21:07:12', '20021', '连传杰', 38, '请假', '2024-06-27 09:54:00', '', '运营部');
INSERT INTO `dakadengji` VALUES (269, '2025-12-10 21:07:12', '20022', '龙川凤', 37, '签到', '2024-06-06 12:17:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (270, '2025-12-10 21:07:12', '20023', '黄益泉', 38, '签到', '2024-06-09 10:10:00', '', '财务部');
INSERT INTO `dakadengji` VALUES (271, '2025-12-10 21:07:12', '20024', '黄益波', 36, '签到', '2024-06-12 15:11:00', '设备故障', '财务部');
INSERT INTO `dakadengji` VALUES (272, '2025-12-10 21:07:12', '20025', '米培燕', 36, '签到', '2024-06-23 14:26:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (273, '2025-12-10 21:07:12', '20026', '连保健', 38, '签到', '2024-06-07 08:41:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (274, '2025-12-10 21:07:12', '20027', '齐旺梅', 38, '签到', '2024-06-09 16:43:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (275, '2025-12-10 21:07:12', '20028', '章小艾', 37, '请假', '2024-06-02 18:27:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (276, '2025-12-10 21:07:12', '20029', '刘晨', 36, '签到', '2024-06-02 15:53:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (277, '2025-12-10 21:07:12', '20030', '李德刚', 37, '签到', '2024-06-19 15:17:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (278, '2025-12-10 21:07:12', '20031', '王小敏', 36, '签到', '2024-06-17 17:19:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (279, '2025-12-10 21:07:12', '20032', '黄小琥', 36, '签到', '2024-06-07 19:12:00', '', '销售部');
INSERT INTO `dakadengji` VALUES (280, '2025-12-10 21:07:12', '20033', '张六红', 36, '签到', '2024-06-09 09:37:00', '设备故障', '销售部');
INSERT INTO `dakadengji` VALUES (281, '2025-12-10 21:07:12', '20034', '黄文望', 36, '签到', '2024-06-09 15:16:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (282, '2025-12-10 21:07:12', '20035', '陆展博', 38, '请假', '2024-06-30 13:27:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (283, '2025-12-10 21:07:12', '20036', '刘凯', 38, '签到', '2024-06-12 08:51:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (284, '2025-12-10 21:07:12', '20037', '李杰', 38, '签到', '2024-06-24 18:06:00', '设备故障', '技术部');
INSERT INTO `dakadengji` VALUES (285, '2025-12-10 21:07:12', '20038', '张夏', 38, '签到', '2024-06-07 18:32:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (286, '2025-12-10 21:07:12', '20039', '张梦', 37, '签到', '2024-06-02 14:34:00', '', '技术部');
INSERT INTO `dakadengji` VALUES (287, '2025-12-10 21:07:12', '20040', '吴若', 37, '签到', '2024-06-01 19:56:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (288, '2025-12-10 21:07:12', '20041', '吴雨霏', 38, '签到', '2024-06-09 17:17:00', '设备故障', '后勤部');
INSERT INTO `dakadengji` VALUES (289, '2025-12-10 21:07:12', '20042', '张山', 36, '签到', '2024-06-13 12:44:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (290, '2025-12-10 21:07:12', '20043', '张东八', 37, '请假', '2024-06-02 18:24:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (291, '2025-12-10 21:07:12', '20044', '陈春', 37, '签到', '2024-06-10 09:55:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (292, '2025-12-10 21:07:12', '20045', '陈飞翔', 38, '请假', '2024-06-29 11:36:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (293, '2025-12-10 21:07:12', '20046', '王大诺', 36, '请假', '2024-06-20 13:08:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (294, '2025-12-10 21:07:12', '20047', '王小菜', 38, '签到', '2024-06-17 16:42:00', '', '后勤部');
INSERT INTO `dakadengji` VALUES (295, '2025-12-10 21:07:12', '20048', '张佳佳', 37, '签到', '2024-06-14 12:33:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (296, '2025-12-10 21:07:12', '20049', '张佳暖', 37, '签到', '2024-06-22 14:47:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (297, '2025-12-10 21:07:12', '20050', '叶静漪', 37, '签到', '2024-06-18 09:44:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (298, '2025-12-10 21:07:12', '20052', '陈俊铭', 38, '签到', '2024-06-09 13:28:00', '设备故障', '品控部');
INSERT INTO `dakadengji` VALUES (299, '2025-12-10 21:07:12', '20053', '胡宇文', 37, '签到', '2024-06-09 12:04:00', '', '品控部');
INSERT INTO `dakadengji` VALUES (300, '2025-12-10 21:07:12', '20054', '刘培', 36, '签到', '2024-06-15 14:22:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (301, '2025-12-10 21:07:12', '20055', '李翰林', 38, '请假', '2024-06-11 10:10:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (302, '2025-12-10 21:07:12', '20056', '杨蒙', 36, '签到', '2024-06-27 08:26:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (303, '2025-12-10 21:07:12', '20057', '吕士奇', 37, '签到', '2024-06-08 10:23:00', '', '客服部');
INSERT INTO `dakadengji` VALUES (304, '2025-12-10 21:07:12', '90001', '小明', 36, '签到', '2024-06-26 13:46:00', '', '物流部');

-- ----------------------------
-- Table structure for employee_profile
-- ----------------------------
DROP TABLE IF EXISTS `employee_profile`;
CREATE TABLE `employee_profile`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '画像ID（主键）',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong表）',
  `group_tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '群体标签（如高潜力/技术骨干/稳定型）',
  `detail_tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '细分标签（如\"高绩效,培训积极,全勤标兵\"）',
  `tag_weights` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签权重（如\"0.9,0.8,0.7\"）',
  `competency_scores` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '能力得分（JSON格式）',
  `update_cycle` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '月度' COMMENT '更新周期',
  `last_update_time` datetime NULL DEFAULT NULL COMMENT '最后更新时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工画像表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of employee_profile
-- ----------------------------
INSERT INTO `employee_profile` VALUES (1, 21, '高潜力', '高绩效,全勤标兵,培训积极', '0.95,0.90,0.85', '{\"技术能力\":85,\"沟通能力\":80,\"团队协作\":90}', '月度', '2024-12-01 10:00:00', '2025-12-10 20:54:28', '2025-12-10 20:54:28');
INSERT INTO `employee_profile` VALUES (2, 22, '技术骨干', '核心开发,加班积极,代码质量高', '0.92,0.88,0.87', '{\"技术能力\":95,\"沟通能力\":75,\"团队协作\":85}', '月度', '2024-12-01 10:05:00', '2025-12-10 20:54:28', '2025-12-10 20:54:28');
INSERT INTO `employee_profile` VALUES (3, 25, '稳定型', '低离职风险,绩效稳定,协作良好', '0.80,0.85,0.82', '{\"技术能力\":80,\"沟通能力\":85,\"团队协作\":88}', '月度', '2024-12-01 10:10:00', '2025-12-10 20:54:28', '2025-12-10 20:54:28');
INSERT INTO `employee_profile` VALUES (4, 27, '管理型', '跨部门协调,目标达成率高', '0.90,0.89', '{\"技术能力\":70,\"沟通能力\":95,\"团队协作\":92}', '月度', '2024-12-01 10:15:00', '2025-12-10 20:54:28', '2025-12-10 20:54:28');
INSERT INTO `employee_profile` VALUES (5, 37, '风险关注', '考勤异常,绩效下滑', '0.60,0.55', '{\"技术能力\":70,\"沟通能力\":65,\"团队协作\":60}', '月度', '2024-12-01 10:20:00', '2025-12-10 20:54:28', '2025-12-10 20:54:28');
INSERT INTO `employee_profile` VALUES (6, 63, '高潜力', '学习能力强,主动承担任务', '0.88,0.85', '{\"技术能力\":82,\"沟通能力\":78,\"团队协作\":80}', '月度', '2024-12-01 10:25:00', '2025-12-10 20:54:28', '2025-12-10 20:54:28');

-- ----------------------------
-- Table structure for gongshangxinxi
-- ----------------------------
DROP TABLE IF EXISTS `gongshangxinxi`;
CREATE TABLE `gongshangxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong表）',
  `xingming` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `bumen` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '所属部门',
  `shigu_shijian` datetime NOT NULL COMMENT '事故发生时间',
  `shigu_didian` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '事故地点',
  `shigu_yuanyin` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '事故原因',
  `shangqing_miaoshu` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '伤情描述',
  `shenbao_ren` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '申报人',
  `shenbao_shijian` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申报时间',
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '待审核' COMMENT '审核状态（待审核/已通过/未通过）',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '审核备注',
  `yiliao_feiyong` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '医疗费用',
  `peichang_jine` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '赔偿金额',
  `zhengming` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '三甲医院诊断证明（文件路径）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
  INDEX `idx_bumen`(`bumen` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_gongshangxinxi_yuangong` FOREIGN KEY (`yuangong_id`) REFERENCES `yuangong` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '工伤信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gongshangxinxi
-- ----------------------------
INSERT INTO `gongshangxinxi` VALUES (1, '2025-12-17 19:29:22', 26, '刘泽涛', '后勤部', '2024-11-12 09:30:00', '后勤仓库A区', '搬运物资时地面湿滑，未及时放置防滑警示牌', '右脚踝轻微扭伤，已到医院检查，无骨折', '张山', '2025-12-17 19:29:22', '待审核', NULL, 120.00, 200.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (2, '2025-12-17 19:29:22', 24, '张猛', '销售部', '2024-10-08 15:20:00', '销售部办公区', '整理高处资料时使用不稳固梯子', '左手擦伤，已消毒处理', '米培燕', '2025-12-17 19:29:22', '已通过', '符合工伤认定条件', 150.00, 200.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (3, '2025-12-17 19:29:22', 62, '黄文望', '技术部', '2024-09-18 14:10:00', '技术实验室', '设备调试过程中操作失误，未佩戴防护手套', '右手食指轻度割伤', '刘凯', '2025-12-17 19:29:22', '已通过', '已提供完整事故说明', 180.00, 300.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (4, '2025-12-17 19:29:22', 69, '吴雨霏', '后勤部', '2024-11-02 08:45:00', '员工宿舍楼下', '上下班途中路面施工未设置警示标志', '膝盖淤青，行走轻微不便', '吴若', '2025-12-17 19:29:22', '已通过', '', 260.00, 500.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (5, '2025-12-17 19:29:22', 81, '刘培', '客服部', '2024-08-25 16:00:00', '客服中心办公区', '长时间工作后起身不慎滑倒', '腰部轻微拉伤，医生建议休息三天', '杨蒙', '2025-12-17 19:29:22', '未通过', '不符合工伤认定情形', 320.00, 800.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (6, '2025-12-18 16:01:31', 22, '王宝泉', '运营部', '2024-09-10 10:20:00', '运营部设备间', '设备搬运过程中手部未正确防护', '右手掌轻微挫伤，已进行消毒处理', '齐晓巍', '2025-12-18 16:01:31', '已通过', '符合工伤认定条件', 260.00, 600.00, '/upload/zhengming/wangbaoquan.pdf');
INSERT INTO `gongshangxinxi` VALUES (7, '2025-12-18 16:02:42', 25, '张萌', '技术部', '2024-10-05 14:30:00', '技术部实验室', '调试设备时线路老化产生电火花', '手臂轻度灼伤，医生建议休息两天', '刘凯', '2025-12-18 16:02:42', '已通过', '实验室安全隐患已整改', 480.00, 1200.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (8, '2025-12-18 16:02:42', 29, '李明', '人事部', '2024-08-18 09:00:00', '人事部办公区', '长时间站立后起身眩晕摔倒', '腰部软组织拉伤', '张三', '2025-12-18 16:02:42', '未通过', '不符合工伤认定情形', 150.00, 0.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (9, '2025-12-18 16:02:42', 33, '王坤', '技术部', '2024-11-01 16:40:00', '技术部机房', '机柜维护过程中脚下绊倒', '膝盖擦伤，无大碍', '张萌', '2025-12-18 16:02:42', '待审核', NULL, 200.00, 0.00, NULL);
INSERT INTO `gongshangxinxi` VALUES (10, '2025-12-18 16:02:42', 68, '吴若', '后勤部', '2024-09-22 07:50:00', '公司后门卸货区', '清晨卸货时地面湿滑', '脚踝扭伤，已拍片检查', '张山', '2025-12-18 16:02:42', '已通过', '符合上下班工伤条件', 520.00, 1500.00, NULL);

-- ----------------------------
-- Table structure for gongshangyiliaopeichang
-- ----------------------------
DROP TABLE IF EXISTS `gongshangyiliaopeichang`;
CREATE TABLE `gongshangyiliaopeichang`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gongshang_id` bigint NOT NULL COMMENT '工伤记录ID（关联gongshangxinxi表）',
  `yiliao_jigou` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '医疗机构',
  `yiliao_feiyong` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '医疗费用',
  `yiliao_mingxi` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '医疗处理及费用明细',
  `peichang_jine` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '赔偿金额',
  `peichang_fangshi` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '赔偿方式（一次性/按月等）',
  `peichang_shuoming` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '赔偿说明',
  `peichang_zhuangtai` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '待处理' COMMENT '赔偿状态（待处理/已赔偿/已结案）',
  `banli_ren` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '办理人',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_gongshang_id`(`gongshang_id` ASC) USING BTREE,
  INDEX `idx_peichang_zhuangtai`(`peichang_zhuangtai` ASC) USING BTREE,
  CONSTRAINT `fk_yiliao_peichang_gongshang` FOREIGN KEY (`gongshang_id`) REFERENCES `gongshangxinxi` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '工伤医疗与赔偿表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gongshangyiliaopeichang
-- ----------------------------
INSERT INTO `gongshangyiliaopeichang` VALUES (1, '2025-12-17 19:37:53', 1, '市人民医院', 320.00, '急诊检查、X光检查，医生建议休息观察', 0.00, NULL, NULL, '待处理', '王强', '工伤尚在审核中，暂未进入赔偿流程');
INSERT INTO `gongshangyiliaopeichang` VALUES (2, '2025-12-17 19:37:53', 2, '市中心医院', 180.00, '伤口消毒处理，外用药物', 500.00, '一次性赔偿', NULL, '已赔偿', '李芳', '医疗费用已报销，赔偿款已发放');
INSERT INTO `gongshangyiliaopeichang` VALUES (3, '2025-12-17 19:37:53', 3, '市人民医院', 260.00, '清创处理，包扎换药', 800.00, '一次性赔偿', NULL, '已赔偿', '王强', '员工已确认赔偿到账');
INSERT INTO `gongshangyiliaopeichang` VALUES (4, '2025-12-17 19:37:53', 4, '市第二医院', 150.00, '软组织挫伤检查，建议减少活动', 0.00, NULL, NULL, '待处理', '赵敏', '等待工伤审核结果');
INSERT INTO `gongshangyiliaopeichang` VALUES (5, '2025-12-17 19:37:53', 5, '社区卫生服务中心', 120.00, '简单理疗处理', 0.00, '不予赔偿', NULL, '已结案', '李芳', '工伤未通过审核，不符合赔偿条件');
INSERT INTO `gongshangyiliaopeichang` VALUES (11, '2025-12-18 16:04:51', 6, '市中心医院', 260.00, '伤口消毒、外敷药物', 600.00, '一次性赔偿', NULL, '已赔偿', '李芳', '医疗及赔偿已全部完成');
INSERT INTO `gongshangyiliaopeichang` VALUES (12, '2025-12-18 16:04:51', 7, '市人民医院', 480.00, '烧伤处理、外用药物', 1200.00, '一次性赔偿', NULL, '已赔偿', '王强', '员工已确认赔偿到账');
INSERT INTO `gongshangyiliaopeichang` VALUES (13, '2025-12-18 16:04:51', 8, '社区卫生服务中心', 150.00, '理疗与观察', 0.00, '不予赔偿', NULL, '已结案', '赵敏', '未认定为工伤，仅医疗备案');
INSERT INTO `gongshangyiliaopeichang` VALUES (14, '2025-12-18 16:04:51', 9, '市第二医院', 200.00, '擦伤处理、包扎', 0.00, NULL, NULL, '待处理', '王强', '等待工伤审核结果');
INSERT INTO `gongshangyiliaopeichang` VALUES (15, '2025-12-18 16:04:51', 10, '市人民医院', 520.00, 'X光检查、固定治疗', 1500.00, '一次性赔偿', NULL, '已赔偿', '李芳', '上下班工伤，流程合规');

-- ----------------------------
-- Table structure for gongzixinxi
-- ----------------------------
DROP TABLE IF EXISTS `gongzixinxi`;
CREATE TABLE `gongzixinxi`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '姓名',
  `jibengongzi` double(20, 0) NULL DEFAULT NULL COMMENT '基本工资',
  `canbu` double(20, 0) NULL DEFAULT NULL COMMENT '餐补',
  `jiaotongbutie` double(20, 0) NULL DEFAULT NULL COMMENT '交通补贴',
  `wuxianyijin` double(20, 0) NULL DEFAULT NULL COMMENT '五险一金',
  `chidao` double(20, 0) NULL DEFAULT NULL COMMENT '迟到',
  `zaotui` double(20, 0) NULL DEFAULT NULL COMMENT '早退',
  `bingjia` double(20, 0) NOT NULL COMMENT '病假',
  `quanqinjiangjin` double(20, 0) NULL DEFAULT NULL COMMENT '全勤奖金',
  `gerensuodeshui` double(20, 0) NOT NULL COMMENT '个人所得税',
  `shifagongzi` double(20, 0) NULL DEFAULT NULL COMMENT '实发工资',
  `dengjishijian` datetime NULL DEFAULT NULL COMMENT '登记时间',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '部门',
  `gongziqishu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '工资月份',
  `jiangjin` double(20, 0) NULL DEFAULT NULL COMMENT '奖金',
  `koukuan` double(20, 0) NULL DEFAULT NULL COMMENT '扣款',
  `shebao` double(20, 0) NULL DEFAULT NULL COMMENT '社保',
  `gongjijin` double(20, 0) NULL DEFAULT NULL COMMENT '公积金',
  `fapiaohao` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发票号',
  `shangyue_gongzi` double(20, 0) NULL DEFAULT NULL COMMENT '上月实发工资',
  `zhangfu` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '薪资涨幅（%）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 470 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '工资信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gongzixinxi
-- ----------------------------
INSERT INTO `gongzixinxi` VALUES (71, '2024-03-06 17:49:21', '20001', '张三', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '人事部', '2024-03', 1000, 200, 500, 300, 'FP2024030001', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (72, '2024-03-06 17:49:21', '20002', '王宝泉', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '运营部', '2024-03', 1500, 100, 600, 400, 'FP2024030002', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (73, '2024-03-06 17:49:21', '20003', '李华祥', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '财务部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (74, '2024-03-06 17:49:21', '20004', '张猛', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (75, '2024-03-06 17:49:21', '20005', '张萌', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (76, '2024-03-06 17:49:21', '20006', '刘泽涛', 3000, 500, 200, 300, 0, 0, 0, 500, 100, 4400, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (77, '2024-03-06 17:49:21', '20007', '李华', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (78, '2024-03-06 17:49:21', '20008', '李德馨', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '客服部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (79, '2024-03-06 17:49:21', '10001', '李明', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (80, '2024-03-06 17:49:21', '10002', '张莉', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (81, '2024-03-06 17:49:21', '10003', '李斯', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '财务部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (82, '2024-03-06 17:49:21', '10004', '刘康', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (83, '2024-03-06 17:49:21', '10005', '王坤', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (84, '2024-03-06 17:49:21', '10006', '张静怡', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (85, '2024-03-06 17:49:21', '10007', '林文彦', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (86, '2024-03-06 17:49:21', '10008', '许梦恩', 7000, 500, 600, 300, 0, 0, 0, 500, 500, 8400, '2024-03-06 17:49:21', '客服部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (87, '2024-04-18 12:03:44', '20009', '龙家锐', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 1298, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (88, '2024-04-18 12:03:44', '20010', '龚尧莞', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (89, '2024-04-18 12:03:45', '20011', '齐新燕', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (90, '2024-04-18 12:03:45', '20012', '车少飞', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (91, '2024-04-18 12:03:46', '20013', '龙家铸', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (92, '2024-04-18 12:03:46', '20014', '赖鸿华', 4000, 500, 200, 300, 0, 0, 0, 500, 100, 5400, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (93, '2024-04-18 12:03:46', '20015', '龙宣霖', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (94, '2024-04-18 12:03:47', '20016', '齐晓巍', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (95, '2024-04-18 12:03:47', '20017', '连俊勤', 4000, 500, 200, 300, 100, 0, 0, 0, 100, 4800, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (96, '2024-04-18 12:03:47', '20018', '齐明星', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 2400, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (97, '2024-04-18 12:03:48', '20019', '黄相杰', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (98, '2024-04-18 12:03:48', '20020', '龚小虎', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (99, '2024-04-18 12:03:48', '20021', '连传杰', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (100, '2024-04-18 12:03:49', '20022', '龙川凤', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '财务部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (101, '2024-04-18 12:03:49', '20023', '黄益泉', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 2400, '2024-03-06 17:49:21', '财务部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (102, '2024-04-18 12:03:49', '20024', '黄益波', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '财务部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (103, '2024-04-18 12:03:49', '20025', '米培燕', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (104, '2024-04-18 12:03:50', '20026', '连保健', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (105, '2024-04-18 12:03:50', '20027', '齐旺梅', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (106, '2024-04-18 12:03:51', '20028', '章小艾', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (107, '2024-04-18 12:03:51', '20029', '刘晨', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (108, '2024-04-18 12:03:51', '20030', '李德刚', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (109, '2024-04-18 12:03:52', '20031', '王小敏', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (110, '2024-04-18 12:03:52', '20032', '黄小琥', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (111, '2024-04-18 12:03:52', '20033', '张六红', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '销售部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (112, '2024-04-18 12:03:53', '20034', '黄文望', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (113, '2024-04-18 12:03:53', '20035', '陆展博', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (114, '2024-04-18 12:03:53', '20036', '刘凯', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (115, '2024-04-18 12:03:54', '20037', '李杰', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (116, '2024-04-18 12:03:54', '20038', '张夏', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (117, '2024-04-18 12:03:54', '20039', '张梦', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '技术部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (118, '2024-04-18 12:03:55', '20040', '吴若', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (119, '2024-04-18 12:03:55', '20041', '吴雨霏', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (120, '2024-04-18 12:03:55', '20042', '张山', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (121, '2024-04-18 12:03:56', '20043', '张东八', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (122, '2024-04-18 12:03:57', '20044', '陈春', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (123, '2024-04-18 12:04:17', '20045', '陈飞翔', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (124, '2024-04-18 12:04:33', '20046', '王大诺', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (125, '2024-04-18 12:04:33', '20047', '王小菜', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '后勤部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (126, '2024-04-18 12:04:34', '20048', '张佳佳', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (127, '2024-04-18 12:04:34', '20049', '张佳暖', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (128, '2024-04-18 12:04:34', '20050', '叶静漪', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (129, '2024-04-18 12:04:35', '20052', '陈俊铭', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (130, '2024-04-18 12:04:35', '20053', '胡宇文', 5000, 500, 400, 300, 200, 0, 0, 0, 300, 5700, '2024-03-06 17:49:21', '品控部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (131, '2024-04-18 12:04:47', '20054', '刘培', 6000, 500, 500, 300, 0, 0, 0, 500, 400, 7400, '2024-03-06 17:49:21', '客服部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (132, '2024-04-18 12:04:51', '20055', '李翰林', 3000, 500, 200, 300, 100, 0, 0, 0, 100, 3800, '2024-03-06 17:49:21', '客服部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (133, '2024-04-18 12:04:52', '20056', '杨蒙', 4000, 500, 300, 300, 100, 0, 0, 0, 200, 4800, '2024-03-06 17:49:21', '客服部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (134, '2024-04-18 12:04:52', '20057', '吕士奇', 3000, 500, 200, 300, 100, 100, 0, 0, 100, 3700, '2024-03-06 17:49:21', '客服部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (144, '2024-04-20 15:06:57', '20011', '齐新燕', 4000, 0, 0, 0, 0, 0, 0, 0, 0, 4000, '2024-04-20 15:06:34', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (146, '2024-04-20 21:39:57', '20017', '连俊勤', 3000, 0, 0, 0, 0, 0, 0, 0, 0, 3000, '2024-04-20 21:39:51', '运营部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (147, '2024-06-03 17:09:43', '20010', '龚尧莞', 3000, 0, 0, 0, 0, 0, 0, 0, 0, 3000, '2024-06-03 17:09:32', '人事部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (148, '2025-12-10 21:04:35', '20001', '张三', 3000, 500, 200, 300, 50, 0, 0, 500, 100, 3950, '2024-04-30 10:00:00', '人事部', '2024-04', 800, 100, 500, 300, 'FP2024040001', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (149, '2025-12-10 21:04:35', '20001', '张三', 3000, 500, 200, 300, 0, 0, 0, 500, 120, 4080, '2024-05-31 10:00:00', '人事部', '2024-05', 1000, 0, 500, 300, 'FP2024050001', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (150, '2025-12-10 21:04:35', '20001', '张三', 3000, 500, 200, 300, 0, 0, 200, 0, 80, 3420, '2024-06-30 10:00:00', '人事部', '2024-06', 500, 0, 500, 300, 'FP2024060001', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (151, '2025-12-10 21:07:03', '20001', '张三', 3000, 500, 249, 300, 0, 50, 100, 500, 102, 3838, '2024-04-26 00:00:00', '人事部', '2024-04', 336, 136, 500, 300, 'FP202404000021', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (152, '2025-12-10 21:07:03', '20002', '王宝泉', 4000, 500, 323, 300, 0, 50, 100, 0, 150, 5715, '2024-04-29 00:00:00', '运营部', '2024-04', 384, 133, 500, 300, 'FP202404000022', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (153, '2025-12-10 21:07:03', '20003', '李华祥', 3000, 500, 251, 300, 100, 50, 0, 0, 97, 4787, '2024-04-29 00:00:00', '财务部', '2024-04', 512, 47, 500, 300, 'FP202404000023', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (154, '2025-12-10 21:07:03', '20004', '张猛', 5000, 500, 396, 300, 50, 50, 100, 500, 193, 5797, '2024-04-25 00:00:00', '销售部', '2024-04', 825, 185, 500, 300, 'FP202404000024', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (155, '2025-12-10 21:07:03', '20005', '张萌', 4000, 500, 250, 300, 0, 50, 100, 0, 165, 5306, '2024-04-25 00:00:00', '技术部', '2024-04', 219, 141, 500, 300, 'FP202404000025', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (156, '2025-12-10 21:07:03', '20006', '刘泽涛', 3000, 500, 460, 300, 0, 50, 100, 0, 187, 3522, '2024-04-30 00:00:00', '后勤部', '2024-04', 261, 84, 500, 300, 'FP202404000026', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (157, '2025-12-10 21:07:03', '20007', '李华', 6000, 500, 294, 300, 0, 50, 0, 0, 256, 6938, '2024-04-29 00:00:00', '品控部', '2024-04', 774, 160, 500, 300, 'FP202404000027', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (158, '2025-12-10 21:07:03', '20008', '李德馨', 6000, 500, 405, 300, 0, 0, 0, 500, 222, 7271, '2024-04-29 00:00:00', '客服部', '2024-04', 520, 99, 500, 300, 'FP202404000028', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (159, '2025-12-10 21:07:03', '10001', '李明', 10000, 500, 475, 300, 0, 50, 0, 500, 348, 11571, '2024-04-26 00:00:00', '人事部', '2024-04', 156, 190, 500, 300, 'FP202404000029', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (160, '2025-12-10 21:07:03', '10002', '张莉', 7000, 500, 286, 300, 50, 0, 100, 500, 216, 8495, '2024-04-27 00:00:00', '运营部', '2024-04', 752, 127, 500, 300, 'FP202404000030', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (161, '2025-12-10 21:07:03', '10003', '李斯', 7000, 500, 477, 300, 100, 50, 100, 0, 239, 7995, '2024-04-29 00:00:00', '财务部', '2024-04', 847, 175, 500, 300, 'FP202404000031', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (162, '2025-12-10 21:07:03', '10004', '刘康', 7000, 500, 452, 300, 50, 0, 0, 0, 241, 8545, '2024-04-28 00:00:00', '销售部', '2024-04', 117, 125, 500, 300, 'FP202404000032', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (163, '2025-12-10 21:07:03', '10005', '王坤', 7000, 500, 436, 300, 0, 50, 0, 500, 222, 8046, '2024-04-26 00:00:00', '技术部', '2024-04', 700, 172, 500, 300, 'FP202404000033', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (164, '2025-12-10 21:07:03', '10006', '张静怡', 7000, 500, 261, 300, 50, 50, 100, 500, 255, 7766, '2024-04-29 00:00:00', '后勤部', '2024-04', 337, 97, 500, 300, 'FP202404000034', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (165, '2025-12-10 21:07:03', '10007', '林文彦', 7000, 500, 325, 300, 50, 50, 100, 0, 226, 8431, '2024-04-27 00:00:00', '品控部', '2024-04', 687, 82, 500, 300, 'FP202404000035', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (166, '2025-12-10 21:07:03', '10008', '许梦恩', 7000, 500, 499, 300, 100, 50, 100, 500, 291, 8164, '2024-04-28 00:00:00', '客服部', '2024-04', 948, 31, 500, 300, 'FP202404000036', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (167, '2025-12-10 21:07:03', '20009', '龙家锐', 3000, 500, 484, 300, 0, 0, 100, 0, 118, 4543, '2024-04-27 00:00:00', '人事部', '2024-04', 354, 141, 500, 300, 'FP202404000037', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (168, '2025-12-10 21:07:03', '20010', '龚尧莞', 3000, 500, 342, 300, 0, 50, 0, 0, 139, 4826, '2024-04-28 00:00:00', '人事部', '2024-04', 523, 164, 500, 300, 'FP202404000038', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (169, '2025-12-10 21:07:03', '20011', '齐新燕', 4000, 500, 365, 300, 0, 50, 100, 0, 153, 4822, '2024-04-25 00:00:00', '人事部', '2024-04', 993, 124, 500, 300, 'FP202404000039', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (170, '2025-12-10 21:07:03', '20012', '车少飞', 5000, 500, 237, 300, 100, 0, 0, 0, 164, 5874, '2024-04-26 00:00:00', '人事部', '2024-04', 784, 32, 500, 300, 'FP202404000040', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (171, '2025-12-10 21:07:03', '20013', '龙家铸', 5000, 500, 339, 300, 100, 50, 0, 0, 218, 6199, '2024-04-27 00:00:00', '人事部', '2024-04', 296, 27, 500, 300, 'FP202404000041', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (172, '2025-12-10 21:07:03', '20014', '赖鸿华', 4000, 500, 440, 300, 50, 50, 0, 0, 217, 5226, '2024-04-28 00:00:00', '人事部', '2024-04', 281, 163, 500, 300, 'FP202404000042', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (173, '2025-12-10 21:07:03', '20015', '龙宣霖', 6000, 500, 275, 300, 100, 0, 100, 500, 241, 7334, '2024-04-27 00:00:00', '人事部', '2024-04', 909, 71, 500, 300, 'FP202404000043', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (174, '2025-12-10 21:07:03', '20016', '齐晓巍', 6000, 500, 220, 300, 0, 0, 100, 0, 253, 7013, '2024-04-30 00:00:00', '运营部', '2024-04', 720, 147, 500, 300, 'FP202404000044', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (175, '2025-12-10 21:07:03', '20017', '连俊勤', 3000, 500, 357, 300, 50, 0, 0, 0, 169, 4502, '2024-04-26 00:00:00', '运营部', '2024-04', 775, 60, 500, 300, 'FP202404000045', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (176, '2025-12-10 21:07:03', '20018', '齐明星', 4000, 500, 252, 300, 100, 0, 100, 0, 189, 5299, '2024-04-26 00:00:00', '运营部', '2024-04', 378, 49, 500, 300, 'FP202404000046', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (177, '2025-12-10 21:07:03', '20019', '黄相杰', 3000, 500, 227, 300, 100, 0, 100, 0, 138, 3826, '2024-04-29 00:00:00', '运营部', '2024-04', 227, 0, 500, 300, 'FP202404000047', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (178, '2025-12-10 21:07:03', '20020', '龚小虎', 5000, 500, 302, 300, 100, 0, 0, 500, 228, 6648, '2024-04-28 00:00:00', '运营部', '2024-04', 150, 19, 500, 300, 'FP202404000048', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (179, '2025-12-10 21:07:03', '20021', '连传杰', 4000, 500, 209, 300, 100, 0, 0, 0, 185, 6014, '2024-04-25 00:00:00', '运营部', '2024-04', 302, 29, 500, 300, 'FP202404000049', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (180, '2025-12-10 21:07:03', '20022', '龙川凤', 3000, 500, 447, 300, 100, 50, 100, 0, 98, 4376, '2024-04-28 00:00:00', '财务部', '2024-04', 640, 111, 500, 300, 'FP202404000050', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (181, '2025-12-10 21:07:03', '20023', '黄益泉', 4000, 500, 459, 300, 50, 50, 0, 0, 160, 5923, '2024-04-26 00:00:00', '财务部', '2024-04', 499, 175, 500, 300, 'FP202404000051', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (182, '2025-12-10 21:07:03', '20024', '黄益波', 3000, 500, 470, 300, 100, 50, 100, 0, 107, 5243, '2024-04-28 00:00:00', '财务部', '2024-04', 366, 26, 500, 300, 'FP202404000052', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (183, '2025-12-10 21:07:03', '20025', '米培燕', 5000, 500, 371, 300, 50, 50, 0, 0, 221, 5785, '2024-04-27 00:00:00', '销售部', '2024-04', 397, 113, 500, 300, 'FP202404000053', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (184, '2025-12-10 21:07:03', '20026', '连保健', 4000, 500, 394, 300, 50, 50, 0, 500, 157, 4925, '2024-04-28 00:00:00', '销售部', '2024-04', 696, 143, 500, 300, 'FP202404000054', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (185, '2025-12-10 21:07:03', '20027', '齐旺梅', 3000, 500, 347, 300, 0, 0, 100, 0, 94, 4285, '2024-04-25 00:00:00', '销售部', '2024-04', 456, 189, 500, 300, 'FP202404000055', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (186, '2025-12-10 21:07:03', '20028', '章小艾', 3000, 500, 313, 300, 0, 0, 0, 0, 135, 4577, '2024-04-25 00:00:00', '销售部', '2024-04', 300, 3, 500, 300, 'FP202404000056', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (187, '2025-12-10 21:07:03', '20029', '刘晨', 3000, 500, 255, 300, 100, 50, 100, 500, 107, 4073, '2024-04-28 00:00:00', '销售部', '2024-04', 625, 105, 500, 300, 'FP202404000057', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (188, '2025-12-10 21:07:03', '20030', '李德刚', 3000, 500, 431, 300, 0, 0, 0, 0, 172, 3729, '2024-04-30 00:00:00', '销售部', '2024-04', 527, 197, 500, 300, 'FP202404000058', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (189, '2025-12-10 21:07:03', '20031', '王小敏', 3000, 500, 309, 300, 100, 0, 0, 0, 108, 3694, '2024-04-30 00:00:00', '销售部', '2024-04', 74, 75, 500, 300, 'FP202404000059', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (190, '2025-12-10 21:07:03', '20032', '黄小琥', 3000, 500, 395, 300, 0, 50, 0, 500, 106, 4230, '2024-04-30 00:00:00', '销售部', '2024-04', 289, 91, 500, 300, 'FP202404000060', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (191, '2025-12-10 21:07:03', '20033', '张六红', 3000, 500, 328, 300, 100, 50, 0, 0, 168, 5083, '2024-04-29 00:00:00', '销售部', '2024-04', 997, 194, 500, 300, 'FP202404000061', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (192, '2025-12-10 21:07:03', '20034', '黄文望', 6000, 500, 462, 300, 50, 50, 100, 0, 225, 7649, '2024-04-25 00:00:00', '技术部', '2024-04', 227, 179, 500, 300, 'FP202404000062', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (193, '2025-12-10 21:07:03', '20035', '陆展博', 3000, 500, 444, 300, 50, 0, 0, 500, 144, 4493, '2024-04-29 00:00:00', '技术部', '2024-04', 935, 135, 500, 300, 'FP202404000063', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (194, '2025-12-10 21:07:03', '20036', '刘凯', 4000, 500, 375, 300, 100, 50, 100, 0, 134, 5005, '2024-04-28 00:00:00', '技术部', '2024-04', 762, 32, 500, 300, 'FP202404000064', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (195, '2025-12-10 21:07:03', '20037', '李杰', 3000, 500, 359, 300, 0, 0, 100, 500, 156, 3839, '2024-04-29 00:00:00', '技术部', '2024-04', 753, 101, 500, 300, 'FP202404000065', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (196, '2025-12-10 21:07:03', '20038', '张夏', 5000, 500, 281, 300, 100, 0, 0, 500, 188, 6620, '2024-04-30 00:00:00', '技术部', '2024-04', 132, 195, 500, 300, 'FP202404000066', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (197, '2025-12-10 21:07:03', '20039', '张梦', 3000, 500, 345, 300, 50, 0, 100, 0, 166, 4552, '2024-04-26 00:00:00', '技术部', '2024-04', 407, 45, 500, 300, 'FP202404000067', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (198, '2025-12-10 21:07:03', '20040', '吴若', 6000, 500, 473, 300, 100, 50, 100, 0, 255, 7103, '2024-04-28 00:00:00', '后勤部', '2024-04', 905, 158, 500, 300, 'FP202404000068', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (199, '2025-12-10 21:07:03', '20041', '吴雨霏', 3000, 500, 271, 300, 100, 0, 0, 500, 137, 4377, '2024-04-27 00:00:00', '后勤部', '2024-04', 422, 161, 500, 300, 'FP202404000069', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (200, '2025-12-10 21:07:03', '20042', '张山', 4000, 500, 432, 300, 50, 50, 0, 500, 184, 5693, '2024-04-29 00:00:00', '后勤部', '2024-04', 456, 30, 500, 300, 'FP202404000070', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (201, '2025-12-10 21:07:03', '20043', '张东八', 3000, 500, 318, 300, 50, 0, 100, 0, 127, 4523, '2024-04-29 00:00:00', '后勤部', '2024-04', 614, 147, 500, 300, 'FP202404000071', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (202, '2025-12-10 21:07:03', '20044', '陈春', 5000, 500, 456, 300, 0, 50, 0, 0, 169, 6414, '2024-04-28 00:00:00', '后勤部', '2024-04', 848, 65, 500, 300, 'FP202404000072', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (203, '2025-12-10 21:07:03', '20045', '陈飞翔', 3000, 500, 225, 300, 50, 50, 100, 500, 99, 4054, '2024-04-25 00:00:00', '后勤部', '2024-04', 676, 55, 500, 300, 'FP202404000073', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (204, '2025-12-10 21:07:03', '20046', '王大诺', 3000, 500, 304, 300, 100, 50, 100, 0, 134, 3952, '2024-04-28 00:00:00', '后勤部', '2024-04', 450, 68, 500, 300, 'FP202404000074', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (205, '2025-12-10 21:07:03', '20047', '王小菜', 3000, 500, 305, 300, 100, 50, 100, 500, 176, 4254, '2024-04-28 00:00:00', '后勤部', '2024-04', 786, 46, 500, 300, 'FP202404000075', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (206, '2025-12-10 21:07:03', '20048', '张佳佳', 6000, 500, 443, 300, 50, 0, 100, 0, 183, 6907, '2024-04-30 00:00:00', '品控部', '2024-04', 252, 93, 500, 300, 'FP202404000076', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (207, '2025-12-10 21:07:03', '20049', '张佳暖', 3000, 500, 371, 300, 50, 50, 100, 0, 167, 3477, '2024-04-25 00:00:00', '品控部', '2024-04', 289, 19, 500, 300, 'FP202404000077', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (208, '2025-12-10 21:07:03', '20050', '叶静漪', 4000, 500, 388, 300, 100, 0, 0, 0, 140, 5688, '2024-04-29 00:00:00', '品控部', '2024-04', 652, 14, 500, 300, 'FP202404000078', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (209, '2025-12-10 21:07:03', '20052', '陈俊铭', 3000, 500, 322, 300, 100, 50, 0, 0, 97, 3956, '2024-04-27 00:00:00', '品控部', '2024-04', 361, 157, 500, 300, 'FP202404000079', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (210, '2025-12-10 21:07:03', '20053', '胡宇文', 5000, 500, 459, 300, 100, 0, 100, 500, 198, 6121, '2024-04-29 00:00:00', '品控部', '2024-04', 928, 87, 500, 300, 'FP202404000080', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (211, '2025-12-10 21:07:03', '20054', '刘培', 6000, 500, 318, 300, 50, 0, 100, 500, 253, 7378, '2024-04-29 00:00:00', '客服部', '2024-04', 134, 74, 500, 300, 'FP202404000081', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (212, '2025-12-10 21:07:03', '20055', '李翰林', 3000, 500, 341, 300, 0, 50, 100, 0, 147, 5220, '2024-04-26 00:00:00', '客服部', '2024-04', 83, 102, 500, 300, 'FP202404000082', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (213, '2025-12-10 21:07:03', '20056', '杨蒙', 4000, 500, 294, 300, 0, 0, 0, 0, 121, 5203, '2024-04-30 00:00:00', '客服部', '2024-04', 120, 140, 500, 300, 'FP202404000083', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (214, '2025-12-10 21:07:03', '20057', '吕士奇', 3000, 500, 246, 300, 50, 50, 0, 0, 148, 4513, '2024-04-26 00:00:00', '客服部', '2024-04', 376, 183, 500, 300, 'FP202404000084', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (215, '2025-12-10 21:07:03', '90001', '小明', 3000, 500, 335, 300, 50, 0, 0, 500, 146, 3906, '2024-04-30 00:00:00', '物流部', '2024-04', 394, 52, 500, 300, 'FP202404009533', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (278, '2025-12-10 21:07:03', '20001', '张三', 3000, 500, 238, 300, 100, 50, 100, 0, 188, 4377, '2024-05-30 00:00:00', '人事部', '2024-05', 697, 142, 500, 300, 'FP202405000021', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (279, '2025-12-10 21:07:03', '20002', '王宝泉', 4000, 500, 338, 300, 0, 50, 0, 0, 175, 5715, '2024-05-29 00:00:00', '运营部', '2024-05', 502, 4, 500, 300, 'FP202405000022', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (280, '2025-12-10 21:07:03', '20003', '李华祥', 3000, 500, 380, 300, 100, 50, 100, 0, 98, 4827, '2024-05-29 00:00:00', '财务部', '2024-05', 865, 21, 500, 300, 'FP202405000023', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (281, '2025-12-10 21:07:03', '20004', '张猛', 5000, 500, 483, 300, 50, 0, 100, 0, 198, 6344, '2024-05-26 00:00:00', '销售部', '2024-05', 451, 54, 500, 300, 'FP202405000024', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (282, '2025-12-10 21:07:03', '20005', '张萌', 4000, 500, 200, 300, 0, 50, 0, 0, 134, 5359, '2024-05-25 00:00:00', '技术部', '2024-05', 399, 139, 500, 300, 'FP202405000025', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (283, '2025-12-10 21:07:03', '20006', '刘泽涛', 3000, 500, 287, 300, 50, 50, 100, 0, 126, 4010, '2024-05-30 00:00:00', '后勤部', '2024-05', 914, 132, 500, 300, 'FP202405000026', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (284, '2025-12-10 21:07:03', '20007', '李华', 6000, 500, 371, 300, 100, 50, 100, 500, 200, 8071, '2024-05-26 00:00:00', '品控部', '2024-05', 336, 28, 500, 300, 'FP202405000027', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (285, '2025-12-10 21:07:03', '20008', '李德馨', 6000, 500, 409, 300, 0, 0, 0, 0, 237, 6904, '2024-05-25 00:00:00', '客服部', '2024-05', 540, 100, 500, 300, 'FP202405000028', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (286, '2025-12-10 21:07:03', '10001', '李明', 10000, 500, 468, 300, 100, 0, 100, 500, 363, 11268, '2024-05-28 00:00:00', '人事部', '2024-05', 85, 90, 500, 300, 'FP202405000029', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (287, '2025-12-10 21:07:03', '10002', '张莉', 7000, 500, 201, 300, 50, 0, 100, 0, 269, 8336, '2024-05-28 00:00:00', '运营部', '2024-05', 22, 95, 500, 300, 'FP202405000030', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (288, '2025-12-10 21:07:03', '10003', '李斯', 7000, 500, 293, 300, 0, 50, 0, 0, 265, 8155, '2024-05-29 00:00:00', '财务部', '2024-05', 900, 55, 500, 300, 'FP202405000031', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (289, '2025-12-10 21:07:03', '10004', '刘康', 7000, 500, 403, 300, 50, 50, 0, 0, 222, 8404, '2024-05-27 00:00:00', '销售部', '2024-05', 521, 58, 500, 300, 'FP202405000032', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (290, '2025-12-10 21:07:03', '10005', '王坤', 7000, 500, 471, 300, 50, 50, 100, 0, 263, 9157, '2024-05-30 00:00:00', '技术部', '2024-05', 836, 50, 500, 300, 'FP202405000033', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (291, '2025-12-10 21:07:03', '10006', '张静怡', 7000, 500, 427, 300, 0, 50, 0, 0, 273, 8815, '2024-05-27 00:00:00', '后勤部', '2024-05', 485, 63, 500, 300, 'FP202405000034', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (292, '2025-12-10 21:07:03', '10007', '林文彦', 7000, 500, 242, 300, 100, 0, 0, 0, 257, 8320, '2024-05-26 00:00:00', '品控部', '2024-05', 135, 146, 500, 300, 'FP202405000035', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (293, '2025-12-10 21:07:03', '10008', '许梦恩', 7000, 500, 273, 300, 0, 0, 100, 0, 282, 7989, '2024-05-26 00:00:00', '客服部', '2024-05', 484, 123, 500, 300, 'FP202405000036', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (294, '2025-12-10 21:07:03', '20009', '龙家锐', 3000, 500, 390, 300, 0, 50, 100, 0, 173, 4315, '2024-05-30 00:00:00', '人事部', '2024-05', 580, 25, 500, 300, 'FP202405000037', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (295, '2025-12-10 21:07:03', '20010', '龚尧莞', 3000, 500, 467, 300, 0, 50, 0, 0, 104, 4921, '2024-05-26 00:00:00', '人事部', '2024-05', 614, 60, 500, 300, 'FP202405000038', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (296, '2025-12-10 21:07:03', '20011', '齐新燕', 4000, 500, 401, 300, 50, 0, 100, 0, 131, 5252, '2024-05-27 00:00:00', '人事部', '2024-05', 603, 122, 500, 300, 'FP202405000039', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (297, '2025-12-10 21:07:03', '20012', '车少飞', 5000, 500, 271, 300, 50, 0, 100, 500, 192, 6259, '2024-05-28 00:00:00', '人事部', '2024-05', 632, 128, 500, 300, 'FP202405000040', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (298, '2025-12-10 21:07:03', '20013', '龙家铸', 5000, 500, 293, 300, 50, 0, 0, 0, 234, 5951, '2024-05-26 00:00:00', '人事部', '2024-05', 670, 93, 500, 300, 'FP202405000041', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (299, '2025-12-10 21:07:03', '20014', '赖鸿华', 4000, 500, 299, 300, 0, 0, 0, 0, 165, 5423, '2024-05-27 00:00:00', '人事部', '2024-05', 11, 4, 500, 300, 'FP202405000042', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (300, '2025-12-10 21:07:03', '20015', '龙宣霖', 6000, 500, 227, 300, 50, 50, 100, 500, 207, 6902, '2024-05-26 00:00:00', '人事部', '2024-05', 652, 56, 500, 300, 'FP202405000043', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (301, '2025-12-10 21:07:03', '20016', '齐晓巍', 6000, 500, 333, 300, 50, 50, 100, 500, 231, 6889, '2024-05-28 00:00:00', '运营部', '2024-05', 120, 187, 500, 300, 'FP202405000044', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (302, '2025-12-10 21:07:03', '20017', '连俊勤', 3000, 500, 297, 300, 100, 0, 0, 0, 128, 4257, '2024-05-26 00:00:00', '运营部', '2024-05', 400, 48, 500, 300, 'FP202405000045', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (303, '2025-12-10 21:07:03', '20018', '齐明星', 4000, 500, 200, 300, 0, 0, 0, 500, 174, 5620, '2024-05-30 00:00:00', '运营部', '2024-05', 277, 92, 500, 300, 'FP202405000046', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (304, '2025-12-10 21:07:03', '20019', '黄相杰', 3000, 500, 345, 300, 0, 50, 100, 0, 164, 4217, '2024-05-25 00:00:00', '运营部', '2024-05', 78, 38, 500, 300, 'FP202405000047', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (305, '2025-12-10 21:07:03', '20020', '龚小虎', 5000, 500, 417, 300, 0, 0, 0, 0, 193, 6176, '2024-05-26 00:00:00', '运营部', '2024-05', 627, 99, 500, 300, 'FP202405000048', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (306, '2025-12-10 21:07:03', '20021', '连传杰', 4000, 500, 379, 300, 50, 50, 0, 0, 196, 5597, '2024-05-29 00:00:00', '运营部', '2024-05', 506, 43, 500, 300, 'FP202405000049', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (307, '2025-12-10 21:07:03', '20022', '龙川凤', 3000, 500, 369, 300, 0, 0, 0, 500, 123, 4290, '2024-05-30 00:00:00', '财务部', '2024-05', 467, 95, 500, 300, 'FP202405000050', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (308, '2025-12-10 21:07:03', '20023', '黄益泉', 4000, 500, 496, 300, 50, 50, 0, 0, 131, 5852, '2024-05-28 00:00:00', '财务部', '2024-05', 681, 165, 500, 300, 'FP202405000051', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (309, '2025-12-10 21:07:03', '20024', '黄益波', 3000, 500, 227, 300, 100, 50, 0, 500, 118, 4586, '2024-05-29 00:00:00', '财务部', '2024-05', 750, 60, 500, 300, 'FP202405000052', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (310, '2025-12-10 21:07:03', '20025', '米培燕', 5000, 500, 277, 300, 50, 0, 100, 500, 242, 6014, '2024-05-25 00:00:00', '销售部', '2024-05', 342, 125, 500, 300, 'FP202405000053', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (311, '2025-12-10 21:07:03', '20026', '连保健', 4000, 500, 232, 300, 50, 50, 100, 0, 155, 5596, '2024-05-26 00:00:00', '销售部', '2024-05', 458, 70, 500, 300, 'FP202405000054', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (312, '2025-12-10 21:07:03', '20027', '齐旺梅', 3000, 500, 314, 300, 100, 0, 0, 0, 181, 4712, '2024-05-30 00:00:00', '销售部', '2024-05', 336, 152, 500, 300, 'FP202405000055', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (313, '2025-12-10 21:07:03', '20028', '章小艾', 3000, 500, 442, 300, 100, 0, 0, 500, 143, 5125, '2024-05-29 00:00:00', '销售部', '2024-05', 333, 44, 500, 300, 'FP202405000056', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (314, '2025-12-10 21:07:03', '20029', '刘晨', 3000, 500, 231, 300, 100, 0, 0, 0, 137, 3816, '2024-05-27 00:00:00', '销售部', '2024-05', 528, 82, 500, 300, 'FP202405000057', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (315, '2025-12-10 21:07:03', '20030', '李德刚', 3000, 500, 345, 300, 0, 0, 100, 0, 136, 4347, '2024-05-27 00:00:00', '销售部', '2024-05', 476, 183, 500, 300, 'FP202405000058', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (316, '2025-12-10 21:07:03', '20031', '王小敏', 3000, 500, 250, 300, 0, 50, 0, 500, 175, 4567, '2024-05-30 00:00:00', '销售部', '2024-05', 808, 13, 500, 300, 'FP202405000059', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (317, '2025-12-10 21:07:03', '20032', '黄小琥', 3000, 500, 472, 300, 50, 50, 100, 0, 119, 4586, '2024-05-26 00:00:00', '销售部', '2024-05', 163, 187, 500, 300, 'FP202405000060', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (318, '2025-12-10 21:07:03', '20033', '张六红', 3000, 500, 255, 300, 0, 0, 100, 0, 158, 5052, '2024-05-26 00:00:00', '销售部', '2024-05', 396, 14, 500, 300, 'FP202405000061', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (319, '2025-12-10 21:07:03', '20034', '黄文望', 6000, 500, 250, 300, 50, 50, 0, 500, 183, 7021, '2024-05-25 00:00:00', '技术部', '2024-05', 771, 165, 500, 300, 'FP202405000062', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (320, '2025-12-10 21:07:03', '20035', '陆展博', 3000, 500, 449, 300, 100, 50, 0, 500, 109, 4969, '2024-05-28 00:00:00', '技术部', '2024-05', 191, 38, 500, 300, 'FP202405000063', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (321, '2025-12-10 21:07:03', '20036', '刘凯', 4000, 500, 316, 300, 50, 50, 0, 0, 180, 4664, '2024-05-25 00:00:00', '技术部', '2024-05', 852, 185, 500, 300, 'FP202405000064', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (322, '2025-12-10 21:07:03', '20037', '李杰', 3000, 500, 223, 300, 50, 50, 0, 0, 160, 4021, '2024-05-26 00:00:00', '技术部', '2024-05', 957, 2, 500, 300, 'FP202405000065', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (323, '2025-12-10 21:07:03', '20038', '张夏', 5000, 500, 253, 300, 100, 50, 0, 500, 184, 6861, '2024-05-27 00:00:00', '技术部', '2024-05', 246, 32, 500, 300, 'FP202405000066', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (324, '2025-12-10 21:07:03', '20039', '张梦', 3000, 500, 219, 300, 100, 0, 100, 0, 107, 5218, '2024-05-27 00:00:00', '技术部', '2024-05', 8, 161, 500, 300, 'FP202405000067', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (325, '2025-12-10 21:07:03', '20040', '吴若', 6000, 500, 203, 300, 50, 0, 100, 500, 272, 8053, '2024-05-27 00:00:00', '后勤部', '2024-05', 796, 182, 500, 300, 'FP202405000068', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (326, '2025-12-10 21:07:03', '20041', '吴雨霏', 3000, 500, 249, 300, 0, 50, 100, 0, 94, 4421, '2024-05-27 00:00:00', '后勤部', '2024-05', 275, 30, 500, 300, 'FP202405000069', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (327, '2025-12-10 21:07:03', '20042', '张山', 4000, 500, 482, 300, 0, 0, 0, 0, 132, 5268, '2024-05-25 00:00:00', '后勤部', '2024-05', 295, 32, 500, 300, 'FP202405000070', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (328, '2025-12-10 21:07:03', '20043', '张东八', 3000, 500, 474, 300, 0, 50, 0, 0, 154, 5000, '2024-05-29 00:00:00', '后勤部', '2024-05', 626, 139, 500, 300, 'FP202405000071', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (329, '2025-12-10 21:07:03', '20044', '陈春', 5000, 500, 378, 300, 100, 50, 100, 0, 203, 6316, '2024-05-25 00:00:00', '后勤部', '2024-05', 690, 33, 500, 300, 'FP202405000072', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (330, '2025-12-10 21:07:03', '20045', '陈飞翔', 3000, 500, 428, 300, 0, 0, 0, 500, 155, 3610, '2024-05-30 00:00:00', '后勤部', '2024-05', 120, 176, 500, 300, 'FP202405000073', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (331, '2025-12-10 21:07:03', '20046', '王大诺', 3000, 500, 217, 300, 50, 0, 0, 0, 93, 3963, '2024-05-30 00:00:00', '后勤部', '2024-05', 98, 180, 500, 300, 'FP202405000074', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (332, '2025-12-10 21:07:03', '20047', '王小菜', 3000, 500, 263, 300, 50, 0, 100, 0, 132, 4860, '2024-05-30 00:00:00', '后勤部', '2024-05', 902, 155, 500, 300, 'FP202405000075', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (333, '2025-12-10 21:07:03', '20048', '张佳佳', 6000, 500, 250, 300, 50, 0, 100, 0, 238, 7133, '2024-05-25 00:00:00', '品控部', '2024-05', 937, 41, 500, 300, 'FP202405000076', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (334, '2025-12-10 21:07:03', '20049', '张佳暖', 3000, 500, 265, 300, 50, 50, 0, 500, 126, 5050, '2024-05-26 00:00:00', '品控部', '2024-05', 576, 36, 500, 300, 'FP202405000077', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (335, '2025-12-10 21:07:03', '20050', '叶静漪', 4000, 500, 255, 300, 50, 0, 100, 0, 156, 5411, '2024-05-26 00:00:00', '品控部', '2024-05', 268, 80, 500, 300, 'FP202405000078', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (336, '2025-12-10 21:07:03', '20052', '陈俊铭', 3000, 500, 258, 300, 100, 0, 0, 0, 109, 4557, '2024-05-30 00:00:00', '品控部', '2024-05', 432, 80, 500, 300, 'FP202405000079', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (337, '2025-12-10 21:07:03', '20053', '胡宇文', 5000, 500, 411, 300, 0, 0, 0, 0, 175, 5786, '2024-05-26 00:00:00', '品控部', '2024-05', 629, 111, 500, 300, 'FP202405000080', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (338, '2025-12-10 21:07:03', '20054', '刘培', 6000, 500, 473, 300, 100, 50, 100, 500, 232, 7804, '2024-05-27 00:00:00', '客服部', '2024-05', 186, 135, 500, 300, 'FP202405000081', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (339, '2025-12-10 21:07:03', '20055', '李翰林', 3000, 500, 445, 300, 0, 50, 0, 500, 126, 4276, '2024-05-29 00:00:00', '客服部', '2024-05', 830, 180, 500, 300, 'FP202405000082', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (340, '2025-12-10 21:07:03', '20056', '杨蒙', 4000, 500, 207, 300, 50, 0, 100, 500, 193, 4960, '2024-05-25 00:00:00', '客服部', '2024-05', 406, 145, 500, 300, 'FP202405000083', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (341, '2025-12-10 21:07:03', '20057', '吕士奇', 3000, 500, 324, 300, 100, 0, 0, 0, 158, 3726, '2024-05-27 00:00:00', '客服部', '2024-05', 589, 178, 500, 300, 'FP202405000084', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (342, '2025-12-10 21:07:03', '90001', '小明', 3000, 500, 406, 300, 100, 50, 100, 500, 154, 3998, '2024-05-28 00:00:00', '物流部', '2024-05', 634, 110, 500, 300, 'FP202405009533', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (405, '2025-12-10 21:07:03', '20001', '张三', 3000, 500, 458, 300, 50, 50, 0, 0, 134, 4146, '2024-06-26 00:00:00', '人事部', '2024-06', 597, 9, 500, 300, 'FP202406000021', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (406, '2025-12-10 21:07:03', '20002', '王宝泉', 4000, 500, 336, 300, 0, 0, 100, 0, 147, 5375, '2024-06-27 00:00:00', '运营部', '2024-06', 733, 76, 500, 300, 'FP202406000022', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (407, '2025-12-10 21:07:03', '20003', '李华祥', 3000, 500, 411, 300, 50, 50, 100, 0, 115, 4787, '2024-06-26 00:00:00', '财务部', '2024-06', 180, 4, 500, 300, 'FP202406000023', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (408, '2025-12-10 21:07:03', '20004', '张猛', 5000, 500, 371, 300, 100, 0, 100, 0, 200, 6508, '2024-06-30 00:00:00', '销售部', '2024-06', 48, 109, 500, 300, 'FP202406000024', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (409, '2025-12-10 21:07:03', '20005', '张萌', 4000, 500, 375, 300, 0, 50, 100, 0, 208, 5856, '2024-06-29 00:00:00', '技术部', '2024-06', 781, 122, 500, 300, 'FP202406000025', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (410, '2025-12-10 21:07:03', '20006', '刘泽涛', 3000, 500, 414, 300, 100, 50, 0, 0, 162, 4333, '2024-06-26 00:00:00', '后勤部', '2024-06', 494, 118, 500, 300, 'FP202406000026', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (411, '2025-12-10 21:07:03', '20007', '李华', 6000, 500, 345, 300, 50, 50, 100, 0, 221, 7061, '2024-06-26 00:00:00', '品控部', '2024-06', 899, 163, 500, 300, 'FP202406000027', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (412, '2025-12-10 21:07:03', '20008', '李德馨', 6000, 500, 319, 300, 50, 0, 100, 0, 247, 7088, '2024-06-27 00:00:00', '客服部', '2024-06', 160, 97, 500, 300, 'FP202406000028', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (413, '2025-12-10 21:07:03', '10001', '李明', 10000, 500, 485, 300, 0, 50, 0, 500, 396, 10748, '2024-06-30 00:00:00', '人事部', '2024-06', 150, 22, 500, 300, 'FP202406000029', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (414, '2025-12-10 21:07:03', '10002', '张莉', 7000, 500, 233, 300, 0, 50, 0, 0, 295, 8031, '2024-06-27 00:00:00', '运营部', '2024-06', 656, 21, 500, 300, 'FP202406000030', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (415, '2025-12-10 21:07:03', '10003', '李斯', 7000, 500, 372, 300, 50, 0, 0, 0, 279, 7950, '2024-06-25 00:00:00', '财务部', '2024-06', 14, 134, 500, 300, 'FP202406000031', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (416, '2025-12-10 21:07:03', '10004', '刘康', 7000, 500, 297, 300, 50, 0, 0, 0, 249, 7807, '2024-06-30 00:00:00', '销售部', '2024-06', 192, 196, 500, 300, 'FP202406000032', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (417, '2025-12-10 21:07:03', '10005', '王坤', 7000, 500, 298, 300, 100, 0, 0, 500, 295, 8227, '2024-06-27 00:00:00', '技术部', '2024-06', 626, 146, 500, 300, 'FP202406000033', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (418, '2025-12-10 21:07:03', '10006', '张静怡', 7000, 500, 437, 300, 100, 0, 100, 0, 264, 8483, '2024-06-28 00:00:00', '后勤部', '2024-06', 492, 125, 500, 300, 'FP202406000034', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (419, '2025-12-10 21:07:03', '10007', '林文彦', 7000, 500, 400, 300, 50, 0, 100, 0, 219, 8438, '2024-06-27 00:00:00', '品控部', '2024-06', 422, 162, 500, 300, 'FP202406000035', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (420, '2025-12-10 21:07:03', '10008', '许梦恩', 7000, 500, 441, 300, 50, 50, 100, 0, 268, 8428, '2024-06-25 00:00:00', '客服部', '2024-06', 450, 4, 500, 300, 'FP202406000036', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (421, '2025-12-10 21:07:03', '20009', '龙家锐', 3000, 500, 431, 300, 100, 50, 100, 500, 155, 4226, '2024-06-28 00:00:00', '人事部', '2024-06', 266, 122, 500, 300, 'FP202406000037', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (422, '2025-12-10 21:07:03', '20010', '龚尧莞', 3000, 500, 278, 300, 50, 50, 0, 0, 132, 3804, '2024-06-25 00:00:00', '人事部', '2024-06', 114, 59, 500, 300, 'FP202406000038', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (423, '2025-12-10 21:07:03', '20011', '齐新燕', 4000, 500, 245, 300, 100, 50, 100, 0, 213, 4876, '2024-06-29 00:00:00', '人事部', '2024-06', 408, 194, 500, 300, 'FP202406000039', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (424, '2025-12-10 21:07:03', '20012', '车少飞', 5000, 500, 392, 300, 0, 50, 100, 0, 151, 6159, '2024-06-30 00:00:00', '人事部', '2024-06', 433, 104, 500, 300, 'FP202406000040', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (425, '2025-12-10 21:07:03', '20013', '龙家铸', 5000, 500, 290, 300, 100, 50, 0, 0, 169, 6630, '2024-06-29 00:00:00', '人事部', '2024-06', 658, 185, 500, 300, 'FP202406000041', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (426, '2025-12-10 21:07:03', '20014', '赖鸿华', 4000, 500, 395, 300, 50, 0, 100, 500, 162, 4690, '2024-06-25 00:00:00', '人事部', '2024-06', 340, 131, 500, 300, 'FP202406000042', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (427, '2025-12-10 21:07:03', '20015', '龙宣霖', 6000, 500, 275, 300, 0, 50, 100, 0, 272, 6920, '2024-06-27 00:00:00', '人事部', '2024-06', 847, 168, 500, 300, 'FP202406000043', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (428, '2025-12-10 21:07:03', '20016', '齐晓巍', 6000, 500, 399, 300, 100, 50, 100, 0, 212, 7214, '2024-06-25 00:00:00', '运营部', '2024-06', 98, 23, 500, 300, 'FP202406000044', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (429, '2025-12-10 21:07:03', '20017', '连俊勤', 3000, 500, 288, 300, 0, 50, 0, 0, 183, 4048, '2024-06-29 00:00:00', '运营部', '2024-06', 961, 145, 500, 300, 'FP202406000045', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (430, '2025-12-10 21:07:03', '20018', '齐明星', 4000, 500, 429, 300, 50, 50, 0, 500, 162, 4530, '2024-06-30 00:00:00', '运营部', '2024-06', 841, 85, 500, 300, 'FP202406000046', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (431, '2025-12-10 21:07:03', '20019', '黄相杰', 3000, 500, 384, 300, 100, 0, 0, 500, 166, 4416, '2024-06-29 00:00:00', '运营部', '2024-06', 856, 31, 500, 300, 'FP202406000047', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (432, '2025-12-10 21:07:03', '20020', '龚小虎', 5000, 500, 264, 300, 50, 0, 0, 0, 226, 6021, '2024-06-26 00:00:00', '运营部', '2024-06', 603, 59, 500, 300, 'FP202406000048', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (433, '2025-12-10 21:07:03', '20021', '连传杰', 4000, 500, 403, 300, 50, 0, 100, 500, 196, 5303, '2024-06-25 00:00:00', '运营部', '2024-06', 603, 192, 500, 300, 'FP202406000049', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (434, '2025-12-10 21:07:03', '20022', '龙川凤', 3000, 500, 202, 300, 0, 50, 0, 500, 171, 4513, '2024-06-26 00:00:00', '财务部', '2024-06', 398, 59, 500, 300, 'FP202406000050', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (435, '2025-12-10 21:07:03', '20023', '黄益泉', 4000, 500, 287, 300, 50, 50, 0, 500, 131, 5801, '2024-06-27 00:00:00', '财务部', '2024-06', 540, 62, 500, 300, 'FP202406000051', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (436, '2025-12-10 21:07:03', '20024', '黄益波', 3000, 500, 481, 300, 100, 50, 0, 0, 172, 4155, '2024-06-30 00:00:00', '财务部', '2024-06', 839, 116, 500, 300, 'FP202406000052', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (437, '2025-12-10 21:07:03', '20025', '米培燕', 5000, 500, 315, 300, 0, 50, 0, 0, 169, 6776, '2024-06-27 00:00:00', '销售部', '2024-06', 425, 144, 500, 300, 'FP202406000053', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (438, '2025-12-10 21:07:03', '20026', '连保健', 4000, 500, 297, 300, 50, 0, 0, 0, 199, 5281, '2024-06-26 00:00:00', '销售部', '2024-06', 84, 125, 500, 300, 'FP202406000054', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (439, '2025-12-10 21:07:03', '20027', '齐旺梅', 3000, 500, 467, 300, 50, 0, 0, 0, 116, 4526, '2024-06-30 00:00:00', '销售部', '2024-06', 739, 193, 500, 300, 'FP202406000055', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (440, '2025-12-10 21:07:03', '20028', '章小艾', 3000, 500, 388, 300, 0, 0, 100, 0, 107, 3901, '2024-06-27 00:00:00', '销售部', '2024-06', 144, 100, 500, 300, 'FP202406000056', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (441, '2025-12-10 21:07:03', '20029', '刘晨', 3000, 500, 221, 300, 100, 0, 100, 0, 179, 3721, '2024-06-28 00:00:00', '销售部', '2024-06', 140, 148, 500, 300, 'FP202406000057', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (442, '2025-12-10 21:07:03', '20030', '李德刚', 3000, 500, 287, 300, 0, 0, 100, 0, 144, 3707, '2024-06-28 00:00:00', '销售部', '2024-06', 638, 49, 500, 300, 'FP202406000058', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (443, '2025-12-10 21:07:03', '20031', '王小敏', 3000, 500, 295, 300, 100, 0, 0, 500, 173, 3671, '2024-06-29 00:00:00', '销售部', '2024-06', 597, 102, 500, 300, 'FP202406000059', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (444, '2025-12-10 21:07:03', '20032', '黄小琥', 3000, 500, 430, 300, 0, 0, 0, 0, 186, 4148, '2024-06-28 00:00:00', '销售部', '2024-06', 451, 104, 500, 300, 'FP202406000060', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (445, '2025-12-10 21:07:03', '20033', '张六红', 3000, 500, 277, 300, 100, 50, 0, 0, 106, 3803, '2024-06-25 00:00:00', '销售部', '2024-06', 372, 106, 500, 300, 'FP202406000061', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (446, '2025-12-10 21:07:03', '20034', '黄文望', 6000, 500, 364, 300, 0, 0, 100, 500, 244, 6618, '2024-06-28 00:00:00', '技术部', '2024-06', 500, 151, 500, 300, 'FP202406000062', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (447, '2025-12-10 21:07:03', '20035', '陆展博', 3000, 500, 282, 300, 0, 50, 0, 0, 133, 4319, '2024-06-29 00:00:00', '技术部', '2024-06', 94, 90, 500, 300, 'FP202406000063', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (448, '2025-12-10 21:07:03', '20036', '刘凯', 4000, 500, 495, 300, 50, 50, 100, 500, 186, 4780, '2024-06-25 00:00:00', '技术部', '2024-06', 60, 47, 500, 300, 'FP202406000064', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (449, '2025-12-10 21:07:03', '20037', '李杰', 3000, 500, 202, 300, 0, 50, 0, 500, 146, 4793, '2024-06-26 00:00:00', '技术部', '2024-06', 461, 114, 500, 300, 'FP202406000065', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (450, '2025-12-10 21:07:03', '20038', '张夏', 5000, 500, 340, 300, 50, 50, 100, 0, 197, 5616, '2024-06-25 00:00:00', '技术部', '2024-06', 199, 144, 500, 300, 'FP202406000066', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (451, '2025-12-10 21:07:03', '20039', '张梦', 3000, 500, 205, 300, 100, 50, 100, 0, 164, 4529, '2024-06-27 00:00:00', '技术部', '2024-06', 137, 114, 500, 300, 'FP202406000067', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (452, '2025-12-10 21:07:03', '20040', '吴若', 6000, 500, 337, 300, 50, 0, 100, 500, 277, 7050, '2024-06-27 00:00:00', '后勤部', '2024-06', 401, 164, 500, 300, 'FP202406000068', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (453, '2025-12-10 21:07:03', '20041', '吴雨霏', 3000, 500, 468, 300, 0, 0, 0, 0, 182, 4106, '2024-06-25 00:00:00', '后勤部', '2024-06', 619, 154, 500, 300, 'FP202406000069', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (454, '2025-12-10 21:07:03', '20042', '张山', 4000, 500, 498, 300, 50, 0, 100, 500, 146, 5415, '2024-06-29 00:00:00', '后勤部', '2024-06', 728, 98, 500, 300, 'FP202406000070', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (455, '2025-12-10 21:07:03', '20043', '张东八', 3000, 500, 284, 300, 100, 50, 0, 500, 187, 4367, '2024-06-25 00:00:00', '后勤部', '2024-06', 60, 18, 500, 300, 'FP202406000071', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (456, '2025-12-10 21:07:03', '20044', '陈春', 5000, 500, 283, 300, 0, 50, 0, 500, 210, 7070, '2024-06-26 00:00:00', '后勤部', '2024-06', 720, 169, 500, 300, 'FP202406000072', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (457, '2025-12-10 21:07:03', '20045', '陈飞翔', 3000, 500, 221, 300, 100, 50, 100, 0, 111, 5004, '2024-06-27 00:00:00', '后勤部', '2024-06', 874, 194, 500, 300, 'FP202406000073', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (458, '2025-12-10 21:07:03', '20046', '王大诺', 3000, 500, 273, 300, 0, 50, 100, 500, 140, 4313, '2024-06-27 00:00:00', '后勤部', '2024-06', 740, 74, 500, 300, 'FP202406000074', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (459, '2025-12-10 21:07:03', '20047', '王小菜', 3000, 500, 394, 300, 0, 50, 100, 500, 92, 4178, '2024-06-25 00:00:00', '后勤部', '2024-06', 438, 177, 500, 300, 'FP202406000075', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (460, '2025-12-10 21:07:03', '20048', '张佳佳', 6000, 500, 239, 300, 100, 50, 100, 500, 269, 7416, '2024-06-25 00:00:00', '品控部', '2024-06', 715, 43, 500, 300, 'FP202406000076', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (461, '2025-12-10 21:07:03', '20049', '张佳暖', 3000, 500, 482, 300, 0, 0, 100, 0, 181, 3935, '2024-06-27 00:00:00', '品控部', '2024-06', 523, 38, 500, 300, 'FP202406000077', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (462, '2025-12-10 21:07:03', '20050', '叶静漪', 4000, 500, 319, 300, 50, 50, 0, 500, 147, 5045, '2024-06-26 00:00:00', '品控部', '2024-06', 248, 50, 500, 300, 'FP202406000078', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (463, '2025-12-10 21:07:03', '20052', '陈俊铭', 3000, 500, 354, 300, 100, 50, 0, 0, 171, 4900, '2024-06-29 00:00:00', '品控部', '2024-06', 920, 81, 500, 300, 'FP202406000079', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (464, '2025-12-10 21:07:03', '20053', '胡宇文', 5000, 500, 281, 300, 0, 50, 0, 0, 157, 6140, '2024-06-29 00:00:00', '品控部', '2024-06', 776, 148, 500, 300, 'FP202406000080', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (465, '2025-12-10 21:07:03', '20054', '刘培', 6000, 500, 312, 300, 50, 0, 100, 500, 197, 7758, '2024-06-28 00:00:00', '客服部', '2024-06', 661, 68, 500, 300, 'FP202406000081', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (466, '2025-12-10 21:07:03', '20055', '李翰林', 3000, 500, 416, 300, 50, 50, 100, 0, 165, 4140, '2024-06-27 00:00:00', '客服部', '2024-06', 628, 163, 500, 300, 'FP202406000082', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (467, '2025-12-10 21:07:03', '20056', '杨蒙', 4000, 500, 263, 300, 50, 0, 100, 0, 218, 5305, '2024-06-27 00:00:00', '客服部', '2024-06', 379, 95, 500, 300, 'FP202406000083', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (468, '2025-12-10 21:07:03', '20057', '吕士奇', 3000, 500, 273, 300, 100, 0, 100, 0, 152, 3718, '2024-06-25 00:00:00', '客服部', '2024-06', 653, 32, 500, 300, 'FP202406000084', NULL, 0.00);
INSERT INTO `gongzixinxi` VALUES (469, '2025-12-10 21:07:03', '90001', '小明', 3000, 500, 457, 300, 100, 0, 100, 0, 100, 4340, '2024-06-25 00:00:00', '物流部', '2024-06', 277, 28, 500, 300, 'FP202406009533', NULL, 0.00);

-- ----------------------------
-- Table structure for jiangchengxinxi
-- ----------------------------
DROP TABLE IF EXISTS `jiangchengxinxi`;
CREATE TABLE `jiangchengxinxi`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '部门',
  `jiangchengleixing` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '奖惩类型',
  `fabushijian` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `jiangchengneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '奖惩内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '奖惩信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of jiangchengxinxi
-- ----------------------------
INSERT INTO `jiangchengxinxi` VALUES (101, '2024-03-06 17:49:21', '20001', '张三', '人事部', '奖励', '2024-03-06 17:49:21', '奖惩内容1');
INSERT INTO `jiangchengxinxi` VALUES (102, '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '奖励', '2024-03-06 17:49:21', '奖惩内容2');
INSERT INTO `jiangchengxinxi` VALUES (103, '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '奖励', '2024-03-06 17:49:21', '奖惩内容3');
INSERT INTO `jiangchengxinxi` VALUES (104, '2024-03-06 17:49:21', '20004', '张猛', '销售部', '奖励', '2024-03-06 17:49:21', '奖惩内容4');
INSERT INTO `jiangchengxinxi` VALUES (105, '2024-03-06 17:49:21', '20005', '张萌', '技术部', '惩罚', '2024-03-06 17:49:21', '<p>奖惩内容5</p>');
INSERT INTO `jiangchengxinxi` VALUES (106, '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '奖励', '2024-03-06 17:49:21', '奖惩内容6');
INSERT INTO `jiangchengxinxi` VALUES (107, '2024-03-06 17:49:21', '20007', '李华', '品控部', '奖励', '2024-03-06 17:49:21', '奖惩内容7');
INSERT INTO `jiangchengxinxi` VALUES (108, '2024-03-06 17:49:21', '20008', '李德馨', '客服部', '惩罚', '2024-03-06 17:49:21', '<p>奖惩内容8</p>');
INSERT INTO `jiangchengxinxi` VALUES (109, '2024-04-21 10:37:19', '20010', '龚尧莞', '人事部', '奖励', '2024-04-21 10:37:11', '');

-- ----------------------------
-- Table structure for kaohefangan
-- ----------------------------
DROP TABLE IF EXISTS `kaohefangan`;
CREATE TABLE `kaohefangan`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '方案ID（主键）',
  `fang_an_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '方案名称',
  `kaohe_cycle` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '考核周期（月度/季度/年度）',
  `apply_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '适用范围',
  `kpi_indicators` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'KPI指标（JSON格式）',
  `grade_standard` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '等级标准',
  `creator_id` bigint NULL DEFAULT NULL COMMENT '创建人ID（关联yuangong表）',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '方案状态（1=启用，0=禁用）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_kaohe_cycle`(`kaohe_cycle` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '考核方案表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of kaohefangan
-- ----------------------------
INSERT INTO `kaohefangan` VALUES (1, '技术岗季度考核方案', '季度', '技术部所有员工', '[{\"指标\":\"代码质量\",\"权重\":0.4},{\"指标\":\"任务完成率\",\"权重\":0.3},{\"指标\":\"团队协作\",\"权重\":0.3}]', '{\"优秀\":\"≥90\",\"良好\":\"80-89\",\"及格\":\"60-79\",\"不及格\":\"<60\"}', 33, 1, '2025-12-10 20:55:59', '2025-12-10 20:55:59');
INSERT INTO `kaohefangan` VALUES (2, '销售岗月度考核方案', '月度', '销售部所有员工', '[{\"指标\":\"销售额达成率\",\"权重\":0.5},{\"指标\":\"客户满意度\",\"权重\":0.3},{\"指标\":\"新客户开发\",\"权重\":0.2}]', '{\"优秀\":\"≥100%\",\"良好\":\"90-99%\",\"及格\":\"80-89%\",\"不及格\":\"<80%\"}', 32, 1, '2025-12-10 20:55:59', '2025-12-10 20:55:59');
INSERT INTO `kaohefangan` VALUES (3, '管理岗年度考核方案', '年度', '主管及以上', '[{\"指标\":\"团队目标达成\",\"权重\":0.4},{\"指标\":\"人才培养\",\"权重\":0.3},{\"指标\":\"跨部门协作\",\"weight\":0.3}]', '{\"优秀\":\"≥90分\",\"良好\":\"80-89\",\"及格\":\"60-79\",\"不及格\":\"<60\"}', 29, 1, '2025-12-10 20:55:59', '2025-12-10 20:55:59');

-- ----------------------------
-- Table structure for kaoqinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `kaoqinxinxi`;
CREATE TABLE `kaoqinxinxi`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '部门',
  `chuqinshijian` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '出勤时间',
  `qingjiatianshu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '请假天数',
  `pingshijiaban` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '平时加班',
  `zhoumojiaban` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '周末加班',
  `jiejiarijiaban` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '节假日加班',
  `chidaocishu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '迟到次数',
  `zaotuicishu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '早退次数',
  `queqintianshu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '缺勤天数',
  `chuchatianshu` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '出差天数',
  `dengjishijian` datetime NULL DEFAULT NULL COMMENT '登记时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 477 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '考勤信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of kaoqinxinxi
-- ----------------------------
INSERT INTO `kaoqinxinxi` VALUES (51, '2024-03-06 17:49:21', '20001', '张三', '人事部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (52, '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (53, '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (54, '2024-03-06 17:49:21', '20004', '张猛', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (55, '2024-03-06 17:49:21', '20005', '张萌', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (56, '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (57, '2024-03-06 17:49:21', '20007', '李华', '品控部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (58, '2024-03-06 17:49:21', '20008', '李德馨', '客服部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (59, '2024-04-18 12:16:56', '10001', '李明', '人事部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (60, '2024-04-18 12:16:57', '10002', '张莉', '运营部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (61, '2024-04-18 12:16:57', '10003', '李斯', '财务部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (62, '2024-04-18 12:16:57', '10004', '刘康', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (63, '2024-04-18 12:16:58', '10005', '王坤', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (64, '2024-04-18 12:16:58', '10006', '张静怡', '后勤部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (65, '2024-04-18 12:16:58', '10007', '林文彦', '品控部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (66, '2024-04-18 12:16:59', '10008', '许梦恩', '客服部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (67, '2024-04-18 12:16:59', '20009', '龙家锐', '人事部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (68, '2024-04-18 12:16:59', '20010', '龚尧莞', '人事部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (69, '2024-04-18 12:17:00', '20011', '齐新燕', '人事部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (70, '2024-04-18 12:17:00', '20012', '车少飞', '人事部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (71, '2024-04-18 12:17:00', '20013', '龙家铸', '人事部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (72, '2024-04-18 12:17:00', '20014', '赖鸿华', '人事部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (73, '2024-04-18 12:17:01', '20015', '龙宣霖', '人事部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (74, '2024-04-18 12:17:01', '20016', '齐晓巍', '运营部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (75, '2024-04-18 12:17:01', '20017', '连俊勤', '运营部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (76, '2024-04-18 12:17:01', '20018', '齐明星', '运营部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (77, '2024-04-18 12:17:01', '20019', '黄相杰', '运营部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (78, '2024-04-18 12:17:02', '20020', '龚小虎', '运营部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (79, '2024-04-18 12:17:02', '20021', '连传杰', '运营部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (80, '2024-04-18 12:17:02', '20022', '龙川凤', '财务部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (81, '2024-04-18 12:17:03', '20023', '黄益泉', '财务部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (82, '2024-04-18 12:17:03', '20024', '黄益波', '财务部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (83, '2024-04-18 12:17:03', '20025', '米培燕', '销售部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (84, '2024-04-18 12:17:03', '20026', '连保健', '销售部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (85, '2024-04-18 12:17:04', '20027', '齐旺梅', '销售部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (86, '2024-04-18 12:17:04', '20028', '章小艾', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (87, '2024-04-18 12:17:04', '20029', '刘晨', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (88, '2024-04-18 12:17:04', '20030', '李德刚', '销售部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (89, '2024-04-18 12:17:05', '20031', '王小敏', '销售部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (90, '2024-04-18 12:17:05', '20032', '黄小琥', '销售部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (91, '2024-04-18 12:17:05', '20033', '张六红', '销售部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (92, '2024-04-18 12:17:05', '20034', '黄文望', '技术部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (93, '2024-04-18 12:17:05', '20035', '陆展博', '技术部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (94, '2024-04-18 12:17:06', '20036', '刘凯', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (95, '2024-04-18 12:17:06', '20037', '李杰', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (96, '2024-04-18 12:17:06', '20038', '张夏', '技术部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (97, '2024-04-18 12:17:06', '20039', '张梦', '技术部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (98, '2024-04-18 12:17:07', '20040', '吴若', '后勤部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (99, '2024-04-18 12:17:07', '20041', '吴雨霏', '后勤部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (100, '2024-04-18 12:17:07', '20042', '张山', '后勤部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (101, '2024-04-18 12:17:07', '20043', '张东八', '后勤部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (102, '2024-04-18 12:17:07', '20044', '陈春', '后勤部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (103, '2024-04-18 12:17:08', '20045', '陈飞翔', '后勤部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (104, '2024-04-18 12:17:08', '20046', '王大诺', '后勤部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (105, '2024-04-18 12:17:08', '20047', '王小菜', '后勤部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (106, '2024-04-18 12:17:08', '20048', '张佳佳', '品控部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (107, '2024-04-18 12:17:09', '20049', '张佳暖', '品控部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (108, '2024-04-18 12:17:09', '20050', '叶静漪', '品控部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (109, '2024-04-18 12:17:09', '20052', '陈俊铭', '品控部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (110, '2024-04-18 12:17:09', '20053', '胡宇文', '品控部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (111, '2024-04-18 12:17:13', '20054', '刘培', '客服部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (112, '2024-04-18 12:17:13', '20055', '李翰林', '客服部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (113, '2024-04-18 12:17:13', '20056', '杨蒙', '客服部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (114, '2024-04-18 12:17:13', '20057', '吕士奇', '客服部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES (115, '2025-12-10 21:04:27', '20001', '张三', '人事部', '21', '1', '3', '2', '0', '1', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (116, '2025-12-10 21:04:27', '20001', '张三', '人事部', '22', '0', '2', '1', '0', '0', '1', '0', '2', '2024-05-31 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (117, '2025-12-10 21:04:27', '20001', '张三', '人事部', '20', '2', '1', '0', '1', '2', '0', '0', '0', '2024-06-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (118, '2025-12-10 21:06:53', '20001', '张三', '人事部', '22', '2', '3', '1', '0', '0', '0', '0', '3', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (119, '2025-12-10 21:06:53', '20002', '王宝泉', '运营部', '21', '1', '3', '2', '1', '2', '1', '0', '2', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (120, '2025-12-10 21:06:53', '20003', '李华祥', '财务部', '21', '1', '5', '2', '0', '0', '1', '0', '1', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (121, '2025-12-10 21:06:53', '20004', '张猛', '销售部', '21', '0', '5', '2', '0', '2', '0', '0', '4', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (122, '2025-12-10 21:06:53', '20005', '张萌', '技术部', '22', '2', '5', '0', '1', '0', '0', '0', '0', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (123, '2025-12-10 21:06:53', '20006', '刘泽涛', '后勤部', '20', '2', '2', '0', '0', '1', '1', '0', '0', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (124, '2025-12-10 21:06:53', '20007', '李华', '品控部', '21', '0', '4', '1', '1', '0', '0', '0', '0', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (125, '2025-12-10 21:06:53', '20008', '李德馨', '客服部', '22', '0', '0', '0', '1', '2', '0', '0', '4', '2024-04-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (126, '2025-12-10 21:06:53', '10001', '李明', '人事部', '21', '1', '1', '2', '1', '0', '1', '0', '0', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (127, '2025-12-10 21:06:53', '10002', '张莉', '运营部', '20', '2', '5', '1', '0', '0', '0', '0', '0', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (128, '2025-12-10 21:06:53', '10003', '李斯', '财务部', '22', '1', '3', '2', '1', '0', '1', '0', '3', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (129, '2025-12-10 21:06:53', '10004', '刘康', '销售部', '20', '2', '3', '0', '1', '0', '0', '0', '4', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (130, '2025-12-10 21:06:53', '10005', '王坤', '技术部', '21', '0', '5', '2', '1', '1', '1', '0', '1', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (131, '2025-12-10 21:06:53', '10006', '张静怡', '后勤部', '21', '2', '5', '1', '1', '1', '0', '0', '2', '2024-04-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (132, '2025-12-10 21:06:53', '10007', '林文彦', '品控部', '21', '0', '4', '2', '1', '2', '1', '0', '2', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (133, '2025-12-10 21:06:53', '10008', '许梦恩', '客服部', '22', '1', '2', '0', '0', '2', '0', '0', '3', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (134, '2025-12-10 21:06:53', '20009', '龙家锐', '人事部', '22', '2', '2', '1', '0', '1', '0', '0', '2', '2024-04-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (135, '2025-12-10 21:06:53', '20010', '龚尧莞', '人事部', '20', '1', '2', '0', '1', '0', '0', '0', '2', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (136, '2025-12-10 21:06:53', '20011', '齐新燕', '人事部', '20', '2', '2', '0', '1', '2', '0', '0', '3', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (137, '2025-12-10 21:06:53', '20012', '车少飞', '人事部', '21', '0', '4', '1', '1', '2', '0', '0', '2', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (138, '2025-12-10 21:06:53', '20013', '龙家铸', '人事部', '20', '0', '0', '2', '1', '2', '1', '0', '0', '2024-04-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (139, '2025-12-10 21:06:53', '20014', '赖鸿华', '人事部', '21', '2', '5', '0', '1', '1', '1', '0', '3', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (140, '2025-12-10 21:06:53', '20015', '龙宣霖', '人事部', '21', '2', '1', '2', '1', '2', '1', '0', '2', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (141, '2025-12-10 21:06:53', '20016', '齐晓巍', '运营部', '22', '0', '1', '1', '0', '2', '1', '0', '1', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (142, '2025-12-10 21:06:53', '20017', '连俊勤', '运营部', '20', '1', '3', '1', '1', '2', '1', '0', '1', '2024-04-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (143, '2025-12-10 21:06:53', '20018', '齐明星', '运营部', '21', '1', '2', '1', '1', '2', '1', '0', '0', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (144, '2025-12-10 21:06:53', '20019', '黄相杰', '运营部', '21', '1', '2', '2', '1', '0', '0', '0', '4', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (145, '2025-12-10 21:06:53', '20020', '龚小虎', '运营部', '22', '1', '2', '0', '1', '2', '1', '0', '1', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (146, '2025-12-10 21:06:53', '20021', '连传杰', '运营部', '22', '1', '1', '2', '1', '2', '0', '0', '4', '2024-04-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (147, '2025-12-10 21:06:53', '20022', '龙川凤', '财务部', '22', '0', '5', '2', '1', '0', '0', '0', '3', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (148, '2025-12-10 21:06:53', '20023', '黄益泉', '财务部', '22', '2', '4', '2', '1', '2', '1', '0', '4', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (149, '2025-12-10 21:06:53', '20024', '黄益波', '财务部', '21', '0', '2', '0', '1', '2', '1', '0', '2', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (150, '2025-12-10 21:06:53', '20025', '米培燕', '销售部', '20', '2', '4', '0', '0', '0', '0', '0', '3', '2024-04-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (151, '2025-12-10 21:06:53', '20026', '连保健', '销售部', '21', '0', '1', '2', '1', '2', '0', '0', '2', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (152, '2025-12-10 21:06:53', '20027', '齐旺梅', '销售部', '21', '0', '0', '0', '1', '1', '0', '0', '2', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (153, '2025-12-10 21:06:53', '20028', '章小艾', '销售部', '22', '1', '2', '2', '1', '0', '0', '0', '0', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (154, '2025-12-10 21:06:53', '20029', '刘晨', '销售部', '22', '0', '4', '2', '0', '0', '1', '0', '2', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (155, '2025-12-10 21:06:53', '20030', '李德刚', '销售部', '22', '1', '0', '2', '0', '2', '1', '0', '0', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (156, '2025-12-10 21:06:53', '20031', '王小敏', '销售部', '21', '2', '0', '0', '0', '1', '0', '0', '1', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (157, '2025-12-10 21:06:53', '20032', '黄小琥', '销售部', '22', '1', '2', '1', '0', '1', '0', '0', '1', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (158, '2025-12-10 21:06:53', '20033', '张六红', '销售部', '21', '0', '2', '0', '1', '0', '0', '0', '2', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (159, '2025-12-10 21:06:53', '20034', '黄文望', '技术部', '21', '0', '0', '2', '0', '2', '0', '0', '0', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (160, '2025-12-10 21:06:53', '20035', '陆展博', '技术部', '22', '2', '0', '2', '0', '0', '0', '0', '2', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (161, '2025-12-10 21:06:53', '20036', '刘凯', '技术部', '22', '2', '4', '0', '1', '2', '1', '0', '3', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (162, '2025-12-10 21:06:53', '20037', '李杰', '技术部', '22', '1', '4', '0', '0', '1', '0', '0', '2', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (163, '2025-12-10 21:06:53', '20038', '张夏', '技术部', '20', '0', '1', '1', '0', '0', '0', '0', '4', '2024-04-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (164, '2025-12-10 21:06:53', '20039', '张梦', '技术部', '22', '1', '0', '2', '1', '0', '0', '0', '3', '2024-04-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (165, '2025-12-10 21:06:53', '20040', '吴若', '后勤部', '21', '1', '4', '1', '1', '0', '0', '0', '3', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (166, '2025-12-10 21:06:53', '20041', '吴雨霏', '后勤部', '20', '2', '0', '0', '0', '2', '1', '0', '1', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (167, '2025-12-10 21:06:53', '20042', '张山', '后勤部', '22', '1', '5', '1', '1', '2', '1', '0', '3', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (168, '2025-12-10 21:06:53', '20043', '张东八', '后勤部', '21', '0', '0', '1', '1', '0', '1', '0', '3', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (169, '2025-12-10 21:06:53', '20044', '陈春', '后勤部', '22', '1', '2', '0', '1', '2', '1', '0', '3', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (170, '2025-12-10 21:06:53', '20045', '陈飞翔', '后勤部', '21', '1', '0', '2', '1', '0', '1', '0', '4', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (171, '2025-12-10 21:06:53', '20046', '王大诺', '后勤部', '21', '0', '1', '0', '0', '1', '0', '0', '0', '2024-04-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (172, '2025-12-10 21:06:53', '20047', '王小菜', '后勤部', '22', '2', '4', '1', '1', '0', '0', '0', '4', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (173, '2025-12-10 21:06:53', '20048', '张佳佳', '品控部', '22', '0', '5', '1', '1', '1', '0', '0', '2', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (174, '2025-12-10 21:06:53', '20049', '张佳暖', '品控部', '20', '0', '4', '2', '0', '0', '1', '0', '1', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (175, '2025-12-10 21:06:53', '20050', '叶静漪', '品控部', '20', '1', '3', '0', '1', '1', '1', '0', '2', '2024-04-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (176, '2025-12-10 21:06:53', '20052', '陈俊铭', '品控部', '22', '1', '5', '0', '1', '2', '1', '0', '1', '2024-04-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (177, '2025-12-10 21:06:53', '20053', '胡宇文', '品控部', '21', '0', '3', '0', '1', '1', '0', '0', '2', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (178, '2025-12-10 21:06:53', '20054', '刘培', '客服部', '20', '1', '2', '1', '0', '2', '1', '0', '2', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (179, '2025-12-10 21:06:53', '20055', '李翰林', '客服部', '20', '2', '2', '2', '0', '1', '1', '0', '1', '2024-04-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (180, '2025-12-10 21:06:53', '20056', '杨蒙', '客服部', '21', '2', '1', '0', '1', '1', '1', '0', '3', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (181, '2025-12-10 21:06:53', '20057', '吕士奇', '客服部', '22', '2', '1', '1', '0', '0', '0', '0', '2', '2024-04-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (182, '2025-12-10 21:06:53', '90001', '小明', '物流部', '22', '1', '0', '0', '1', '1', '1', '0', '1', '2024-04-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (245, '2025-12-10 21:06:53', '20001', '张三', '人事部', '20', '0', '3', '1', '0', '1', '1', '0', '3', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (246, '2025-12-10 21:06:53', '20002', '王宝泉', '运营部', '20', '1', '5', '2', '0', '2', '1', '0', '2', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (247, '2025-12-10 21:06:53', '20003', '李华祥', '财务部', '20', '2', '2', '1', '1', '0', '0', '0', '4', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (248, '2025-12-10 21:06:53', '20004', '张猛', '销售部', '22', '2', '1', '2', '1', '0', '0', '0', '1', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (249, '2025-12-10 21:06:53', '20005', '张萌', '技术部', '21', '0', '5', '2', '1', '1', '0', '0', '0', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (250, '2025-12-10 21:06:53', '20006', '刘泽涛', '后勤部', '21', '0', '3', '2', '0', '1', '1', '0', '4', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (251, '2025-12-10 21:06:53', '20007', '李华', '品控部', '22', '0', '1', '0', '0', '0', '0', '0', '3', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (252, '2025-12-10 21:06:53', '20008', '李德馨', '客服部', '21', '0', '5', '2', '0', '2', '1', '0', '2', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (253, '2025-12-10 21:06:53', '10001', '李明', '人事部', '20', '1', '4', '2', '0', '0', '0', '0', '2', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (254, '2025-12-10 21:06:53', '10002', '张莉', '运营部', '21', '0', '1', '2', '1', '1', '1', '0', '0', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (255, '2025-12-10 21:06:53', '10003', '李斯', '财务部', '22', '2', '2', '0', '0', '2', '1', '0', '3', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (256, '2025-12-10 21:06:53', '10004', '刘康', '销售部', '20', '0', '4', '2', '1', '1', '0', '0', '0', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (257, '2025-12-10 21:06:53', '10005', '王坤', '技术部', '22', '2', '3', '0', '1', '1', '1', '0', '1', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (258, '2025-12-10 21:06:53', '10006', '张静怡', '后勤部', '21', '1', '4', '0', '1', '0', '1', '0', '4', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (259, '2025-12-10 21:06:53', '10007', '林文彦', '品控部', '21', '0', '4', '0', '1', '0', '0', '0', '1', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (260, '2025-12-10 21:06:53', '10008', '许梦恩', '客服部', '20', '0', '5', '0', '1', '0', '0', '0', '2', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (261, '2025-12-10 21:06:53', '20009', '龙家锐', '人事部', '21', '1', '5', '2', '1', '1', '0', '0', '4', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (262, '2025-12-10 21:06:53', '20010', '龚尧莞', '人事部', '22', '1', '3', '0', '0', '0', '0', '0', '3', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (263, '2025-12-10 21:06:53', '20011', '齐新燕', '人事部', '21', '0', '3', '1', '1', '0', '0', '0', '3', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (264, '2025-12-10 21:06:53', '20012', '车少飞', '人事部', '22', '1', '3', '2', '1', '1', '0', '0', '4', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (265, '2025-12-10 21:06:53', '20013', '龙家铸', '人事部', '22', '0', '2', '1', '0', '1', '1', '0', '1', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (266, '2025-12-10 21:06:53', '20014', '赖鸿华', '人事部', '22', '2', '3', '1', '1', '2', '1', '0', '1', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (267, '2025-12-10 21:06:53', '20015', '龙宣霖', '人事部', '20', '1', '4', '0', '1', '2', '0', '0', '0', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (268, '2025-12-10 21:06:53', '20016', '齐晓巍', '运营部', '21', '0', '4', '0', '0', '2', '0', '0', '1', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (269, '2025-12-10 21:06:53', '20017', '连俊勤', '运营部', '20', '2', '0', '0', '0', '0', '0', '0', '0', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (270, '2025-12-10 21:06:53', '20018', '齐明星', '运营部', '21', '1', '0', '1', '0', '2', '0', '0', '4', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (271, '2025-12-10 21:06:53', '20019', '黄相杰', '运营部', '22', '2', '0', '2', '1', '2', '0', '0', '0', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (272, '2025-12-10 21:06:53', '20020', '龚小虎', '运营部', '22', '0', '4', '0', '0', '0', '1', '0', '3', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (273, '2025-12-10 21:06:53', '20021', '连传杰', '运营部', '22', '1', '3', '2', '0', '1', '0', '0', '3', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (274, '2025-12-10 21:06:53', '20022', '龙川凤', '财务部', '22', '2', '1', '2', '1', '2', '1', '0', '0', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (275, '2025-12-10 21:06:53', '20023', '黄益泉', '财务部', '20', '0', '2', '0', '0', '2', '1', '0', '2', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (276, '2025-12-10 21:06:53', '20024', '黄益波', '财务部', '21', '0', '5', '1', '1', '1', '1', '0', '1', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (277, '2025-12-10 21:06:53', '20025', '米培燕', '销售部', '21', '1', '3', '1', '0', '2', '0', '0', '3', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (278, '2025-12-10 21:06:53', '20026', '连保健', '销售部', '20', '1', '5', '1', '1', '2', '1', '0', '0', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (279, '2025-12-10 21:06:53', '20027', '齐旺梅', '销售部', '20', '2', '0', '2', '1', '2', '0', '0', '2', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (280, '2025-12-10 21:06:53', '20028', '章小艾', '销售部', '22', '2', '1', '0', '1', '2', '0', '0', '1', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (281, '2025-12-10 21:06:53', '20029', '刘晨', '销售部', '22', '2', '2', '0', '0', '1', '1', '0', '3', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (282, '2025-12-10 21:06:53', '20030', '李德刚', '销售部', '21', '1', '3', '1', '1', '1', '1', '0', '1', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (283, '2025-12-10 21:06:53', '20031', '王小敏', '销售部', '22', '0', '5', '2', '0', '2', '0', '0', '0', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (284, '2025-12-10 21:06:53', '20032', '黄小琥', '销售部', '20', '2', '4', '2', '1', '1', '1', '0', '0', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (285, '2025-12-10 21:06:53', '20033', '张六红', '销售部', '22', '0', '5', '1', '0', '1', '1', '0', '3', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (286, '2025-12-10 21:06:53', '20034', '黄文望', '技术部', '22', '2', '4', '2', '0', '2', '0', '0', '3', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (287, '2025-12-10 21:06:53', '20035', '陆展博', '技术部', '22', '2', '5', '1', '1', '2', '1', '0', '4', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (288, '2025-12-10 21:06:53', '20036', '刘凯', '技术部', '20', '0', '3', '2', '1', '1', '0', '0', '1', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (289, '2025-12-10 21:06:53', '20037', '李杰', '技术部', '21', '2', '2', '2', '1', '2', '0', '0', '3', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (290, '2025-12-10 21:06:53', '20038', '张夏', '技术部', '22', '1', '4', '0', '1', '2', '1', '0', '2', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (291, '2025-12-10 21:06:53', '20039', '张梦', '技术部', '20', '1', '1', '1', '1', '0', '0', '0', '4', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (292, '2025-12-10 21:06:53', '20040', '吴若', '后勤部', '21', '1', '5', '0', '0', '0', '1', '0', '2', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (293, '2025-12-10 21:06:53', '20041', '吴雨霏', '后勤部', '22', '2', '5', '0', '1', '2', '0', '0', '2', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (294, '2025-12-10 21:06:53', '20042', '张山', '后勤部', '20', '2', '4', '2', '0', '0', '0', '0', '3', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (295, '2025-12-10 21:06:53', '20043', '张东八', '后勤部', '22', '1', '5', '0', '0', '1', '0', '0', '1', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (296, '2025-12-10 21:06:53', '20044', '陈春', '后勤部', '22', '1', '5', '2', '1', '0', '1', '0', '4', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (297, '2025-12-10 21:06:53', '20045', '陈飞翔', '后勤部', '22', '0', '1', '2', '1', '0', '1', '0', '2', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (298, '2025-12-10 21:06:53', '20046', '王大诺', '后勤部', '21', '1', '2', '0', '1', '2', '1', '0', '3', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (299, '2025-12-10 21:06:53', '20047', '王小菜', '后勤部', '21', '0', '3', '0', '0', '2', '1', '0', '4', '2024-05-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (300, '2025-12-10 21:06:53', '20048', '张佳佳', '品控部', '22', '0', '0', '2', '0', '1', '0', '0', '0', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (301, '2025-12-10 21:06:53', '20049', '张佳暖', '品控部', '22', '2', '4', '2', '1', '0', '0', '0', '4', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (302, '2025-12-10 21:06:53', '20050', '叶静漪', '品控部', '21', '2', '4', '2', '1', '2', '1', '0', '4', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (303, '2025-12-10 21:06:53', '20052', '陈俊铭', '品控部', '21', '0', '1', '0', '0', '2', '0', '0', '2', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (304, '2025-12-10 21:06:53', '20053', '胡宇文', '品控部', '22', '2', '2', '0', '0', '1', '1', '0', '0', '2024-05-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (305, '2025-12-10 21:06:53', '20054', '刘培', '客服部', '21', '1', '2', '2', '1', '1', '0', '0', '2', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (306, '2025-12-10 21:06:53', '20055', '李翰林', '客服部', '21', '0', '5', '1', '0', '2', '0', '0', '3', '2024-05-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (307, '2025-12-10 21:06:53', '20056', '杨蒙', '客服部', '20', '1', '3', '0', '1', '1', '1', '0', '3', '2024-05-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (308, '2025-12-10 21:06:53', '20057', '吕士奇', '客服部', '21', '0', '4', '2', '0', '0', '1', '0', '2', '2024-05-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (309, '2025-12-10 21:06:53', '90001', '小明', '物流部', '21', '0', '0', '1', '1', '0', '0', '0', '3', '2024-05-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (372, '2025-12-10 21:06:53', '20001', '张三', '人事部', '20', '2', '2', '2', '1', '1', '0', '0', '3', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (373, '2025-12-10 21:06:53', '20002', '王宝泉', '运营部', '21', '0', '3', '1', '0', '0', '0', '0', '3', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (374, '2025-12-10 21:06:53', '20003', '李华祥', '财务部', '20', '2', '5', '2', '1', '0', '0', '0', '1', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (375, '2025-12-10 21:06:53', '20004', '张猛', '销售部', '20', '1', '4', '2', '1', '2', '0', '0', '1', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (376, '2025-12-10 21:06:53', '20005', '张萌', '技术部', '20', '2', '3', '1', '0', '0', '0', '0', '3', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (377, '2025-12-10 21:06:53', '20006', '刘泽涛', '后勤部', '20', '2', '5', '0', '0', '1', '1', '0', '1', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (378, '2025-12-10 21:06:53', '20007', '李华', '品控部', '21', '1', '2', '0', '0', '1', '0', '0', '4', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (379, '2025-12-10 21:06:53', '20008', '李德馨', '客服部', '22', '1', '2', '1', '1', '1', '0', '0', '4', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (380, '2025-12-10 21:06:53', '10001', '李明', '人事部', '20', '0', '2', '0', '1', '2', '0', '0', '1', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (381, '2025-12-10 21:06:53', '10002', '张莉', '运营部', '22', '2', '3', '1', '1', '1', '0', '0', '2', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (382, '2025-12-10 21:06:53', '10003', '李斯', '财务部', '22', '0', '5', '2', '0', '2', '0', '0', '3', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (383, '2025-12-10 21:06:53', '10004', '刘康', '销售部', '21', '2', '4', '2', '0', '0', '1', '0', '3', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (384, '2025-12-10 21:06:53', '10005', '王坤', '技术部', '21', '0', '0', '1', '0', '2', '0', '0', '1', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (385, '2025-12-10 21:06:53', '10006', '张静怡', '后勤部', '20', '2', '4', '0', '0', '1', '0', '0', '1', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (386, '2025-12-10 21:06:53', '10007', '林文彦', '品控部', '20', '2', '1', '2', '1', '2', '1', '0', '0', '2024-06-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (387, '2025-12-10 21:06:53', '10008', '许梦恩', '客服部', '21', '2', '2', '1', '0', '1', '1', '0', '1', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (388, '2025-12-10 21:06:53', '20009', '龙家锐', '人事部', '22', '0', '0', '2', '1', '0', '0', '0', '0', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (389, '2025-12-10 21:06:53', '20010', '龚尧莞', '人事部', '22', '2', '3', '2', '1', '0', '1', '0', '0', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (390, '2025-12-10 21:06:53', '20011', '齐新燕', '人事部', '22', '1', '3', '0', '1', '2', '0', '0', '4', '2024-06-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (391, '2025-12-10 21:06:53', '20012', '车少飞', '人事部', '22', '1', '2', '0', '1', '1', '0', '0', '4', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (392, '2025-12-10 21:06:53', '20013', '龙家铸', '人事部', '21', '1', '0', '2', '1', '0', '1', '0', '3', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (393, '2025-12-10 21:06:53', '20014', '赖鸿华', '人事部', '20', '1', '1', '0', '0', '2', '1', '0', '3', '2024-06-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (394, '2025-12-10 21:06:53', '20015', '龙宣霖', '人事部', '22', '2', '4', '1', '1', '0', '1', '0', '2', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (395, '2025-12-10 21:06:53', '20016', '齐晓巍', '运营部', '20', '0', '2', '1', '1', '2', '1', '0', '0', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (396, '2025-12-10 21:06:53', '20017', '连俊勤', '运营部', '21', '0', '0', '1', '0', '0', '1', '0', '4', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (397, '2025-12-10 21:06:53', '20018', '齐明星', '运营部', '20', '0', '4', '1', '0', '2', '1', '0', '2', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (398, '2025-12-10 21:06:53', '20019', '黄相杰', '运营部', '20', '0', '1', '0', '0', '2', '0', '0', '4', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (399, '2025-12-10 21:06:53', '20020', '龚小虎', '运营部', '20', '1', '0', '0', '1', '2', '1', '0', '4', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (400, '2025-12-10 21:06:53', '20021', '连传杰', '运营部', '21', '1', '5', '1', '1', '2', '1', '0', '4', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (401, '2025-12-10 21:06:53', '20022', '龙川凤', '财务部', '21', '1', '3', '2', '1', '0', '0', '0', '0', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (402, '2025-12-10 21:06:53', '20023', '黄益泉', '财务部', '21', '1', '4', '2', '1', '1', '0', '0', '4', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (403, '2025-12-10 21:06:53', '20024', '黄益波', '财务部', '22', '0', '0', '0', '0', '0', '0', '0', '1', '2024-06-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (404, '2025-12-10 21:06:53', '20025', '米培燕', '销售部', '20', '2', '5', '1', '0', '2', '1', '0', '3', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (405, '2025-12-10 21:06:53', '20026', '连保健', '销售部', '22', '0', '1', '1', '1', '1', '1', '0', '4', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (406, '2025-12-10 21:06:53', '20027', '齐旺梅', '销售部', '21', '2', '4', '0', '1', '1', '1', '0', '1', '2024-06-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (407, '2025-12-10 21:06:53', '20028', '章小艾', '销售部', '20', '1', '4', '0', '1', '1', '0', '0', '1', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (408, '2025-12-10 21:06:53', '20029', '刘晨', '销售部', '22', '2', '2', '1', '1', '2', '0', '0', '2', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (409, '2025-12-10 21:06:53', '20030', '李德刚', '销售部', '20', '0', '5', '1', '0', '0', '1', '0', '4', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (410, '2025-12-10 21:06:53', '20031', '王小敏', '销售部', '22', '0', '3', '1', '0', '2', '0', '0', '1', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (411, '2025-12-10 21:06:53', '20032', '黄小琥', '销售部', '20', '0', '3', '1', '1', '2', '1', '0', '1', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (412, '2025-12-10 21:06:53', '20033', '张六红', '销售部', '20', '1', '3', '0', '0', '2', '1', '0', '4', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (413, '2025-12-10 21:06:53', '20034', '黄文望', '技术部', '22', '1', '1', '0', '0', '1', '0', '0', '2', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (414, '2025-12-10 21:06:53', '20035', '陆展博', '技术部', '20', '2', '5', '1', '1', '2', '1', '0', '2', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (415, '2025-12-10 21:06:53', '20036', '刘凯', '技术部', '20', '1', '1', '0', '1', '2', '0', '0', '3', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (416, '2025-12-10 21:06:53', '20037', '李杰', '技术部', '22', '1', '2', '2', '1', '2', '1', '0', '4', '2024-06-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (417, '2025-12-10 21:06:53', '20038', '张夏', '技术部', '20', '0', '3', '0', '1', '2', '0', '0', '0', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (418, '2025-12-10 21:06:53', '20039', '张梦', '技术部', '22', '0', '2', '1', '1', '1', '0', '0', '4', '2024-06-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (419, '2025-12-10 21:06:53', '20040', '吴若', '后勤部', '21', '2', '3', '2', '1', '0', '1', '0', '0', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (420, '2025-12-10 21:06:53', '20041', '吴雨霏', '后勤部', '20', '0', '2', '2', '0', '1', '0', '0', '4', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (421, '2025-12-10 21:06:53', '20042', '张山', '后勤部', '20', '0', '5', '1', '1', '0', '0', '0', '2', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (422, '2025-12-10 21:06:53', '20043', '张东八', '后勤部', '22', '0', '5', '2', '0', '2', '0', '0', '0', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (423, '2025-12-10 21:06:53', '20044', '陈春', '后勤部', '22', '2', '2', '2', '0', '1', '1', '0', '2', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (424, '2025-12-10 21:06:53', '20045', '陈飞翔', '后勤部', '20', '2', '4', '2', '1', '0', '0', '0', '1', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (425, '2025-12-10 21:06:53', '20046', '王大诺', '后勤部', '22', '2', '0', '2', '0', '0', '1', '0', '2', '2024-06-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (426, '2025-12-10 21:06:53', '20047', '王小菜', '后勤部', '22', '2', '0', '0', '1', '1', '1', '0', '1', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (427, '2025-12-10 21:06:53', '20048', '张佳佳', '品控部', '20', '2', '1', '1', '1', '1', '1', '0', '3', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (428, '2025-12-10 21:06:53', '20049', '张佳暖', '品控部', '22', '2', '3', '1', '0', '2', '1', '0', '2', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (429, '2025-12-10 21:06:53', '20050', '叶静漪', '品控部', '22', '1', '3', '1', '0', '2', '0', '0', '1', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (430, '2025-12-10 21:06:53', '20052', '陈俊铭', '品控部', '20', '2', '5', '2', '1', '2', '1', '0', '0', '2024-06-29 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (431, '2025-12-10 21:06:53', '20053', '胡宇文', '品控部', '21', '1', '3', '0', '0', '0', '1', '0', '4', '2024-06-26 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (432, '2025-12-10 21:06:53', '20054', '刘培', '客服部', '20', '2', '4', '2', '1', '1', '1', '0', '1', '2024-06-27 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (433, '2025-12-10 21:06:53', '20055', '李翰林', '客服部', '20', '0', '3', '2', '1', '0', '0', '0', '1', '2024-06-25 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (434, '2025-12-10 21:06:53', '20056', '杨蒙', '客服部', '22', '2', '0', '2', '0', '1', '0', '0', '0', '2024-06-30 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (435, '2025-12-10 21:06:53', '20057', '吕士奇', '客服部', '22', '0', '4', '2', '0', '1', '0', '0', '2', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (436, '2025-12-10 21:06:53', '90001', '小明', '物流部', '20', '2', '3', '0', '1', '2', '1', '0', '1', '2024-06-28 00:00:00');
INSERT INTO `kaoqinxinxi` VALUES (437, '2025-12-20 11:02:01', '2023001', '陈宇', '人事部', '22', '1', '3', '2', '0', '2', '0', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (438, '2025-12-20 11:02:01', '2023002', '林晓', '运营部', '23', '0', '5', '3', '1', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (439, '2025-12-20 11:02:01', '2023003', '赵阳', '财务部', '21', '2', '2', '1', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (440, '2025-12-20 11:02:01', '2023004', '黄丽', '销售部', '19', '3', '8', '4', '2', '3', '1', '1', '5', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (441, '2025-12-20 11:02:01', '2023005', '周明', '技术部', '24', '0', '6', '2', '1', '0', '0', '0', '0', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (442, '2025-12-20 11:02:01', '2023006', '吴婷', '客服部', '22', '1', '4', '2', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (443, '2025-12-20 11:02:01', '2023007', '郑涛', '物流部', '22', '1', '4', '2', '0', '1', '0', '0', '4', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (444, '2025-12-20 11:02:01', '2023008', '王芳', '品控部', '21', '2', '3', '1', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (445, '2025-12-20 11:02:01', '2023009', '刘强', '市场部', '20', '3', '7', '3', '1', '2', '1', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (446, '2025-12-20 11:02:01', '2023010', '孙悦', '研发部', '23', '0', '5', '2', '1', '0', '0', '0', '0', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (447, '2025-12-20 11:02:01', '2023011', '朱敏', '行政部', '22', '1', '2', '1', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (448, '2025-12-20 11:02:01', '2023012', '胡明', '采购部', '21', '2', '3', '2', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (449, '2025-12-20 11:02:01', '2023013', '林娜', '法务部', '23', '0', '1', '0', '0', '0', '0', '0', '0', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (450, '2025-12-20 11:02:01', '2023014', '高明', '公关部', '22', '1', '3', '1', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (451, '2025-12-20 11:02:01', '2023015', '田甜', '设计部', '20', '3', '6', '3', '0', '2', '1', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (452, '2025-12-20 11:02:01', '2023016', '冯军', '培训部', '23', '0', '2', '1', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (453, '2025-12-20 11:02:01', '2023017', '曹颖', '质检部', '22', '1', '3', '1', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (454, '2025-12-20 11:02:01', '2023018', '韩磊', '项目部', '19', '4', '8', '4', '2', '3', '1', '1', '5', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (455, '2025-12-20 11:02:01', '2023019', '沈丽', '数据部', '23', '0', '4', '2', '0', '0', '0', '0', '0', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (456, '2025-12-20 11:02:01', '2023020', '彭宇', '风控部', '22', '1', '2', '1', '0', '1', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (457, '2025-12-20 11:02:01', '2023021', '吕佳', '人力发展部', '21', '2', '3', '1', '0', '0', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (458, '2025-12-20 11:02:01', '2023022', '姜峰', '品牌部', '20', '3', '5', '2', '0', '2', '0', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (459, '2025-12-20 11:02:01', '2023023', '薛梅', '渠道部', '22', '1', '4', '2', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (460, '2025-12-20 11:02:01', '2023024', '魏强', '大客户部', '19', '4', '7', '3', '1', '3', '1', '0', '4', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (461, '2025-12-20 11:02:01', '2023025', '陶丽', '新零售部', '22', '1', '3', '1', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (462, '2025-12-20 11:02:01', '2023026', '侯亮', '海外业务部', '23', '0', '6', '2', '1', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (463, '2025-12-20 11:02:01', '2023027', '孟佳', '创新业务部', '21', '2', '2', '1', '0', '0', '0', '0', '0', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (464, '2025-12-20 11:02:01', '2023028', '尹涛', '供应链部', '22', '1', '4', '2', '0', '1', '0', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (465, '2025-12-20 11:02:01', '2023029', '秦颖', '审计部', '23', '0', '1', '0', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (466, '2025-12-20 11:02:01', '2023030', '尤勇', '人事部', '24', '0', '5', '2', '1', '0', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (467, '2025-12-20 11:02:01', '2023031', '舒婷', '运营部', '22', '1', '4', '2', '0', '1', '0', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (468, '2025-12-20 11:02:01', '2023032', '耿磊', '财务部', '21', '2', '3', '1', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (469, '2025-12-20 11:02:01', '2023033', '关丽', '销售部', '19', '3', '8', '4', '2', '3', '1', '1', '5', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (470, '2025-12-20 11:02:01', '2023034', '严峰', '技术部', '23', '0', '6', '3', '1', '0', '0', '0', '0', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (471, '2025-12-20 11:02:01', '2023035', '焦敏', '后勤部', '22', '1', '3', '1', '0', '1', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (472, '2025-12-20 11:02:01', '2023036', '岑勇', '品控部', '21', '2', '2', '1', '0', '0', '0', '0', '1', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (473, '2025-12-20 11:02:01', '2023037', '蓝丽', '客服部', '20', '3', '4', '2', '0', '2', '0', '0', '3', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (474, '2025-12-20 11:02:01', '2023038', '闵涛', '物流部', '22', '1', '5', '2', '0', '1', '0', '0', '4', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (475, '2025-12-20 11:02:01', '2023039', '庞佳', '市场部', '21', '2', '3', '1', '0', '0', '0', '0', '2', '2024-04-30 18:00:00');
INSERT INTO `kaoqinxinxi` VALUES (476, '2025-12-20 11:02:01', '2023040', '金磊', '研发部', '23', '0', '6', '2', '1', '0', '0', '0', '1', '2024-04-30 18:00:00');

-- ----------------------------
-- Table structure for laodonghetong
-- ----------------------------
DROP TABLE IF EXISTS `laodonghetong`;
CREATE TABLE `laodonghetong`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '合同ID（主键）',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong表）',
  `hetong_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '合同类型（固定期限/无固定期限）',
  `hetong_num` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '合同编号',
  `start_date` date NOT NULL COMMENT '合同生效日期',
  `end_date` date NULL DEFAULT NULL COMMENT '合同到期日期（无固定期限则为NULL）',
  `shiyongqi` int NULL DEFAULT 0 COMMENT '试用期（月）',
  `hetong_salary` decimal(10, 2) NOT NULL COMMENT '合同约定薪资',
  `hetong_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '合同文件路径（关联wenjianxinxi表）',
  `renewal_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '未续签' COMMENT '续签状态（未续签/已续签/到期终止）',
  `warning_status` tinyint NULL DEFAULT 0 COMMENT '到期预警（0=未预警，1=已预警）',
  `creator_id` bigint NULL DEFAULT NULL COMMENT '创建人ID（关联user表）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `hetong_num`(`hetong_num` ASC) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
  INDEX `idx_end_date`(`end_date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '劳动合同表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of laodonghetong
-- ----------------------------
INSERT INTO `laodonghetong` VALUES (1, 21, '固定期限', 'HT20200315-001', '2020-03-15', '2025-03-14', 3, 3000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (2, 22, '固定期限', 'HT20210701-002', '2021-07-01', '2026-06-30', 2, 4000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (3, 23, '固定期限', 'HT20210801-003', '2021-08-01', '2024-07-31', 3, 3000.00, NULL, '已续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (4, 24, '无固定期限', 'HT20180501-004', '2018-05-01', NULL, 0, 5000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (5, 25, '固定期限', 'HT20220201-005', '2022-02-01', '2025-01-31', 2, 4000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (6, 37, '固定期限', 'HT20240418-006', '2024-04-18', '2027-04-17', 3, 3000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (7, 38, '固定期限', 'HT20240418-007', '2024-04-18', '2027-04-17', 3, 3000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (8, 39, '固定期限', 'HT20240418-008', '2024-04-18', '2026-04-17', 2, 4000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (9, 42, '固定期限', 'HT20240418-009', '2024-04-18', '2027-04-17', 3, 5000.00, NULL, '未续签', 0, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');
INSERT INTO `laodonghetong` VALUES (10, 43, '无固定期限', 'HT20191101-010', '2019-10-29', NULL, 0, 6000.00, NULL, '未续签', 1, NULL, '2025-12-10 20:54:45', '2025-12-10 20:54:45');

-- ----------------------------
-- Table structure for laodonghetong_biangeng
-- ----------------------------
DROP TABLE IF EXISTS `laodonghetong_biangeng`;
CREATE TABLE `laodonghetong_biangeng`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '变更ID（主键）',
  `hetong_id` bigint NOT NULL COMMENT '合同ID（关联laodonghetong表）',
  `biangeng_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '变更类型（续签/终止/其他）',
  `biangeng_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '变更原因',
  `biangeng_date` date NOT NULL COMMENT '变更日期',
  `biangeng_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '变更内容',
  `creator_id` bigint NULL DEFAULT NULL COMMENT '创建人ID（关联user表）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_hetong_id`(`hetong_id` ASC) USING BTREE,
  INDEX `idx_biangeng_date`(`biangeng_date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '劳动合同变更表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of laodonghetong_biangeng
-- ----------------------------

-- ----------------------------
-- Table structure for lizhi_jiaojie
-- ----------------------------
DROP TABLE IF EXISTS `lizhi_jiaojie`;
CREATE TABLE `lizhi_jiaojie`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '交接ID',
  `lizhi_id` bigint NOT NULL COMMENT '离职申请ID',
  `jiaojie_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '工作交接内容说明',
  `jiaojie_ren` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '交接接收人',
  `jiaojie_date` date NULL DEFAULT NULL COMMENT '交接完成日期',
  `jiaojie_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未完成' COMMENT '交接状态（未完成/已完成）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_lizhi_id`(`lizhi_id` ASC) USING BTREE,
  CONSTRAINT `fk_lizhi_jiaojie` FOREIGN KEY (`lizhi_id`) REFERENCES `lizhi_shenqing` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '离职工作交接表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lizhi_jiaojie
-- ----------------------------
INSERT INTO `lizhi_jiaojie` VALUES (1, 1, '客户资料、销售合同及系统账号交接', '龙宣霖', '2025-12-28', '已完成', '资料齐全，交接顺利');
INSERT INTO `lizhi_jiaojie` VALUES (2, 2, '财务账目、报销凭证及系统权限移交', '李斯', '2025-12-18', '已完成', '账目核对无误');
INSERT INTO `lizhi_jiaojie` VALUES (3, 3, '运营文档及数据报表整理', '齐明星', NULL, '未完成', '仍在交接中');

-- ----------------------------
-- Table structure for lizhi_jiesuan
-- ----------------------------
DROP TABLE IF EXISTS `lizhi_jiesuan`;
CREATE TABLE `lizhi_jiesuan`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '结算ID',
  `lizhi_id` bigint NOT NULL COMMENT '离职申请ID',
  `last_salary` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '最后一次应发工资',
  `butie_jine` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '补贴金额',
  `koukuan_jine` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '扣款金额',
  `final_salary` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '最终结算工资',
  `shebao_clear_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未清算' COMMENT '社保清算状态',
  `gongjijin_clear_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未清算' COMMENT '公积金清算状态',
  `clear_date` date NULL DEFAULT NULL COMMENT '结算完成日期',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_lizhi_id`(`lizhi_id` ASC) USING BTREE,
  CONSTRAINT `fk_lizhi_jiesuan` FOREIGN KEY (`lizhi_id`) REFERENCES `lizhi_shenqing` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '离职薪资与社保结算表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lizhi_jiesuan
-- ----------------------------
INSERT INTO `lizhi_jiesuan` VALUES (1, 1, 3200.00, 600.00, 0.00, 3800.00, '已清算', '已清算', '2025-12-30', '销售提成一并结算');
INSERT INTO `lizhi_jiesuan` VALUES (2, 2, 3000.00, 0.00, 200.00, 2800.00, '已清算', '已清算', '2025-12-19', '迟到扣款');
INSERT INTO `lizhi_jiesuan` VALUES (3, 3, 3000.00, 0.00, 0.00, 3000.00, '未清算', '未清算', NULL, '流程未结束，暂不结算');

-- ----------------------------
-- Table structure for lizhi_shenpi
-- ----------------------------
DROP TABLE IF EXISTS `lizhi_shenpi`;
CREATE TABLE `lizhi_shenpi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '审批记录ID',
  `lizhi_id` bigint NOT NULL COMMENT '离职申请ID（关联lizhi_shenqing）',
  `shenpi_ren_id` bigint NOT NULL COMMENT '审批人ID',
  `shenpi_ren_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审批人姓名',
  `shenpi_jieguo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '审批结果（通过/驳回）',
  `shenpi_yijian` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审批意见',
  `shenpi_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '审批时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_lizhi_id`(`lizhi_id` ASC) USING BTREE,
  CONSTRAINT `fk_lizhi_shenpi` FOREIGN KEY (`lizhi_id`) REFERENCES `lizhi_shenqing` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '离职审批记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lizhi_shenpi
-- ----------------------------
INSERT INTO `lizhi_shenpi` VALUES (1, 1, 29, '李明', '通过', '销售岗位离职流程符合规定', '2025-12-02 10:20:00');
INSERT INTO `lizhi_shenpi` VALUES (2, 2, 31, '李斯', '通过', '财务资料已确认可交接', '2025-11-22 14:35:00');
INSERT INTO `lizhi_shenpi` VALUES (3, 3, 30, '张莉', '通过', '试用期考核未达要求', '2025-12-06 09:50:00');

-- ----------------------------
-- Table structure for lizhi_shenqing
-- ----------------------------
DROP TABLE IF EXISTS `lizhi_shenqing`;
CREATE TABLE `lizhi_shenqing`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '离职申请ID（主键）',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong表）',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '员工工号',
  `xingming` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `bumen` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属部门',
  `zhiwei` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '职位',
  `lizhi_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '离职类型（主动离职/辞退/合同到期/试用期不通过）',
  `lizhi_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '离职原因说明',
  `apply_date` date NOT NULL COMMENT '离职申请日期',
  `plan_lizhi_date` date NOT NULL COMMENT '计划离职日期',
  `approval_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待审批' COMMENT '审批状态（待审批/已通过/已驳回）',
  `handover_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未交接' COMMENT '工作交接状态',
  `final_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '流程中' COMMENT '最终状态（流程中/已完成/已取消）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注说明',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lizhi_xiyin_yinsu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '核心吸引因素（如薪资/发展/环境）',
  `gongzuo_shichang` int NULL DEFAULT NULL COMMENT '在职时长（月）',
  `shangci_zhangxin_date` date NULL DEFAULT NULL COMMENT '上次涨薪日期',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
  INDEX `idx_approval_status`(`approval_status` ASC) USING BTREE,
  CONSTRAINT `fk_lizhi_yuangong` FOREIGN KEY (`yuangong_id`) REFERENCES `yuangong` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '离职申请信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lizhi_shenqing
-- ----------------------------
INSERT INTO `lizhi_shenqing` VALUES (1, 21, '20027', '齐旺梅', '销售部', '普通员工', '主动离职', '个人职业发展规划调整', '2025-12-01', '2025-12-31', '已通过', '已完成', '已完成', NULL, '2025-12-19 16:22:47', '2025-12-19 16:22:47', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (2, 23, '20003', '李华祥', '财务部', '普通员工', '主动离职', '家庭原因需要回原籍发展', '2025-11-20', '2025-12-20', '已通过', '已完成', '已完成', NULL, '2025-12-19 16:22:47', '2025-12-19 16:22:47', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (3, 45, '20017', '连俊勤', '运营部', '普通员工', '试用期不通过', '岗位适配度不足', '2025-12-05', '2025-12-15', '已通过', '未完成', '流程中', NULL, '2025-12-19 16:22:47', '2025-12-19 16:22:47', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (4, 60, '20032', '黄小琥', '销售部', '普通员工', '主动离职', '想休息', '2025-12-17', '2025-12-30', '待审批', '未交接', '流程中', NULL, '2025-12-19 14:12:07', '2025-12-19 14:18:30', NULL, NULL, NULL);
-- 增加更多历史离职申请数据用于模型训练（时间范围：2024-09-27 至 2025-09-22）
INSERT INTO `lizhi_shenqing` VALUES (5, 37, '20009', '龙家锐', '人事部', '普通员工', '主动离职', '薪资待遇不满意，寻求更好的发展机会', '2024-10-15', '2024-11-15', '已通过', '已完成', '已完成', NULL, '2024-10-15 10:00:00', '2024-11-15 10:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (6, 38, '20010', '龚尧莞', '人事部', '普通员工', '主动离职', '工作压力大，希望换一个环境', '2024-11-20', '2024-12-20', '已通过', '已完成', '已完成', NULL, '2024-11-20 14:30:00', '2024-12-20 14:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (7, 47, '20019', '黄相杰', '运营部', '普通员工', '主动离职', '个人原因，需要回老家发展', '2024-12-10', '2025-01-10', '已通过', '已完成', '已完成', NULL, '2024-12-10 09:00:00', '2025-01-10 09:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (8, 50, '20022', '龙川凤', '财务部', '普通员工', '主动离职', '薪资涨幅低于预期，决定跳槽', '2025-01-05', '2025-02-05', '已通过', '已完成', '已完成', NULL, '2025-01-05 11:00:00', '2025-02-05 11:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (9, 52, '20024', '黄益波', '财务部', '普通员工', '主动离职', '工作内容与个人职业规划不符', '2025-02-15', '2025-03-15', '已通过', '已完成', '已完成', NULL, '2025-02-15 15:00:00', '2025-03-15 15:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (10, 56, '20028', '章小艾', '销售部', '普通员工', '主动离职', '业绩压力大，希望寻找更稳定的工作', '2025-03-01', '2025-04-01', '已通过', '已完成', '已完成', NULL, '2025-03-01 10:30:00', '2025-04-01 10:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (11, 57, '20029', '刘晨', '销售部', '普通员工', '主动离职', '家庭原因，需要照顾老人', '2025-03-20', '2025-04-20', '已通过', '已完成', '已完成', NULL, '2025-03-20 13:00:00', '2025-04-20 13:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (12, 58, '20030', '李德刚', '销售部', '普通员工', '主动离职', '薪资竞争力不足，已找到更好的机会', '2025-04-10', '2025-05-10', '已通过', '已完成', '已完成', NULL, '2025-04-10 16:00:00', '2025-05-10 16:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (13, 59, '20031', '王小敏', '销售部', '普通员工', '主动离职', '工作环境不适应，希望换一个平台', '2025-05-05', '2025-06-05', '已通过', '已完成', '已完成', NULL, '2025-05-05 09:30:00', '2025-06-05 09:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (14, 61, '20033', '张六红', '销售部', '普通员工', '主动离职', '晋升空间有限，寻求更好的发展', '2025-05-25', '2025-06-25', '已通过', '已完成', '已完成', NULL, '2025-05-25 11:30:00', '2025-06-25 11:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (15, 63, '20035', '陆展博', '技术部', '普通员工', '主动离职', '技术栈不匹配，希望从事更前沿的技术', '2025-06-15', '2025-07-15', '已通过', '已完成', '已完成', NULL, '2025-06-15 14:00:00', '2025-07-15 14:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (16, 65, '20037', '李杰', '技术部', '普通员工', '主动离职', '工作强度大，希望平衡工作与生活', '2025-07-01', '2025-08-01', '已通过', '已完成', '已完成', NULL, '2025-07-01 10:00:00', '2025-08-01 10:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (17, 67, '20039', '张梦', '技术部', '普通员工', '主动离职', '团队氛围不佳，影响工作积极性', '2025-07-20', '2025-08-20', '已通过', '已完成', '已完成', NULL, '2025-07-20 15:30:00', '2025-08-20 15:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (18, 69, '20041', '吴雨霏', '后勤部', '普通员工', '主动离职', '福利待遇不满意，决定寻找新机会', '2025-08-10', '2025-09-10', '已通过', '已完成', '已完成', NULL, '2025-08-10 09:00:00', '2025-09-10 09:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (19, 71, '20043', '张东八', '后勤部', '普通员工', '主动离职', '工作内容单调，缺乏挑战性', '2025-08-25', '2025-09-25', '已通过', '已完成', '已完成', NULL, '2025-08-25 13:00:00', '2025-09-25 13:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (20, 73, '20045', '陈飞翔', '后勤部', '普通员工', '主动离职', '个人发展受限，希望有更多学习机会', '2025-09-05', '2025-10-05', '已通过', '已完成', '已完成', NULL, '2025-09-05 11:00:00', '2025-10-05 11:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (21, 77, '20049', '张佳暖', '品控部', '普通员工', '主动离职', '薪资涨幅低于行业平均水平', '2024-10-25', '2024-11-25', '已通过', '已完成', '已完成', NULL, '2024-10-25 14:00:00', '2024-11-25 14:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (22, 79, '20052', '陈俊铭', '品控部', '普通员工', '主动离职', '工作压力大，经常加班', '2024-11-15', '2024-12-15', '已通过', '已完成', '已完成', NULL, '2024-11-15 10:30:00', '2024-12-15 10:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (23, 82, '20055', '李翰林', '客服部', '普通员工', '主动离职', '客户投诉压力大，影响身心健康', '2024-12-05', '2025-01-05', '已通过', '已完成', '已完成', NULL, '2024-12-05 16:00:00', '2025-01-05 16:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (24, 84, '20057', '吕士奇', '客服部', '普通员工', '主动离职', '工作内容重复性高，缺乏成就感', '2025-01-20', '2025-02-20', '已通过', '已完成', '已完成', NULL, '2025-01-20 09:30:00', '2025-02-20 09:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (25, 1765888619643, '2023006', '吴婷', '客服部', '客服专员', '主动离职', '薪资待遇不满意，已找到更好的工作机会', '2025-02-10', '2025-03-10', '已通过', '已完成', '已完成', NULL, '2025-02-10 11:00:00', '2025-03-10 11:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (26, 1765888619644, '2023007', '郑涛', '物流部', '物流专员', '主动离职', '工作强度大，希望寻找更轻松的工作', '2025-03-15', '2025-04-15', '已通过', '已完成', '已完成', NULL, '2025-03-15 14:00:00', '2025-04-15 14:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (27, 1765888619645, '2023008', '王芳', '品控部', '品控专员', '主动离职', '职业发展空间有限，希望有更多晋升机会', '2025-04-05', '2025-05-05', '已通过', '已完成', '已完成', NULL, '2025-04-05 10:00:00', '2025-05-05 10:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (28, 1765888619646, '2023009', '刘强', '市场部', '市场专员', '主动离职', '工作压力大，业绩要求高', '2025-04-25', '2025-05-25', '已通过', '已完成', '已完成', NULL, '2025-04-25 15:00:00', '2025-05-25 15:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (29, 1765888619647, '2023010', '孙悦', '研发部', '工程师', '主动离职', '技术方向与个人兴趣不符', '2025-05-15', '2025-06-15', '已通过', '已完成', '已完成', NULL, '2025-05-15 09:00:00', '2025-06-15 09:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (30, 1765888619648, '2023011', '朱敏', '行政部', '行政专员', '主动离职', '薪资涨幅低于预期', '2025-06-01', '2025-07-01', '已通过', '已完成', '已完成', NULL, '2025-06-01 13:30:00', '2025-07-01 13:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (31, 1765888619649, '2023012', '胡明', '采购部', '采购专员', '主动离职', '工作内容单一，缺乏挑战', '2025-06-20', '2025-07-20', '已通过', '已完成', '已完成', NULL, '2025-06-20 10:30:00', '2025-07-20 10:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (32, 1765888619650, '2023013', '林娜', '法务部', '法务专员', '主动离职', '希望转行到其他领域', '2025-07-10', '2025-08-10', '已通过', '已完成', '已完成', NULL, '2025-07-10 14:00:00', '2025-08-10 14:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (33, 1765888619651, '2023014', '高明', '公关部', '公关专员', '主动离职', '工作压力大，经常需要应酬', '2025-07-25', '2025-08-25', '已通过', '已完成', '已完成', NULL, '2025-07-25 11:00:00', '2025-08-25 11:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (34, 1765888619652, '2023015', '田甜', '设计部', '设计师', '主动离职', '创意受限，希望有更大的发挥空间', '2025-08-05', '2025-09-05', '已通过', '已完成', '已完成', NULL, '2025-08-05 15:30:00', '2025-09-05 15:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (35, 1765888619653, '2023016', '冯军', '培训部', '培训师', '主动离职', '培训资源不足，影响工作效果', '2025-08-20', '2025-09-20', '已通过', '已完成', '已完成', NULL, '2025-08-20 09:00:00', '2025-09-20 09:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (36, 1765888619654, '2023017', '曹颖', '质检部', '质检专员', '主动离职', '工作重复性高，缺乏创新', '2024-11-01', '2024-12-01', '已通过', '已完成', '已完成', NULL, '2024-11-01 10:00:00', '2024-12-01 10:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (37, 1765888619655, '2023018', '韩磊', '项目部', '项目经理', '主动离职', '项目压力大，希望有更好的工作生活平衡', '2024-11-25', '2024-12-25', '已通过', '已完成', '已完成', NULL, '2024-11-25 14:00:00', '2024-12-25 14:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (38, 1765888619656, '2023019', '沈丽', '数据部', '数据分析师', '主动离职', '数据分析工具落后，希望使用更先进的技术', '2024-12-15', '2025-01-15', '已通过', '已完成', '已完成', NULL, '2024-12-15 11:30:00', '2025-01-15 11:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (39, 1765888619657, '2023020', '彭宇', '风控部', '风控专员', '主动离职', '工作内容与个人职业规划不符', '2025-01-10', '2025-02-10', '已通过', '已完成', '已完成', NULL, '2025-01-10 13:00:00', '2025-02-10 13:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (40, 1765888619658, '2023021', '吕佳', '人力发展部', '专员', '主动离职', '部门发展前景不明朗', '2025-02-01', '2025-03-01', '已通过', '已完成', '已完成', NULL, '2025-02-01 09:30:00', '2025-03-01 09:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (41, 1765888619659, '2023022', '姜峰', '品牌部', '品牌专员', '主动离职', '品牌推广预算不足，影响工作效果', '2025-02-20', '2025-03-20', '已通过', '已完成', '已完成', NULL, '2025-02-20 15:00:00', '2025-03-20 15:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (42, 1765888619660, '2023023', '薛梅', '渠道部', '渠道专员', '主动离职', '渠道拓展困难，业绩压力大', '2025-03-10', '2025-04-10', '已通过', '已完成', '已完成', NULL, '2025-03-10 10:00:00', '2025-04-10 10:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (43, 1765888619661, '2023024', '魏强', '大客户部', '销售主管', '主动离职', '大客户维护成本高，希望寻找新的挑战', '2025-03-28', '2025-04-28', '已通过', '已完成', '已完成', NULL, '2025-03-28 14:30:00', '2025-04-28 14:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (44, 1765888619662, '2023025', '陶丽', '新零售部', '运营专员', '主动离职', '新零售业务发展缓慢，个人成长受限', '2025-04-15', '2025-05-15', '已通过', '已完成', '已完成', NULL, '2025-04-15 11:00:00', '2025-05-15 11:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (45, 1765888619663, '2023026', '侯亮', '海外业务部', '海外销售', '主动离职', '海外出差频繁，影响家庭生活', '2025-05-01', '2025-06-01', '已通过', '已完成', '已完成', NULL, '2025-05-01 09:00:00', '2025-06-01 09:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (46, 1765888619664, '2023027', '孟佳', '创新业务部', '业务专员', '主动离职', '创新业务不确定性大，希望有更稳定的工作', '2025-05-20', '2025-06-20', '已通过', '已完成', '已完成', NULL, '2025-05-20 13:30:00', '2025-06-20 13:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (47, 1765888619665, '2023028', '尹涛', '供应链部', '供应链专员', '主动离职', '供应链管理复杂，工作压力大', '2025-06-10', '2025-07-10', '已通过', '已完成', '已完成', NULL, '2025-06-10 10:00:00', '2025-07-10 10:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (48, 1765888619666, '2023029', '秦颖', '审计部', '审计专员', '主动离职', '审计工作强度大，经常需要加班', '2025-07-05', '2025-08-05', '已通过', '已完成', '已完成', NULL, '2025-07-05 15:00:00', '2025-08-05 15:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (49, 1765888619667, '2023030', '尤勇', '人事部', '主管', '主动离职', '人事管理政策变化，工作方式需要调整', '2025-07-22', '2025-08-22', '已通过', '已完成', '已完成', NULL, '2025-07-22 11:30:00', '2025-08-22 11:30:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (50, 1765888619668, '2023031', '舒婷', '运营部', '主管', '主动离职', '运营策略调整，与个人理念不符', '2025-08-12', '2025-09-12', '已通过', '已完成', '已完成', NULL, '2025-08-12 14:00:00', '2025-09-12 14:00:00', NULL, NULL, NULL);
INSERT INTO `lizhi_shenqing` VALUES (51, 1765888619669, '2023032', '耿磊', '财务部', '主管', '主动离职', '财务制度严格，工作灵活性不足', '2025-09-01', '2025-10-01', '已通过', '已完成', '已完成', NULL, '2025-09-01 09:00:00', '2025-10-01 09:00:00', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for lizhixinxi
-- ----------------------------
DROP TABLE IF EXISTS `lizhixinxi`;
CREATE TABLE `lizhixinxi`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` bigint NOT NULL,
  `apply_date` date NULL DEFAULT NULL,
  `reason` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `handover_status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '未交接',
  `approved_by` int NULL DEFAULT NULL,
  `approved_at` datetime NULL DEFAULT NULL,
  `final_salary_paid` tinyint(1) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of lizhixinxi
-- ----------------------------
INSERT INTO `lizhixinxi` VALUES (1, 23, '2024-05-10', '个人发展原因，已找到新工作', '已完成', 29, '2024-05-12 15:00:00', 1);
INSERT INTO `lizhixinxi` VALUES (2, 26, '2024-07-20', '家庭原因需异地搬迁', '已完成', 30, '2024-07-22 10:30:00', 1);

-- ----------------------------
-- Table structure for peixun_canyu
-- ----------------------------
DROP TABLE IF EXISTS `peixun_canyu`;
CREATE TABLE `peixun_canyu`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `peixun_id` bigint NOT NULL COMMENT '培训计划ID（关联peixunjihua）',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong）',
  `kaohe_chengji` int NULL DEFAULT NULL COMMENT '考核成绩（0-100分）',
  `manyidu` decimal(3, 1) NULL DEFAULT NULL COMMENT '个人满意度评分',
  `canyu_status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '已参与' COMMENT '参与状态（已参与/未参与/缺勤）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_peixun_yuangong`(`peixun_id` ASC, `yuangong_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '培训参与详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of peixun_canyu
-- ----------------------------

-- ----------------------------
-- Table structure for peixunjihua
-- ----------------------------
DROP TABLE IF EXISTS `peixunjihua`;
CREATE TABLE `peixunjihua`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID（主键）',
  `peixun_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '培训名称',
  `peixun_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '培训类型',
  `peixun_object` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '培训对象',
  `peixun_time` datetime NOT NULL COMMENT '培训开始时间',
  `peixun_duration` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '培训时长',
  `peixun_didian` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '培训地点',
  `peixun_teacher` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '培训讲师',
  `peixun_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '培训内容大纲',
  `peixun_num` int NULL DEFAULT 0 COMMENT '计划培训人数',
  `actual_num` int NULL DEFAULT 0 COMMENT '实际培训人数',
  `peixun_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '未开始' COMMENT '培训状态',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `publish_user_id` bigint NULL DEFAULT NULL COMMENT '发布人ID',
  `publish_username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发布人姓名',
  `kaohe_tongguolv` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '考核通过率',
  `manyidu_pingfen` decimal(3, 1) NULL DEFAULT 0.0 COMMENT '员工满意度评分（1-5分）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_peixun_time`(`peixun_time` ASC) USING BTREE,
  INDEX `idx_peixun_status`(`peixun_status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '培训计划表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of peixunjihua
-- ----------------------------
INSERT INTO `peixunjihua` VALUES (1, '2024年度新员工入职培训', '入职培训', '2024年新入职员工', '2024-04-25 09:00:00', '2天', '公司三楼会议室', '李明', '公司文化、制度、系统操作', 15, 12, '已完成', '2025-12-10 20:55:50', '2025-12-17 16:38:55', 10001, '李明', 0.00, 0.0);
INSERT INTO `peixunjihua` VALUES (2, 'AI技术前沿讲座', '技术提升', '技术部全体人员', '2024-09-10 14:00:00', '4小时', '线上Zoom', '外部专家', '大模型、RAG、Agent应用', 20, 18, '已完成', '2025-12-10 20:55:50', '2025-12-17 16:39:02', 10002, '张莉', 0.00, 0.0);
INSERT INTO `peixunjihua` VALUES (3, '销售技巧强化训练', '业务培训', '销售部组长及以上', '2025-12-17 18:54:08', '1天', '公司培训室', '刘康', '客户谈判、异议处理', 12, 11, '进行中', '2025-12-10 20:55:50', '2025-12-17 16:39:02', 10003, '李斯', 0.00, 0.0);
INSERT INTO `peixunjihua` VALUES (4, '安全与合规培训', '通用培训', '全体员工', '2026-01-10 10:00:00', '3小时', '公司大会议室', '张莉', '数据安全、劳动法规', 60, 60, '未开始', '2025-12-10 20:55:50', '2025-12-17 16:39:02', 10004, '刘康', 0.00, 0.0);

-- ----------------------------
-- Table structure for puguan
-- ----------------------------
DROP TABLE IF EXISTS `puguan`;
CREATE TABLE `puguan`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '密码',
  `dianhua` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电话',
  `touxiang` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `zhanghao`(`zhanghao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1713624346533 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '普管' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of puguan
-- ----------------------------
INSERT INTO `puguan` VALUES (11, '2024-03-06 17:49:21', '10001', '李明', '123456', '13823888881', 'upload/puguan_touxiang1.jpg');
INSERT INTO `puguan` VALUES (12, '2024-03-06 17:49:21', '10002', '张莉', '123456', '13823888882', 'upload/puguan_touxiang2.jpg');
INSERT INTO `puguan` VALUES (13, '2024-03-06 17:49:21', '10003', '李斯', '123456', '13823888883', 'upload/puguan_touxiang3.jpg');
INSERT INTO `puguan` VALUES (14, '2024-03-06 17:49:21', '10004', '刘康', '123456', '13823888884', 'upload/puguan_touxiang4.jpg');
INSERT INTO `puguan` VALUES (15, '2024-03-06 17:49:21', '10005', '王坤', '123456', '13823888885', 'upload/puguan_touxiang5.jpg');
INSERT INTO `puguan` VALUES (16, '2024-04-16 15:36:00', '10006', '张静怡', '123456', '13823888886', 'upload/puguan_touxiang6.jpg');
INSERT INTO `puguan` VALUES (17, '2024-04-16 15:36:09', '10007', '林文彦', '123456', '13823888887', 'upload/puguan_touxiang7.jpg');
INSERT INTO `puguan` VALUES (18, '2024-04-16 15:36:14', '10008', '许梦恩', '123456', '13823888888', 'upload/puguan_touxiang8.jpg');
INSERT INTO `puguan` VALUES (1713624346532, '2024-04-20 22:45:46', '80001', '小明', '123456', '18899998888', '');

-- ----------------------------
-- Table structure for qingjiashenqing
-- ----------------------------
DROP TABLE IF EXISTS `qingjiashenqing`;
CREATE TABLE `qingjiashenqing`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qingjiabianhao` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '请假编号',
  `qingjialeixing` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '请假类型',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '部门',
  `qingjiatianshu` int NOT NULL COMMENT '请假天数',
  `kaishishijian` date NULL DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` date NULL DEFAULT NULL COMMENT '结束时间',
  `shenqingshijian` datetime NULL DEFAULT NULL COMMENT '申请时间',
  `qingjialiyou` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '请假理由',
  `sfsh` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `qingjiabianhao`(`qingjiabianhao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 105 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '请假申请' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qingjiashenqing
-- ----------------------------
INSERT INTO `qingjiashenqing` VALUES (81, '2024-03-06 17:49:21', '1111111111', '年假', '20001', '张三', '人事部', 1, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES (82, '2024-03-06 17:49:21', '2222222222', '年假', '20002', '王宝泉', '运营部', 2, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '家里有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES (83, '2024-03-06 17:49:21', '3333333333', '年假', '20003', '李华祥', '财务部', 3, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES (84, '2024-03-06 17:49:21', '4444444444', '年假', '20004', '张猛', '销售部', 1, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES (85, '2024-03-06 17:49:21', '5555555555', '年假', '20005', '张萌', '技术部', 2, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES (86, '2024-03-06 17:49:21', '6666666666', '年假', '20006', '刘泽涛', '后勤部', 1, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '请假理由6', '是', '');
INSERT INTO `qingjiashenqing` VALUES (87, '2024-03-06 17:49:21', '7777777777', '年假', '20007', '李华', '品控部', 2, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '请假理由7', '是', '');
INSERT INTO `qingjiashenqing` VALUES (88, '2024-03-06 17:49:21', '8888888888', '年假', '20008', '李德馨', '客服部', 1, '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '请假理由8', '是', '');
INSERT INTO `qingjiashenqing` VALUES (92, '2024-04-16 17:43:22', '1713260578887', '病假', '20001', '张三', '人事部', 3, '2024-04-16', '2024-04-18', '2024-04-16 17:42:58', '生病', '是', '');
INSERT INTO `qingjiashenqing` VALUES (94, '2024-04-19 21:47:16', '1713534420688', '年假', '20001', '张三', '人事部', 2, '2024-04-20', '2024-04-22', '2024-04-19 21:47:00', '', '否', '');
INSERT INTO `qingjiashenqing` VALUES (95, '2024-06-03 17:54:55', '1717408478764', '', '20001', '张三', '人事部', 1, '2024-06-03', '2024-06-04', '2024-06-03 17:54:38', '生病', '是', '');
INSERT INTO `qingjiashenqing` VALUES (99, '2025-12-10 21:06:31', '0bbdb53cd5c911f0a856fc4cea0f4473', '年假', '20001', '张三', '人事部', 2, '2024-04-10', '2024-04-11', '2025-12-10 21:06:31', '家庭事务', '是', NULL);
INSERT INTO `qingjiashenqing` VALUES (100, '2025-12-10 21:06:31', '0bbdbb37d5c911f0a856fc4cea0f4473', '病假', '20002', '王宝泉', '运营部', 1, '2024-04-15', '2024-04-15', '2025-12-10 21:06:31', '感冒发烧', '是', NULL);
INSERT INTO `qingjiashenqing` VALUES (101, '2025-12-10 21:06:31', '0bbdbc12d5c911f0a856fc4cea0f4473', '事假', '20003', '李华祥', '财务部', 1, '2024-04-20', '2024-04-20', '2025-12-10 21:06:31', '办理证件', '否', NULL);
INSERT INTO `qingjiashenqing` VALUES (102, '2025-12-10 21:06:31', '0bbdbc70d5c911f0a856fc4cea0f4473', '年假', '20004', '张猛', '销售部', 3, '2024-05-01', '2024-05-03', '2025-12-10 21:06:31', '旅游度假', '是', NULL);
INSERT INTO `qingjiashenqing` VALUES (103, '2025-12-10 21:06:31', '0bbdbcbfd5c911f0a856fc4cea0f4473', '婚假', '20005', '张萌', '技术部', 10, '2024-06-01', '2024-06-10', '2025-12-10 21:06:31', '结婚', '是', NULL);
INSERT INTO `qingjiashenqing` VALUES (104, '2025-12-10 21:10:49', 'QJ202406001', '病假', '20001', '张三', '人事部', 2, '2024-06-10', '2024-06-11', '2024-06-09 15:00:00', '感冒发烧', '待审核', NULL);

-- ----------------------------
-- Table structure for renshidiaodong
-- ----------------------------
DROP TABLE IF EXISTS `renshidiaodong`;
CREATE TABLE `renshidiaodong`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `xingbie` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门',
  `diaodongleixing` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '调动类型',
  `diaodongbumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '调动部门',
  `diaodongzhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '调动职位',
  `diaodongneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '调动内容',
  `diaodongriqi` datetime NULL DEFAULT NULL COMMENT '调动日期',
  `diao dongyuanyin` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '调动原因',
  `pizhunren` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '批准人',
  `pizhunriqi` date NULL DEFAULT NULL COMMENT '批准日期',
  `beizhu` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 128 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '人事调动' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of renshidiaodong
-- ----------------------------
INSERT INTO `renshidiaodong` VALUES (111, '2024-03-06 17:49:21', '20001', '张三', '男', '人事部', '晋升', '人事部', '普通员工', '转正', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (112, '2024-03-06 17:49:21', '20002', '王宝泉', '男', '运营部', '晋升', '运营部', '组长', '组长', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (113, '2024-03-06 17:49:21', '20003', '李华祥', '男', '财务部', '晋升', '财务部', '普通员工', '转正', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (114, '2024-03-06 17:49:21', '20004', '张猛', '男', '销售部', '晋升', '销售部', '主任', '主任', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (115, '2024-03-06 17:49:21', '20005', '张萌', '女', '技术部', '晋升', '技术部', '组长', '组长', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (116, '2024-03-06 17:49:21', '20006', '刘泽涛', '男', '后勤部', '晋升', '后勤部', '普通员工', '转正', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (117, '2024-03-06 17:49:21', '20007', '李华', '女', '品控部', '晋升', '品控部', '经理', '经理', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (118, '2024-03-06 17:49:21', '20008', '李德馨', '女', '客服部', '晋升', '客服部', '经理', '经理', '2024-03-06 17:49:21', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (119, '2024-04-20 15:09:06', '20011', '齐新燕', '男', '人事部', '调岗', '客服部', '组长', '', '2024-04-20 15:08:35', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (122, '2024-04-20 19:42:43', '10000001', '10000001', '男', '技术部', '调岗', '后勤部', '组长', '', '2024-04-20 19:39:23', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (123, '2024-04-20 21:33:31', '20017', '连俊勤', '男', '运营部', '晋升', '运营部', '组长', '', '2024-04-20 21:32:57', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (124, '2024-04-20 21:39:21', '20017', '连俊勤', '男', '运营部', '降职', '运营部', '普通员工', '', '2024-04-20 21:39:00', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (125, '2024-06-03 17:17:56', '20009', '龙家锐', '男', '人事部', '晋升', '人事部', '组长', '', '2024-06-03 17:17:27', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (126, '2024-06-03 17:19:03', '20009', '龙家锐', '男', '人事部', '降职', '人事部', '普通员工', '', '2024-06-03 17:18:45', NULL, NULL, NULL, NULL);
INSERT INTO `renshidiaodong` VALUES (127, '2024-06-03 17:50:14', '20014', '赖鸿华', '男', '人事部', '晋升', '人事部', '组长', '', '2024-06-03 17:49:52', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NULL DEFAULT NULL COMMENT '过期时间',
  `bumen` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'token表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'admin', 'users', '管理员', 'tfmlckzpl3ho37533vnrrwsb224rd71w', '2024-03-06 17:50:32', '2025-12-20 07:37:29', '');
INSERT INTO `token` VALUES (2, 11, '10001', 'puguan', '管理员', '350639bmr1sal24ydeb7igrtkr5fu28g', '2024-03-11 11:52:22', '2024-04-20 22:43:01', '人事部');
INSERT INTO `token` VALUES (3, 21, '20001', 'yuangong', '员工', 'g1lx3ju3212pdm9d4adilf3uj4qemxz1', '2024-03-11 11:53:40', '2025-12-19 13:02:55', '');
INSERT INTO `token` VALUES (4, 22, '王宝泉', 'yuangong', '员工', 'sa26b2v96r49gv33q1sdt6r8l643m1ns', '2024-03-11 13:38:42', '2024-03-11 14:50:49', NULL);
INSERT INTO `token` VALUES (5, 63, '20035', 'yuangong', '员工', '7yhjy3938m5a0k3mdwqydzd9fljacdgk', '2024-04-19 21:11:45', '2024-04-19 22:12:46', '');
INSERT INTO `token` VALUES (7, 1713541065740, '1003', 'yuangong', '员工', 'tw6vx702y373c1te2wu5et51qm6ywhc8', '2024-04-20 21:26:05', '2024-04-20 22:28:24', '');
INSERT INTO `token` VALUES (8, 1713541012663, '1002', 'yuangong', '员工', 'v49eqtwf0o0b3y40i62877etjujwhiqf', '2024-04-20 21:30:05', '2024-04-20 22:30:05', '');
INSERT INTO `token` VALUES (9, 12, '10002', 'puguan', '管理员', 'uv5ncait51w4ucv74o7pr1frvpcbeb3a', '2024-04-20 21:30:59', '2024-04-20 22:30:59', '运营部');
INSERT INTO `token` VALUES (10, 29, '10001', 'puguan', '管理员', 'nvfhrvxp2gfvyxrpa8ojata85xht7kfp', '2024-04-20 22:41:07', '2025-12-20 04:14:45', '人事部');
INSERT INTO `token` VALUES (11, 1713624346519, '80001', 'puguan', '管理员', 'cystink8j9q7leoxpp1wvocyzt8br9l2', '2024-04-20 22:46:24', '2024-04-20 23:47:13', '物流部');
INSERT INTO `token` VALUES (12, 38, '20010', 'yuangong', '员工', 'o0f765ucy0dgx6eplv6zxkp5eklulb3d', '2024-04-21 10:37:44', '2024-04-21 11:37:44', '');
INSERT INTO `token` VALUES (13, 30, '10002', 'puguan', '管理员', 'fd5aweziwxb2jghw3t7zstb6wm8oyd02', '2024-04-21 10:41:44', '2025-12-19 13:20:07', '运营部');
INSERT INTO `token` VALUES (14, 31, '10003', 'puguan', '管理员', 'acuc7ilhw2i3qv5cpjbtpc8e12hwuwnv', '2024-04-21 10:52:15', '2024-04-21 11:52:15', '财务部');
INSERT INTO `token` VALUES (15, 32, '10004', 'puguan', '管理员', 'b64uw0k31ftktrkkj1guaacp9cci5a6b', '2024-04-21 10:53:24', '2024-04-21 11:53:24', '销售部');
INSERT INTO `token` VALUES (16, 37, '20009', 'yuangong', '员工', '0ewsp0ia7uap4sdesfdt0y1qjcvmve59', '2024-06-03 17:24:53', '2024-06-03 18:24:53', '');
INSERT INTO `token` VALUES (17, 1717408709533, '90001', 'yuangong', '员工', 'q06ebnc58cx2z722gf4frzo8kqytpkc2', '2024-06-03 17:59:00', '2024-06-03 18:59:00', '');
INSERT INTO `token` VALUES (18, 33, '10005', 'puguan', '管理员', 'ty5bpnfebof6enpeizkny9ktpd5y6d26', '2025-12-16 21:09:48', '2025-12-16 14:19:19', '技术部');
INSERT INTO `token` VALUES (19, 60, '20032', 'yuangong', '员工', 'loai5gg8vir0f9mnwhte14muat2rkcxl', '2025-12-19 21:48:00', '2025-12-19 15:17:53', '');

-- ----------------------------
-- Table structure for tuixiu_daiyu
-- ----------------------------
DROP TABLE IF EXISTS `tuixiu_daiyu`;
CREATE TABLE `tuixiu_daiyu`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '待遇ID',
  `tuixiu_id` bigint NOT NULL COMMENT '退休ID（关联tuixiuxinxi）',
  `yanglaojin_base` decimal(10, 2) NOT NULL COMMENT '养老金基数',
  `yanglaojin_monthly` decimal(10, 2) NOT NULL COMMENT '月养老金',
  `yiliao_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未办理' COMMENT '医疗保险状态',
  `shebao_clear_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未清算' COMMENT '社保清算状态',
  `gongjijin_clear_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未清算' COMMENT '公积金清算状态',
  `clear_date` date NULL DEFAULT NULL COMMENT '清算完成日期',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_tuixiu_id`(`tuixiu_id` ASC) USING BTREE,
  CONSTRAINT `fk_tuixiu_daiyu` FOREIGN KEY (`tuixiu_id`) REFERENCES `tuixiuxinxi` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '退休待遇与清算表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tuixiu_daiyu
-- ----------------------------
INSERT INTO `tuixiu_daiyu` VALUES (1, 1, 6500.00, 3200.00, '已办理', '已清算', '已清算', '2038-01-15', '退休待遇已全部结清');
INSERT INTO `tuixiu_daiyu` VALUES (2, 2, 5800.00, 2800.00, '未办理', '未清算', '未清算', NULL, '等待审批完成');

-- ----------------------------
-- Table structure for tuixiu_shenpi
-- ----------------------------
DROP TABLE IF EXISTS `tuixiu_shenpi`;
CREATE TABLE `tuixiu_shenpi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '审批ID',
  `tuixiu_id` bigint NOT NULL COMMENT '退休ID（关联tuixiuxinxi）',
  `shenpi_ren` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '审批人',
  `shenpi_jieguo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '审批结果（通过/驳回）',
  `shenpi_yijian` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审批意见',
  `shenpi_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '审批时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_tuixiu_id`(`tuixiu_id` ASC) USING BTREE,
  CONSTRAINT `fk_tuixiu_shenpi` FOREIGN KEY (`tuixiu_id`) REFERENCES `tuixiuxinxi` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '退休审批记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tuixiu_shenpi
-- ----------------------------
INSERT INTO `tuixiu_shenpi` VALUES (1, 1, '人事部经理', '通过', '资料齐全，符合退休条件', '2025-12-19 15:47:14');
INSERT INTO `tuixiu_shenpi` VALUES (2, 2, '技术部负责人', '待审', '等待社保部门确认', '2025-12-19 15:47:14');
INSERT INTO `tuixiu_shenpi` VALUES (3, 4, 'admin', '通过', '管理员发起审批', '2025-12-19 12:00:05');
INSERT INTO `tuixiu_shenpi` VALUES (4, 2, '10001', '通过', '管理员发起审批', '2025-12-19 12:06:30');
INSERT INTO `tuixiu_shenpi` VALUES (5, 2, '10002', '通过', '管理员发起审批', '2025-12-19 12:11:23');
INSERT INTO `tuixiu_shenpi` VALUES (6, 4, '10002', '通过', '管理员发起审批', '2025-12-19 12:17:00');
INSERT INTO `tuixiu_shenpi` VALUES (7, 4, '10002', '通过', '管理员发起审批', '2025-12-19 12:20:21');

-- ----------------------------
-- Table structure for tuixiu_yujing
-- ----------------------------
DROP TABLE IF EXISTS `tuixiu_yujing`;
CREATE TABLE `tuixiu_yujing`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '预警ID',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID',
  `predict_retirement_date` date NOT NULL COMMENT '预计退休日期',
  `warning_time` date NOT NULL COMMENT '预警触发日期',
  `warning_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预警级别（提前3年/1年/半年）',
  `handled` tinyint NOT NULL DEFAULT 0 COMMENT '是否已处理（0=否，1=是）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
  INDEX `idx_warning_time`(`warning_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '退休预警表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tuixiu_yujing
-- ----------------------------
INSERT INTO `tuixiu_yujing` VALUES (1, 32, '2040-01-01', '2037-01-01', '提前3年', 0, '进入退休预警期');
INSERT INTO `tuixiu_yujing` VALUES (2, 33, '2040-01-01', '2039-01-01', '提前1年', 0, '需启动退休流程');

-- ----------------------------
-- Table structure for tuixiuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `tuixiuxinxi`;
CREATE TABLE `tuixiuxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '退休ID（主键）',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong表）',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工工号',
  `xingming` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工姓名',
  `bumen` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属部门',
  `xingbie` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '性别',
  `id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '身份证号',
  `chushengriqi` date NOT NULL COMMENT '出生日期',
  `retirement_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退休类型（正常退休/提前退休/延迟退休）',
  `retirement_date` date NOT NULL COMMENT '退休日期',
  `apply_date` date NOT NULL COMMENT '退休申请日期',
  `approval_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待审批' COMMENT '审批状态（待审批/已通过/未通过）',
  `handover_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未完成' COMMENT '工作交接状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注说明',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
  INDEX `idx_retirement_date`(`retirement_date` ASC) USING BTREE,
  CONSTRAINT `fk_tuixiu_yuangong` FOREIGN KEY (`yuangong_id`) REFERENCES `yuangong` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '退休信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tuixiuxinxi
-- ----------------------------
INSERT INTO `tuixiuxinxi` VALUES (1, 21, '20001', '张三', '人事部', '男', '440102197801011234', '1978-01-01', '正常退休', '2038-01-01', '2037-10-01', '已通过', '已完成', '达到法定退休年龄', '2025-12-19 15:47:03', '2025-12-19 15:47:03');
INSERT INTO `tuixiuxinxi` VALUES (2, 25, '20005', '张萌', '技术部', '女', '440100197901010025', '1979-03-08', '正常退休', '2034-03-08', '2033-11-29', '待审批', '未完成', '提前录入退休信息', '2025-12-19 15:47:03', '2025-12-19 20:18:23');
INSERT INTO `tuixiuxinxi` VALUES (3, 32, '10004', '刘康', '销售部', '男', '440100198001010032', '1980-01-01', '正常退休', '2040-01-01', '2039-10-01', '待审批', '未完成', '退休预登记', '2025-12-19 15:47:03', '2025-12-19 15:47:03');
INSERT INTO `tuixiuxinxi` VALUES (4, 33, '10005', '王坤', '技术部', '男', '440100198001010033', '1979-12-29', '正常退休', '2039-12-29', '2039-09-28', '审批中', '未完成', '退休预登记', '2025-12-19 15:47:03', '2025-12-19 12:20:21');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `image` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', 'admin', 'upload/image1.jpg', '管理员', '2024-03-06 17:49:21');

-- ----------------------------
-- Table structure for wenjianfenlei
-- ----------------------------
DROP TABLE IF EXISTS `wenjianfenlei`;
CREATE TABLE `wenjianfenlei`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `wenjianfenlei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '文件分类',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 129 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '文件分类' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wenjianfenlei
-- ----------------------------
INSERT INTO `wenjianfenlei` VALUES (121, '2024-03-06 17:49:21', '合同文件');
INSERT INTO `wenjianfenlei` VALUES (122, '2024-03-06 17:49:21', '行政文件');
INSERT INTO `wenjianfenlei` VALUES (123, '2024-03-06 17:49:21', '财务文件');
INSERT INTO `wenjianfenlei` VALUES (124, '2024-03-06 17:49:21', '技术文件');
INSERT INTO `wenjianfenlei` VALUES (125, '2024-03-06 17:49:21', '归档文件');
INSERT INTO `wenjianfenlei` VALUES (126, '2024-03-06 17:49:21', '拟定文件');
INSERT INTO `wenjianfenlei` VALUES (127, '2024-03-06 17:49:21', '审批文件');
INSERT INTO `wenjianfenlei` VALUES (128, '2024-03-06 17:49:21', '执行文件');


DROP TABLE IF EXISTS `lizhifengxian`;
CREATE TABLE `lizhifengxian` (
                                 `id` bigint NOT NULL AUTO_INCREMENT COMMENT '风险记录ID（主键）',
                                 `yuangong_id` bigint NOT NULL COMMENT '关联员工表ID（yuangong.id）',
                                 `xingming` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工姓名',
                                 `bumen` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属部门',
                                 `gangwei` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
                                 `ruzhi_nianxian` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '入职年限',
                                 `lizhi_gailv` decimal(5,2) NOT NULL COMMENT '离职概率（0.00-100.00）',
                                 `fengxian_dengji` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '风险等级（高风险/中风险/低风险）',
                                 `yuce_shijian` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '预测时间',
                                 `yujing_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未干预' COMMENT '预警状态（未干预/干预中/已完成）',
                                 `tezheng_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '特征信息（JSON格式存储Top3关键特征）',
                                 `beizhu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
                                 PRIMARY KEY (`id`) USING BTREE,
                                 INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
                                 INDEX `idx_bumen`(`bumen` ASC) USING BTREE,
                                 INDEX `idx_fengxian_dengji`(`fengxian_dengji` ASC) USING BTREE,
                                 CONSTRAINT `fk_lizhifengxian_yuangong` FOREIGN KEY (`yuangong_id`) REFERENCES `yuangong` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '离职风险表' ROW_FORMAT = Dynamic;

INSERT INTO `lizhifengxian` (`yuangong_id`, `xingming`, `bumen`, `gangwei`, `ruzhi_nianxian`, `lizhi_gailv`, `fengxian_dengji`, `yuce_shijian`, `yujing_status`, `tezheng_info`, `beizhu`) VALUES
(1, '刘泽涛', '技术部', '后端开发工程师', '3-5年', 78.50, '高风险', '2024-12-19 10:30:00', '干预中', '{"top1":"薪资涨幅","top2":"岗位变动频率","top3":"绩效评级"}', '近半年薪资未调整，岗位无晋升空间'),
(2, '张山', '销售部', '销售经理', '1-3年', 45.20, '中风险', '2024-12-19 10:30:00', '未干预', '{"top1":"考勤达标率","top2":"绩效评级","top3":"薪资涨幅"}', '近期考勤波动较大，业绩略有下滑'),
(3, '李芳', '人力资源部', 'HR专员', '5年以上', 22.80, '低风险', '2024-12-19 10:30:00', '未干预', '{"top1":"岗位变动频率","top2":"福利满意度","top3":"考勤达标率"}', '工作稳定，无明显离职倾向'),
(4, '王强', '技术部', '前端开发工程师', '1年以内', 82.30, '高风险', '2024-12-19 10:30:00', '干预中', '{"top1":"薪资涨幅","top2":"工作内容匹配度","top3":"绩效评级"}', '同行业薪资竞争力不足'),
(5, '赵敏', '财务部', '会计', '3-5年', 36.70, '中风险', '2024-12-19 10:30:00', '未干预', '{"top1":"岗位变动频率","top2":"绩效评级","top3":"考勤达标率"}', '寻求职业转型机会'),
(6, '陈明', '技术部', 'Java开发工程师', '1-3年', 72.50, '高风险', '2024-12-19 11:00:00', '未干预', '{"top1":"薪资涨幅","top2":"工作压力","top3":"绩效评级"}', '工作压力大，薪资增长缓慢'),
(7, '周丽', '销售部', '销售专员', '1年以内', 68.30, '中风险', '2024-12-19 11:00:00', '未干预', '{"top1":"绩效评级","top2":"考勤达标率","top3":"薪资涨幅"}', '业绩不达标，面临考核压力'),
(8, '吴刚', '运营部', '运营经理', '3-5年', 55.80, '中风险', '2024-12-19 11:00:00', '未干预', '{"top1":"岗位变动频率","top2":"绩效评级","top3":"工作内容匹配度"}', '岗位职责不清晰，工作内容匹配度低'),
(9, '郑华', '技术部', '测试工程师', '1-3年', 42.60, '中风险', '2024-12-19 11:00:00', '未干预', '{"top1":"考勤达标率","top2":"绩效评级","top3":"福利满意度"}', '考勤记录良好，但绩效一般'),
(10, '孙静', '人事部', '人事专员', '5年以上', 18.90, '低风险', '2024-12-19 11:00:00', '未干预', '{"top1":"岗位变动频率","top2":"福利满意度","top3":"考勤达标率"}', '工作稳定，满意度高'),
(11, '马超', '技术部', '架构师', '5年以上', 65.40, '中风险', '2024-12-19 11:30:00', '未干预', '{"top1":"薪资涨幅","top2":"工作压力","top3":"绩效评级"}', '技术能力强，但薪资与市场差距较大'),
(12, '黄娟', '财务部', '财务经理', '3-5年', 48.20, '中风险', '2024-12-19 11:30:00', '未干预', '{"top1":"岗位变动频率","top2":"绩效评级","top3":"工作内容匹配度"}', '工作内容单一，缺乏挑战性'),
(13, '林峰', '销售部', '大客户经理', '3-5年', 75.60, '高风险', '2024-12-19 11:30:00', '未干预', '{"top1":"薪资涨幅","top2":"绩效评级","top3":"工作压力"}', '业绩压力大，薪资增长有限'),
(14, '何梅', '运营部', '内容运营', '1-3年', 38.90, '中风险', '2024-12-19 11:30:00', '未干预', '{"top1":"考勤达标率","top2":"绩效评级","top3":"工作内容匹配度"}', '工作内容匹配度一般'),
(15, '罗强', '技术部', 'DevOps工程师', '1年以内', 81.20, '高风险', '2024-12-19 12:00:00', '未干预', '{"top1":"薪资涨幅","top2":"工作内容匹配度","top3":"绩效评级"}', '入职时间短，薪资竞争力不足'),
(16, '徐丽', '人事部', '招聘专员', '1-3年', 52.30, '中风险', '2024-12-19 12:00:00', '未干预', '{"top1":"绩效评级","top2":"岗位变动频率","top3":"考勤达标率"}', '招聘压力大，绩效波动'),
(17, '朱军', '财务部', '出纳', '1-3年', 35.80, '中风险', '2024-12-19 12:00:00', '未干预', '{"top1":"考勤达标率","top2":"绩效评级","top3":"福利满意度"}', '工作稳定但发展空间有限'),
(18, '高敏', '销售部', '销售助理', '1年以内', 58.70, '中风险', '2024-12-19 12:00:00', '未干预', '{"top1":"绩效评级","top2":"考勤达标率","top3":"工作内容匹配度"}', '业绩不稳定，需要更多培训'),
(19, '杨波', '技术部', 'Python开发工程师', '3-5年', 69.40, '中风险', '2024-12-19 12:30:00', '未干预', '{"top1":"薪资涨幅","top2":"岗位变动频率","top3":"绩效评级"}', '技术能力提升但薪资增长缓慢'),
(20, '刘芳', '运营部', '数据分析师', '1-3年', 44.50, '中风险', '2024-12-19 12:30:00', '未干预', '{"top1":"绩效评级","top2":"工作内容匹配度","top3":"考勤达标率"}', '工作内容匹配度一般，需要更多指导');


DROP TABLE IF EXISTS `ganyufangan`;
CREATE TABLE `ganyufangan` (
                               `id` bigint NOT NULL AUTO_INCREMENT COMMENT '方案ID（主键）',
                               `fengxian_id` bigint NOT NULL COMMENT '关联风险记录ID（lizhifengxian.id）',
                               `yuangong_id` bigint NOT NULL COMMENT '关联员工表ID（yuangong.id）',
                               `xingming` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工姓名',
                               `bumen` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属部门',
                               `fengxian_dengji` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '风险等级',
                               `fangan_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '方案类型（薪资调整/岗位晋升/福利优化/其他）',
                               `fangan_neirong` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '方案内容',
                               `yuqi_mubiao` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预期目标',
                               `zhixing_shijian` date DEFAULT NULL COMMENT '执行时间',
                               `fuzeren` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '负责人',
                               `zhixing_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待执行' COMMENT '执行状态（待执行/执行中/已完成/执行失败）',
                               `chuangjian_shijian` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `beizhu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`id`) USING BTREE,
                               INDEX `idx_fengxian_id`(`fengxian_id` ASC) USING BTREE,
                               INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE,
                               INDEX `idx_zhixing_status`(`zhixing_status` ASC) USING BTREE,
                               CONSTRAINT `fk_ganyufangan_fengxian` FOREIGN KEY (`fengxian_id`) REFERENCES `lizhifengxian` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
                               CONSTRAINT `fk_ganyufangan_yuangong` FOREIGN KEY (`yuangong_id`) REFERENCES `yuangong` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '干预方案表' ROW_FORMAT = Dynamic;

INSERT INTO `ganyufangan` (`fengxian_id`, `yuangong_id`, `xingming`, `bumen`, `fengxian_dengji`, `fangan_type`, `fangan_neirong`, `yuqi_mubiao`, `zhixing_shijian`, `fuzeren`, `zhixing_status`, `chuangjian_shijian`, `beizhu`) VALUES
(1, 1, '刘泽涛', '技术部', '高风险', '薪资调整', '建议上调薪资15%，同步沟通职业发展路径，明确晋升通道', '降低离职概率至30%以下', '2025-01-20', '张山', '执行中', '2024-12-19 10:35:00', '已与员工初步沟通，同意薪资调整方案'),
(4, 4, '王强', '技术部', '高风险', '薪资调整+岗位优化', '上调薪资20%，调整工作内容至核心项目组，配备导师指导', '降低离职概率至25%以下', '2025-01-15', '李芳', '待执行', '2024-12-19 10:40:00', '方案已审批，待通知员工'),
(2, 2, '张山', '销售部', '中风险', '绩效辅导', '安排资深销售经理一对一辅导，制定业绩提升计划，设置季度奖金激励', '稳定员工状态，离职概率降至30%以下', '2024-12-18', '王强', '已完成', '2024-12-19 10:45:00', '员工业绩回升，离职倾向缓解'),
(6, 6, '陈明', '技术部', '高风险', '薪资调整+工作压力缓解', '上调薪资12%，调整工作分配，减少加班时间，提供技术培训机会', '降低离职概率至35%以下', '2025-01-25', '张山', '待执行', '2024-12-19 11:05:00', '需要与员工沟通工作压力来源'),
(13, 13, '林峰', '销售部', '高风险', '薪资调整+绩效优化', '上调薪资18%，优化绩效考核标准，提供大客户资源支持', '降低离职概率至30%以下', '2025-01-30', '王强', '待执行', '2024-12-19 11:35:00', '大客户资源需要协调'),
(15, 15, '罗强', '技术部', '高风险', '薪资调整+导师指导', '上调薪资25%，配备资深DevOps工程师作为导师，参与核心项目', '降低离职概率至30%以下', '2025-02-01', '李芳', '待执行', '2024-12-19 12:05:00', '新员工需要更多关注'),
(7, 7, '周丽', '销售部', '中风险', '绩效辅导+培训', '安排销售培训课程，制定个人业绩提升计划，设置月度目标奖励', '稳定员工状态，提升业绩', '2025-01-10', '王强', '执行中', '2024-12-19 11:05:00', '员工积极性较高，配合度好'),
(8, 8, '吴刚', '运营部', '中风险', '岗位优化+职责明确', '明确岗位职责，优化工作流程，提供管理培训机会', '提升工作满意度，降低离职倾向', '2025-01-15', '李芳', '待执行', '2024-12-19 11:05:00', '需要与部门负责人沟通'),
(12, 12, '黄娟', '财务部', '中风险', '岗位晋升+工作内容优化', '提供财务分析相关项目，增加工作挑战性，规划晋升路径', '提升工作满意度', '2025-01-20', '李芳', '待执行', '2024-12-19 11:35:00', '需要评估员工能力'),
(19, 19, '杨波', '技术部', '中风险', '薪资调整+技术发展', '上调薪资10%，提供技术分享机会，参与技术选型决策', '提升技术影响力，降低离职倾向', '2025-01-25', '张山', '待执行', '2024-12-19 12:35:00', '技术能力强，需要更多认可');
-- ----------------------------
-- Table structure for wenjianxinxi
-- ----------------------------
DROP TABLE IF EXISTS `wenjianxinxi`;
CREATE TABLE `wenjianxinxi`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `wenjianfenlei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '文件分类',
  `shijian` datetime NULL DEFAULT NULL COMMENT '时间',
  `jianjie` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '简介',
  `fujian` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '附件',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 142 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '文件信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wenjianxinxi
-- ----------------------------
INSERT INTO `wenjianxinxi` VALUES (131, '2024-03-06 17:49:21', '合同', '合同文件', '2024-03-06 17:49:21', '合同', 'upload/1709718723915.doc');
INSERT INTO `wenjianxinxi` VALUES (132, '2024-03-06 17:49:21', '行政', '行政文件', '2024-03-06 17:49:21', '行政', 'upload/1710131473899.txt');
INSERT INTO `wenjianxinxi` VALUES (133, '2024-03-06 17:49:21', '财务', '财务文件', '2024-03-06 17:49:21', '财务', 'upload/1710132005115.docx');
INSERT INTO `wenjianxinxi` VALUES (134, '2024-03-06 17:49:21', '技术', '技术文件', '2024-03-06 17:49:21', '技术', 'upload/1710133550963.docx');
INSERT INTO `wenjianxinxi` VALUES (135, '2024-03-06 17:49:21', '归档', '归档文件', '2024-03-06 17:49:21', '归档', '');
INSERT INTO `wenjianxinxi` VALUES (136, '2024-03-06 17:49:21', '拟定', '拟定文件', '2024-03-06 17:49:21', '拟定', '');
INSERT INTO `wenjianxinxi` VALUES (137, '2024-03-06 17:49:21', '审批', '审批文件', '2024-03-06 17:49:21', '审批', '');
INSERT INTO `wenjianxinxi` VALUES (138, '2024-03-06 17:49:21', '执行', '执行文件', '2024-03-06 17:49:21', '执行', '');
INSERT INTO `wenjianxinxi` VALUES (140, '2024-06-03 17:22:59', '合同1', '合同文件', '2024-06-03 17:22:22', '', 'upload/1717406574719.docx');
INSERT INTO `wenjianxinxi` VALUES (141, '2024-06-03 17:52:42', '合同2', '合同文件', '2024-06-03 17:52:24', '', 'upload/1717408357349.docx');

-- ----------------------------
-- Table structure for yuangong
-- ----------------------------
DROP TABLE IF EXISTS `yuangong`;
CREATE TABLE `yuangong`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `mima` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '密码',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门',
  `xingbie` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `zhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职位',
  `jibengongzi` double(20, 0) NULL DEFAULT NULL COMMENT '基本工资',
  `shenfenzheng` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '身份证号',
  `chushengriqi` date NULL DEFAULT NULL COMMENT '出生日期',
  `hunfou` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '婚否',
  `xueli` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学历',
  `ruzhiriqi` date NULL DEFAULT NULL COMMENT '入职日期',
  `zhicheng` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职称',
  `bankcard` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '银行卡号',
  `dizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '住址',
  `entry_date` date NULL DEFAULT NULL COMMENT '入职日期',
  `position_id` int NULL DEFAULT NULL COMMENT '职位ID',
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '在职' COMMENT '在职/离职/退休/待入职',
  `emergency_contact` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `emergency_phone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `gangwei_manyidu` decimal(3, 1) NULL DEFAULT 3.0 COMMENT '岗位满意度（1-5分）',
  `gongzuo_yali` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '中等' COMMENT '工作压力（低/中等/高）',
  `last_promotion_date` date NULL DEFAULT NULL COMMENT '上次晋升日期',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `yuangonggonghao`(`yuangonggonghao` ASC) USING BTREE,
  INDEX `yuangongxingming`(`yuangongxingming` ASC, `bumen` ASC, `xingbie` ASC, `lianxidianhua` ASC, `zhiwei` ASC, `jibengongzi` ASC) USING BTREE,
  INDEX `yuangongxingming_2`(`yuangongxingming` ASC, `bumen` ASC, `xingbie` ASC, `lianxidianhua` ASC, `zhiwei` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1765888619768 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '员工' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of yuangong
-- ----------------------------
INSERT INTO `yuangong` VALUES (21, '2024-03-06 17:49:21', '20001', '张三', '123456', '人事部', '男', '18323881111', '', '普通员工', 3000, '440102197801011234', '1978-01-01', '是', '本科', '2020-03-15', '助理工程师', '6222021234567890123', '广州市天河区XX路XX号', '2020-03-15', 38, '离职', '张三父亲', '13800000021', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (22, '2024-03-06 17:49:21', '20002', '王宝泉', '123456', '运营部', '男', '18723888882', 'upload/yuangong_touxiang2.jpg', '组长', 4000, '440103198005123456', '1980-05-12', '否', '硕士', '2021-07-01', '工程师', '6222029876543210987', '深圳市南山区XX街XX号', '2021-07-01', 37, '在职', '王宝泉父亲', '13800000022', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (23, '2024-03-06 17:49:21', '20003', '李华祥', '123456', '财务部', '男', '18723888883', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100198001010023', '1980-11-25', '否', '大专', '2022-09-01', '无', '6222020000004023', '财务部员工公寓5号', '2022-09-01', 38, '离职', '李华祥父亲', '13800000023', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (24, '2024-03-06 17:49:21', '20004', '张猛', '123456', '销售部', '男', '18723888884', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010024', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002024', '销售部主任办公区3号', '2020-04-01', 36, '在职', '张猛父亲', '13800000024', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (25, '2024-03-06 17:49:21', '20005', '张萌', '123456', '技术部', '女', '18723888885', 'upload/yuangong_touxiang5.jpg', '组长', 4000, '440100197901010025', '1979-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003025', '技术部组长宿舍4号', '2021-07-01', 37, '在职', '张萌父亲', '13800000025', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (26, '2024-03-06 17:49:21', '20006', '刘泽涛', '123456', '后勤部', '男', '18723888886', 'upload/yuangong_touxiang6.jpg', '普通员工', 3000, '440100199501010026', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004026', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '刘泽涛父亲', '13800000026', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (27, '2024-03-06 17:49:21', '20007', '李华', '123456', '品控部', '女', '18723888887', 'upload/yuangong_touxiang7.jpg', '经理', 6000, '440100198201010027', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001027', '苏州市工业园区经理质检路2号', '2019-06-01', 35, '在职', '李华父亲', '13800000027', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (28, '2024-03-06 17:49:21', '20008', '李德馨', '123456', '客服部', '女', '18723888888', 'upload/yuangong_touxiang8.jpg', '经理', 6000, '440100198201010028', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001028', '成都市高新区经理服务街2号', '2019-06-01', 35, '在职', '李德馨父亲', '13800000028', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (29, '2024-04-18 10:49:59', '10001', '李明', '123456', '人事部', '男', '15723888881', 'upload/1713776062340.figure1', '主管', 10000, '440100198501010029', '1985-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000029', '广州市天河区主管路1号', '2018-03-01', 34, '在职', '李明配偶', '15700000029', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (30, '2024-04-18 10:50:04', '10002', '张莉', '123456', '运营部', '女', '13823888882', 'upload/puguan_touxiang2.jpg', '主管', 7000, '440100198201010030', '1982-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000030', '深圳市南山区主管街1号', '2018-03-01', 34, '在职', '张莉配偶', '15700000030', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (31, '2024-04-18 10:50:08', '10003', '李斯', '123456', '财务部', '男', '13823888883', 'upload/puguan_touxiang3.jpg', '主管', 7000, '440100198401010031', '1984-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000031', '广州市越秀区主管巷1号', '2018-03-01', 34, '在职', '李斯配偶', '15700000031', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (32, '2024-04-18 10:50:14', '10004', '刘康', '123456', '销售部', '男', '13823888884', 'upload/puguan_touxiang4.jpg', '主管', 7000, '440100198001010032', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000032', '上海市浦东新区主管大道1号', '2018-03-01', 34, '在职', '刘康配偶', '15700000032', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (33, '2024-04-18 10:50:18', '10005', '王坤', '123456', '技术部', '男', '13823888885', 'upload/puguan_touxiang5.jpg', '主管', 7000, '440100198001010033', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000033', '杭州市西湖区主管科技园1号', '2018-03-01', 34, '在职', '王坤配偶', '15700000033', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (34, '2024-04-18 10:50:22', '10006', '张静怡', '123456', '后勤部', '女', '13823888886', 'upload/puguan_touxiang6.jpg', '主管', 7000, '440100198001010034', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000034', '北京市朝阳区主管后勤园1号', '2018-03-01', 34, '在职', '张静怡配偶', '15700000034', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (35, '2024-04-18 10:50:26', '10007', '林文彦', '123456', '品控部', '男', '13823888887', 'upload/puguan_touxiang7.jpg', '主管', 7000, '440100198001010035', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000035', '苏州市工业园区主管质检路1号', '2018-03-01', 34, '在职', '林文彦配偶', '15700000035', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (36, '2024-04-18 10:50:47', '10008', '许梦恩', '123456', '客服部', '女', '15723888888', 'upload/puguan_touxiang8.jpg', '主管', 7000, '440100198001010036', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000036', '成都市高新区主管服务街1号', '2018-03-01', 34, '在职', '许梦恩配偶', '15700000036', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (37, '2024-04-18 11:05:35', '20009', '龙家锐', '123456', '人事部', '男', '18723888811', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010037', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004037', '人事部员工公寓5号', '2022-09-01', 38, '在职', '龙家锐父亲', '13800000037', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (38, '2024-04-18 11:05:43', '20010', '龚尧莞', '123456', '人事部', '男', '18723888812', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010038', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004038', '人事部员工公寓5号', '2022-09-01', 38, '在职', '龚尧莞父亲', '13800000038', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (39, '2024-04-18 11:05:49', '20011', '齐新燕', '123456', '人事部', '男', '18723888813', 'upload/yuangong_touxiang3.jpg', '组长', 4000, '440100199001010039', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003039', '人事部组长宿舍4号', '2021-07-01', 37, '在职', '齐新燕父亲', '13800000039', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (40, '2024-04-18 11:05:54', '20012', '车少飞', '123456', '人事部', '男', '18723888814', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010040', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002040', '人事部主任办公区3号', '2020-04-01', 36, '在职', '车少飞父亲', '13800000040', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (41, '2024-04-18 11:06:00', '20013', '龙家铸', '123456', '人事部', '女', '18723888815', 'upload/yuangong_touxiang5.jpg', '主任', 5000, '440100198501010041', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002041', '人事部主任办公区3号', '2020-04-01', 36, '在职', '龙家铸父亲', '13800000041', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (42, '2024-04-18 11:06:09', '20014', '赖鸿华', '123456', '人事部', '男', '18723888816', 'upload/yuangong_touxiang6.jpg', '组长', 4000, '440100199001010042', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003042', '人事部组长宿舍4号', '2021-07-01', 37, '在职', '赖鸿华父亲', '13800000042', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (43, '2024-04-18 11:06:17', '20015', '龙宣霖', '123456', '人事部', '女', '18723888817', 'upload/yuangong_touxiang7.jpg', '经理', 6000, '440100198201010043', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001043', '广州市天河区经理路2号', '2019-06-01', 35, '在职', '龙宣霖父亲', '13800000043', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (44, '2024-04-18 11:08:08', '20016', '齐晓巍', '123456', '运营部', '女', '18723888818', 'upload/yuangong_touxiang8.jpg', '经理', 6000, '440100198201010044', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001044', '深圳市南山区经理街2号', '2019-06-01', 35, '在职', '齐晓巍父亲', '13800000044', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (45, '2024-04-18 11:08:13', '20017', '连俊勤', '123456', '运营部', '男', '18723888819', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010045', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004045', '运营部员工公寓5号', '2022-09-01', 38, '在职', '连俊勤父亲', '13800000045', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (46, '2024-04-18 11:08:18', '20018', '齐明星', '123456', '运营部', '女', '18723888821', 'upload/yuangong_touxiang2.jpg', '组长', 4000, '440100199001010046', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003046', '运营部组长宿舍4号', '2021-07-01', 37, '在职', '齐明星父亲', '13800000046', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (47, '2024-04-18 11:08:23', '20019', '黄相杰', '123456', '运营部', '男', '18723888822', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010047', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004047', '运营部员工公寓5号', '2022-09-01', 38, '在职', '黄相杰父亲', '13800000047', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (48, '2024-04-18 11:08:37', '20020', '龚小虎', '123456', '运营部', '男', '18723888823', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010048', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002048', '运营部主任办公区3号', '2020-04-01', 36, '在职', '龚小虎父亲', '13800000048', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (49, '2024-04-18 11:09:14', '20021', '连传杰', '123456', '运营部', '男', '18723888824', 'upload/yuangong_touxiang5.jpg', '组长', 4000, '440100199001010049', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003049', '运营部组长宿舍4号', '2021-07-01', 37, '在职', '连传杰父亲', '13800000049', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (50, '2024-04-18 11:15:05', '20022', '龙川凤', '123456', '财务部', '男', '18723888825', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010050', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004050', '财务部员工公寓5号', '2022-09-01', 38, '在职', '龙川凤父亲', '13800000050', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (51, '2024-04-18 11:15:09', '20023', '黄益泉', '123456', '财务部', '男', '18723888826', 'upload/yuangong_touxiang2.jpg', '组长', 4000, '440100199001010051', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003051', '财务部组长宿舍4号', '2021-07-01', 37, '在职', '黄益泉父亲', '13800000051', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (52, '2024-04-18 11:15:16', '20024', '黄益波', '123456', '财务部', '男', '18723888827', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010052', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004052', '财务部员工公寓5号', '2022-09-01', 38, '在职', '黄益波父亲', '13800000052', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (53, '2024-04-18 11:17:03', '20025', '米培燕', '123456', '销售部', '男', '18723888828', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010053', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002053', '销售部主任办公区3号', '2020-04-01', 36, '在职', '米培燕父亲', '13800000053', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (54, '2024-04-18 11:17:08', '20026', '连保健', '123456', '销售部', '女', '18723888829', 'upload/yuangong_touxiang5.jpg', '组长', 4000, '440100199001010054', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003054', '销售部组长宿舍4号', '2021-07-01', 37, '在职', '连保健父亲', '13800000054', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (55, '2024-04-18 11:17:26', '20027', '齐旺梅', '123456', '销售部', '男', '18723888831', 'upload/yuangong_touxiang6.jpg', '普通员工', 3000, '440100199501010055', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004055', '销售部员工公寓5号', '2022-09-01', 38, '在职', '齐旺梅父亲', '13800000055', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (56, '2024-04-18 11:17:30', '20028', '章小艾', '123456', '销售部', '女', '18723888832', 'upload/yuangong_touxiang7.jpg', '普通员工', 3000, '440100199501010056', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004056', '销售部员工公寓5号', '2022-09-01', 38, '在职', '章小艾父亲', '13800000056', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (57, '2024-04-18 11:17:33', '20029', '刘晨', '123456', '销售部', '女', '18723888833', 'upload/yuangong_touxiang8.jpg', '普通员工', 3000, '440100199501010057', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004057', '销售部员工公寓5号', '2022-09-01', 38, '在职', '刘晨父亲', '13800000057', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (58, '2024-04-18 11:17:36', '20030', '李德刚', '123456', '销售部', '男', '18723888834', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010058', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004058', '销售部员工公寓5号', '2022-09-01', 38, '在职', '李德刚父亲', '13800000058', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (59, '2024-04-18 11:17:39', '20031', '王小敏', '123456', '销售部', '女', '18723888835', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010059', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004059', '销售部员工公寓5号', '2022-09-01', 38, '在职', '王小敏父亲', '13800000059', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (60, '2024-04-18 11:17:43', '20032', '黄小琥', '123456', '销售部', '男', '18723888836', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010060', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004060', '销售部员工公寓5号', '2022-09-01', 38, '在职', '黄小琥父亲', '13800000060', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (61, '2024-04-18 11:17:56', '20033', '张六红', '123456', '销售部', '男', '18723888837', 'upload/yuangong_touxiang4.jpg', '普通员工', 3000, '440100199501010061', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004061', '销售部员工公寓5号', '2022-09-01', 38, '在职', '张六红父亲', '13800000061', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (62, '2024-04-18 11:19:48', '20034', '黄文望', '123456', '技术部', '男', '18723888838', 'upload/yuangong_touxiang5.jpg', '经理', 6000, '440100198201010062', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001062', '杭州市西湖区经理科技园2号', '2019-06-01', 35, '在职', '黄文望父亲', '13800000062', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (63, '2024-04-18 11:19:52', '20035', '陆展博', '123456', '技术部', '女', '18723888839', 'upload/yuangong_touxiang6.jpg', '普通员工', 3000, '440100199501010063', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004063', '技术部员工公寓5号', '2022-09-01', 38, '在职', '陆展博父亲', '13800000063', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (64, '2024-04-18 11:19:56', '20036', '刘凯', '123456', '技术部', '男', '18723888841', 'upload/yuangong_touxiang7.jpg', '组长', 4000, '440100199001010064', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003064', '技术部组长宿舍4号', '2021-07-01', 37, '在职', '刘凯父亲', '13800000064', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (65, '2024-04-18 11:20:00', '20037', '李杰', '123456', '技术部', '女', '18723888842', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010065', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004065', '技术部员工公寓5号', '2022-09-01', 38, '在职', '李杰父亲', '13800000065', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (66, '2024-04-18 11:20:04', '20038', '张夏', '123456', '技术部', '男', '18723888843', 'upload/yuangong_touxiang2.jpg', '主任', 5000, '440100198501010066', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002066', '技术部主任办公区3号', '2020-04-01', 36, '在职', '张夏父亲', '13800000066', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (67, '2024-04-18 11:20:10', '20039', '张梦', '123456', '技术部', '男', '18723888844', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010067', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004067', '技术部员工公寓5号', '2022-09-01', 38, '在职', '张梦父亲', '13800000067', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (68, '2024-04-18 11:45:38', '20040', '吴若', '123456', '后勤部', '男', '18723888845', 'upload/yuangong_touxiang4.jpg', '经理', 6000, '440100198201010068', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001068', '北京市朝阳区经理后勤园2号', '2019-06-01', 35, '在职', '吴若父亲', '13800000068', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (69, '2024-04-18 11:45:42', '20041', '吴雨霏', '123456', '后勤部', '男', '18723888846', 'upload/yuangong_touxiang5.jpg', '普通员工', 3000, '440100199501010069', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004069', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '吴雨霏父亲', '13800000069', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (70, '2024-04-18 11:45:45', '20042', '张山', '123456', '后勤部', '女', '18723888847', 'upload/yuangong_touxiang6.jpg', '组长', 4000, '440100199001010070', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003070', '后勤部组长宿舍4号', '2021-07-01', 37, '在职', '张山父亲', '13800000070', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (71, '2024-04-18 11:45:56', '20043', '张东八', '123456', '后勤部', '男', '18723888848', 'upload/yuangong_touxiang7.jpg', '普通员工', 3000, '440100199501010071', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004071', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '张东八父亲', '13800000071', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (72, '2024-04-18 11:46:00', '20044', '陈春', '123456', '后勤部', '女', '18723888849', 'upload/yuangong_touxiang8.jpg', '主任', 5000, '440100198501010072', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002072', '后勤部主任办公区3号', '2020-04-01', 36, '在职', '陈春父亲', '13800000072', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (73, '2024-04-18 11:46:04', '20045', '陈飞翔', '123456', '后勤部', '女', '18723888851', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010073', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004073', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '陈飞翔父亲', '13800000073', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (74, '2024-04-18 11:46:11', '20046', '王大诺', '123456', '后勤部', '男', '18723888852', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010074', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004074', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '王大诺父亲', '13800000074', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (75, '2024-04-18 11:46:16', '20047', '王小菜', '123456', '后勤部', '女', '18723888853', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010075', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004075', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '王小菜父亲', '13800000075', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (76, '2024-04-18 11:48:43', '20048', '张佳佳', '123456', '品控部', '男', '18723888854', 'upload/yuangong_touxiang4.jpg', '经理', 6000, '440100198201010076', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001076', '苏州市工业园区经理质检路2号', '2019-06-01', 35, '在职', '张佳佳父亲', '13800000076', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (77, '2024-04-18 11:48:46', '20049', '张佳暖', '123456', '品控部', '男', '18723888855', 'upload/yuangong_touxiang5.jpg', '普通员工', 3000, '440100199501010077', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004077', '品控部员工公寓5号', '2022-09-01', 38, '在职', '张佳暖父亲', '13800000077', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (78, '2024-04-18 11:48:50', '20050', '叶静漪', '123456', '品控部', '男', '18723888856', 'upload/yuangong_touxiang6.jpg', '组长', 4000, '440100199001010078', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003078', '品控部组长宿舍4号', '2021-07-01', 37, '在职', '叶静漪父亲', '13800000078', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (79, '2024-04-18 11:48:55', '20052', '陈俊铭', '123456', '品控部', '男', '18723888857', 'upload/yuangong_touxiang7.jpg', '普通员工', 3000, '440100199501010079', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004079', '品控部员工公寓5号', '2022-09-01', 38, '在职', '陈俊铭父亲', '13800000079', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (80, '2024-04-18 11:49:04', '20053', '胡宇文', '123456', '品控部', '男', '18723888858', 'upload/yuangong_touxiang8.jpg', '主任', 5000, '440100198501010080', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002080', '品控部主任办公区3号', '2020-04-01', 36, '在职', '胡宇文父亲', '13800000080', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (81, '2024-04-18 11:55:50', '20054', '刘培', '123456', '客服部', '女', '18723888859', 'upload/yuangong_touxiang1.jpg', '经理', 6000, '440100198201010081', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001081', '成都市高新区经理服务街2号', '2019-06-01', 35, '在职', '刘培父亲', '13800000081', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (82, '2024-04-18 11:55:54', '20055', '李翰林', '123456', '客服部', '男', '18723888861', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010082', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004082', '客服部员工公寓5号', '2022-09-01', 38, '在职', '李翰林父亲', '13800000082', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (83, '2024-04-18 11:55:57', '20056', '杨蒙', '123456', '客服部', '女', '18723888862', 'upload/yuangong_touxiang3.jpg', '组长', 4000, '440100199001010083', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003083', '客服部组长宿舍4号', '2021-07-01', 37, '在职', '杨蒙父亲', '13800000083', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (84, '2024-04-18 11:56:06', '20057', '吕士奇', '123456', '客服部', '男', '18723888863', 'upload/yuangong_touxiang4.jpg', '普通员工', 3000, '440100199501010084', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004084', '客服部员工公寓5号', '2022-09-01', 38, '在职', '吕士奇父亲', '13800000084', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (1717408709533, '2024-06-03 17:58:29', '90001', '小明', '123456', '物流部', '男', '18323881109', '', '普通员工', 3000, '440100199501019533', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222021717408713', '广州市白云区物流园5号', '2022-09-01', 38, '在职', '小明母亲', '18323889999', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (1765888619637, '2025-12-16 12:37:00', '1765888619637', '张华毅', '123456', '技术部', '男', '13288888884', NULL, '普通员工', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '在职', NULL, NULL, 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (1765888619638, '2025-12-20 11:01:41', '2023001', '陈宇', '123456', '人事部', '男', '13800138001', NULL, '专员', 4500, '440102199501101234', '1995-01-10', '否', '本科', '2023-01-15', '助理工程师', '6222021234567890123', '广州市天河区天河路1号', '2023-01-15', NULL, '在职', '陈父', '13800138002', 4.2, '中等', '2023-07-15');
INSERT INTO `yuangong` VALUES (1765888619639, '2025-12-20 11:01:41', '2023002', '林晓', '123456', '运营部', '女', '13800138003', NULL, '组长', 6000, '440103199305123456', '1993-05-12', '是', '本科', '2022-03-20', '工程师', '6222021234567890124', '深圳市南山区科技园2号', '2022-03-20', NULL, '在职', '林母', '13800138004', 3.8, '中等', '2022-09-20');
INSERT INTO `yuangong` VALUES (1765888619640, '2025-12-20 11:01:41', '2023003', '赵阳', '123456', '财务部', '男', '13800138005', NULL, '财务会计', 5500, '440104199008205678', '1990-08-20', '是', '本科', '2021-07-01', '中级会计师', '6222021234567890125', '广州市越秀区北京路3号', '2021-07-01', NULL, '在职', '赵父', '13800138006', 4.0, '低', '2022-01-01');
INSERT INTO `yuangong` VALUES (1765888619641, '2025-12-20 11:01:41', '2023004', '黄丽', '123456', '销售部', '女', '13800138007', NULL, '销售代表', 5000, '440105199703157890', '1997-03-15', '否', '大专', '2023-05-10', '无', '6222021234567890126', '上海市浦东新区陆家嘴4号', '2023-05-10', NULL, '在职', '黄母', '13800138008', 3.5, '高', '2023-05-10');
INSERT INTO `yuangong` VALUES (1765888619642, '2025-12-20 11:01:41', '2023005', '周明', '123456', '技术部', '男', '13800138009', NULL, '高级工程师', 8000, '440106198810251234', '1988-10-25', '是', '硕士', '2020-09-01', '高级工程师', '6222021234567890127', '杭州市西湖区科技园5号', '2020-09-01', NULL, '在职', '周父', '13800138010', 4.5, '中等', '2021-09-01');
INSERT INTO `yuangong` VALUES (1765888619643, '2025-12-20 11:01:41', '2023006', '吴婷', '123456', '客服部', '女', '13800138011', NULL, '客服专员', 4200, '440107199907123456', '1999-07-12', '否', '大专', '2023-10-08', '无', '6222021234567890128', '成都市高新区天府大道6号', '2023-10-08', NULL, '在职', '吴母', '13800138012', 3.7, '低', '2023-10-08');
INSERT INTO `yuangong` VALUES (1765888619644, '2025-12-20 11:01:41', '2023007', '郑涛', '123456', '物流部', '男', '13800138013', NULL, '物流专员', 4800, '440108199602201234', '1996-02-20', '否', '大专', '2022-06-15', '无', '6222021234567890129', '广州市白云区物流园7号', '2022-06-15', NULL, '在职', '郑父', '13800138014', 3.9, '中等', '2023-06-15');
INSERT INTO `yuangong` VALUES (1765888619645, '2025-12-20 11:01:41', '2023008', '王芳', '123456', '品控部', '女', '13800138015', NULL, '品控专员', 4600, '440109199404185678', '1994-04-18', '是', '本科', '2021-08-20', '助理工程师', '6222021234567890130', '苏州市工业园区质检路8号', '2021-08-20', NULL, '在职', '王母', '13800138016', 4.1, '低', '2022-08-20');
INSERT INTO `yuangong` VALUES (1765888619646, '2025-12-20 11:01:41', '2023009', '刘强', '123456', '市场部', '男', '13800138017', NULL, '市场专员', 5200, '440110199309101234', '1993-09-10', '否', '本科', '2022-04-01', '无', '6222021234567890131', '深圳市南山区市场路9号', '2022-04-01', NULL, '在职', '刘父', '13800138018', 3.6, '高', '2022-04-01');
INSERT INTO `yuangong` VALUES (1765888619647, '2025-12-20 11:01:41', '2023010', '孙悦', '123456', '研发部', '女', '13800138019', NULL, '工程师', 6500, '440111199203151234', '1992-03-15', '是', '硕士', '2020-11-01', '工程师', '6222021234567890132', '杭州市西湖区研发园10号', '2020-11-01', NULL, '在职', '孙母', '13800138020', 4.3, '中等', '2021-11-01');
INSERT INTO `yuangong` VALUES (1765888619648, '2025-12-20 11:01:41', '2023011', '朱敏', '123456', '行政部', '女', '13800138021', NULL, '行政专员', 4300, '440112199805251234', '1998-05-25', '否', '大专', '2023-03-10', '无', '6222021234567890133', '广州市天河区行政街11号', '2023-03-10', NULL, '在职', '朱母', '13800138022', 4.0, '低', '2023-03-10');
INSERT INTO `yuangong` VALUES (1765888619649, '2025-12-20 11:01:41', '2023012', '胡明', '123456', '采购部', '男', '13800138023', NULL, '采购专员', 5300, '440113199507301234', '1995-07-30', '是', '本科', '2022-01-15', '无', '6222021234567890134', '上海市浦东新区采购路12号', '2022-01-15', NULL, '在职', '胡父', '13800138024', 3.8, '中等', '2023-01-15');
INSERT INTO `yuangong` VALUES (1765888619650, '2025-12-20 11:01:41', '2023013', '林娜', '123456', '法务部', '女', '13800138025', NULL, '法务专员', 6000, '440114199108121234', '1991-08-12', '是', '本科', '2020-07-01', '律师', '6222021234567890135', '广州市越秀区法务街13号', '2020-07-01', NULL, '在职', '林父', '13800138026', 4.4, '低', '2021-07-01');
INSERT INTO `yuangong` VALUES (1765888619651, '2025-12-20 11:01:41', '2023014', '高明', '123456', '公关部', '男', '13800138027', NULL, '公关专员', 5100, '440115199709201234', '1997-09-20', '否', '本科', '2023-02-10', '无', '6222021234567890136', '深圳市南山区公关路14号', '2023-02-10', NULL, '在职', '高父', '13800138028', 3.7, '中等', '2023-02-10');
INSERT INTO `yuangong` VALUES (1765888619652, '2025-12-20 11:01:41', '2023015', '田甜', '123456', '设计部', '女', '13800138029', NULL, '设计师', 5800, '440116199410151234', '1994-10-15', '否', '本科', '2022-05-01', '设计师', '6222021234567890137', '杭州市西湖区设计路15号', '2022-05-01', NULL, '在职', '田母', '13800138030', 4.2, '高', '2023-05-01');
INSERT INTO `yuangong` VALUES (1765888619653, '2025-12-20 11:01:41', '2023016', '冯军', '123456', '培训部', '男', '13800138031', NULL, '培训师', 5600, '440117199011201234', '1990-11-20', '是', '硕士', '2019-09-01', '高级培训师', '6222021234567890138', '成都市高新区培训路16号', '2019-09-01', NULL, '在职', '冯父', '13800138032', 4.5, '中等', '2020-09-01');
INSERT INTO `yuangong` VALUES (1765888619654, '2025-12-20 11:01:41', '2023017', '曹颖', '123456', '质检部', '女', '13800138033', NULL, '质检专员', 4700, '440118199612051234', '1996-12-05', '否', '本科', '2022-08-15', '助理工程师', '6222021234567890139', '苏州市工业园区质检路17号', '2022-08-15', NULL, '在职', '曹母', '13800138034', 3.9, '低', '2023-08-15');
INSERT INTO `yuangong` VALUES (1765888619655, '2025-12-20 11:01:41', '2023018', '韩磊', '123456', '项目部', '男', '13800138035', NULL, '项目经理', 7000, '440119198901101234', '1989-01-10', '是', '本科', '2018-06-01', '中级项目经理', '6222021234567890140', '广州市天河区项目路18号', '2018-06-01', NULL, '在职', '韩父', '13800138036', 4.3, '高', '2019-06-01');
INSERT INTO `yuangong` VALUES (1765888619656, '2025-12-20 11:01:41', '2023019', '沈丽', '123456', '数据部', '女', '13800138037', NULL, '数据分析师', 6300, '440120199302151234', '1993-02-15', '否', '硕士', '2021-03-01', '数据分析师', '6222021234567890141', '上海市浦东新区数据路19号', '2021-03-01', NULL, '在职', '沈母', '13800138038', 4.4, '中等', '2022-03-01');
INSERT INTO `yuangong` VALUES (1765888619657, '2025-12-20 11:01:41', '2023020', '彭宇', '123456', '风控部', '男', '13800138039', NULL, '风控专员', 5900, '440121199203201234', '1992-03-20', '是', '本科', '2020-04-01', '风控师', '6222021234567890142', '广州市越秀区风控路20号', '2020-04-01', NULL, '在职', '彭父', '13800138040', 4.1, '低', '2021-04-01');
INSERT INTO `yuangong` VALUES (1765888619658, '2025-12-20 11:01:41', '2023021', '吕佳', '123456', '人力发展部', '女', '13800138041', NULL, '专员', 4900, '440122199804151234', '1998-04-15', '否', '本科', '2023-01-10', '无', '6222021234567890143', '深圳市南山区人力路21号', '2023-01-10', NULL, '在职', '吕母', '13800138042', 3.8, '中等', '2023-01-10');
INSERT INTO `yuangong` VALUES (1765888619659, '2025-12-20 11:01:41', '2023022', '姜峰', '123456', '品牌部', '男', '13800138043', NULL, '品牌专员', 5400, '440123199505201234', '1995-05-20', '否', '本科', '2022-07-01', '无', '6222021234567890144', '杭州市西湖区品牌路22号', '2022-07-01', NULL, '在职', '姜父', '13800138044', 3.6, '低', '2023-07-01');
INSERT INTO `yuangong` VALUES (1765888619660, '2025-12-20 11:01:41', '2023023', '薛梅', '123456', '渠道部', '女', '13800138045', NULL, '渠道专员', 5200, '440124199406151234', '1994-06-15', '是', '本科', '2021-09-01', '无', '6222021234567890145', '成都市高新区渠道路23号', '2021-09-01', NULL, '在职', '薛母', '13800138046', 4.0, '中等', '2022-09-01');
INSERT INTO `yuangong` VALUES (1765888619661, '2025-12-20 11:01:41', '2023024', '魏强', '123456', '大客户部', '男', '13800138047', NULL, '销售主管', 6800, '440125199007201234', '1990-07-20', '是', '本科', '2019-08-01', '销售主管', '6222021234567890146', '广州市天河区大客户路24号', '2019-08-01', NULL, '在职', '魏父', '13800138048', 4.2, '高', '2020-08-01');
INSERT INTO `yuangong` VALUES (1765888619662, '2025-12-20 11:01:41', '2023025', '陶丽', '123456', '新零售部', '女', '13800138049', NULL, '运营专员', 5500, '440126199608151234', '1996-08-15', '否', '本科', '2022-02-01', '无', '6222021234567890147', '上海市浦东新区新零售路25号', '2022-02-01', NULL, '在职', '陶母', '13800138050', 3.9, '中等', '2023-02-01');
INSERT INTO `yuangong` VALUES (1765888619663, '2025-12-20 11:01:41', '2023026', '侯亮', '123456', '海外业务部', '男', '13800138051', NULL, '海外销售', 7200, '440127198809201234', '1988-09-20', '是', '硕士', '2018-10-01', '高级销售', '6222021234567890148', '广州市越秀区海外路26号', '2018-10-01', NULL, '在职', '侯父', '13800138052', 4.4, '高', '2019-10-01');
INSERT INTO `yuangong` VALUES (1765888619664, '2025-12-20 11:01:41', '2023027', '孟佳', '123456', '创新业务部', '女', '13800138053', NULL, '业务专员', 5100, '440128199710151234', '1997-10-15', '否', '本科', '2023-04-01', '无', '6222021234567890149', '深圳市南山区创新路27号', '2023-04-01', NULL, '在职', '孟母', '13800138054', 3.7, '中等', '2023-04-01');
INSERT INTO `yuangong` VALUES (1765888619665, '2025-12-20 11:01:41', '2023028', '尹涛', '123456', '供应链部', '男', '13800138055', NULL, '供应链专员', 5700, '440129199311201234', '1993-11-20', '是', '本科', '2021-05-01', '无', '6222021234567890150', '杭州市西湖区供应链路28号', '2021-05-01', NULL, '在职', '尹父', '13800138056', 4.1, '低', '2022-05-01');
INSERT INTO `yuangong` VALUES (1765888619666, '2025-12-20 11:01:41', '2023029', '秦颖', '123456', '审计部', '女', '13800138057', NULL, '审计专员', 6100, '440130199112151234', '1991-12-15', '是', '本科', '2020-06-01', '审计师', '6222021234567890151', '成都市高新区审计路29号', '2020-06-01', NULL, '在职', '秦母', '13800138058', 4.3, '中等', '2021-06-01');
INSERT INTO `yuangong` VALUES (1765888619667, '2025-12-20 11:01:41', '2023030', '尤勇', '123456', '人事部', '男', '13800138059', NULL, '主管', 6500, '440131198701201234', '1987-01-20', '是', '本科', '2017-07-01', '人力资源主管', '6222021234567890152', '广州市天河区人事路30号', '2017-07-01', NULL, '在职', '尤父', '13800138060', 4.5, '中等', '2018-07-01');
INSERT INTO `yuangong` VALUES (1765888619668, '2025-12-20 11:01:41', '2023031', '舒婷', '123456', '运营部', '女', '13800138061', NULL, '主管', 6300, '440132198902151234', '1989-02-15', '是', '本科', '2018-08-01', '运营主管', '6222021234567890153', '深圳市南山区运营路31号', '2018-08-01', NULL, '在职', '舒母', '13800138062', 4.2, '高', '2019-08-01');
INSERT INTO `yuangong` VALUES (1765888619669, '2025-12-20 11:01:41', '2023032', '耿磊', '123456', '财务部', '男', '13800138063', NULL, '主管', 6600, '440133198803201234', '1988-03-20', '是', '本科', '2018-09-01', '财务主管', '6222021234567890154', '广州市越秀区财务路32号', '2018-09-01', NULL, '在职', '耿父', '13800138064', 4.4, '中等', '2019-09-01');
INSERT INTO `yuangong` VALUES (1765888619670, '2025-12-20 11:01:41', '2023033', '关丽', '123456', '销售部', '女', '13800138065', NULL, '主管', 6900, '440134198604151234', '1986-04-15', '是', '本科', '2016-10-01', '销售主管', '6222021234567890155', '上海市浦东新区销售路33号', '2016-10-01', NULL, '在职', '关母', '13800138066', 4.3, '高', '2017-10-01');
INSERT INTO `yuangong` VALUES (1765888619671, '2025-12-20 11:01:41', '2023034', '严峰', '123456', '技术部', '男', '13800138067', NULL, '主管', 7500, '440135198505201234', '1985-05-20', '是', '硕士', '2015-11-01', '技术主管', '6222021234567890156', '杭州市西湖区技术路34号', '2015-11-01', NULL, '在职', '严父', '13800138068', 4.6, '中等', '2016-11-01');
INSERT INTO `yuangong` VALUES (1765888619672, '2025-12-20 11:01:41', '2023035', '焦敏', '123456', '后勤部', '女', '13800138069', NULL, '主管', 5800, '440136199006151234', '1990-06-15', '是', '本科', '2019-12-01', '后勤主管', '6222021234567890157', '成都市高新区后勤路35号', '2019-12-01', NULL, '在职', '焦母', '13800138070', 4.0, '低', '2020-12-01');
INSERT INTO `yuangong` VALUES (1765888619673, '2025-12-20 11:01:41', '2023036', '岑勇', '123456', '品控部', '男', '13800138071', NULL, '主管', 6400, '440137198907201234', '1989-07-20', '是', '本科', '2018-01-01', '品控主管', '6222021234567890158', '苏州市工业园区品控路36号', '2018-01-01', NULL, '在职', '岑父', '13800138072', 4.2, '中等', '2019-01-01');
INSERT INTO `yuangong` VALUES (1765888619674, '2025-12-20 11:01:41', '2023037', '蓝丽', '123456', '客服部', '女', '13800138073', NULL, '主管', 6000, '440138199208151234', '1992-08-15', '是', '本科', '2020-02-01', '客服主管', '6222021234567890159', '广州市天河区客服路37号', '2020-02-01', NULL, '在职', '蓝母', '13800138074', 4.1, '中等', '2021-02-01');
INSERT INTO `yuangong` VALUES (1765888619675, '2025-12-20 11:01:41', '2023038', '闵涛', '123456', '物流部', '男', '13800138075', NULL, '主管', 6700, '440139198809201234', '1988-09-20', '是', '本科', '2017-03-01', '物流主管', '6222021234567890160', '广州市白云区物流路38号', '2017-03-01', NULL, '在职', '闵父', '13800138076', 4.3, '高', '2018-03-01');
INSERT INTO `yuangong` VALUES (1765888619676, '2025-12-20 11:01:41', '2023039', '庞佳', '123456', '市场部', '女', '13800138077', NULL, '主管', 6200, '440140199110151234', '1991-10-15', '是', '本科', '2019-04-01', '市场主管', '6222021234567890161', '深圳市南山区市场路39号', '2019-04-01', NULL, '在职', '庞母', '13800138078', 4.0, '中等', '2020-04-01');
INSERT INTO `yuangong` VALUES (1765888619677, '2025-12-20 11:01:41', '2023040', '金磊', '123456', '研发部', '男', '13800138079', NULL, '主管', 7800, '440141198711201234', '1987-11-20', '是', '硕士', '2016-05-01', '研发主管', '6222021234567890162', '杭州市西湖区研发路40号', '2016-05-01', NULL, '在职', '金父', '13800138080', 4.5, '高', '2017-05-01');
INSERT INTO `yuangong` VALUES (1765888619678, '2025-12-20 11:01:41', '2023041', '卫敏', '123456', '行政部', '女', '13800138081', NULL, '主管', 5500, '440142199312151234', '1993-12-15', '是', '本科', '2021-06-01', '行政主管', '6222021234567890163', '广州市天河区行政路41号', '2021-06-01', NULL, '在职', '卫母', '13800138082', 3.9, '低', '2022-06-01');
INSERT INTO `yuangong` VALUES (1765888619679, '2025-12-20 11:01:41', '2023042', '舒强', '123456', '采购部', '男', '13800138083', NULL, '主管', 6300, '440143199001201234', '1990-01-20', '是', '本科', '2020-07-01', '采购主管', '6222021234567890164', '上海市浦东新区采购路42号', '2020-07-01', NULL, '在职', '舒父', '13800138084', 4.2, '中等', '2021-07-01');
INSERT INTO `yuangong` VALUES (1765888619680, '2025-12-20 11:01:41', '2023043', '欧丽', '123456', '法务部', '女', '13800138085', NULL, '主管', 7000, '440144198802151234', '1988-02-15', '是', '本科', '2018-08-01', '法务主管', '6222021234567890165', '广州市越秀区法务路43号', '2018-08-01', NULL, '在职', '欧母', '13800138086', 4.4, '低', '2019-08-01');
INSERT INTO `yuangong` VALUES (1765888619681, '2025-12-20 11:01:41', '2023044', '甄峰', '123456', '公关部', '男', '13800138087', NULL, '主管', 6500, '440145198903201234', '1989-03-20', '是', '本科', '2019-09-01', '公关主管', '6222021234567890166', '深圳市南山区公关路44号', '2019-09-01', NULL, '在职', '甄父', '13800138088', 4.1, '中等', '2020-09-01');
INSERT INTO `yuangong` VALUES (1765888619682, '2025-12-20 11:01:41', '2023045', '项丽', '123456', '设计部', '女', '13800138089', NULL, '主管', 6800, '440146199204151234', '1992-04-15', '是', '本科', '2021-10-01', '设计主管', '6222021234567890167', '杭州市西湖区设计路45号', '2021-10-01', NULL, '在职', '项母', '13800138090', 4.3, '高', '2022-10-01');
INSERT INTO `yuangong` VALUES (1765888619683, '2025-12-20 11:01:41', '2023046', '曲勇', '123456', '培训部', '男', '13800138091', NULL, '主管', 6400, '440147199105201234', '1991-05-20', '是', '硕士', '2020-11-01', '培训主管', '6222021234567890168', '成都市高新区培训路46号', '2020-11-01', NULL, '在职', '曲父', '13800138092', 4.5, '中等', '2021-11-01');
INSERT INTO `yuangong` VALUES (1765888619684, '2025-12-20 11:01:41', '2023047', '成敏', '123456', '质检部', '女', '13800138093', NULL, '主管', 6100, '440148199406151234', '1994-06-15', '是', '本科', '2022-12-01', '质检主管', '6222021234567890169', '苏州市工业园区质检路47号', '2022-12-01', NULL, '在职', '成母', '13800138094', 4.0, '低', '2023-12-01');
INSERT INTO `yuangong` VALUES (1765888619685, '2025-12-20 11:01:41', '2023048', '梅峰', '123456', '项目部', '男', '13800138095', NULL, '主管', 7200, '440149198607201234', '1986-07-20', '是', '本科', '2017-12-01', '项目主管', '6222021234567890170', '广州市天河区项目路48号', '2017-12-01', NULL, '在职', '梅父', '13800138096', 4.4, '高', '2018-12-01');
INSERT INTO `yuangong` VALUES (1765888619686, '2025-12-20 11:01:41', '2023049', '盛丽', '123456', '数据部', '女', '13800138097', NULL, '主管', 7000, '440150198708151234', '1987-08-15', '是', '硕士', '2018-01-01', '数据主管', '6222021234567890171', '上海市浦东新区数据路49号', '2018-01-01', NULL, '在职', '盛母', '13800138098', 4.6, '中等', '2019-01-01');
INSERT INTO `yuangong` VALUES (1765888619687, '2025-12-20 11:01:41', '2023050', '苗勇', '123456', '风控部', '男', '13800138099', NULL, '主管', 6800, '440151198909201234', '1989-09-20', '是', '本科', '2019-01-01', '风控主管', '6222021234567890172', '广州市越秀区风控路50号', '2019-01-01', NULL, '在职', '苗父', '13800138100', 4.3, '中等', '2020-01-01');
INSERT INTO `yuangong` VALUES (1765888619738, '2025-12-20 13:27:00', '2024001', '赵一鸣', '123456', '技术部', '男', '13800100001', '', '普通员工', 5000, '440101199001011001', '1990-01-01', '是', '本科', '2022-01-10', '工程师', '6222021234567890001', '广州市天河区A1', '2022-01-10', 38, '在职', '赵父', '13800100002', 3.2, '高', '2023-06-01');
INSERT INTO `yuangong` VALUES (1765888619739, '2025-12-20 13:27:00', '2024002', '钱小雨', '123456', '销售部', '女', '13800100003', '', '销售代表', 4500, '440101199202022002', '1992-02-02', '否', '大专', '2022-03-15', '无', '6222021234567890002', '广州市越秀区B2', '2022-03-15', 38, '在职', '钱母', '13800100004', 2.8, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619740, '2025-12-20 13:27:00', '2024003', '孙伟杰', '123456', '运营部', '男', '13800100005', '', '组长', 6000, '440101198803033003', '1988-03-03', '是', '硕士', '2020-07-01', '高级运营', '6222021234567890003', '深圳市南山区C3', '2020-07-01', 37, '在职', '孙妻', '13800100006', 4.1, '中等', '2022-08-01');
INSERT INTO `yuangong` VALUES (1765888619741, '2025-12-20 13:27:00', '2024004', '李思琪', '123456', '客服部', '女', '13800100007', '', '客服专员', 4200, '440101199504044004', '1995-04-04', '否', '大专', '2023-02-20', '无', '6222021234567890004', '广州市海珠区D4', '2023-02-20', 38, '在职', '李母', '13800100008', 3.0, '中等', NULL);
INSERT INTO `yuangong` VALUES (1765888619742, '2025-12-20 13:27:00', '2024005', '周天宇', '123456', '技术部', '男', '13800100009', '', '高级工程师', 9000, '440101198505055005', '1985-05-05', '是', '硕士', '2018-11-01', '高级工程师', '6222021234567890005', '杭州市西湖区E5', '2018-11-01', 35, '在职', '周父', '13800100010', 4.5, '中等', '2021-12-01');
INSERT INTO `yuangong` VALUES (1765888619743, '2025-12-20 13:27:00', '2024006', '吴梦瑶', '123456', '人事部', '女', '13800100011', '', '专员', 4800, '440101199306066006', '1993-06-06', '否', '本科', '2021-09-01', 'HR专员', '6222021234567890006', '广州市天河区F6', '2021-09-01', 38, '在职', '吴母', '13800100012', 3.8, '低', '2023-03-01');
INSERT INTO `yuangong` VALUES (1765888619744, '2025-12-20 13:27:00', '2024007', '郑浩然', '123456', '财务部', '男', '13800100013', '', '财务会计', 5500, '440101199007077007', '1990-07-07', '是', '本科', '2022-05-10', '中级会计师', '6222021234567890007', '广州市越秀区G7', '2022-05-10', 38, '在职', '郑妻', '13800100014', 4.0, '低', '2023-11-01');
INSERT INTO `yuangong` VALUES (1765888619745, '2025-12-20 13:27:00', '2024008', '王雪晴', '123456', '品控部', '女', '13800100015', '', '品控专员', 4600, '440101199608088008', '1996-08-08', '否', '本科', '2023-07-15', '无', '6222021234567890008', '苏州市工业园H8', '2023-07-15', 38, '在职', '王父', '13800100016', 3.1, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619746, '2025-12-20 13:27:00', '2024009', '冯子轩', '123456', '研发部', '男', '13800100017', '', '工程师', 7000, '440101198909090009', '1989-09-09', '是', '硕士', '2020-03-01', '研发工程师', '6222021234567890009', '杭州市滨江I9', '2020-03-01', 37, '在职', '冯母', '13800100018', 4.3, '中等', '2022-04-01');
INSERT INTO `yuangong` VALUES (1765888619747, '2025-12-20 13:27:00', '2024010', '陈晓彤', '123456', '市场部', '女', '13800100019', '', '市场专员', 5200, '440101199410100010', '1994-10-10', '否', '本科', '2022-11-10', '无', '6222021234567890010', '深圳市福田J10', '2022-11-10', 38, '在职', '陈父', '13800100020', 3.6, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619748, '2025-12-20 13:27:00', '2024011', '楚飞扬', '123456', '技术部', '男', '13800100021', '', '普通员工', 4800, '440101199511111011', '1995-11-11', '否', '大专', '2023-01-15', '无', '6222021234567890011', '广州市白云K11', '2023-01-15', 38, '在职', '楚母', '13800100022', 2.7, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619749, '2025-12-20 13:27:00', '2024012', '魏佳宁', '123456', '客服部', '女', '13800100023', '', '主管', 6500, '440101198612122012', '1986-12-12', '是', '本科', '2017-08-01', '客服主管', '6222021234567890012', '广州市天河L12', '2017-08-01', 34, '在职', '魏夫', '13800100024', 4.2, '中等', '2020-09-01');
INSERT INTO `yuangong` VALUES (1765888619750, '2025-12-20 13:27:00', '2024013', '沈星辰', '123456', '数据部', '男', '13800100025', '', '数据分析师', 6800, '440101199101130013', '1991-01-13', '否', '硕士', '2021-02-01', '数据分析师', '6222021234567890013', '上海市浦东M13', '2021-02-01', 37, '在职', '沈母', '13800100026', 4.4, '中等', '2023-03-01');
INSERT INTO `yuangong` VALUES (1765888619751, '2025-12-20 13:27:00', '2024014', '韩乐乐', '123456', '后勤部', '女', '13800100027', '', '普通员工', 3800, '440101199702140014', '1997-02-14', '否', '大专', '2023-09-01', '无', '6222021234567890014', '广州市白云N14', '2023-09-01', 38, '在职', '韩父', '13800100028', 2.9, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619752, '2025-12-20 13:27:00', '2024015', '杨浩宇', '123456', '技术部', '男', '13800100029', '', '技术骨干', 8500, '440101198703150015', '1987-03-15', '是', '硕士', '2019-04-01', '高级工程师', '6222021234567890015', '杭州市余杭O15', '2019-04-01', 35, '在职', '杨妻', '13800100030', 4.6, '中等', '2021-05-01');
INSERT INTO `yuangong` VALUES (1765888619753, '2025-12-20 13:27:00', '2024016', '朱雨桐', '123456', '运营部', '女', '13800100031', '', '普通员工', 4300, '440101199604160016', '1996-04-16', '否', '本科', '2023-06-01', '无', '6222021234567890016', '广州市黄埔P16', '2023-06-01', 38, '在职', '朱母', '13800100032', 3.3, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619754, '2025-12-20 13:27:00', '2024017', '秦海洋', '123456', '销售部', '男', '13800100033', '', '销售主管', 7500, '440101198405170017', '1984-05-17', '是', '本科', '2016-10-01', '销售主管', '6222021234567890017', '上海市徐汇Q17', '2016-10-01', 36, '在职', '秦父', '13800100034', 3.9, '高', '2019-11-01');
INSERT INTO `yuangong` VALUES (1765888619755, '2025-12-20 13:27:00', '2024018', '许安然', '123456', '人力发展部', '女', '13800100035', '', '专员', 5000, '440101199206180018', '1992-06-18', '否', '本科', '2022-08-01', '无', '6222021234567890018', '深圳市南山R18', '2022-08-01', 38, '在职', '许母', '13800100036', 3.7, '中等', '2024-01-01');
INSERT INTO `yuangong` VALUES (1765888619756, '2025-12-20 13:27:00', '2024019', '何嘉豪', '123456', '技术部', '男', '13800100037', '', '普通员工', 4800, '440101199507190019', '1995-07-19', '否', '大专', '2023-04-01', '无', '6222021234567890019', '广州市番禺S19', '2023-04-01', 38, '在职', '何父', '13800100038', 2.6, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619757, '2025-12-20 13:27:00', '2024020', '吕思思', '123456', '客服部', '女', '13800100039', '', '普通员工', 4100, '440101199808200020', '1998-08-20', '否', '大专', '2023-10-01', '无', '6222021234567890020', '广州市荔湾T20', '2023-10-01', 38, '在职', '吕母', '13800100040', 3.0, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619758, '2025-12-20 13:27:00', '2024021', '邓宇航', '123456', '研发部', '男', '13800100041', '', '高级工程师', 9500, '440101198309210021', '1983-09-21', '是', '博士', '2015-07-01', '首席工程师', '6222021234567890021', '杭州市西湖U21', '2015-07-01', 35, '在职', '邓妻', '13800100042', 4.7, '中等', '2020-08-01');
INSERT INTO `yuangong` VALUES (1765888619759, '2025-12-20 13:27:00', '2024022', '曹美丽', '123456', '行政部', '女', '13800100043', '', '行政专员', 4400, '440101199110220022', '1991-10-22', '否', '本科', '2021-11-01', '无', '6222021234567890022', '广州市越秀V22', '2021-11-01', 38, '在职', '曹父', '13800100044', 3.5, '低', '2023-12-01');
INSERT INTO `yuangong` VALUES (1765888619760, '2025-12-20 13:27:00', '2024023', '彭志刚', '123456', '风控部', '男', '13800100045', '', '风控专员', 5900, '440101198911230023', '1989-11-23', '是', '本科', '2020-01-01', '风控师', '6222021234567890023', '广州市天河W23', '2020-01-01', 38, '在职', '彭母', '13800100046', 4.1, '低', '2022-02-01');
INSERT INTO `yuangong` VALUES (1765888619761, '2025-12-20 13:27:00', '2024024', '曾小敏', '123456', '技术部', '女', '13800100047', '', '普通员工', 4700, '440101199712240024', '1997-12-24', '否', '本科', '2023-03-01', '无', '6222021234567890024', '广州市海珠X24', '2023-03-01', 38, '在职', '曾父', '13800100048', 2.8, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619762, '2025-12-20 13:27:00', '2024025', '肖文博', '123456', '项目部', '男', '13800100049', '', '项目经理', 8800, '440101198601250025', '1986-01-25', '是', '硕士', '2017-05-01', 'PMP认证', '6222021234567890025', '广州市天河Y25', '2017-05-01', 36, '在职', '肖妻', '13800100050', 4.5, '高', '2020-06-01');
INSERT INTO `yuangong` VALUES (1765888619763, '2025-12-20 13:27:00', '2024026', '袁梦菲', '123456', '品牌部', '女', '13800100051', '', '品牌专员', 5400, '440101199402260026', '1994-02-26', '否', '本科', '2022-07-01', '无', '6222021234567890026', '深圳市福田Z26', '2022-07-01', 38, '在职', '袁母', '13800100052', 3.6, '中等', '2023-08-01');
INSERT INTO `yuangong` VALUES (1765888619764, '2025-12-20 13:27:00', '2024027', '潘俊杰', '123456', '技术部', '男', '13800100053', '', '普通员工', 4900, '440101199603270027', '1996-03-27', '否', '大专', '2023-05-01', '无', '6222021234567890027', '广州市白云AA27', '2023-05-01', 38, '在职', '潘父', '13800100054', 2.9, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619765, '2025-12-20 13:27:00', '2024028', '于晓峰', '123456', '采购部', '男', '13800100055', '', '采购专员', 5300, '440101199004280028', '1990-04-28', '是', '本科', '2021-04-01', '无', '6222021234567890028', '广州市越秀AB28', '2021-04-01', 38, '在职', '于妻', '13800100056', 3.8, '中等', '2023-05-01');
INSERT INTO `yuangong` VALUES (1765888619766, '2025-12-20 13:27:00', '2024029', '蒋欣怡', '123456', '客服部', '女', '13800100057', '', '普通员工', 4200, '440101199805290029', '1998-05-29', '否', '大专', '2023-11-01', '无', '6222021234567890029', '广州市荔湾AC29', '2023-11-01', 38, '在职', '蒋父', '13800100058', 3.1, '高', NULL);
INSERT INTO `yuangong` VALUES (1765888619767, '2025-12-20 13:27:00', '2024030', '蔡志强', '123456', '技术部', '男', '13800100059', '', '技术骨干', 9200, '440101198506300030', '1985-06-30', '是', '硕士', '2018-09-01', '架构师', '6222021234567890030', '杭州市余杭AD30', '2018-09-01', 35, '在职', '蔡母', '13800100060', 4.8, '中等', '2021-10-01');

-- ----------------------------
-- Table structure for yuangong_copy1
-- ----------------------------
DROP TABLE IF EXISTS `yuangong_copy1`;
CREATE TABLE `yuangong_copy1`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `mima` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '密码',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门',
  `xingbie` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `zhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职位',
  `jibengongzi` double(20, 0) NULL DEFAULT NULL COMMENT '基本工资',
  `shenfenzheng` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '身份证号',
  `chushengriqi` date NULL DEFAULT NULL COMMENT '出生日期',
  `hunfou` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '婚否',
  `xueli` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学历',
  `ruzhiriqi` date NULL DEFAULT NULL COMMENT '入职日期',
  `zhicheng` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职称',
  `bankcard` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '银行卡号',
  `dizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '住址',
  `entry_date` date NULL DEFAULT NULL COMMENT '入职日期',
  `position_id` int NULL DEFAULT NULL COMMENT '职位ID',
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '在职' COMMENT '在职/离职/退休/待入职',
  `emergency_contact` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `emergency_phone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `yuangonggonghao`(`yuangonggonghao` ASC) USING BTREE,
  INDEX `yuangongxingming`(`yuangongxingming` ASC, `bumen` ASC, `xingbie` ASC, `lianxidianhua` ASC, `zhiwei` ASC, `jibengongzi` ASC) USING BTREE,
  INDEX `yuangongxingming_2`(`yuangongxingming` ASC, `bumen` ASC, `xingbie` ASC, `lianxidianhua` ASC, `zhiwei` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1765888619638 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '员工' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of yuangong_copy1
-- ----------------------------
INSERT INTO `yuangong_copy1` VALUES (21, '2024-03-06 17:49:21', '20001', '张三', '123456', '人事部', '男', '18323881111', '', '普通员工', 3000, '440102199001011234', '1990-01-01', '是', '本科', '2020-03-15', '助理工程师', '6222021234567890123', '广州市天河区XX路XX号', '2020-03-15', 38, '在职', '张三父亲', '13800000021');
INSERT INTO `yuangong_copy1` VALUES (22, '2024-03-06 17:49:21', '20002', '王宝泉', '123456', '运营部', '男', '18723888882', 'upload/yuangong_touxiang2.jpg', '组长', 4000, '440103199205123456', '1992-05-12', '否', '硕士', '2021-07-01', '工程师', '6222029876543210987', '深圳市南山区XX街XX号', '2021-07-01', 37, '在职', '王宝泉父亲', '13800000022');
INSERT INTO `yuangong_copy1` VALUES (23, '2024-03-06 17:49:21', '20003', '李华祥', '123456', '财务部', '男', '18723888883', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010023', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004023', '财务部员工公寓5号', '2022-09-01', 38, '在职', '李华祥父亲', '13800000023');
INSERT INTO `yuangong_copy1` VALUES (24, '2024-03-06 17:49:21', '20004', '张猛', '123456', '销售部', '男', '18723888884', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010024', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002024', '销售部主任办公区3号', '2020-04-01', 36, '在职', '张猛父亲', '13800000024');
INSERT INTO `yuangong_copy1` VALUES (25, '2024-03-06 17:49:21', '20005', '张萌', '123456', '技术部', '女', '18723888885', 'upload/yuangong_touxiang5.jpg', '组长', 4000, '440100199001010025', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003025', '技术部组长宿舍4号', '2021-07-01', 37, '在职', '张萌父亲', '13800000025');
INSERT INTO `yuangong_copy1` VALUES (26, '2024-03-06 17:49:21', '20006', '刘泽涛', '123456', '后勤部', '男', '18723888886', 'upload/yuangong_touxiang6.jpg', '普通员工', 3000, '440100199501010026', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004026', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '刘泽涛父亲', '13800000026');
INSERT INTO `yuangong_copy1` VALUES (27, '2024-03-06 17:49:21', '20007', '李华', '123456', '品控部', '女', '18723888887', 'upload/yuangong_touxiang7.jpg', '经理', 6000, '440100198201010027', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001027', '苏州市工业园区经理质检路2号', '2019-06-01', 35, '在职', '李华父亲', '13800000027');
INSERT INTO `yuangong_copy1` VALUES (28, '2024-03-06 17:49:21', '20008', '李德馨', '123456', '客服部', '女', '18723888888', 'upload/yuangong_touxiang8.jpg', '经理', 6000, '440100198201010028', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001028', '成都市高新区经理服务街2号', '2019-06-01', 35, '在职', '李德馨父亲', '13800000028');
INSERT INTO `yuangong_copy1` VALUES (29, '2024-04-18 10:49:59', '10001', '李明', '123456', '人事部', '男', '15723888881', 'upload/1713776062340.figure1', '主管', 10000, '440100198001010029', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000029', '广州市天河区主管路1号', '2018-03-01', 34, '在职', '李明配偶', '15700000029');
INSERT INTO `yuangong_copy1` VALUES (30, '2024-04-18 10:50:04', '10002', '张莉', '123456', '运营部', '女', '13823888882', 'upload/puguan_touxiang2.jpg', '主管', 7000, '440100198001010030', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000030', '深圳市南山区主管街1号', '2018-03-01', 34, '在职', '张莉配偶', '15700000030');
INSERT INTO `yuangong_copy1` VALUES (31, '2024-04-18 10:50:08', '10003', '李斯', '123456', '财务部', '男', '13823888883', 'upload/puguan_touxiang3.jpg', '主管', 7000, '440100198001010031', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000031', '广州市越秀区主管巷1号', '2018-03-01', 34, '在职', '李斯配偶', '15700000031');
INSERT INTO `yuangong_copy1` VALUES (32, '2024-04-18 10:50:14', '10004', '刘康', '123456', '销售部', '男', '13823888884', 'upload/puguan_touxiang4.jpg', '主管', 7000, '440100198001010032', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000032', '上海市浦东新区主管大道1号', '2018-03-01', 34, '在职', '刘康配偶', '15700000032');
INSERT INTO `yuangong_copy1` VALUES (33, '2024-04-18 10:50:18', '10005', '王坤', '123456', '技术部', '男', '13823888885', 'upload/puguan_touxiang5.jpg', '主管', 7000, '440100198001010033', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000033', '杭州市西湖区主管科技园1号', '2018-03-01', 34, '在职', '王坤配偶', '15700000033');
INSERT INTO `yuangong_copy1` VALUES (34, '2024-04-18 10:50:22', '10006', '张静怡', '123456', '后勤部', '女', '13823888886', 'upload/puguan_touxiang6.jpg', '主管', 7000, '440100198001010034', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000034', '北京市朝阳区主管后勤园1号', '2018-03-01', 34, '在职', '张静怡配偶', '15700000034');
INSERT INTO `yuangong_copy1` VALUES (35, '2024-04-18 10:50:26', '10007', '林文彦', '123456', '品控部', '男', '13823888887', 'upload/puguan_touxiang7.jpg', '主管', 7000, '440100198001010035', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000035', '苏州市工业园区主管质检路1号', '2018-03-01', 34, '在职', '林文彦配偶', '15700000035');
INSERT INTO `yuangong_copy1` VALUES (36, '2024-04-18 10:50:47', '10008', '许梦恩', '123456', '客服部', '女', '15723888888', 'upload/puguan_touxiang8.jpg', '主管', 7000, '440100198001010036', '1980-01-01', '是', '硕士', '2018-03-01', '高级职称', '6222020000000036', '成都市高新区主管服务街1号', '2018-03-01', 34, '在职', '许梦恩配偶', '15700000036');
INSERT INTO `yuangong_copy1` VALUES (37, '2024-04-18 11:05:35', '20009', '龙家锐', '123456', '人事部', '男', '18723888811', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010037', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004037', '人事部员工公寓5号', '2022-09-01', 38, '在职', '龙家锐父亲', '13800000037');
INSERT INTO `yuangong_copy1` VALUES (38, '2024-04-18 11:05:43', '20010', '龚尧莞', '123456', '人事部', '男', '18723888812', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010038', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004038', '人事部员工公寓5号', '2022-09-01', 38, '在职', '龚尧莞父亲', '13800000038');
INSERT INTO `yuangong_copy1` VALUES (39, '2024-04-18 11:05:49', '20011', '齐新燕', '123456', '人事部', '男', '18723888813', 'upload/yuangong_touxiang3.jpg', '组长', 4000, '440100199001010039', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003039', '人事部组长宿舍4号', '2021-07-01', 37, '在职', '齐新燕父亲', '13800000039');
INSERT INTO `yuangong_copy1` VALUES (40, '2024-04-18 11:05:54', '20012', '车少飞', '123456', '人事部', '男', '18723888814', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010040', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002040', '人事部主任办公区3号', '2020-04-01', 36, '在职', '车少飞父亲', '13800000040');
INSERT INTO `yuangong_copy1` VALUES (41, '2024-04-18 11:06:00', '20013', '龙家铸', '123456', '人事部', '女', '18723888815', 'upload/yuangong_touxiang5.jpg', '主任', 5000, '440100198501010041', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002041', '人事部主任办公区3号', '2020-04-01', 36, '在职', '龙家铸父亲', '13800000041');
INSERT INTO `yuangong_copy1` VALUES (42, '2024-04-18 11:06:09', '20014', '赖鸿华', '123456', '人事部', '男', '18723888816', 'upload/yuangong_touxiang6.jpg', '组长', 4000, '440100199001010042', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003042', '人事部组长宿舍4号', '2021-07-01', 37, '在职', '赖鸿华父亲', '13800000042');
INSERT INTO `yuangong_copy1` VALUES (43, '2024-04-18 11:06:17', '20015', '龙宣霖', '123456', '人事部', '女', '18723888817', 'upload/yuangong_touxiang7.jpg', '经理', 6000, '440100198201010043', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001043', '广州市天河区经理路2号', '2019-06-01', 35, '在职', '龙宣霖父亲', '13800000043');
INSERT INTO `yuangong_copy1` VALUES (44, '2024-04-18 11:08:08', '20016', '齐晓巍', '123456', '运营部', '女', '18723888818', 'upload/yuangong_touxiang8.jpg', '经理', 6000, '440100198201010044', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001044', '深圳市南山区经理街2号', '2019-06-01', 35, '在职', '齐晓巍父亲', '13800000044');
INSERT INTO `yuangong_copy1` VALUES (45, '2024-04-18 11:08:13', '20017', '连俊勤', '123456', '运营部', '男', '18723888819', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010045', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004045', '运营部员工公寓5号', '2022-09-01', 38, '在职', '连俊勤父亲', '13800000045');
INSERT INTO `yuangong_copy1` VALUES (46, '2024-04-18 11:08:18', '20018', '齐明星', '123456', '运营部', '女', '18723888821', 'upload/yuangong_touxiang2.jpg', '组长', 4000, '440100199001010046', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003046', '运营部组长宿舍4号', '2021-07-01', 37, '在职', '齐明星父亲', '13800000046');
INSERT INTO `yuangong_copy1` VALUES (47, '2024-04-18 11:08:23', '20019', '黄相杰', '123456', '运营部', '男', '18723888822', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010047', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004047', '运营部员工公寓5号', '2022-09-01', 38, '在职', '黄相杰父亲', '13800000047');
INSERT INTO `yuangong_copy1` VALUES (48, '2024-04-18 11:08:37', '20020', '龚小虎', '123456', '运营部', '男', '18723888823', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010048', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002048', '运营部主任办公区3号', '2020-04-01', 36, '在职', '龚小虎父亲', '13800000048');
INSERT INTO `yuangong_copy1` VALUES (49, '2024-04-18 11:09:14', '20021', '连传杰', '123456', '运营部', '男', '18723888824', 'upload/yuangong_touxiang5.jpg', '组长', 4000, '440100199001010049', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003049', '运营部组长宿舍4号', '2021-07-01', 37, '在职', '连传杰父亲', '13800000049');
INSERT INTO `yuangong_copy1` VALUES (50, '2024-04-18 11:15:05', '20022', '龙川凤', '123456', '财务部', '男', '18723888825', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010050', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004050', '财务部员工公寓5号', '2022-09-01', 38, '在职', '龙川凤父亲', '13800000050');
INSERT INTO `yuangong_copy1` VALUES (51, '2024-04-18 11:15:09', '20023', '黄益泉', '123456', '财务部', '男', '18723888826', 'upload/yuangong_touxiang2.jpg', '组长', 4000, '440100199001010051', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003051', '财务部组长宿舍4号', '2021-07-01', 37, '在职', '黄益泉父亲', '13800000051');
INSERT INTO `yuangong_copy1` VALUES (52, '2024-04-18 11:15:16', '20024', '黄益波', '123456', '财务部', '男', '18723888827', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010052', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004052', '财务部员工公寓5号', '2022-09-01', 38, '在职', '黄益波父亲', '13800000052');
INSERT INTO `yuangong_copy1` VALUES (53, '2024-04-18 11:17:03', '20025', '米培燕', '123456', '销售部', '男', '18723888828', 'upload/yuangong_touxiang4.jpg', '主任', 5000, '440100198501010053', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002053', '销售部主任办公区3号', '2020-04-01', 36, '在职', '米培燕父亲', '13800000053');
INSERT INTO `yuangong_copy1` VALUES (54, '2024-04-18 11:17:08', '20026', '连保健', '123456', '销售部', '女', '18723888829', 'upload/yuangong_touxiang5.jpg', '组长', 4000, '440100199001010054', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003054', '销售部组长宿舍4号', '2021-07-01', 37, '在职', '连保健父亲', '13800000054');
INSERT INTO `yuangong_copy1` VALUES (55, '2024-04-18 11:17:26', '20027', '齐旺梅', '123456', '销售部', '男', '18723888831', 'upload/yuangong_touxiang6.jpg', '普通员工', 3000, '440100199501010055', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004055', '销售部员工公寓5号', '2022-09-01', 38, '在职', '齐旺梅父亲', '13800000055');
INSERT INTO `yuangong_copy1` VALUES (56, '2024-04-18 11:17:30', '20028', '章小艾', '123456', '销售部', '女', '18723888832', 'upload/yuangong_touxiang7.jpg', '普通员工', 3000, '440100199501010056', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004056', '销售部员工公寓5号', '2022-09-01', 38, '在职', '章小艾父亲', '13800000056');
INSERT INTO `yuangong_copy1` VALUES (57, '2024-04-18 11:17:33', '20029', '刘晨', '123456', '销售部', '女', '18723888833', 'upload/yuangong_touxiang8.jpg', '普通员工', 3000, '440100199501010057', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004057', '销售部员工公寓5号', '2022-09-01', 38, '在职', '刘晨父亲', '13800000057');
INSERT INTO `yuangong_copy1` VALUES (58, '2024-04-18 11:17:36', '20030', '李德刚', '123456', '销售部', '男', '18723888834', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010058', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004058', '销售部员工公寓5号', '2022-09-01', 38, '在职', '李德刚父亲', '13800000058');
INSERT INTO `yuangong_copy1` VALUES (59, '2024-04-18 11:17:39', '20031', '王小敏', '123456', '销售部', '女', '18723888835', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010059', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004059', '销售部员工公寓5号', '2022-09-01', 38, '在职', '王小敏父亲', '13800000059');
INSERT INTO `yuangong_copy1` VALUES (60, '2024-04-18 11:17:43', '20032', '黄小琥', '123456', '销售部', '男', '18723888836', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010060', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004060', '销售部员工公寓5号', '2022-09-01', 38, '在职', '黄小琥父亲', '13800000060');
INSERT INTO `yuangong_copy1` VALUES (61, '2024-04-18 11:17:56', '20033', '张六红', '123456', '销售部', '男', '18723888837', 'upload/yuangong_touxiang4.jpg', '普通员工', 3000, '440100199501010061', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004061', '销售部员工公寓5号', '2022-09-01', 38, '在职', '张六红父亲', '13800000061');
INSERT INTO `yuangong_copy1` VALUES (62, '2024-04-18 11:19:48', '20034', '黄文望', '123456', '技术部', '男', '18723888838', 'upload/yuangong_touxiang5.jpg', '经理', 6000, '440100198201010062', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001062', '杭州市西湖区经理科技园2号', '2019-06-01', 35, '在职', '黄文望父亲', '13800000062');
INSERT INTO `yuangong_copy1` VALUES (63, '2024-04-18 11:19:52', '20035', '陆展博', '123456', '技术部', '女', '18723888839', 'upload/yuangong_touxiang6.jpg', '普通员工', 3000, '440100199501010063', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004063', '技术部员工公寓5号', '2022-09-01', 38, '在职', '陆展博父亲', '13800000063');
INSERT INTO `yuangong_copy1` VALUES (64, '2024-04-18 11:19:56', '20036', '刘凯', '123456', '技术部', '男', '18723888841', 'upload/yuangong_touxiang7.jpg', '组长', 4000, '440100199001010064', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003064', '技术部组长宿舍4号', '2021-07-01', 37, '在职', '刘凯父亲', '13800000064');
INSERT INTO `yuangong_copy1` VALUES (65, '2024-04-18 11:20:00', '20037', '李杰', '123456', '技术部', '女', '18723888842', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010065', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004065', '技术部员工公寓5号', '2022-09-01', 38, '在职', '李杰父亲', '13800000065');
INSERT INTO `yuangong_copy1` VALUES (66, '2024-04-18 11:20:04', '20038', '张夏', '123456', '技术部', '男', '18723888843', 'upload/yuangong_touxiang2.jpg', '主任', 5000, '440100198501010066', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002066', '技术部主任办公区3号', '2020-04-01', 36, '在职', '张夏父亲', '13800000066');
INSERT INTO `yuangong_copy1` VALUES (67, '2024-04-18 11:20:10', '20039', '张梦', '123456', '技术部', '男', '18723888844', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010067', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004067', '技术部员工公寓5号', '2022-09-01', 38, '在职', '张梦父亲', '13800000067');
INSERT INTO `yuangong_copy1` VALUES (68, '2024-04-18 11:45:38', '20040', '吴若', '123456', '后勤部', '男', '18723888845', 'upload/yuangong_touxiang4.jpg', '经理', 6000, '440100198201010068', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001068', '北京市朝阳区经理后勤园2号', '2019-06-01', 35, '在职', '吴若父亲', '13800000068');
INSERT INTO `yuangong_copy1` VALUES (69, '2024-04-18 11:45:42', '20041', '吴雨霏', '123456', '后勤部', '男', '18723888846', 'upload/yuangong_touxiang5.jpg', '普通员工', 3000, '440100199501010069', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004069', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '吴雨霏父亲', '13800000069');
INSERT INTO `yuangong_copy1` VALUES (70, '2024-04-18 11:45:45', '20042', '张山', '123456', '后勤部', '女', '18723888847', 'upload/yuangong_touxiang6.jpg', '组长', 4000, '440100199001010070', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003070', '后勤部组长宿舍4号', '2021-07-01', 37, '在职', '张山父亲', '13800000070');
INSERT INTO `yuangong_copy1` VALUES (71, '2024-04-18 11:45:56', '20043', '张东八', '123456', '后勤部', '男', '18723888848', 'upload/yuangong_touxiang7.jpg', '普通员工', 3000, '440100199501010071', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004071', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '张东八父亲', '13800000071');
INSERT INTO `yuangong_copy1` VALUES (72, '2024-04-18 11:46:00', '20044', '陈春', '123456', '后勤部', '女', '18723888849', 'upload/yuangong_touxiang8.jpg', '主任', 5000, '440100198501010072', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002072', '后勤部主任办公区3号', '2020-04-01', 36, '在职', '陈春父亲', '13800000072');
INSERT INTO `yuangong_copy1` VALUES (73, '2024-04-18 11:46:04', '20045', '陈飞翔', '123456', '后勤部', '女', '18723888851', 'upload/yuangong_touxiang1.jpg', '普通员工', 3000, '440100199501010073', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004073', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '陈飞翔父亲', '13800000073');
INSERT INTO `yuangong_copy1` VALUES (74, '2024-04-18 11:46:11', '20046', '王大诺', '123456', '后勤部', '男', '18723888852', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010074', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004074', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '王大诺父亲', '13800000074');
INSERT INTO `yuangong_copy1` VALUES (75, '2024-04-18 11:46:16', '20047', '王小菜', '123456', '后勤部', '女', '18723888853', 'upload/yuangong_touxiang3.jpg', '普通员工', 3000, '440100199501010075', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004075', '后勤部员工公寓5号', '2022-09-01', 38, '在职', '王小菜父亲', '13800000075');
INSERT INTO `yuangong_copy1` VALUES (76, '2024-04-18 11:48:43', '20048', '张佳佳', '123456', '品控部', '男', '18723888854', 'upload/yuangong_touxiang4.jpg', '经理', 6000, '440100198201010076', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001076', '苏州市工业园区经理质检路2号', '2019-06-01', 35, '在职', '张佳佳父亲', '13800000076');
INSERT INTO `yuangong_copy1` VALUES (77, '2024-04-18 11:48:46', '20049', '张佳暖', '123456', '品控部', '男', '18723888855', 'upload/yuangong_touxiang5.jpg', '普通员工', 3000, '440100199501010077', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004077', '品控部员工公寓5号', '2022-09-01', 38, '在职', '张佳暖父亲', '13800000077');
INSERT INTO `yuangong_copy1` VALUES (78, '2024-04-18 11:48:50', '20050', '叶静漪', '123456', '品控部', '男', '18723888856', 'upload/yuangong_touxiang6.jpg', '组长', 4000, '440100199001010078', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003078', '品控部组长宿舍4号', '2021-07-01', 37, '在职', '叶静漪父亲', '13800000078');
INSERT INTO `yuangong_copy1` VALUES (79, '2024-04-18 11:48:55', '20052', '陈俊铭', '123456', '品控部', '男', '18723888857', 'upload/yuangong_touxiang7.jpg', '普通员工', 3000, '440100199501010079', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004079', '品控部员工公寓5号', '2022-09-01', 38, '在职', '陈俊铭父亲', '13800000079');
INSERT INTO `yuangong_copy1` VALUES (80, '2024-04-18 11:49:04', '20053', '胡宇文', '123456', '品控部', '男', '18723888858', 'upload/yuangong_touxiang8.jpg', '主任', 5000, '440100198501010080', '1985-08-20', '是', '本科', '2020-04-01', '中级职称', '6222020000002080', '品控部主任办公区3号', '2020-04-01', 36, '在职', '胡宇文父亲', '13800000080');
INSERT INTO `yuangong_copy1` VALUES (81, '2024-04-18 11:55:50', '20054', '刘培', '123456', '客服部', '女', '18723888859', 'upload/yuangong_touxiang1.jpg', '经理', 6000, '440100198201010081', '1982-05-15', '是', '本科', '2019-06-01', '中级职称', '6222020000001081', '成都市高新区经理服务街2号', '2019-06-01', 35, '在职', '刘培父亲', '13800000081');
INSERT INTO `yuangong_copy1` VALUES (82, '2024-04-18 11:55:54', '20055', '李翰林', '123456', '客服部', '男', '18723888861', 'upload/yuangong_touxiang2.jpg', '普通员工', 3000, '440100199501010082', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004082', '客服部员工公寓5号', '2022-09-01', 38, '在职', '李翰林父亲', '13800000082');
INSERT INTO `yuangong_copy1` VALUES (83, '2024-04-18 11:55:57', '20056', '杨蒙', '123456', '客服部', '女', '18723888862', 'upload/yuangong_touxiang3.jpg', '组长', 4000, '440100199001010083', '1990-03-10', '否', '本科', '2021-07-01', '助理工程师', '6222020000003083', '客服部组长宿舍4号', '2021-07-01', 37, '在职', '杨蒙父亲', '13800000083');
INSERT INTO `yuangong_copy1` VALUES (84, '2024-04-18 11:56:06', '20057', '吕士奇', '123456', '客服部', '男', '18723888863', 'upload/yuangong_touxiang4.jpg', '普通员工', 3000, '440100199501010084', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222020000004084', '客服部员工公寓5号', '2022-09-01', 38, '在职', '吕士奇父亲', '13800000084');
INSERT INTO `yuangong_copy1` VALUES (1717408709533, '2024-06-03 17:58:29', '90001', '小明', '123456', '物流部', '男', '18323881109', '', '普通员工', 3000, '440100199501019533', '1995-11-25', '否', '大专', '2022-09-01', '无', '6222021717408713', '广州市白云区物流园5号', '2022-09-01', 38, '在职', '小明母亲', '18323889999');
INSERT INTO `yuangong_copy1` VALUES (1765888619637, '2025-12-16 12:37:00', '1765888619637', '张华毅', '123456', '技术部', '男', '13288888884', NULL, '普通员工', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '在职', NULL, NULL);

-- ----------------------------
-- Table structure for yuangong_fankui
-- ----------------------------
DROP TABLE IF EXISTS `yuangong_fankui`;
CREATE TABLE `yuangong_fankui`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `yuangong_id` bigint NOT NULL COMMENT '员工ID（关联yuangong）',
  `fankui_neirong` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '反馈内容（如薪资不满、工作强度大）',
  `fankui_level` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '一般' COMMENT '反馈严重程度（轻微/一般/严重）',
  `fankui_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '反馈时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_yuangong_id`(`yuangong_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '员工反馈表（离职预警特征来源）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yuangong_fankui
-- ----------------------------

-- ----------------------------
-- Table structure for yuangongdangan
-- ----------------------------
DROP TABLE IF EXISTS `yuangongdangan`;
CREATE TABLE `yuangongdangan`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门',
  `xingbie` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `zhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职位',
  `jibengongzi` double(20, 0) NULL DEFAULT NULL COMMENT '基本工资',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `zhuangtai` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '状态',
  `gongzuojingli` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '工作经历',
  `peixunjilu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '培训记录',
  `jixiaopinggu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '绩效评估',
  `jiguan` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '籍贯',
  `hunyinzhuangtai` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '婚姻状态',
  `xueshi` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学位',
  `zhuanye` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '专业',
  `gongzuonianxian` int NULL DEFAULT NULL COMMENT '工作年限',
  `beizhu` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 207 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '员工档案' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of yuangongdangan
-- ----------------------------
INSERT INTO `yuangongdangan` VALUES (141, '2024-03-06 17:49:21', '20001', '张三', '人事部', '男', '18323881111', '普通员工', 3000, '', '在职', '人事', '人事', '优秀', '广东省广州市', '已婚', '学士', '人力资源管理', 5, '2023年度优秀员工');
INSERT INTO `yuangongdangan` VALUES (142, '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '男', '18723888882', '组长', 4000, 'upload/yuangong_touxiang2.jpg', '在职', '运营', '运营', '良好', '广东省深圳市', '未婚', '硕士', '计算机科学', 3, '负责核心系统开发');
INSERT INTO `yuangongdangan` VALUES (143, '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '男', '18723888883', '普通员工', 3000, 'upload/yuangong_touxiang3.jpg', '在职', '财务', '财务', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (144, '2024-03-06 17:49:21', '20004', '张猛', '销售部', '男', '18723888884', '主任', 5000, 'upload/yuangong_touxiang4.jpg', '在职', '销售', '销售', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (145, '2024-03-06 17:49:21', '20005', '张萌', '技术部', '女', '18723888885', '组长', 4000, 'upload/yuangong_touxiang5.jpg', '在职', '技术', '技术', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (146, '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '男', '18723888886', '普通员工', 3000, 'upload/yuangong_touxiang6.jpg', '在职', '后勤', '后勤', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (147, '2024-03-06 17:49:21', '20007', '李华', '品控部', '女', '18723888887', '经理', 6000, 'upload/yuangong_touxiang7.jpg', '在职', '品控', '品控', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (148, '2024-03-06 17:49:21', '20008', '李德馨', '客服部', '女', '18723888888', '经理', 6000, 'upload/yuangong_touxiang8.jpg', '在职', '客服', '客服', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (150, '2024-04-18 12:21:31', '10002', '张莉', '运营部', '女', '13823888882', '主管', 7000, 'upload/puguan_touxiang2.jpg', '在职', '运营', '运营', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (151, '2024-04-18 12:21:32', '10003', '李斯', '财务部', '男', '13823888883', '主管', 7000, 'upload/puguan_touxiang3.jpg', '在职', '财务', '财务', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (152, '2024-04-18 12:21:32', '10004', '刘康', '销售部', '男', '13823888884', '主管', 7000, 'upload/puguan_touxiang4.jpg', '在职', '销售', '销售', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (153, '2024-04-18 12:21:32', '10005', '王坤', '技术部', '男', '13823888885', '主管', 7000, 'upload/puguan_touxiang5.jpg', '在职', '技术', '技术', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (154, '2024-04-18 12:21:32', '10006', '张静怡', '后勤部', '女', '13823888886', '主管', 7000, 'upload/puguan_touxiang6.jpg', '在职', '后勤', '后勤', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (155, '2024-04-18 12:21:32', '10007', '林文彦', '品控部', '男', '13823888887', '主管', 7000, 'upload/puguan_touxiang7.jpg', '在职', '品控', '品控', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (156, '2024-04-18 12:21:33', '10008', '许梦恩', '客服部', '女', '15723888888', '主管', 7000, 'upload/puguan_touxiang8.jpg', '在职', '客服', '客服', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (157, '2024-04-18 12:21:33', '20009', '龙家锐', '人事部', '男', '18723888811', '普通员工', 3000, 'upload/yuangong_touxiang1.jpg', '在职', '<p>人事</p>', '<p>人事</p>', '<p>优秀</p>', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (158, '2024-04-18 12:21:33', '20010', '龚尧莞', '人事部', '男', '18723888812', '普通员工', 3000, 'upload/yuangong_touxiang2.jpg', '在职', '<p>人事</p>', '<p>人事</p>', '<p>良好</p>', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (159, '2024-04-18 12:21:34', '20011', '齐新燕', '客服部', '男', '18723888813', '组长', 4000, 'upload/yuangong_touxiang3.jpg', '在职', '人事', '人事', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (160, '2024-04-18 12:21:34', '20012', '车少飞', '人事部', '男', '18723888814', '主任', 5000, 'upload/yuangong_touxiang4.jpg', '在职', '人事', '人事', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (161, '2024-04-18 12:21:34', '20013', '龙家铸', '人事部', '女', '18723888815', '主任', 5000, 'upload/yuangong_touxiang5.jpg', '在职', '人事', '人事', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (162, '2024-04-18 12:21:35', '20014', '赖鸿华', '人事部', '男', '18723888816', '组长', 4000, 'upload/yuangong_touxiang6.jpg', '在职', '人事', '人事', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (163, '2024-04-18 12:21:35', '20015', '龙宣霖', '人事部', '女', '18723888817', '经理', 6000, 'upload/yuangong_touxiang7.jpg', '在职', '人事', '人事', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (164, '2024-04-18 12:21:35', '20016', '齐晓巍', '运营部', '女', '18723888818', '经理', 6000, 'upload/yuangong_touxiang8.jpg', '在职', '运营', '运营', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (165, '2024-04-18 12:21:35', '20017', '连俊勤', '运营部', '男', '18723888819', '普通员工', 3000, 'upload/yuangong_touxiang1.jpg', '在职', '运营', '运营', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (166, '2024-04-18 12:21:36', '20018', '齐明星', '运营部', '女', '18723888821', '组长', 4000, 'upload/yuangong_touxiang2.jpg', '在职', '运营', '运营', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (167, '2024-04-18 12:21:36', '20019', '黄相杰', '运营部', '男', '18723888822', '普通员工', 3000, 'upload/yuangong_touxiang3.jpg', '在职', '运营', '运营', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (168, '2024-04-18 12:21:37', '20020', '龚小虎', '运营部', '男', '18723888823', '主任', 5000, 'upload/yuangong_touxiang4.jpg', '在职', '运营', '运营', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (169, '2024-04-18 12:21:37', '20021', '连传杰', '运营部', '男', '18723888824', '组长', 4000, 'upload/yuangong_touxiang5.jpg', '在职', '运营', '运营', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (170, '2024-04-18 12:21:38', '20022', '龙川凤', '财务部', '男', '18723888825', '普通员工', 3000, 'upload/yuangong_touxiang1.jpg', '在职', '财务', '财务', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (171, '2024-04-18 12:21:38', '20023', '黄益泉', '财务部', '男', '18723888826', '组长', 4000, 'upload/yuangong_touxiang2.jpg', '在职', '财务', '财务', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (172, '2024-04-18 12:21:38', '20024', '黄益波', '财务部', '男', '18723888827', '普通员工', 3000, 'upload/yuangong_touxiang3.jpg', '在职', '财务', '财务', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (173, '2024-04-18 12:21:38', '20025', '米培燕', '销售部', '男', '18723888828', '主任', 5000, 'upload/yuangong_touxiang4.jpg', '在职', '销售', '销售', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (174, '2024-04-18 12:21:39', '20026', '连保健', '销售部', '女', '18723888829', '组长', 4000, 'upload/yuangong_touxiang5.jpg', '在职', '销售', '销售', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (175, '2024-04-18 12:21:39', '20027', '齐旺梅', '销售部', '男', '18723888831', '普通员工', 3000, 'upload/yuangong_touxiang6.jpg', '在职', '销售', '销售', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (176, '2024-04-18 12:21:39', '20028', '章小艾', '销售部', '女', '18723888832', '普通员工', 3000, 'upload/yuangong_touxiang7.jpg', '在职', '销售', '销售', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (177, '2024-04-18 12:21:39', '20029', '刘晨', '销售部', '女', '18723888833', '普通员工', 3000, 'upload/yuangong_touxiang8.jpg', '在职', '销售', '销售', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (178, '2024-04-18 12:21:40', '20030', '李德刚', '销售部', '男', '18723888834', '普通员工', 3000, 'upload/yuangong_touxiang1.jpg', '在职', '销售', '销售', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (179, '2024-04-18 12:21:40', '20031', '王小敏', '销售部', '女', '18723888835', '普通员工', 3000, 'upload/yuangong_touxiang2.jpg', '在职', '销售', '销售', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (180, '2024-04-18 12:21:40', '20032', '黄小琥', '销售部', '男', '18723888836', '普通员工', 3000, 'upload/yuangong_touxiang3.jpg', '在职', '销售', '销售', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (181, '2024-04-18 12:21:40', '20033', '张六红', '销售部', '男', '18723888837', '普通员工', 3000, 'upload/yuangong_touxiang4.jpg', '在职', '销售', '销售', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (182, '2024-04-18 12:21:40', '20034', '黄文望', '技术部', '男', '18723888838', '经理', 6000, 'upload/yuangong_touxiang5.jpg', '在职', '技术', '技术', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (183, '2024-04-18 12:21:41', '20035', '陆展博', '技术部', '女', '18723888839', '普通员工', 3000, 'upload/yuangong_touxiang6.jpg', '在职', '技术', '技术', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (184, '2024-04-18 12:21:41', '20036', '刘凯', '技术部', '男', '18723888841', '组长', 4000, 'upload/yuangong_touxiang7.jpg', '在职', '技术', '技术', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (185, '2024-04-18 12:21:41', '20037', '李杰', '技术部', '女', '18723888842', '普通员工', 3000, 'upload/yuangong_touxiang1.jpg', '在职', '技术', '技术', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (186, '2024-04-18 12:21:41', '20038', '张夏', '技术部', '男', '18723888843', '主任', 5000, 'upload/yuangong_touxiang2.jpg', '在职', '技术', '技术', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (187, '2024-04-18 12:21:42', '20039', '张梦', '技术部', '男', '18723888844', '普通员工', 3000, 'upload/yuangong_touxiang3.jpg', '在职', '技术', '技术', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (188, '2024-04-18 12:21:42', '20040', '吴若', '后勤部', '男', '18723888845', '经理', 6000, 'upload/yuangong_touxiang4.jpg', '在职', '后勤', '后勤', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (189, '2024-04-18 12:21:42', '20041', '吴雨霏', '后勤部', '男', '18723888846', '普通员工', 3000, 'upload/yuangong_touxiang5.jpg', '在职', '后勤', '后勤', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (190, '2024-04-18 12:21:43', '20042', '张山', '后勤部', '女', '18723888847', '组长', 4000, 'upload/yuangong_touxiang6.jpg', '在职', '后勤', '后勤', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (191, '2024-04-18 12:21:43', '20043', '张东八', '后勤部', '男', '18723888848', '普通员工', 3000, 'upload/yuangong_touxiang7.jpg', '在职', '后勤', '后勤', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (192, '2024-04-18 12:21:43', '20044', '陈春', '后勤部', '女', '18723888849', '主任', 5000, 'upload/yuangong_touxiang8.jpg', '在职', '后勤', '后勤', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (193, '2024-04-18 12:21:43', '20045', '陈飞翔', '后勤部', '女', '18723888851', '普通员工', 3000, 'upload/yuangong_touxiang1.jpg', '在职', '后勤', '后勤', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (194, '2024-04-18 12:21:43', '20046', '王大诺', '后勤部', '男', '18723888852', '普通员工', 3000, 'upload/yuangong_touxiang2.jpg', '在职', '后勤', '后勤', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (195, '2024-04-18 12:21:44', '20047', '王小菜', '后勤部', '女', '18723888853', '普通员工', 3000, 'upload/yuangong_touxiang3.jpg', '在职', '后勤', '后勤', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (196, '2024-04-18 12:21:44', '20048', '张佳佳', '品控部', '男', '18723888854', '经理', 6000, 'upload/yuangong_touxiang4.jpg', '在职', '品控', '品控', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (197, '2024-04-18 12:21:44', '20049', '张佳暖', '品控部', '男', '18723888855', '普通员工', 3000, 'upload/yuangong_touxiang5.jpg', '在职', '品控', '品控', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (198, '2024-04-18 12:21:44', '20050', '叶静漪', '品控部', '男', '18723888856', '组长', 4000, 'upload/yuangong_touxiang6.jpg', '在职', '品控', '品控', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (199, '2024-04-18 12:21:45', '20052', '陈俊铭', '品控部', '男', '18723888857', '普通员工', 3000, 'upload/yuangong_touxiang7.jpg', '在职', '品控', '品控', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (200, '2024-04-18 12:21:45', '20053', '胡宇文', '品控部', '男', '18723888858', '主任', 5000, 'upload/yuangong_touxiang8.jpg', '在职', '品控', '品控', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (201, '2024-04-18 12:21:45', '20054', '刘培', '客服部', '女', '18723888859', '经理', 6000, 'upload/yuangong_touxiang1.jpg', '在职', '客服', '客服', '及格', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (202, '2024-04-18 12:21:45', '20055', '李翰林', '客服部', '男', '18723888861', '普通员工', 3000, 'upload/yuangong_touxiang2.jpg', '在职', '客服', '客服', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (203, '2024-04-18 12:21:45', '20056', '杨蒙', '客服部', '女', '18723888862', '组长', 4000, 'upload/yuangong_touxiang3.jpg', '在职', '客服', '客服', '优秀', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (204, '2024-04-18 12:21:46', '20057', '吕士奇', '客服部', '男', '18723888863', '普通员工', 3000, 'upload/yuangong_touxiang4.jpg', '在职', '客服', '客服', '良好', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `yuangongdangan` VALUES (206, '2024-04-19 20:30:53', '10001', '李明', '人事部', '男', '15723888881', '主管', 10000, 'upload/1713776062340.figure1', '在职', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for yuangongkaohe
-- ----------------------------
DROP TABLE IF EXISTS `yuangongkaohe`;
CREATE TABLE `yuangongkaohe`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门',
  `zhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职位',
  `kaoheriqi` date NULL DEFAULT NULL COMMENT '考核日期',
  `kaoheneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '考核内容',
  `jixiao` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '绩效',
  `kaohelv` double(5, 2) NULL DEFAULT NULL COMMENT '考核率(%)',
  `kaoheren` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '考核人',
  `kaohejieguo` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '考核结果(优秀/良好/及格/不及格)',
  `improve` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '改进建议',
  `gongzuo_chengji` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '工作成果得分',
  `jiaoliu_xingneng` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '沟通协作得分',
  `chuangxin_nengli` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '创新能力得分',
  `kecheng_xing` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '课程性得分',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 133 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '员工考核' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of yuangongkaohe
-- ----------------------------
INSERT INTO `yuangongkaohe` VALUES (1, '2024-04-01 00:00:00', '20001', '张三', '人事部', '普通员工', '2024-03-31', '月度绩效考核', '90', 90.00, '李四', '优秀', '保持良好状态', 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (61, '2024-03-06 17:49:21', '20001', '张三', '人事部', '普通员工', '2024-03-06', '<p>考核内容4</p>', '绩效1', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (62, '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '组长', '2024-03-06', '考核内容2', '绩效2', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (64, '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '普通员工', '2024-03-06', '考核内容4', '绩效4', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (65, '2024-03-06 17:49:21', '20004', '张猛', '销售部', '主任', '2024-03-06', '考核内容5', '绩效5', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (66, '2024-03-06 17:49:21', '20005', '张萌', '技术部', '组长', '2024-03-06', '考核内容6', '绩效6', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (67, '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '普通员工', '2024-03-06', '考核内容7', '绩效7', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (68, '2024-03-06 17:49:21', '20007', '李华', '品控部', '经理', '2024-03-06', '考核内容8', '绩效8', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (69, '2024-04-19 20:12:14', '20015', '龙宣霖', '人事部', '经理', '2024-04-19', '', '', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (70, '2024-04-19 21:42:34', '20009', '龙家锐', '人事部', '普通员工', '2024-04-19', '', '', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (71, '2024-04-21 10:35:57', '20010', '龚尧莞', '人事部', '普通员工', '2024-04-21', '', '', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (72, '2024-06-03 21:24:29', '20013', '龙家铸', '人事部', '主任', '2024-06-03', '', '', NULL, NULL, NULL, NULL, 0.00, 0.00, 0.00, 0.00);
INSERT INTO `yuangongkaohe` VALUES (73, '2025-12-20 11:06:23', '2023001', '陈宇', '人事部', '专员', '2024-03-31', '日常事务执行、员工信息维护', '优秀', 95.00, '李明', '优秀', '继续保持高效执行力', 96.00, 94.00, 92.00, 98.00);
INSERT INTO `yuangongkaohe` VALUES (74, '2025-12-20 11:06:23', '2023002', '林晓', '运营部', '组长', '2024-03-31', '团队管理、项目推进', '良好', 88.00, '张莉', '良好', '加强跨部门沟通效率', 89.00, 87.00, 85.00, 90.00);
INSERT INTO `yuangongkaohe` VALUES (75, '2025-12-20 11:06:23', '2023003', '赵阳', '财务部', '财务会计', '2024-03-31', '账务处理、报表编制', '良好', 89.00, '李斯', '良好', '提升报表分析深度', 90.00, 88.00, 86.00, 91.00);
INSERT INTO `yuangongkaohe` VALUES (76, '2025-12-20 11:06:23', '2023004', '黄丽', '销售部', '销售代表', '2024-03-31', '客户开发、销售目标达成', '良好', 85.00, '刘康', '良好', '加强客户关系维护', 86.00, 84.00, 82.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (77, '2025-12-20 11:06:23', '2023005', '周明', '技术部', '高级工程师', '2024-03-31', '技术研发、难题攻坚', '优秀', 96.00, '王坤', '优秀', '继续保持技术创新', 97.00, 95.00, 98.00, 94.00);
INSERT INTO `yuangongkaohe` VALUES (78, '2025-12-20 11:06:23', '2023006', '吴婷', '客服部', '客服专员', '2024-03-31', '客户咨询处理、问题解决', '良好', 87.00, '许梦恩', '良好', '提升问题响应速度', 88.00, 90.00, 85.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (79, '2025-12-20 11:06:23', '2023007', '郑涛', '物流部', '物流专员', '2024-03-31', '货物收发、物流跟踪', '良好', 84.00, '小明', '良好', '优化物流流程效率', 85.00, 83.00, 81.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (80, '2025-12-20 11:06:23', '2023008', '王芳', '品控部', '品控专员', '2024-03-31', '产品质量检测、标准执行', '及格', 76.00, '林文彦', '及格', '加强质量标准掌握熟练度', 75.00, 78.00, 74.00, 77.00);
INSERT INTO `yuangongkaohe` VALUES (81, '2025-12-20 11:06:23', '2023009', '刘强', '市场部', '市场专员', '2024-03-31', '市场推广、活动策划', '良好', 83.00, '黄相杰', '良好', '提升活动创意性', 84.00, 82.00, 80.00, 85.00);
INSERT INTO `yuangongkaohe` VALUES (82, '2025-12-20 11:06:23', '2023010', '孙悦', '研发部', '工程师', '2024-03-31', '产品研发、功能实现', '优秀', 92.00, '张萌', '优秀', '加强跨团队技术协作', 93.00, 91.00, 94.00, 90.00);
INSERT INTO `yuangongkaohe` VALUES (83, '2025-12-20 11:06:23', '2023011', '朱敏', '行政部', '行政专员', '2024-03-31', '行政事务处理、后勤保障', '良好', 86.00, '赖鸿华', '良好', '提升事务统筹能力', 87.00, 85.00, 83.00, 88.00);
INSERT INTO `yuangongkaohe` VALUES (84, '2025-12-20 11:06:23', '2023012', '胡明', '采购部', '采购专员', '2024-03-31', '供应商开发、采购执行', '良好', 82.00, '连俊勤', '良好', '加强成本控制意识', 83.00, 81.00, 79.00, 84.00);
INSERT INTO `yuangongkaohe` VALUES (85, '2025-12-20 11:06:23', '2023013', '林娜', '法务部', '法务专员', '2024-03-31', '合同审核、法律事务处理', '优秀', 93.00, '龙家锐', '优秀', '继续保持专业严谨性', 94.00, 92.00, 91.00, 95.00);
INSERT INTO `yuangongkaohe` VALUES (86, '2025-12-20 11:06:23', '2023014', '高明', '公关部', '公关专员', '2024-03-31', '企业形象维护、媒体对接', '良好', 85.00, '龚尧莞', '良好', '提升危机处理能力', 86.00, 88.00, 84.00, 83.00);
INSERT INTO `yuangongkaohe` VALUES (87, '2025-12-20 11:06:23', '2023015', '田甜', '设计部', '设计师', '2024-03-31', '产品视觉设计、优化', '优秀', 91.00, '张猛', '优秀', '加强设计与业务适配性', 92.00, 90.00, 93.00, 89.00);
INSERT INTO `yuangongkaohe` VALUES (88, '2025-12-20 11:06:23', '2023016', '冯军', '培训部', '培训师', '2024-03-31', '培训计划制定、实施', '良好', 88.00, '李华', '良好', '提升培训互动性', 89.00, 90.00, 87.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (89, '2025-12-20 11:06:23', '2023017', '曹颖', '质检部', '质检专员', '2024-03-31', '产品质检、标准制定', '良好', 84.00, '李德馨', '良好', '加强质检流程规范性', 85.00, 83.00, 82.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (90, '2025-12-20 11:06:23', '2023018', '韩磊', '项目部', '项目经理', '2024-03-31', '项目统筹、团队管理', '优秀', 94.00, '王宝泉', '优秀', '优化项目进度管控', 95.00, 93.00, 92.00, 96.00);
INSERT INTO `yuangongkaohe` VALUES (91, '2025-12-20 11:06:23', '2023019', '沈丽', '数据部', '数据分析师', '2024-03-31', '数据收集、分析报告编制', '良好', 89.00, '李华祥', '良好', '提升数据分析深度', 90.00, 88.00, 91.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (92, '2025-12-20 11:06:23', '2023020', '彭宇', '风控部', '风控专员', '2024-03-31', '风险识别、管控措施制定', '良好', 87.00, '刘泽涛', '良好', '加强风险预判能力', 88.00, 86.00, 85.00, 89.00);
INSERT INTO `yuangongkaohe` VALUES (93, '2025-12-20 11:06:23', '2023021', '吕佳', '人力发展部', '专员', '2024-03-31', '人才发展计划、培训组织', '良好', 85.00, '张静怡', '良好', '提升计划落地执行力', 86.00, 84.00, 83.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (94, '2025-12-20 11:06:23', '2023022', '姜峰', '品牌部', '品牌专员', '2024-03-31', '品牌推广、形象维护', '良好', 83.00, '林文彦', '良好', '加强品牌定位精准度', 84.00, 82.00, 81.00, 85.00);
INSERT INTO `yuangongkaohe` VALUES (95, '2025-12-20 11:06:23', '2023023', '薛梅', '渠道部', '渠道专员', '2024-03-31', '渠道开发、维护', '良好', 86.00, '许梦恩', '良好', '提升渠道合作稳定性', 87.00, 85.00, 84.00, 88.00);
INSERT INTO `yuangongkaohe` VALUES (96, '2025-12-20 11:06:23', '2023024', '魏强', '大客户部', '销售主管', '2024-03-31', '大客户维护、销售目标达成', '优秀', 92.00, '刘康', '优秀', '优化大客户服务方案', 93.00, 91.00, 90.00, 94.00);
INSERT INTO `yuangongkaohe` VALUES (97, '2025-12-20 11:06:23', '2023025', '陶丽', '新零售部', '运营专员', '2024-03-31', '新零售渠道运营、活动执行', '良好', 85.00, '张莉', '良好', '提升渠道转化效率', 86.00, 84.00, 83.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (98, '2025-12-20 11:06:23', '2023026', '侯亮', '海外业务部', '海外销售', '2024-03-31', '海外市场开发、客户维护', '良好', 88.00, '李斯', '良好', '加强海外市场调研', 89.00, 87.00, 86.00, 90.00);
INSERT INTO `yuangongkaohe` VALUES (99, '2025-12-20 11:06:23', '2023027', '孟佳', '创新业务部', '业务专员', '2024-03-31', '创新业务探索、方案落地', '良好', 84.00, '王坤', '良好', '提升方案创新性', 85.00, 83.00, 87.00, 82.00);
INSERT INTO `yuangongkaohe` VALUES (100, '2025-12-20 11:06:23', '2023028', '尹涛', '供应链部', '供应链专员', '2024-03-31', '供应链协调、库存管理', '良好', 87.00, '张静怡', '良好', '优化供应链响应速度', 88.00, 86.00, 85.00, 89.00);
INSERT INTO `yuangongkaohe` VALUES (101, '2025-12-20 11:06:23', '2023029', '秦颖', '审计部', '审计专员', '2024-03-31', '内部审计、风险管控', '优秀', 91.00, '林文彦', '优秀', '加强审计细节把控', 92.00, 90.00, 89.00, 93.00);
INSERT INTO `yuangongkaohe` VALUES (102, '2025-12-20 11:06:23', '2023030', '尤勇', '人事部', '主管', '2024-03-31', '人力资源规划、团队管理', '优秀', 94.00, '李明', '优秀', '优化人力配置效率', 95.00, 93.00, 92.00, 96.00);
INSERT INTO `yuangongkaohe` VALUES (103, '2025-12-20 11:10:17', '2023001', '陈宇', '人事部', '专员', '2024-03-31', '日常事务执行、员工信息维护', '优秀', 95.00, '李明', '优秀', '继续保持高效执行力', 96.00, 94.00, 92.00, 98.00);
INSERT INTO `yuangongkaohe` VALUES (104, '2025-12-20 11:10:17', '2023002', '林晓', '运营部', '组长', '2024-03-31', '团队管理、项目推进', '良好', 88.00, '张莉', '良好', '加强跨部门沟通效率', 89.00, 87.00, 85.00, 90.00);
INSERT INTO `yuangongkaohe` VALUES (105, '2025-12-20 11:10:17', '2023003', '赵阳', '财务部', '财务会计', '2024-03-31', '账务处理、报表编制', '良好', 89.00, '李斯', '良好', '提升报表分析深度', 90.00, 88.00, 86.00, 91.00);
INSERT INTO `yuangongkaohe` VALUES (106, '2025-12-20 11:10:17', '2023004', '黄丽', '销售部', '销售代表', '2024-03-31', '客户开发、销售目标达成', '良好', 85.00, '刘康', '良好', '加强客户关系维护', 86.00, 84.00, 82.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (107, '2025-12-20 11:10:17', '2023005', '周明', '技术部', '高级工程师', '2024-03-31', '技术研发、难题攻坚', '优秀', 96.00, '王坤', '优秀', '继续保持技术创新', 97.00, 95.00, 98.00, 94.00);
INSERT INTO `yuangongkaohe` VALUES (108, '2025-12-20 11:10:17', '2023006', '吴婷', '客服部', '客服专员', '2024-03-31', '客户咨询处理、问题解决', '良好', 87.00, '许梦恩', '良好', '提升问题响应速度', 88.00, 90.00, 85.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (109, '2025-12-20 11:10:17', '2023007', '郑涛', '物流部', '物流专员', '2024-03-31', '货物收发、物流跟踪', '良好', 84.00, '小明', '良好', '优化物流流程效率', 85.00, 83.00, 81.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (110, '2025-12-20 11:10:17', '2023008', '王芳', '品控部', '品控专员', '2024-03-31', '产品质量检测、标准执行', '及格', 76.00, '林文彦', '及格', '加强质量标准掌握熟练度', 75.00, 78.00, 74.00, 77.00);
INSERT INTO `yuangongkaohe` VALUES (111, '2025-12-20 11:10:17', '2023009', '刘强', '市场部', '市场专员', '2024-03-31', '市场推广、活动策划', '良好', 83.00, '黄相杰', '良好', '提升活动创意性', 84.00, 82.00, 80.00, 85.00);
INSERT INTO `yuangongkaohe` VALUES (112, '2025-12-20 11:10:17', '2023010', '孙悦', '研发部', '工程师', '2024-03-31', '产品研发、功能实现', '优秀', 92.00, '张萌', '优秀', '加强跨团队技术协作', 93.00, 91.00, 94.00, 90.00);
INSERT INTO `yuangongkaohe` VALUES (113, '2025-12-20 11:10:17', '2023011', '朱敏', '行政部', '行政专员', '2024-03-31', '行政事务处理、后勤保障', '良好', 86.00, '赖鸿华', '良好', '提升事务统筹能力', 87.00, 85.00, 83.00, 88.00);
INSERT INTO `yuangongkaohe` VALUES (114, '2025-12-20 11:10:17', '2023012', '胡明', '采购部', '采购专员', '2024-03-31', '供应商开发、采购执行', '良好', 82.00, '连俊勤', '良好', '加强成本控制意识', 83.00, 81.00, 79.00, 84.00);
INSERT INTO `yuangongkaohe` VALUES (115, '2025-12-20 11:10:17', '2023013', '林娜', '法务部', '法务专员', '2024-03-31', '合同审核、法律事务处理', '优秀', 93.00, '龙家锐', '优秀', '继续保持专业严谨性', 94.00, 92.00, 91.00, 95.00);
INSERT INTO `yuangongkaohe` VALUES (116, '2025-12-20 11:10:17', '2023014', '高明', '公关部', '公关专员', '2024-03-31', '企业形象维护、媒体对接', '良好', 85.00, '龚尧莞', '良好', '提升危机处理能力', 86.00, 88.00, 84.00, 83.00);
INSERT INTO `yuangongkaohe` VALUES (117, '2025-12-20 11:10:17', '2023015', '田甜', '设计部', '设计师', '2024-03-31', '产品视觉设计、优化', '优秀', 91.00, '张猛', '优秀', '加强设计与业务适配性', 92.00, 90.00, 93.00, 89.00);
INSERT INTO `yuangongkaohe` VALUES (118, '2025-12-20 11:10:17', '2023016', '冯军', '培训部', '培训师', '2024-03-31', '培训计划制定、实施', '良好', 88.00, '李华', '良好', '提升培训互动性', 89.00, 90.00, 87.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (119, '2025-12-20 11:10:17', '2023017', '曹颖', '质检部', '质检专员', '2024-03-31', '产品质检、标准制定', '良好', 84.00, '李德馨', '良好', '加强质检流程规范性', 85.00, 83.00, 82.00, 86.00);
INSERT INTO `yuangongkaohe` VALUES (120, '2025-12-20 11:10:17', '2023018', '韩磊', '项目部', '项目经理', '2024-03-31', '项目统筹、团队管理', '优秀', 94.00, '王宝泉', '优秀', '优化项目进度管控', 95.00, 93.00, 92.00, 96.00);
INSERT INTO `yuangongkaohe` VALUES (121, '2025-12-20 11:10:17', '2023019', '沈丽', '数据部', '数据分析师', '2024-03-31', '数据收集、分析报告编制', '良好', 89.00, '李华祥', '良好', '提升数据分析深度', 90.00, 88.00, 91.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (122, '2025-12-20 11:10:17', '2023020', '彭宇', '风控部', '风控专员', '2024-03-31', '风险识别、管控措施制定', '良好', 87.00, '刘泽涛', '良好', '加强风险预判能力', 88.00, 86.00, 85.00, 89.00);
INSERT INTO `yuangongkaohe` VALUES (123, '2025-12-20 11:10:17', '2023021', '吕佳', '人力发展部', '专员', '2024-03-31', '人才发展计划、培训组织', '良好', 85.00, '张静怡', '良好', '提升计划落地执行力', 86.00, 84.00, 83.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (124, '2025-12-20 11:10:17', '2023022', '姜峰', '品牌部', '品牌专员', '2024-03-31', '品牌推广、形象维护', '良好', 83.00, '林文彦', '良好', '加强品牌定位精准度', 84.00, 82.00, 81.00, 85.00);
INSERT INTO `yuangongkaohe` VALUES (125, '2025-12-20 11:10:17', '2023023', '薛梅', '渠道部', '渠道专员', '2024-03-31', '渠道开发、维护', '良好', 86.00, '许梦恩', '良好', '提升渠道合作稳定性', 87.00, 85.00, 84.00, 88.00);
INSERT INTO `yuangongkaohe` VALUES (126, '2025-12-20 11:10:17', '2023024', '魏强', '大客户部', '销售主管', '2024-03-31', '大客户维护、销售目标达成', '优秀', 92.00, '刘康', '优秀', '优化大客户服务方案', 93.00, 91.00, 90.00, 94.00);
INSERT INTO `yuangongkaohe` VALUES (127, '2025-12-20 11:10:17', '2023025', '陶丽', '新零售部', '运营专员', '2024-03-31', '新零售渠道运营、活动执行', '良好', 85.00, '张莉', '良好', '提升渠道转化效率', 86.00, 84.00, 83.00, 87.00);
INSERT INTO `yuangongkaohe` VALUES (128, '2025-12-20 11:10:17', '2023026', '侯亮', '海外业务部', '海外销售', '2024-03-31', '海外市场开发、客户维护', '良好', 88.00, '李斯', '良好', '加强海外市场调研', 89.00, 87.00, 86.00, 90.00);
INSERT INTO `yuangongkaohe` VALUES (129, '2025-12-20 11:10:17', '2023027', '孟佳', '创新业务部', '业务专员', '2024-03-31', '创新业务探索、方案落地', '良好', 84.00, '王坤', '良好', '提升方案创新性', 85.00, 83.00, 87.00, 82.00);
INSERT INTO `yuangongkaohe` VALUES (130, '2025-12-20 11:10:17', '2023028', '尹涛', '供应链部', '供应链专员', '2024-03-31', '供应链协调、库存管理', '良好', 87.00, '张静怡', '良好', '优化供应链响应速度', 88.00, 86.00, 85.00, 89.00);
INSERT INTO `yuangongkaohe` VALUES (131, '2025-12-20 11:10:17', '2023029', '秦颖', '审计部', '审计专员', '2024-03-31', '内部审计、风险管控', '优秀', 91.00, '林文彦', '优秀', '加强审计细节把控', 92.00, 90.00, 89.00, 93.00);
INSERT INTO `yuangongkaohe` VALUES (132, '2025-12-20 11:10:17', '2023030', '尤勇', '人事部', '主管', '2024-03-31', '人力资源规划、团队管理', '优秀', 94.00, '李明', '优秀', '优化人力配置效率', 95.00, 93.00, 92.00, 96.00);

-- ----------------------------
-- Table structure for zhaopin_toudi
-- ----------------------------
DROP TABLE IF EXISTS `zhaopin_toudi`;
CREATE TABLE `zhaopin_toudi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '投递时间',
  `zhaopin_id` bigint NOT NULL COMMENT '招聘信息ID',
  `zhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '应聘职位',
  `bumen` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '应聘部门',
  `xingming` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '联系电话',
  `email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `xueli` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学历',
  `zhuanye` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '专业',
  `gongzuojingli` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '工作经历',
  `jianli` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '简历文件路径',
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '已投递' COMMENT '已投递/面试中/已通过/未通过/已入职',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '管理员备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_zhaopin_id`(`zhaopin_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '招聘职位投递表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of zhaopin_toudi
-- ----------------------------
INSERT INTO `zhaopin_toudi` VALUES (1, '2025-12-16 11:30:49', 1, '普通员工', '技术部', '张华', '', '13288888881', '13288888881@qq.com', '本科', '计算机技术', '', NULL, '已投递', '');
INSERT INTO `zhaopin_toudi` VALUES (2, '2025-12-16 11:32:22', 2, '组长', '运营部', '张华', '男', '13288888881', '13288888881@qq.com', '本科', '会计', '无', NULL, '已投递', '无');
INSERT INTO `zhaopin_toudi` VALUES (3, '2025-12-16 12:11:49', 1, '普通员工', '技术部', '张华毅', '男', '13288888884', '13288888884@qq.com', '本科', '会计', '无', '1765887109246.docx', '已入职', '无');
INSERT INTO `zhaopin_toudi` VALUES (4, '2025-12-18 05:08:05', 1, '普通员工', '技术部', '李志', '男', '13288888885', '13288888885@qq.com', '本科', '计算机技术', '无', NULL, '已投递', '无');

-- ----------------------------
-- Table structure for zhaopinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `zhaopinxinxi`;
CREATE TABLE `zhaopinxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '招聘ID（主键）',
  `zhiwei_id` bigint NOT NULL COMMENT '招聘岗位ID（关联zhiwei表）',
  `zhiwei_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '招聘职位名称',
  `bumen` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '招聘部门',
  `zhaopin_num` int NOT NULL DEFAULT 1 COMMENT '招聘人数',
  `zhaopin_status` tinyint NOT NULL DEFAULT 1 COMMENT '招聘状态（1=招聘中，0=已截止）',
  `gongzuo_didian` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作地点',
  `zhiwei_desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位职责',
  `renzhi_yaojian` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任职要求',
  `contact_person` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `contact_email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '投递邮箱',
  `start_time` date NOT NULL COMMENT '招聘开始时间',
  `end_time` date NULL DEFAULT NULL COMMENT '招聘截止时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_zhiwei_id`(`zhiwei_id` ASC) USING BTREE,
  INDEX `idx_zhaopin_status`(`zhaopin_status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '招聘信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of zhaopinxinxi
-- ----------------------------
INSERT INTO `zhaopinxinxi` VALUES (1, 38, '普通员工', '技术部', 5, 1, '广州市天河区', '负责日常开发任务，参与需求评审', '计算机相关专业，熟悉Java/Python', '王坤', '13823888885', '1234567890@qq.com', '2025-12-15', '2026-02-28', '2025-12-10 20:56:06', '2025-12-15 20:51:58');
INSERT INTO `zhaopinxinxi` VALUES (2, 37, '组长', '运营部', 3, 1, '广州市天河区', '带领3-5人小组，完成模块开发', '3年以上经验，有团队管理经验', '王坤', '13823888885', '1234567891@qq.com', '2025-12-15', '2026-01-31', '2025-12-10 20:56:06', '2025-12-15 20:48:38');
INSERT INTO `zhaopinxinxi` VALUES (3, 35, '经理', '品控部', 1, 1, '深圳市南山区', '负责品控流程优化与团队管理', '5年以上品控经验，熟悉ISO体系', '林文彦', '13823888887', '1234567892@qq.com', '2025-12-15', '2026-03-31', '2025-12-10 20:56:06', '2025-12-15 20:52:07');
INSERT INTO `zhaopinxinxi` VALUES (5, 34, '主管', '财务部', 1, 1, '广州天河区', '组织', '有组织能力，有五年以上经验', 'aa', '12388888889', '12388888889@qq.com', '2025-12-15', '2026-03-24', '2025-12-15 20:12:22', '2025-12-15 20:52:12');

-- ----------------------------
-- Table structure for zhiwei
-- ----------------------------
DROP TABLE IF EXISTS `zhiwei`;
CREATE TABLE `zhiwei`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhiwei` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '职位',
  `zhiweizhize` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '职位职责',
  `yaoqiu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '要求',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '职位' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of zhiwei
-- ----------------------------
INSERT INTO `zhiwei` VALUES (31, '2024-03-06 17:49:21', '董事长', '最高领导者', '选举出来');
INSERT INTO `zhiwei` VALUES (32, '2024-03-06 17:49:21', '总裁', '管理', '认真工作');
INSERT INTO `zhiwei` VALUES (33, '2024-03-06 17:49:21', '总经理', '管理', '认真工作');
INSERT INTO `zhiwei` VALUES (34, '2024-03-06 17:49:21', '主管', '监管', '认真工作');
INSERT INTO `zhiwei` VALUES (35, '2024-03-06 17:49:21', '经理', '负责本部门', '认真工作');
INSERT INTO `zhiwei` VALUES (36, '2024-03-06 17:49:21', '主任', '管理组长和员工', '认真工作');
INSERT INTO `zhiwei` VALUES (37, '2024-03-06 17:49:21', '组长', '负责本组', '认真工作');
INSERT INTO `zhiwei` VALUES (38, '2024-03-06 17:49:21', '普通员工', '完成基本工作', '认真工作');
INSERT INTO `zhiwei` VALUES (39, '2025-12-20 11:01:22', '普通员工', '负责部门基础事务执行', '大专及以上学历，1年以上相关经验');
INSERT INTO `zhiwei` VALUES (40, '2025-12-20 11:01:22', '组长', '带领小组完成工作任务，协调团队沟通', '本科及以上学历，2年以上相关经验');
INSERT INTO `zhiwei` VALUES (41, '2025-12-20 11:01:22', '主管', '制定部门工作计划，管理团队绩效', '本科及以上学历，3年以上相关经验，具备管理能力');
INSERT INTO `zhiwei` VALUES (42, '2025-12-20 11:01:22', '经理', '统筹部门业务发展，制定战略规划', '本科及以上学历，5年以上相关经验，战略思维强');
INSERT INTO `zhiwei` VALUES (43, '2025-12-20 11:01:22', '总监', '负责跨部门协作，推动业务创新', '硕士及以上学历，8年以上相关经验，领导力突出');
INSERT INTO `zhiwei` VALUES (44, '2025-12-20 11:01:22', '专员', '负责专项业务执行与数据统计', '本科及以上学历，1年以上相关经验，细心严谨');
INSERT INTO `zhiwei` VALUES (45, '2025-12-20 11:01:22', '高级工程师', '负责技术研发与难题攻坚', '本科及以上学历，5年以上技术经验，专业能力扎实');
INSERT INTO `zhiwei` VALUES (46, '2025-12-20 11:01:22', '设计师', '负责产品视觉设计与优化', '本科及以上学历，3年以上设计经验，审美优秀');
INSERT INTO `zhiwei` VALUES (47, '2025-12-20 11:01:22', '财务会计', '负责账务处理与报表编制', '本科及以上学历，2年以上财务经验，持有会计证书');
INSERT INTO `zhiwei` VALUES (48, '2025-12-20 11:01:22', '销售代表', '负责客户开发与维护，完成销售目标', '大专及以上学历，1年以上销售经验，沟通能力强');
INSERT INTO `zhiwei` VALUES (49, '2025-12-20 11:01:22', '客服专员', '负责客户咨询与问题解决', '大专及以上学历，1年以上客服经验，耐心细致');
INSERT INTO `zhiwei` VALUES (50, '2025-12-20 11:01:22', '物流专员', '负责货物收发与物流跟踪', '大专及以上学历，1年以上物流经验，熟悉物流流程');
INSERT INTO `zhiwei` VALUES (51, '2025-12-20 11:01:22', '行政专员', '负责行政事务与后勤保障', '大专及以上学历，1年以上行政经验，统筹能力强');
INSERT INTO `zhiwei` VALUES (52, '2025-12-20 11:01:22', '采购专员', '负责供应商开发与采购执行', '本科及以上学历，2年以上采购经验，谈判能力强');
INSERT INTO `zhiwei` VALUES (53, '2025-12-20 11:01:22', '法务专员', '负责合同审核与法律事务处理', '本科及以上学历，2年以上法务经验，通过法律职业资格考试');
INSERT INTO `zhiwei` VALUES (54, '2025-12-20 11:01:22', '培训师', '负责员工培训计划制定与实施', '本科及以上学历，3年以上培训经验，表达能力强');
INSERT INTO `zhiwei` VALUES (55, '2025-12-20 11:01:22', '品控专员', '负责产品质量检测与标准制定', '本科及以上学历，2年以上品控经验，熟悉质量体系');
INSERT INTO `zhiwei` VALUES (56, '2025-12-20 11:01:22', '数据分析师', '负责数据收集与分析报告编制', '本科及以上学历，3年以上数据分析经验，熟练使用SQL');
INSERT INTO `zhiwei` VALUES (57, '2025-12-20 11:01:22', '市场专员', '负责市场推广与活动策划', '本科及以上学历，2年以上市场经验，创意能力强');
INSERT INTO `zhiwei` VALUES (58, '2025-12-20 11:01:22', '公关专员', '负责企业形象维护与媒体对接', '本科及以上学历，2年以上公关经验，沟通协调能力强');

-- ----------------------------
-- Triggers structure for table gongshangyiliaopeichang
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_gongshang_yiliao_after_insert`;
delimiter ;;
CREATE TRIGGER `trg_gongshang_yiliao_after_insert` AFTER INSERT ON `gongshangyiliaopeichang` FOR EACH ROW BEGIN
  UPDATE gongshangxinxi
  SET
    yiliao_feiyong = (
      SELECT IFNULL(SUM(yiliao_feiyong), 0)
      FROM gongshangyiliaopeichang
      WHERE gongshang_id = NEW.gongshang_id
    ),
    peichang_jine = (
      SELECT IFNULL(SUM(peichang_jine), 0)
      FROM gongshangyiliaopeichang
      WHERE gongshang_id = NEW.gongshang_id
    )
  WHERE id = NEW.gongshang_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table gongshangyiliaopeichang
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_gongshang_yiliao_after_update`;
delimiter ;;
CREATE TRIGGER `trg_gongshang_yiliao_after_update` AFTER UPDATE ON `gongshangyiliaopeichang` FOR EACH ROW BEGIN
  UPDATE gongshangxinxi
  SET
    yiliao_feiyong = (
      SELECT IFNULL(SUM(yiliao_feiyong), 0)
      FROM gongshangyiliaopeichang
      WHERE gongshang_id = NEW.gongshang_id
    ),
    peichang_jine = (
      SELECT IFNULL(SUM(peichang_jine), 0)
      FROM gongshangyiliaopeichang
      WHERE gongshang_id = NEW.gongshang_id
    )
  WHERE id = NEW.gongshang_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table gongshangyiliaopeichang
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_gongshang_yiliao_after_delete`;
delimiter ;;
CREATE TRIGGER `trg_gongshang_yiliao_after_delete` AFTER DELETE ON `gongshangyiliaopeichang` FOR EACH ROW BEGIN
  UPDATE gongshangxinxi
  SET
    yiliao_feiyong = (
      SELECT IFNULL(SUM(yiliao_feiyong), 0)
      FROM gongshangyiliaopeichang
      WHERE gongshang_id = OLD.gongshang_id
    ),
    peichang_jine = (
      SELECT IFNULL(SUM(peichang_jine), 0)
      FROM gongshangyiliaopeichang
      WHERE gongshang_id = OLD.gongshang_id
    )
  WHERE id = OLD.gongshang_id;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
