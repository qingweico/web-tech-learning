/*
 Navicat Premium Data Transfer

 Source Server         : 127.0.0.1
 Source Server Type    : MySQL
 Source Server Version : 80026 (8.0.26)
 Source Host           : localhost:3306
 Source Schema         : blue_hour

 Target Server Type    : MySQL
 Target Server Version : 80026 (8.0.26)
 File Encoding         : 65001

 Date: 12/12/2026 20:15:08
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bill_category
-- ----------------------------
DROP TABLE IF EXISTS `bill_category`;
CREATE TABLE `bill_category`  (
  `id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键ID（雪花算法）',
  `category_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `category_type` tinyint(1) NOT NULL COMMENT '分类类型：1-收入，2-支出',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created` datetime NOT NULL COMMENT '创建时间',
  `last_upd` datetime NOT NULL COMMENT '修改时间',
  `created_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者ID',
  `last_upd_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改者ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_type`(`category_type` ASC) USING BTREE,
  INDEX `idx_create_user_id`(`created_by` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '账单分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bill_category
-- ----------------------------
INSERT INTO `bill_category` VALUES ('2000010000000000008', '礼金', 1, 'gift', 8, '结婚礼金、生日礼金', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000010000000000009', '租金收入', 1, 'rent', 9, '房屋、车位租金收入', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000010000000000010', '其他收入', 1, 'other', 99, '其他收入来源', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000007', '住房', 2, 'housing', 7, '房租、水电、物业费', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000008', '通讯', 2, 'communication', 8, '话费、网费、宽带费', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000009', '服饰', 2, 'clothing', 9, '衣服、鞋子、配饰', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000010', '美容', 2, 'beauty', 10, '理发、美容、护肤', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000011', '运动', 2, 'sports', 11, '健身、运动装备、会员费', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000012', '宠物', 2, 'pet', 12, '宠物食品、医疗、用品', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000013', '人情', 2, 'gift', 13, '礼金、红包、请客', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000014', '保险', 2, 'insurance', 14, '社保、商业保险', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000015', '投资', 2, 'investment', 15, '股票、基金、理财', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000016', '学习', 2, 'study', 16, '课程、书籍、学习用品', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000017', '数码', 2, 'digital', 17, '手机、电脑、配件', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000018', '家居', 2, 'home', 18, '家具、家电、装饰', '2025-12-14 15:22:30', '2025-12-14 16:00:42', 'system', '2000023758203748351');
INSERT INTO `bill_category` VALUES ('2000020000000000019', '汽车', 2, 'car', 19, '油费、保养、保险、停车', '2025-12-14 15:22:30', '2025-12-14 15:22:30', 'system', 'system');
INSERT INTO `bill_category` VALUES ('2000020000000000020', '其他支出', 2, 'other', 99, '其他支出', '2025-12-14 15:22:30', '2026-11-27 20:48:29', 'system', '2000023758203748351');

-- ----------------------------
-- Table structure for bill_record
-- ----------------------------
DROP TABLE IF EXISTS `bill_record`;
CREATE TABLE `bill_record`  (
  `id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键ID（雪花算法）',
  `user_id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  `bill_type` tinyint(1) NOT NULL COMMENT '账单类型：1-收入，2-支出',
  `category_id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类ID',
  `payment` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付方式',
  `bill_time` datetime NOT NULL COMMENT '账单时间（可手动选择，不选则=创建时间）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created` datetime NOT NULL COMMENT '创建时间',
  `last_upd` datetime NOT NULL COMMENT '修改时间',
  `created_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者ID',
  `last_upd_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改者ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_bill_type`(`bill_type` ASC) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_account_id`(`payment` ASC) USING BTREE,
  INDEX `idx_bill_time`(`bill_time` ASC) USING BTREE,
  INDEX `idx_create_time`(`created` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '账单记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bill_record
-- ----------------------------

-- ----------------------------
-- Table structure for operation_log
-- ----------------------------
DROP TABLE IF EXISTS `operation_log`;
CREATE TABLE `operation_log`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键',
  `level` int NULL DEFAULT NULL COMMENT '日志等级',
  `operation_unit` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '被操作的对象',
  `method` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '方法名称',
  `args` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '方法参数',
  `username` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `describe` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '日志描述',
  `operation_type` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作类型',
  `run_time` bigint NULL DEFAULT NULL COMMENT '方法运行时间',
  `return_value` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '方法返回值',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `exception_msg` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '异常信息',
  `exception_code` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '异常代码',
  `park_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '停车id',
  `park_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '停车场名称',
  `ip` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'IP',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_username`(`username` ASC) USING BTREE,
  INDEX `index_park_codeo`(`park_code` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of operation_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_depart
-- ----------------------------
DROP TABLE IF EXISTS `sys_depart`;
CREATE TABLE `sys_depart`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'ID',
  `parent_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '父机构ID',
  `depart_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '机构/部门名称',
  `depart_name_en` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '英文名',
  `depart_name_abbr` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '缩写',
  `depart_order` int NULL DEFAULT 0 COMMENT '排序',
  `park_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '停车场编号',
  `description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '描述',
  `org_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '机构类型 1一级部门 2子部门',
  `org_code` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '机构编码',
  `mobile` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `fax` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '传真',
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `memo` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `status` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态（1启用，0不启用）',
  `del_flag` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '删除状态（0，正常，1已删除）',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_depart_parent_id`(`parent_id` ASC) USING BTREE,
  INDEX `index_depart_depart_order`(`depart_order` ASC) USING BTREE,
  INDEX `index_depart_org_code`(`org_code` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_depart
-- ----------------------------

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict`;
CREATE TABLE `sys_dict`  (
  `id` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `dict_code` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典类型名称',
  `dict_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典类型名称',
  `item_text` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典名称',
  `item_value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典编码',
  `sort_order` int NULL DEFAULT NULL COMMENT '排序',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `del_flag` int NULL DEFAULT NULL COMMENT '删除状态(1正常，0删除)',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `type` int(1) UNSIGNED ZEROFILL NULL DEFAULT 0 COMMENT '字典类型0为string,1为number',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `indextable_dict_code`(`item_value` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict
-- ----------------------------
INSERT INTO `sys_dict` VALUES ('1986112700000009001', 'bill_type', '账单类型', NULL, NULL, NULL, '账单收支类型', 0, NULL, '2026-11-28 10:25:35', NULL, NULL, 1);
INSERT INTO `sys_dict` VALUES ('2000035882078543873', 'GENDER', '性别', NULL, NULL, NULL, '性别', 0, 'admin', '2025-12-14 10:51:28', NULL, NULL, 0);
INSERT INTO `sys_dict` VALUES ('2000037590129156097', 'PAYMENT', '支付方式', NULL, NULL, NULL, '支付方式', 0, 'admin', '2025-12-14 10:58:15', NULL, NULL, 0);
INSERT INTO `sys_dict` VALUES ('2002030775822970881', 'watch_status', '观影进度', NULL, NULL, NULL, '观影进度', 0, 'admin', '2025-12-19 22:58:28', NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_dict_item
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_item`;
CREATE TABLE `sys_dict_item`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `dict_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典id',
  `item_text` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典项文本',
  `item_value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字典项值',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `sort_order` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态（1启用 0不启用）',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_table_dict_id`(`dict_id` ASC) USING BTREE,
  INDEX `index_table_sort_order`(`sort_order` ASC) USING BTREE,
  INDEX `index_table_dict_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_item
-- ----------------------------
INSERT INTO `sys_dict_item` VALUES ('1986112700000009002', '1986112700000009001', '收入', '1', NULL, 1, 1, NULL, '2026-11-28 10:25:35', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('1986112700000009003', '1986112700000009001', '支出', '2', NULL, 2, 1, NULL, '2026-11-28 10:25:35', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000035948080111618', '2000035882078543873', '男', '1', '男', 1, 1, 'admin', '2025-12-14 10:51:44', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000036010201948161', '2000035882078543873', '女', '0', '女', 2, 1, 'admin', '2025-12-14 10:51:58', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000036077004627969', '2000035882078543873', '未知', '2', '未知', 2, 1, 'admin', '2025-12-14 10:52:14', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000037761307090946', '2000037590129156097', '支付宝', '0', '支付宝', 1, 1, 'admin', '2025-12-14 10:58:56', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000037811949117442', '2000037590129156097', '微信支付', '1', '微信支付', 1, 1, 'admin', '2025-12-14 10:59:08', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000037851048419330', '2000037590129156097', '银联支付', '2', '银联支付', 2, 1, 'admin', '2025-12-14 10:59:17', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000037891020136449', '2000037590129156097', '信用卡', '3', '信用卡', 3, 1, 'admin', '2025-12-14 10:59:27', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000037940160602114', '2000037590129156097', '借记卡', '4', '借记卡', 4, 1, 'admin', '2025-12-14 10:59:38', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2000037967989809153', '2000037590129156097', '现金支付', '5', '现金支付', 5, 1, 'admin', '2025-12-14 10:59:45', 'admin', '2025-12-14 10:59:57');
INSERT INTO `sys_dict_item` VALUES ('2002030920073474050', '2002030775822970881', '未开始', '0', '', 1, 1, 'admin', '2025-12-19 22:59:02', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2002030964516319234', '2002030775822970881', '正在追', '1', '', 1, 1, 'admin', '2025-12-19 22:59:13', NULL, NULL);
INSERT INTO `sys_dict_item` VALUES ('2002031007788953601', '2002030775822970881', '已看完', '2', '', 2, 1, 'admin', '2025-12-19 22:59:23', NULL, NULL);

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `log_type` int NULL DEFAULT NULL COMMENT '日志类型（1登录日志，2操作日志）',
  `log_content` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '日志内容',
  `operate_type` int NULL DEFAULT NULL COMMENT '操作类型(1:添加;2:修改;3:删除;)',
  `userid` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作用户账号',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作用户名称',
  `ip` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'IP',
  `method` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '请求java方法',
  `request_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '请求路径',
  `request_param` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '请求参数',
  `request_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '请求类型',
  `cost_time` bigint NULL DEFAULT NULL COMMENT '耗时',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_table_userid`(`userid` ASC) USING BTREE,
  INDEX `index_logt_ype`(`log_type` ASC) USING BTREE,
  INDEX `index_operate_type`(`operate_type` ASC) USING BTREE,
  INDEX `index_log_type`(`log_type` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_log
-- ----------------------------
INSERT INTO `sys_log` VALUES ('021e909f19b41c2237b011efeac27b91', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('0bb0b9569ae687e08b9e7d338756ecb3', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('0ee24b3e69945cf6f845610a9343c87a', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('11876084eb4433b05db6412bedc5c4d3', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('14f13fd3466231c803e3486fc44b2e79', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('18d9709843360a4cefec181f6670cd90', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('1a0e6cbf819f2f6b9e1975c037a6557e', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:36:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('1a253fceda66c9868733d252e50979d1', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2000023758249885697', 2, '添加用户, name:  zhouqingwei', 1, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2025-12-14 10:03:17', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2126325186218094594', 2, '删除用户, id:  1986112700000000002', 3, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-11-27 22:40:04', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2126325195130990594', 2, '删除用户, id:  1986112700000000001', 3, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-11-27 22:40:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2126325384990355458', 2, '添加用户, name:  rose', 1, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-11-27 22:40:52', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2126332334067085314', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-11-27 23:08:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2126332402220331009', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-11-27 23:08:45', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2126332592922750978', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-11-27 23:09:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045309453672450', 1, '用户登录成功', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-12-10 23:16:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045311601156097', 2, '首页-账单统计查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:16:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045312058335234', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:16:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045312058335235', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:16:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045572533002241', 2, '首页-账单统计查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045572939849729', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045572939849730', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045601331093506', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045601331093507', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045601331093508', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045601331093509', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045601364647937', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045616678051842', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045617453998082', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045628556320769', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045628615041025', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045628682149889', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045628812173313', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045628875087874', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045667357827074', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:35', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045704271896577', 2, '观影标签-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045704401920002', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045751319404546', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:55', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045757749272577', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:56', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045765215133698', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045768679628802', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:17:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045777995177986', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:18:01', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045823641788417', 2, '账单分类-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:18:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045823767617537', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:18:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131045992374444033', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:18:52', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046020216233985', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:18:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046027732426753', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:01', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046029754081282', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:01', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046036880203777', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046070367526914', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046072447901698', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046074259841025', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046122527891457', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046122527891458', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046122632749057', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046131222683650', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046132527112193', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046133957369858', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046135198883842', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131046136884994049', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:19:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047039255945218', 2, '账单记录-导出', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:02', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047083392606210', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047179962261506', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:35', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047229249527810', 2, '账单记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:47', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047229375356929', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:47', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047268877312002', 2, '账单记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047269007335426', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:23:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047315652190210', 2, '账单记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047315778019329', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047343284264962', 2, '账单记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:14', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047343477202946', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:14', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047367107911682', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:20', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047378604498945', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047378608693249', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047378608693250', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047397533392897', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047412708384770', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047412716773378', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047412716773379', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047425178050562', 2, '首页-账单统计查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:34', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047425526177793', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:34', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047425526177794', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:34', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047439497404417', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047465342705666', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047523563839489', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:24:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047658750451714', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047737456566273', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047737464954881', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047737494315010', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047778468470785', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047778468470786', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047778468470787', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047778531385346', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047778531385347', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047784701206530', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047784701206531', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047784743149569', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047784743149570', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:25:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047784806064129', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:00', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047818884784130', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047840154099713', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047840154099714', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047840154099715', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047840221208577', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047840221208578', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047848647565313', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047848647565314', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047848710479873', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047848710479874', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047848710479875', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047863092748290', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:18', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047879299538945', 2, '追剧记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131047913093046274', 2, '追剧记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-10 23:26:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186146510610434', 1, '用户登录成功', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-12-11 08:35:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186147462717441', 2, '首页-账单统计查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186147739541505', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186147739541506', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186158606983170', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:50', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186188147466242', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186188147466243', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186188147466244', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:35:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186209605525505', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186224537247746', 2, '账单记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186225128644610', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186240827924482', 2, '账单记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186241092165633', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186268288032769', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:17', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186305684447234', 2, '观影分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186305877385218', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186318871339009', 2, '观影分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186319001362433', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186322545549314', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186335417868289', 2, '观影标签-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:33', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186335619194881', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:33', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186349309403138', 2, '观影标签-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186349376512002', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186353424015362', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186353424015363', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186353486929921', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186353486929922', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186353554038786', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186389717327873', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:45', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186423850573825', 2, '追剧记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:36:54', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186690612502529', 2, '追剧记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:37:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186725706244097', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:38:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186729577586690', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:38:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186736615628802', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:38:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131186764381921281', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:38:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187568337723393', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:41:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187598670929922', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:41:34', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187607952924673', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:41:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187608049393665', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:41:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187608049393666', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:41:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187613246136322', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:41:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187773288194049', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187800794439682', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187800794439683', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187800857354242', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187811385057282', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:24', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187813985525762', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187816258838529', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187817626181633', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187818737672194', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187820184707074', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187820901933057', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187824534200322', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187825326923778', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187885561323521', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:42', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187896630091777', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:45', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187896823029762', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:45', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187922068545538', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:51', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187922198568962', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:51', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187946760413185', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187946890436609', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:42:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187971481640961', 2, '账单分类-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187971611664385', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131187994801971201', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188051534127106', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188051534127107', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188051534127108', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188133402746882', 2, '删除用户, id:  2126325384923246593', 3, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:43:41', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188766520352771', 2, '添加用户, name:  zhouqingwei', 1, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188898309578754', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188955767349249', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188955842846721', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188955842846722', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188955905761282', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188955964481538', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:46:57', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188980740235266', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188988097044481', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:05', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188988097044482', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:05', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188988097044483', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:05', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188988097044484', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:05', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188988097044485', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:05', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188991897083906', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188991897083907', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188991897083908', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188991989358593', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131188992022913025', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189006644256770', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189021500481538', 2, '追剧记录-批量删除', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189021957660674', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189031822663681', 2, '追剧记录-导出', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189035236827138', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189035236827139', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189035236827140', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189035236827141', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189035299741698', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189045068275713', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189045068275714', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189045068275715', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189045122801665', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189045122801666', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189047928791042', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:19', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189050936107009', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:20', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189058934644738', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189064471126017', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189064471126018', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189064471126019', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189071563694081', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189072868122626', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189078719176705', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189081139290114', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189081139290115', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189081193816066', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189081193816067', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189081193816068', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189085321011202', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189085329399810', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189085329399811', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189085329399812', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189085329399813', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:47:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189364028317700', 2, '添加用户, name:  123', 1, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:48:35', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131189531880169474', 2, '删除用户, id:  2131189364028317698', 3, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-11 08:49:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698288032718850', 2, '首页-账单统计查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:30:52', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698288682835970', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:30:52', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698288682835971', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:30:52', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698339161284609', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:04', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698346882998273', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698346950107137', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698346950107138', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698357800771586', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698364650070017', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698371704889345', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698371771998210', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698371771998211', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698371771998212', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698371771998213', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:12', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698376117297153', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698376117297154', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698376117297155', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698376117297156', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698376180211714', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698379623735297', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698382429724673', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:14', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698385940357121', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131698388469522433', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:31:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131699956078059522', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:37:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131699956078059523', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:37:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131699956078059524', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:37:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131699956140974081', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:37:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131699956140974082', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:37:29', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131700444068552705', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:39:26', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131700449466621953', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:39:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131700451542802433', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:39:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131700452125810689', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:39:28', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705592958394370', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 18:59:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705634960154626', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705649027850242', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705659568136194', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705661128417282', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705661770145793', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705662478983170', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705662999076866', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705665591156737', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705665670848513', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705665737957378', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705665737957379', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705665788289026', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705690857644034', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:17', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705721920659457', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:24', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705727968845826', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705728098869250', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705728128229377', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705728128229378', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705728128229379', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:25', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705732645494786', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:00:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705997905862657', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705997905862658', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705997972971522', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705997972971523', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131705998048468993', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131706025093341185', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131706028998238210', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:01:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707410673278977', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707448577204226', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:16', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707466654654466', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:20', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707479803797505', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707479803797506', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707479862517761', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707479862517762', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707479925432322', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:23', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707506890612737', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:30', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707511839891457', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707536498204674', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707536498204675', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707536565313537', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707536577896450', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707536577896451', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:37', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707563165589505', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707563228504065', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707563295612929', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707563295612930', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707563358527489', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:07:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707698759049218', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:08:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131707699082010626', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:08:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131708322632409090', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:10:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131708322632409091', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:10:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709096041095170', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:13:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709096041095171', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:13:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709096041095172', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:13:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709096108204034', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:13:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709096108204035', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:13:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709204946198529', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:14:14', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709205852168194', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:14:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709776692748290', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:16:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709776692748291', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:16:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709776755662849', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:16:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709776755662850', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:16:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131709776755662851', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:16:31', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710195200401410', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710195200401411', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710195259121665', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710195259121666', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710195326230530', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710222522097666', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:17', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710222849253377', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:17', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710301299515393', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710301299515394', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710301366624258', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710301375012865', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710301375012866', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:36', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710321079853057', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710321088241665', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710321130184705', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710321130184706', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710321193099265', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710365061324804', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:51', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710365384286210', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:51', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710396917063681', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710396917063682', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710396917063683', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710396917063684', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710396979978241', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:18:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710442878246914', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:19:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710442878246915', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:19:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710442945355778', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:19:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710443008270338', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:19:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131710443008270339', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:19:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131711126797262849', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:21:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131711126797262850', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:21:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131711126860177410', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:21:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131711126864371714', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:21:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131711126864371715', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:21:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712211595272194', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712211595272195', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712211637215234', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712211708518402', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712211708518403', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712218327130114', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712218390044673', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:13', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712224572448769', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:14', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712226908676098', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712226908676099', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131712226908676100', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:26:15', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715192285798401', 1, '用户登录成功', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-12-12 19:38:02', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715196115197953', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715196115197954', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715196505268226', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715211176943618', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715211223080962', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715211357298690', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715211357298691', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131715211613151234', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:38:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131716436425416705', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:42:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131716436425416706', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:42:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717207065862146', 1, '用户登录成功', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-12-12 19:46:02', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717208827469826', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717208886190081', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717208953298945', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717209020407810', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717209087516673', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717309151027202', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717309541097473', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:27', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717337458384898', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:33', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717386758234113', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:45', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717387081195521', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:45', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717399047544834', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717399127236609', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717399127236610', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717399127236611', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717399181762562', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:48', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717421055057922', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717421055057923', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717421122166786', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717421189275650', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717421189275651', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:53', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717439300280323', 2, '追剧记录-编辑', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717439627436034', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:58', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717446069886978', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717446132801538', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717446149578754', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717446149578755', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717446149578756', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:46:59', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717481025216514', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:47:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717481071353858', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:47:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717481071353859', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:47:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717481142657026', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:47:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131717481197182977', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 19:47:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724336929677313', 1, '用户登录成功', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2026-12-12 20:14:22', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724407524007937', 2, '账单分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:39', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724411223384066', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724411223384067', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724411353407490', 2, '账单记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:40', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724419427442689', 2, '观影分类-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:42', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724422023716865', 2, '观影标签-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:42', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724425077170177', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724425077170178', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724425270108162', 2, '追剧记录-分页列表查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724425471434753', 2, '观影标签-获取所有标签', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724425471434754', 2, '观影分类-获取所有分类', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:43', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724429401497602', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724429401497603', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724429401497604', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724429401497605', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724429430857730', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:44', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436443734017', 2, '追剧统计-观看时长前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436523425793', 2, '追剧统计-年度统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436523425794', 2, '追剧统计-观看状态统计', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436523425795', 2, '追剧统计-分类前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436573757442', 2, '追剧统计-评分前十', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436573757443', 2, '首页-账单统计查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436900913154', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('2131724436909301761', 2, '账单分类-根据类型查询', NULL, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2026-12-12 20:14:46', NULL, NULL);
INSERT INTO `sys_log` VALUES ('26396afa2f4056ecd759f374310d10e5', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('3800fe8455eaa2908b804daa267a89ea', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('39e169c9bb0fee496a94366e84077321', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('4865fb180384f525942ad4b764b76a9b', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('498a123a2144d82032254b13279ba30a', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('5afababebd4738a5b1e9b173b063bb37', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('637fbf1010911a064b3e2a5c01042b96', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('72b5a0fe45899b623931e7a742bcab09', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('7424e12e0f0dc4b0b2c2e3242b98e75e', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('743fa53cf8ec0b493865ffc99f3ff64f', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:36:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('78ec58230658b6f23c456204c98c3e2a', 2, '编辑用户, id:  72e6291af1bad0529fc066afce9da072', 2, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2025-12-13 22:32:18', NULL, NULL);
INSERT INTO `sys_log` VALUES ('7ebb3f520b73ae0c10cf3db0ddd2c0f5', 2, '添加用户, name:  useradmin', 1, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2025-12-14 01:12:01', NULL, NULL);
INSERT INTO `sys_log` VALUES ('80492aa1ed142c6a03accc3c4c30b833', 2, '编辑用户, id:  72e6291af1bad0529fc066afce9da072', 2, 'admin', '管理员', '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'admin', '2025-12-13 21:18:03', NULL, NULL);
INSERT INTO `sys_log` VALUES ('8933b652af8c8bb72aeab463d7aa2b9e', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('961d9ea42c26e3fd31b6e68180ee01b8', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('9e6cb43d47097ca263ee030aaab61ee3', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('a02a432416e6806e8975f975d263d05d', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('aaced341e308eef9e067235efc57ae80', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('b05a30b15d3fe2e24242740b0e9877fd', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('b7dd892f300f805f44f6865a40e07b4d', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:10', NULL, NULL);
INSERT INTO `sys_log` VALUES ('ba743e055efc3194d400b9d5e04ab1ac', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('bde2baaf83b65e1974a72eaff823e065', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('ca5b3d158ce167af6cb0491a20dd1a81', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:05', NULL, NULL);
INSERT INTO `sys_log` VALUES ('cb898a55a2c559d7adcad3c2caef2afd', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:08', NULL, NULL);
INSERT INTO `sys_log` VALUES ('ddc7c916e01bfa3aeb9c42a8021933f9', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:11', NULL, NULL);
INSERT INTO `sys_log` VALUES ('e00206ef4a3bb576d4d2cda1466b7bb9', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:06', NULL, NULL);
INSERT INTO `sys_log` VALUES ('e14f31e1f64d19de20141e20bbbcde57', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('e9ec1eef034107a7f42cb1a695fe0983', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:36:07', NULL, NULL);
INSERT INTO `sys_log` VALUES ('eec34dd3e9798ae813dc4c2c1862222d', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:09', NULL, NULL);
INSERT INTO `sys_log` VALUES ('f8daaa15a3b46a26ee6f0f75fe4a5c25', 1, '用户登录失败, 用户不存在！', NULL, NULL, NULL, '127.0.0.1', NULL, NULL, NULL, NULL, NULL, 'jeecg', '2025-12-13 23:35:06', NULL, NULL);

-- ----------------------------
-- Table structure for sys_org
-- ----------------------------
DROP TABLE IF EXISTS `sys_org`;
CREATE TABLE `sys_org`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'ID',
  `parent_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '父ID',
  `org_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '公司名称',
  `order_by` int NULL DEFAULT 0 COMMENT '排序',
  `description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '描述',
  `org_level` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '级别',
  `org_code` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '机构编码',
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `memo` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `status` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态（1启用，0不启用）',
  `is_accept` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '领取状态（0，正常，可以领取数据，1禁止，不能领取）',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_order_by`(`order_by` ASC) USING BTREE,
  INDEX `index_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_org
-- ----------------------------

-- ----------------------------
-- Table structure for sys_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_permission`;
CREATE TABLE `sys_permission`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键id',
  `parent_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '父id',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜单标题',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '路径',
  `component` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组件',
  `component_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组件名字',
  `redirect` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '一级菜单跳转地址',
  `menu_type` int NULL DEFAULT NULL COMMENT '菜单类型(0:一级菜单; 1:子菜单:2:按钮权限)',
  `perms` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜单权限编码',
  `perms_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '权限策略1显示2禁用',
  `sort_no` int NULL DEFAULT NULL COMMENT '菜单排序',
  `always_show` tinyint(1) NULL DEFAULT NULL COMMENT '聚合子路由: 1是0否',
  `icon` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `is_route` tinyint(1) NULL DEFAULT 1 COMMENT '是否路由菜单: 0:不是  1:是（默认值1）',
  `is_leaf` tinyint(1) NULL DEFAULT NULL COMMENT '是否叶子节点:    1:是   0:不是',
  `keep_alive` tinyint(1) NULL DEFAULT NULL COMMENT '是否缓存该页面:    1:是   0:不是',
  `hidden` int NULL DEFAULT 0 COMMENT '是否隐藏路由: 0否,1是',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除状态 0正常 1已删除',
  `rule_flag` int NULL DEFAULT 0 COMMENT '是否添加数据权限1是0否',
  `status` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '按钮权限状态(0无效1有效)',
  `signature` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '签名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_prem_pid`(`parent_id` ASC) USING BTREE,
  INDEX `index_prem_is_route`(`is_route` ASC) USING BTREE,
  INDEX `index_prem_is_leaf`(`is_leaf` ASC) USING BTREE,
  INDEX `index_prem_sort_no`(`sort_no` ASC) USING BTREE,
  INDEX `index_prem_del_flag`(`del_flag` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_permission
-- ----------------------------
INSERT INTO `sys_permission` VALUES ('0a0d6e95026990fbdd6b20454778292c', '', '收支管理', '/bill', 'layouts/RouteView', NULL, NULL, 0, NULL, '1', 4, 0, 'pay-circle', 1, 0, 0, 0, NULL, 'admin', '2025-12-14 00:58:14', 'admin', '2025-12-14 00:58:37', 0, 0, '1', 'KkQPaKRtsZ46TnGT+lH5D1BN5cCuLo/eLmTGjSZCClXXJObwCxQLyp02nx9siOa8HqHCaZYZ5bkg4AmDDhytzQ==');
INSERT INTO `sys_permission` VALUES ('2000035468679553025', 'd7d6e2e4e2934f2c9385a623fd98c6f3', '字典管理', '/dict/index', 'system/DictList', NULL, NULL, 1, NULL, '1', 4, 0, 'read', 1, 1, 0, 0, NULL, 'admin', '2025-12-14 10:49:49', 'admin', '2026-12-08 18:55:42', 0, 0, '1', 'OwTCRtyLx7HGP2Br/yx0c11Psg13QtKjlMKOQYrpaAMJ/hB4/h71eRxPns20kQUEHKitKBiAIRc8eNefyyuDiQ==');
INSERT INTO `sys_permission` VALUES ('2002028810124587009', '', '追剧管理', '/tv', 'layouts/RouteView', NULL, NULL, 0, NULL, '1', 5, 0, 'fund', 1, 0, 0, 0, NULL, 'admin', '2025-12-19 22:50:39', 'admin', '2025-12-19 22:50:46', 0, 0, '1', 'pcLJ89Rd3D3XgPOV12FerpnAC3JkDHvl7BM+y0xCTQNHszmC2ttJdAfWsw3l6/uhsZ4EON4UwT5+/0MFawSe0g==');
INSERT INTO `sys_permission` VALUES ('2002029117596430338', '2002028810124587009', '追剧记录', '/tv/records', 'television/TelevisionRecordList', NULL, NULL, 1, NULL, '1', 2, 0, 'pic-left', 1, 1, 0, 0, NULL, 'admin', '2025-12-19 22:51:52', 'admin', '2026-12-08 18:57:58', 0, 0, '1', 'Fu0UDh6Qddkm2oM1GTdZYgyBTcqBxbi5LmQiOBWRawKU4q1vcr0z0XeHUxWjNOu+73B9UKBdBSP5VVTmRGr3Bw==');
INSERT INTO `sys_permission` VALUES ('2002029412946735105', '2002028810124587009', '观影分类', '/tv/categoty', 'television/TelevisionCategoryList', NULL, NULL, 1, NULL, '1', 0, 0, 'youtube', 1, 1, 0, 0, NULL, 'admin', '2025-12-19 22:53:03', 'admin', '2026-12-08 18:56:28', 0, 0, '1', 'gex8L6mjbI2GcFUBFj70bL99y30EbtqeGqgeIWIaRoDHcxy11okIOvdWQIK1wey31qbbVNt/q0ZVIjDdGT2/Lw==');
INSERT INTO `sys_permission` VALUES ('2002029600994160641', '2002028810124587009', '观影标签', '/tv/tags', 'television/TelevisionTagList', NULL, NULL, 1, NULL, '1', 1, 0, 'radar-chart', 1, 1, 0, 0, NULL, 'admin', '2025-12-19 22:53:47', 'admin', '2026-12-08 18:57:14', 0, 0, '1', 'RYjexg+bP0M+pal3kuiELZVRwGvDOHg59uVPSQ3uRPP6Ur7i/whLQA//wODbHngnnREgJDuL6Djev3VoBi6Udw==');
INSERT INTO `sys_permission` VALUES ('2002029792023736321', '2002028810124587009', '追剧统计', '/tv/statistics', 'television/TelevisionStatistics', NULL, NULL, 1, NULL, '1', 4, 0, 'pie-chart', 1, 1, 0, 0, NULL, 'admin', '2025-12-19 22:54:33', 'admin', '2026-12-08 18:58:17', 0, 0, '1', 'PcnT+4IbOxQBX4hm+3jfDFRPa10+mY/82F00GLeqtPZJwVHDy+oBK830T0UP31s9fWkCXxeGAR3do6rpRd3Z+Q==');
INSERT INTO `sys_permission` VALUES ('20bac7164e0984ce890111b3220f34d5', '9502685863ab87f0ad1134142788a385', '统计', '/statistical', NULL, NULL, NULL, 2, 'statistical', '1', NULL, 0, NULL, 1, 1, 0, 0, NULL, 'caozengran', '2020-08-27 13:41:34', NULL, NULL, 0, 0, '1', 'miNHEsnMfCtw5Z7VehxpxriDAX0cXbE0X9W01VVWXOJq1Rfdf5z7zSs/L5W9TZ+bvLhB53KFX+x2\n2m/RCFMLiw==');
INSERT INTO `sys_permission` VALUES ('292d74b6e999ddf823eb3564a7f0c6bb', 'ab3976af247defdfcd5a43018199b6f3', '服务器监控', '/monitor/SystemInfo', 'monitor/SystemInfo', NULL, NULL, 1, NULL, '1', 3, 0, NULL, 1, 1, 0, 0, NULL, 'tianzhihen', '2021-03-18 15:42:05', NULL, NULL, 0, 0, '1', 'AX2VUvqFKakHmXd3XNelfPpauTu3e37mjthIuQdHri+Q3ohxViLbGFWpp2w4DDuEb0C+Z5q7GKnO\n2RIsVCx80Q==');
INSERT INTO `sys_permission` VALUES ('2c8da9e0ca120a74c8d0a7b1afca6385', '3f915b2769fc80648e92d04e84ca059d', '导出功能', NULL, NULL, NULL, NULL, 2, 'user:export', '1', NULL, 0, NULL, 1, 1, 0, 0, NULL, 'admin', '2019-08-02 15:57:11', 'admin', '2019-08-12 09:27:16', 0, 0, '1', 'cL72kAJz6kOG24sEHhlG51lklNd5pvSsoECBtJWgW7LFjaVRLeBrpCNCUukDUYo7RK7bOWYTEySH\r\nKbRkVojK2g==');
INSERT INTO `sys_permission` VALUES ('3f915b2769fc80648e92d04e84ca059d', 'd7d6e2e4e2934f2c9385a623fd98c6f3', '用户管理', '/isystem/user', 'system/UserList', NULL, NULL, 1, NULL, NULL, 1, 0, 'team', 1, 0, 1, 0, NULL, NULL, '2018-12-25 20:34:38', 'admin', '2026-12-08 18:54:33', 0, 0, NULL, 'JP3kLNc/VXXD4d6nYiZJRZplDB6X0FDU2vtByJ2zQiRyZd4cQXT4lhQfMdoVtUPJo8xcF3IN9qUCFjtkdeZwdA==');
INSERT INTO `sys_permission` VALUES ('54dd5457a3190740005c1bfec55b1c34', 'd7d6e2e4e2934f2c9385a623fd98c6f3', '菜单管理', '/isystem/permission', 'system/PermissionList', NULL, NULL, 1, NULL, NULL, 3, 0, 'appstore', 1, 1, 1, 0, NULL, NULL, '2018-12-25 20:34:38', 'admin', '2026-12-08 18:55:14', 0, 0, NULL, 'NKEBUkMK9wvlxmd/tyJdVz7LLJWEeCpO70Lh1xa82algNydMVNT60Wd4qD01MP2v0DC5ZdYYTkaykz+vXU7mmA==');
INSERT INTO `sys_permission` VALUES ('7593c9e3523a17bca83b8d7fe8a34e58', '3f915b2769fc80648e92d04e84ca059d', '添加用户按钮', '', NULL, NULL, NULL, 2, 'user:add', '1', 1, 0, NULL, 1, 1, 1, 0, NULL, 'admin', '2019-03-16 11:20:33', 'admin', '2019-08-12 09:27:31', 0, 0, '1', 'W70XP+97KfQ2oPzRsJMDxwJ/zy7fiRwx12cQGvSt36nGcT3GxSQ3zVrkqcji8cjhj6wqb1XyuaP2\r\nlU9XF2Te2Q==');
INSERT INTO `sys_permission` VALUES ('7dd4afd8ecfbb12de5cb7b5198ed12d1', '0a0d6e95026990fbdd6b20454778292c', '账单分类', '/bill/category', 'bill/BillCategoryList', NULL, NULL, 1, NULL, '1', 5, 0, 'file-text', 1, 1, 0, 0, NULL, 'admin', '2025-12-14 01:00:02', 'admin', '2025-12-14 01:02:51', 0, 0, '1', 'K2VpM4/Gbq9YrcW+U3VlxS3UvHKff2dcEgWnNfwiGE44YP+Aaiegq0mGUmL1AUquj5wxMwsBsek1p9gbNMfAQA==');
INSERT INTO `sys_permission` VALUES ('81605bdbf277b8abecca8859acaff469', 'd7d6e2e4e2934f2c9385a623fd98c6f3', '日志管理', '/isystem/log', 'system/LogList', NULL, NULL, 1, NULL, '1', 5, 0, 'file-text', 1, 1, 0, 0, NULL, 'admin', '2022-04-14 16:43:55', 'admin', '2026-12-08 18:56:07', 0, 0, '1', 'hTnLNcsYECh6Cr+nmWEdheWlANJNnnTCvaAKwv2smr7EmAU+Sv78RhOzRtQmLFuKrIfk9TvgPvVIObOqy3j+zA==');
INSERT INTO `sys_permission` VALUES ('882a73768cfd7f78f3a37584f7299656', '6e73eb3c26099c191bf03852ee1310a1', '个性化设置', '/account/settings/custom', 'account/settings/Custom', NULL, NULL, 1, 'CustomSettings', NULL, NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, '2018-12-26 19:00:46', NULL, '2018-12-26 21:13:25', 0, 0, NULL, 'IuuDazEHBW/QGIFjstoRaKb+7znflQRjb1DHJKSRWdaspmucOsQL6LMFs1mPrNUM5z6Ih53P1JL2\r\nwoR94gOJfg==');
INSERT INTO `sys_permission` VALUES ('9502685863ab87f0ad1134142788a385', '', '首页', '/dashboard/analysis', 'dashboard/Analysis', NULL, NULL, 0, NULL, NULL, 0, 0, 'home', 1, 0, 1, 0, NULL, NULL, '2018-12-25 20:34:38', 'admin', '2019-08-12 09:26:39', 0, 0, NULL, 'JDUOJ6u1I0hzDLcIByalU7SFCJVSuh3awFMw+qV/ct2h1mpfzkuuaLg1BFOgJr5kQ7khPGX1FoWp\r\nKJdEXjpIiw==');
INSERT INTO `sys_permission` VALUES ('b39c5e343c738ffa98b119cafc2250c0', '0a0d6e95026990fbdd6b20454778292c', '账单记录', '/bill/record', 'bill/BillRecordList', NULL, NULL, 1, NULL, '1', 6, 0, 'line-chart', 1, 1, 0, 0, NULL, 'admin', '2025-12-14 01:01:44', 'admin', '2025-12-14 01:03:15', 0, 0, '1', 'KsAjZpTjQvSkLvsNbZIFrJYcpHw9EQMjpsMe/GSgJ73B2nfJ+1LLDbXaqz7+Mjqbk8VDPn4wBj1zGr2cJDQ2Pw==');
INSERT INTO `sys_permission` VALUES ('d14835c851bca0d60d80b0a94ab2a956', 'ab3976af247defdfcd5a43018199b6f3', '日志管理', '/operationLog/operationLog', 'operationLog/OperationLogList', NULL, NULL, 1, NULL, '1', 1, 0, NULL, 1, 1, 0, 0, NULL, 'sunqingwei', '2021-05-06 18:26:38', 'sunqingwei02', '2021-05-07 15:10:51', 0, 0, '1', 'ZkTyYN1EdDnLk/3w749DXSLRoG/ioTeasBP3C9XHXFxOXRFDO423p0n9X7yWdj35+zoYvchAMEam\r\navdzccyPHw==');
INSERT INTO `sys_permission` VALUES ('d7d6e2e4e2934f2c9385a623fd98c6f3', '', '系统管理', '/isystem', 'layouts/RouteView', NULL, NULL, 0, NULL, NULL, 1, 0, 'setting', 1, 0, 1, 0, NULL, NULL, '2018-12-25 20:34:38', 'admin', '2021-03-15 11:33:14', 0, 0, NULL, 'N8Zt0keeZ+Todzz9CX7aLgWJE2mmJtErTbyisgSBdeNAJJjLrrVf+wSce54bShcMoH0xEzWtJ7HU\nc78pZL43rg==');
INSERT INTO `sys_permission` VALUES ('e8af452d8948ea49d37c934f5100ae6a', 'd7d6e2e4e2934f2c9385a623fd98c6f3', '角色管理', '/isystem/role', 'system/RoleList', NULL, NULL, 1, NULL, NULL, 2, 0, 'idcard', 1, 1, 1, 0, NULL, NULL, '2018-12-25 20:34:38', 'admin', '2026-12-08 18:55:04', 0, 0, NULL, 'DHH240o8luhisHINT2V18T4ENF8XuW4A0iryOgYwrlP6TRBAJbaMgHyRlmZON7JbFLz5ivaba0gHO9NzR8PSZA==');

-- ----------------------------
-- Table structure for sys_permission_data_rule
-- ----------------------------
DROP TABLE IF EXISTS `sys_permission_data_rule`;
CREATE TABLE `sys_permission_data_rule`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'ID',
  `permission_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜单ID',
  `rule_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规则名称',
  `rule_column` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字段',
  `rule_conditions` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '条件',
  `rule_value` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规则值',
  `status` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '权限有效状态1有0否',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_fucntionid`(`permission_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_permission_data_rule
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键id',
  `role_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色名称',
  `role_code` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色编码',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `signature` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '签名',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `index_role_code`(`role_code` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES ('2126325068479787009', '用户', 'user', NULL, 'admin', '2026-11-27 22:39:36', 'admin', '2026-11-28 17:10:48', 'aYeJ5IvR/WIagl7uXDlkEYlOxe4fEvV/zc26OU+ec9Lb9XHidYdcE1eXL0RXbk6+TrvFAFgkfa4774umlUwwHg==');
INSERT INTO `sys_role` VALUES ('f6817f48af4fb3af11b9e8bf182f618b', '管理员', 'admin', '管理员', NULL, '2018-12-21 18:03:39', 'admin', '2025-12-13 21:18:26', 'MpFIsIx23HCpT66ykr51x3fmAoEFeDRXCRGNniQlZksBYlQQzkmmzwZyG0Hz3iq+d0f6Z7GP/uBrxOHm1nXtvQ==');

-- ----------------------------
-- Table structure for sys_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_permission`;
CREATE TABLE `sys_role_permission`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `role_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色id',
  `permission_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '权限id',
  `data_rule_ids` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数据权限规则id',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_group_role_per_id`(`role_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `index_group_role_id`(`role_id` ASC) USING BTREE,
  INDEX `index_group_per_id`(`permission_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_permission
-- ----------------------------
INSERT INTO `sys_role_permission` VALUES ('001e5b95cc7e067c2c0a1c11acda147e', 'f6817f48af4fb3af11b9e8bf182f618b', 'a74095efe0950ddec6e5d889d349f59d', NULL);
INSERT INTO `sys_role_permission` VALUES ('01aed813d2a354e7152a2513756534dc', 'f6817f48af4fb3af11b9e8bf182f618b', '3c9569616aad6a493b3b412568b425f9', NULL);
INSERT INTO `sys_role_permission` VALUES ('01afa6ef60112d8fa3a45b1a73a57a0f', 'f6817f48af4fb3af11b9e8bf182f618b', '02a09db1c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('01c1c730d622e859b56f1e27a061f6ac', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650123', NULL);
INSERT INTO `sys_role_permission` VALUES ('01ea88b2f57ae6f36fdc1112b762eeef', 'f6817f48af4fb3af11b9e8bf182f618b', 'f632957b4506cafd12143479abc2fc6f', NULL);
INSERT INTO `sys_role_permission` VALUES ('02166d9a1ea0ce06dd35c113e0d760d9', 'f6817f48af4fb3af11b9e8bf182f618b', '97c8629abc7848eccdb6d77c24bb3ebb', NULL);
INSERT INTO `sys_role_permission` VALUES ('021854f0dc173d5a172b986ddaccde6d', 'f6817f48af4fb3af11b9e8bf182f618b', '927428cff57511e98ecb1866daea90dc', NULL);
INSERT INTO `sys_role_permission` VALUES ('02a3a932d0cf3d1bc30c53eb76a113fd', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233988', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62768ea6711f1823500ffa02a8b12', '1986112700000000003', '0a0d6e95026990fbdd6b20454778292c', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a6291dea6711f1823500ffa02a8b12', '1986112700000000003', '2002028810124587009', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a629abea6711f1823500ffa02a8b12', '1986112700000000003', '2002029117596430338', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62a1aea6711f1823500ffa02a8b12', '1986112700000000003', '2002029412946735105', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62a96ea6711f1823500ffa02a8b12', '1986112700000000003', '2002029600994160641', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62b0cea6711f1823500ffa02a8b12', '1986112700000000003', '2002029792023736321', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62b95ea6711f1823500ffa02a8b12', '1986112700000000003', '7dd4afd8ecfbb12de5cb7b5198ed12d1', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62c2aea6711f1823500ffa02a8b12', '1986112700000000003', '9502685863ab87f0ad1134142788a385', NULL);
INSERT INTO `sys_role_permission` VALUES ('03a62cb8ea6711f1823500ffa02a8b12', '1986112700000000003', 'b39c5e343c738ffa98b119cafc2250c0', NULL);
INSERT INTO `sys_role_permission` VALUES ('03b1f275d13abaa614041e15a2ec8872', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072853', NULL);
INSERT INTO `sys_role_permission` VALUES ('041cae2520b9be7a727318682b5b0d07', 'f6817f48af4fb3af11b9e8bf182f618b', '9d7301b3c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('04712cd6c3dcdc98e6f48e3437ee4b60', 'f6817f48af4fb3af11b9e8bf182f618b', '7dd4afd8ecfbb12de5cb7b5198ed12d1', NULL);
INSERT INTO `sys_role_permission` VALUES ('047903e82ca05b9ee5d3158dc4502891', 'f6817f48af4fb3af11b9e8bf182f618b', '398d12e5270b11b88262088741aa4328', NULL);
INSERT INTO `sys_role_permission` VALUES ('04caae332205eefa22865fb5ff05f687', 'f6817f48af4fb3af11b9e8bf182f618b', '56dd143ce5613b8da9247ab23e7b1afa', NULL);
INSERT INTO `sys_role_permission` VALUES ('04d3797e8d0df114fa8209ab00826109', 'f6817f48af4fb3af11b9e8bf182f618b', '2a0587478a5c9c1a41504aaec77b8079', NULL);
INSERT INTO `sys_role_permission` VALUES ('0543dc990dd13c0738a43e02ef1783d1', 'f6817f48af4fb3af11b9e8bf182f618b', '14f91e15751a9b96db4fccb57613b45b', NULL);
INSERT INTO `sys_role_permission` VALUES ('05b0facfe0bade73b76c6eabb52c521e', 'f6817f48af4fb3af11b9e8bf182f618b', 'c7463f6da9cb12ed60a694b4dd40aaa8', NULL);
INSERT INTO `sys_role_permission` VALUES ('06a36d943cc1cc8b186b1b0808b30fcb', 'f6817f48af4fb3af11b9e8bf182f618b', 'b1e1769e173f11ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('06dfe1735c9304d4642d34f413997edf', 'f6817f48af4fb3af11b9e8bf182f618b', '3aa925b75cbfe81200b868920a1b5341', NULL);
INSERT INTO `sys_role_permission` VALUES ('0742192e553ab5eb4b1cc59cc04c0db3', 'f6817f48af4fb3af11b9e8bf182f618b', '89c99bc9f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('08365d9ebd8a08db385501543879ec7c', 'f6817f48af4fb3af11b9e8bf182f618b', '92752683f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('087f1643accd8c9a89239edafec71956', 'f6817f48af4fb3af11b9e8bf182f618b', '75cf9998e92f142b13e8fca515efb294', NULL);
INSERT INTO `sys_role_permission` VALUES ('08b71bcba08f1f2de18896432adca7c4', 'f6817f48af4fb3af11b9e8bf182f618b', '44fb872cc95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('08beec40aae44649874feb202f25196d', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234072', NULL);
INSERT INTO `sys_role_permission` VALUES ('097b9d2e9ab3d8fe8fb6c727524e9a28', 'f6817f48af4fb3af11b9e8bf182f618b', 'd0c293942d550df571e23b9fe4285e93', NULL);
INSERT INTO `sys_role_permission` VALUES ('09914262a9601f655e3fc08e51ae7ec3', 'f6817f48af4fb3af11b9e8bf182f618b', '542c0fcbc96011e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('0a7f6c6597090d79d4735310f04effd4', '42067dd7be032cf6daaa20fc0db5de70', '2ee758036c22a50d1dd8683e3257ba85', NULL);
INSERT INTO `sys_role_permission` VALUES ('0ae9089d63ee0ad65ded5237e55308a2', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315339', NULL);
INSERT INTO `sys_role_permission` VALUES ('0b2954b37af55b93286a8da2df9ead7e', 'f6817f48af4fb3af11b9e8bf182f618b', '51b6e5a322a5854bda69ff9c2aa5ac0a', NULL);
INSERT INTO `sys_role_permission` VALUES ('0c6e1075e422972083c3e854d9af7851', 'f6817f48af4fb3af11b9e8bf182f618b', '08e6b9dc3c04489c8e1ff2ce6f105aa4', NULL);
INSERT INTO `sys_role_permission` VALUES ('0c9553da196d5d1a72146c0f0fcb6bbd', 'f6817f48af4fb3af11b9e8bf182f618b', '96fa05f96180883cd43ebe8436ff6499', NULL);
INSERT INTO `sys_role_permission` VALUES ('0d987e13a3b4c2c4373cc0c666382090', 'f6817f48af4fb3af11b9e8bf182f618b', '92746adff57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('0e8df76af49edb23ad4a015b60f415d2', 'f6817f48af4fb3af11b9e8bf182f618b', '60aed8dd0f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('0ed5ad61fb5526f07d4859b7c24eb1d5', 'f6817f48af4fb3af11b9e8bf182f618b', '292d74b6e999ddf823eb3564a7f0c6bb', NULL);
INSERT INTO `sys_role_permission` VALUES ('0ee2fa2c3581d6cad00239dcbf584c0a', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315332', NULL);
INSERT INTO `sys_role_permission` VALUES ('0eead221f0f1c80c6d5f779519e72cef', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fd2b73f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('100029b7764f96f04a29e320c1a87549', 'f6817f48af4fb3af11b9e8bf182f618b', '9d7353e7c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('10cda30c940a3fe766e0bbff580b9d34', 'f6817f48af4fb3af11b9e8bf182f618b', '9274a524f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('1116a45157fcbf2975337362422cf3ed', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650129', NULL);
INSERT INTO `sys_role_permission` VALUES ('126ea9faebeec2b914d6d9bef957afb6', 'f6817f48af4fb3af11b9e8bf182f618b', 'f1cb187abf927c88b89470d08615f5ac', NULL);
INSERT INTO `sys_role_permission` VALUES ('13878d59133087cd053b8ecbfca5bb29', 'f6817f48af4fb3af11b9e8bf182f618b', 'b1da54a251957c94a224202170573aca', NULL);
INSERT INTO `sys_role_permission` VALUES ('1396f39ecf788932af4c4df55cc800b7', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234066', NULL);
INSERT INTO `sys_role_permission` VALUES ('13c03941f9f709c6d37fadfd2ccfab96', 'f6817f48af4fb3af11b9e8bf182f618b', '5f56ee60dbecf5552d2312bf40235dda', NULL);
INSERT INTO `sys_role_permission` VALUES ('141a05ace77942b38faa2793256f7326', 'f6817f48af4fb3af11b9e8bf182f618b', 'a98f3fb5ae21a59bca67c912f851c851', NULL);
INSERT INTO `sys_role_permission` VALUES ('1586e0fc6d24c7fa179fab02e12cb73b', 'f6817f48af4fb3af11b9e8bf182f618b', '5bc8d07b414cbed031cb7fd768335228', NULL);
INSERT INTO `sys_role_permission` VALUES ('15ab92e5509623c44b56f6423a687218', 'f6817f48af4fb3af11b9e8bf182f618b', '252d6cea9313ffdb39f87ba4b0f2f464', NULL);
INSERT INTO `sys_role_permission` VALUES ('15bc1a65a687c8ac1429d9575ca70057', 'f6817f48af4fb3af11b9e8bf182f618b', '8fefaa8f789df65b9c8f13986de6f039', NULL);
INSERT INTO `sys_role_permission` VALUES ('15c6d821459ee3790a6fb7f473816071', 'f6817f48af4fb3af11b9e8bf182f618b', '113', NULL);
INSERT INTO `sys_role_permission` VALUES ('15dd97736ab46d271265f98469cc9597', 'f6817f48af4fb3af11b9e8bf182f618b', 'ba661caf52d0ddf31d583c281f8c9b1a', NULL);
INSERT INTO `sys_role_permission` VALUES ('161b85c78f1c32535f5aac05eaddc96b', 'f6817f48af4fb3af11b9e8bf182f618b', '89ca13fcf57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('166334ff05a7a63c71642ada69571ac8', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233990', NULL);
INSERT INTO `sys_role_permission` VALUES ('16a83da5a16f56ef286aeba2cc063c8d', '42067dd7be032cf6daaa20fc0db5de70', '4d0ec7b0c9a45cbac2cbb94cf436c698', NULL);
INSERT INTO `sys_role_permission` VALUES ('16af3dd7ae8f2266c42926e0d738917a', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650097', NULL);
INSERT INTO `sys_role_permission` VALUES ('16e34d49bb8cd50685514f72949ee9c8', 'f6817f48af4fb3af11b9e8bf182f618b', '6fcf964e97e63939d146ffc2fc46f96e', NULL);
INSERT INTO `sys_role_permission` VALUES ('16f719f579a0a7508765e6448c0b2d84', 'f6817f48af4fb3af11b9e8bf182f618b', '488119f598bb1e36ad7befec8a95b554', NULL);
INSERT INTO `sys_role_permission` VALUES ('1708b40f8a264f1d120746d17fc0d1df', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072843', NULL);
INSERT INTO `sys_role_permission` VALUES ('172fe7c19de7c20ae61e2ea489f6d723', 'f6817f48af4fb3af11b9e8bf182f618b', '62a035e8c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('175e52116f16357b7b52e02dea4f830a', 'f6817f48af4fb3af11b9e8bf182f618b', 'ba77aff9102d07ac5922695c69e1130e', NULL);
INSERT INTO `sys_role_permission` VALUES ('17d7ec07b9dd3ef960df91ca09ddf818', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315334', NULL);
INSERT INTO `sys_role_permission` VALUES ('17f92cbf7c929554cab9469d02646d91', 'f6817f48af4fb3af11b9e8bf182f618b', 'd5b8c8a22788c33559024072d3d20830', NULL);
INSERT INTO `sys_role_permission` VALUES ('18b74ccc669ae4d9de340f3a986062d3', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233987', NULL);
INSERT INTO `sys_role_permission` VALUES ('1935ace8e2258fdb8b24d1bac5bf515f', 'f6817f48af4fb3af11b9e8bf182f618b', '65ba935a01d5ab3bf1a93f0825b3af91', NULL);
INSERT INTO `sys_role_permission` VALUES ('1961918208f25af7cae2bd7e604137de', 'f6817f48af4fb3af11b9e8bf182f618b', 'fab961ed0e409963f918a8c8d960172e', NULL);
INSERT INTO `sys_role_permission` VALUES ('19a858e663547c479d4563f45cbad50d', 'f6817f48af4fb3af11b9e8bf182f618b', '89ca4c86f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('1acec1e58d577c2326e78ca80b78a7bf', 'f6817f48af4fb3af11b9e8bf182f618b', 'cab9e0a734b5a735adc49fbc340b06f0', NULL);
INSERT INTO `sys_role_permission` VALUES ('1b3b1821d821c3517aed5abdc98d974e', 'f6817f48af4fb3af11b9e8bf182f618b', '1a0811914300741f4e11838ff37a1d3a', NULL);
INSERT INTO `sys_role_permission` VALUES ('1bcbd13fda72c4833ce539cf3d2d6ca8', 'f6817f48af4fb3af11b9e8bf182f618b', '58d46a02256611eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('1c400bd11146c4ca45346851ccf36901', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315338', NULL);
INSERT INTO `sys_role_permission` VALUES ('1cc9743bdc877420bae43018c0846a3f', 'f6817f48af4fb3af11b9e8bf182f618b', '40eecf8b82490381027e4500dbfed595', NULL);
INSERT INTO `sys_role_permission` VALUES ('1d0af247b3eaed4245bbf3057886ae00', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedb894ec95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('1d67d91c50383ba309af510070c2986f', 'f6817f48af4fb3af11b9e8bf182f618b', '95832c7e8a09460a9c8aa6ae1f39a538', NULL);
INSERT INTO `sys_role_permission` VALUES ('1edd23a9248e216be95ae048df29d3bd', 'f6817f48af4fb3af11b9e8bf182f618b', 'b02b475c7df0805606eb74fee7a91b60', NULL);
INSERT INTO `sys_role_permission` VALUES ('1fc6a7ec2296973346228ef4656cabf6', 'f6817f48af4fb3af11b9e8bf182f618b', 'eea6affc06ea6e4391c0bb3ee8334831', NULL);
INSERT INTO `sys_role_permission` VALUES ('2000035558156640258', 'f6817f48af4fb3af11b9e8bf182f618b', '2000035468679553025', NULL);
INSERT INTO `sys_role_permission` VALUES ('2000058888423170050', 'f6817f48af4fb3af11b9e8bf182f618b', '2000058866935750657', NULL);
INSERT INTO `sys_role_permission` VALUES ('2002029828405129217', 'f6817f48af4fb3af11b9e8bf182f618b', '2002029792023736321', NULL);
INSERT INTO `sys_role_permission` VALUES ('2002029828421906434', 'f6817f48af4fb3af11b9e8bf182f618b', '2002028810124587009', NULL);
INSERT INTO `sys_role_permission` VALUES ('2002029828421906435', 'f6817f48af4fb3af11b9e8bf182f618b', '2002029600994160641', NULL);
INSERT INTO `sys_role_permission` VALUES ('2002029828421906436', 'f6817f48af4fb3af11b9e8bf182f618b', '2002029412946735105', NULL);
INSERT INTO `sys_role_permission` VALUES ('2002029828421906437', 'f6817f48af4fb3af11b9e8bf182f618b', '2002029117596430338', NULL);
INSERT INTO `sys_role_permission` VALUES ('202f91a1da11ef5d038581321cbe4b57', 'f6817f48af4fb3af11b9e8bf182f618b', '2f245ff55bfa903a326e2e3f0852d717', NULL);
INSERT INTO `sys_role_permission` VALUES ('212103718ec421184067cc2084a99446', 'f6817f48af4fb3af11b9e8bf182f618b', 'f4f5585026e2bf410355812d607affb9', NULL);
INSERT INTO `sys_role_permission` VALUES ('2126325153338945538', '2126325068479787009', '20bac7164e0984ce890111b3220f34d5', NULL);
INSERT INTO `sys_role_permission` VALUES ('2126325153338945539', '2126325068479787009', 'b39c5e343c738ffa98b119cafc2250c0', NULL);
INSERT INTO `sys_role_permission` VALUES ('2126325153338945540', '2126325068479787009', '2002029117596430338', NULL);
INSERT INTO `sys_role_permission` VALUES ('2126325153338945541', '2126325068479787009', '2002029792023736321', NULL);
INSERT INTO `sys_role_permission` VALUES ('218ee5ec723978fc04ae1f74edd84c22', 'f6817f48af4fb3af11b9e8bf182f618b', '917f1dfb9a26ee9f42851828b0ce8759', NULL);
INSERT INTO `sys_role_permission` VALUES ('21c4a1af129645fdbc17e2a19f8fabc4', 'f6817f48af4fb3af11b9e8bf182f618b', '2b96391ff57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('21e15ad9d34489731394248dc7384bcf', 'f6817f48af4fb3af11b9e8bf182f618b', '54fb5754c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('22ba1091f91b9d9ce94b0d2fb8a15685', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650301', NULL);
INSERT INTO `sys_role_permission` VALUES ('22dc1465fe938ad8c715b801801d08a2', 'f6817f48af4fb3af11b9e8bf182f618b', '54f8314447dbace23ccf17f1e1c21bfb', NULL);
INSERT INTO `sys_role_permission` VALUES ('234cf0ce9044c70fb591e4adee313145', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233986', NULL);
INSERT INTO `sys_role_permission` VALUES ('2362215fa2db9bdaa85a47ffa44f1e3b', 'f6817f48af4fb3af11b9e8bf182f618b', '29e1f7358e0041697518267be4bffd08', NULL);
INSERT INTO `sys_role_permission` VALUES ('23a1d8f2158748c1398fc0b1ca901e2b', 'f6817f48af4fb3af11b9e8bf182f618b', '472a6e7eff7092400b0000cf28b3a5d8', NULL);
INSERT INTO `sys_role_permission` VALUES ('24055a77ee389cb371c4de4b92d9d434', 'f6817f48af4fb3af11b9e8bf182f618b', '4e34cf10278880d3598d61fd8b8676cd', NULL);
INSERT INTO `sys_role_permission` VALUES ('2438ba92be535752b4696c2ae75e5450', 'f6817f48af4fb3af11b9e8bf182f618b', '8b7da1404a7d065218ee87868fc13470', NULL);
INSERT INTO `sys_role_permission` VALUES ('248347a9d4d62c078d988e1909219306', 'f6817f48af4fb3af11b9e8bf182f618b', '700b7f95165c46cc7a78bf227aa8fed3', NULL);
INSERT INTO `sys_role_permission` VALUES ('24ce5d39c8e966a35450962de2eb09db', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109571', NULL);
INSERT INTO `sys_role_permission` VALUES ('25f2e8071e884d3008de3c3309efa8a8', 'f6817f48af4fb3af11b9e8bf182f618b', '835ac2cd2960f25b068850ffc7d3e36f', NULL);
INSERT INTO `sys_role_permission` VALUES ('2619228c8e98f6901862401e76d2b91a', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650128', NULL);
INSERT INTO `sys_role_permission` VALUES ('270ae2ac96e4404a06b39335d6706c4d', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315340', NULL);
INSERT INTO `sys_role_permission` VALUES ('272e41f300aeebf31bb2f9d345224263', 'f6817f48af4fb3af11b9e8bf182f618b', 'c6248a6cd6823344826d70886158709e', NULL);
INSERT INTO `sys_role_permission` VALUES ('282115727f42edf4b0cc8577937e8c5f', 'f6817f48af4fb3af11b9e8bf182f618b', 'b1cb0a3fedf7ed0e4653cb5a229837eg', NULL);
INSERT INTO `sys_role_permission` VALUES ('2844068517b0cf405adf53f403b53118', 'f6817f48af4fb3af11b9e8bf182f618b', '20387b2edf6254c3c2f87e5c7d1e27c8', NULL);
INSERT INTO `sys_role_permission` VALUES ('287d41f4121b84e2afbb250814559e5f', 'f6817f48af4fb3af11b9e8bf182f618b', '47901d86be0db19d428c9715865465d1', NULL);
INSERT INTO `sys_role_permission` VALUES ('292567f4e9a496f1ceb7b82e761202de', 'f6817f48af4fb3af11b9e8bf182f618b', 'ca5707c2fdb4b4ebe4270bfa278898ae', NULL);
INSERT INTO `sys_role_permission` VALUES ('29ab33bca6fbd50f265a0ca98ae68316', 'f6817f48af4fb3af11b9e8bf182f618b', '65ad90ff5e4c96a70d3bcf789994fd2d', NULL);
INSERT INTO `sys_role_permission` VALUES ('29f42dcf10b574beb94168bb993d4d23', 'f6817f48af4fb3af11b9e8bf182f618b', 'cd9364ce0f6c11eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('2ab4bf5d0f2d37cd37f60704dc8532e6', 'f6817f48af4fb3af11b9e8bf182f618b', '51b195f0f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('2ade6c32674925c142cccb060bb7c34e', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650087', NULL);
INSERT INTO `sys_role_permission` VALUES ('2b1fe56400da7d7cb965d925951a6091', 'f6817f48af4fb3af11b9e8bf182f618b', 'aa6b6114dad1b36e202b7e8850410fe4', NULL);
INSERT INTO `sys_role_permission` VALUES ('2b55d9702091dbe72bbd3ff2921932fd', 'f6817f48af4fb3af11b9e8bf182f618b', '28282ea7183970afb803fabdabebcbb9', NULL);
INSERT INTO `sys_role_permission` VALUES ('2bf9bd623473b1445587ad10d3346f03', 'f6817f48af4fb3af11b9e8bf182f618b', '82d715e4c1d500ba611d8086fc11c026', NULL);
INSERT INTO `sys_role_permission` VALUES ('2c81e78b80d5deacacac01bc68558221', 'f6817f48af4fb3af11b9e8bf182f618b', '54fc9141c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('2d045acd3af458159e9ccf565c60c67f', 'f6817f48af4fb3af11b9e8bf182f618b', '190c2b43bec6a5f7a4194a85db67d96a', NULL);
INSERT INTO `sys_role_permission` VALUES ('2d7e15fd3cbbfa42c9662d8535fdd499', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650115', NULL);
INSERT INTO `sys_role_permission` VALUES ('2dc3615a71f1fc12b43b05a692fb4bf7', 'f6817f48af4fb3af11b9e8bf182f618b', '92759608f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('2dd4a5612dcfd2193ad35c00a4b18b86', 'f6817f48af4fb3af11b9e8bf182f618b', 'd85f2e73c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('2e547e5d8f713e7b3116c6d5acfc003a', 'f6817f48af4fb3af11b9e8bf182f618b', 'cb193e7ddfb252e95aa01c12e881c535', NULL);
INSERT INTO `sys_role_permission` VALUES ('2e94e893bc1ce1ce09e1768c4924c655', 'f6817f48af4fb3af11b9e8bf182f618b', 'cfae06b9b4fe11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('2f0d009f970543ea603f67f4be64cfcd', 'f6817f48af4fb3af11b9e8bf182f618b', 'cd939d250f6c11eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('2fed8c1ee1ef004fe30f116a4922518a', 'f6817f48af4fb3af11b9e8bf182f618b', '542c4643c96011e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('30b48f3037c982434f7cf87562843b7e', 'f6817f48af4fb3af11b9e8bf182f618b', 'c398f18d211903b3badb0beff2d8d1e3', NULL);
INSERT INTO `sys_role_permission` VALUES ('30d24af8a5709f6a9e6a7fd6723040ef', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072875', NULL);
INSERT INTO `sys_role_permission` VALUES ('30f70693bc0c0bd1ee24d493a9add40f', 'f6817f48af4fb3af11b9e8bf182f618b', 'dc47691d5c21ee30fdc35f9999fb8b62', NULL);
INSERT INTO `sys_role_permission` VALUES ('320d8d9d5e2d954c867916db9e55a5eb', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234069', NULL);
INSERT INTO `sys_role_permission` VALUES ('32b6af8a79a7c6b472a4eaafc1aca14e', 'f6817f48af4fb3af11b9e8bf182f618b', '14b79ba574fa45f7f2e1cfb21917f234', NULL);
INSERT INTO `sys_role_permission` VALUES ('3321fedc657da3f9f8ee4330f1122268', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109573', NULL);
INSERT INTO `sys_role_permission` VALUES ('33387a961256f81725459469fd58c376', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef39b170f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('33a827f2cf69db5ed1e396857c44c548', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fe6a52f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('33da76adf6a15c8fc0c9c22f96cbe2da', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072857', NULL);
INSERT INTO `sys_role_permission` VALUES ('342bc5343d1b5c19cb75fdb1b7400844', 'f6817f48af4fb3af11b9e8bf182f618b', 'ca7cfec19f5fd043c45bfd54100edaf8', NULL);
INSERT INTO `sys_role_permission` VALUES ('344247138c33f8aba13d41456ba51970', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072855', NULL);
INSERT INTO `sys_role_permission` VALUES ('3469a271603646baf9d17427cdec7fc6', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315342', NULL);
INSERT INTO `sys_role_permission` VALUES ('351fa633208fa1320d8ade5bbee1dad5', 'f6817f48af4fb3af11b9e8bf182f618b', '62a07a45c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('355ed843f0bab98f693811404899d312', 'f6817f48af4fb3af11b9e8bf182f618b', 'aef26bf2362c7c68ad131c2d3ae5382a', NULL);
INSERT INTO `sys_role_permission` VALUES ('364b1a390897aea15981b4433282f087', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef397379f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('3714e8804bffbc5e8427956cb7348b6b', 'f6817f48af4fb3af11b9e8bf182f618b', '3f19c4be0f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('374acfabf091dbc642ade579c5e2a56a', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109568', NULL);
INSERT INTO `sys_role_permission` VALUES ('3859189672d9c144aecec5453b669490', '42067dd7be032cf6daaa20fc0db5de70', 'f8a850cd85cb1ac42a8e4c859bf226f6', NULL);
INSERT INTO `sys_role_permission` VALUES ('38604dddba92a4c883d702c373f3aac8', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650090', NULL);
INSERT INTO `sys_role_permission` VALUES ('38a1a69cc628638c529fb355dd4f3af7', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072858', NULL);
INSERT INTO `sys_role_permission` VALUES ('38a2e55db0960262800576e34b3af44c', 'f6817f48af4fb3af11b9e8bf182f618b', '5c2f42277948043026b7a14692456828', NULL);
INSERT INTO `sys_role_permission` VALUES ('38f1c8117f2c59291cb67b367c3f3128', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650096', NULL);
INSERT INTO `sys_role_permission` VALUES ('396f592e44a031d91f050a29ca233d97', 'f6817f48af4fb3af11b9e8bf182f618b', '9d729d3ec96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('396f70b04159561655f0cee5c5cc16a8', 'f6817f48af4fb3af11b9e8bf182f618b', 'b438e2949939019b5caca4e7f39efdde', NULL);
INSERT INTO `sys_role_permission` VALUES ('39c04fff3adeafec0c5b06f400218927', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072878', NULL);
INSERT INTO `sys_role_permission` VALUES ('3a81f98700fe845751f67c095acb519d', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072850', NULL);
INSERT INTO `sys_role_permission` VALUES ('3a8aa32dbec5657ddeddfc26073ff414', 'f6817f48af4fb3af11b9e8bf182f618b', '89f0dbcc2a661d25919c2146287860d8', NULL);
INSERT INTO `sys_role_permission` VALUES ('3b58c359f53186e8b0bd310a82a30f58', '42067dd7be032cf6daaa20fc0db5de70', 'e97541507b46d40481730c4a1665cfae', NULL);
INSERT INTO `sys_role_permission` VALUES ('3be6e60336f956dff9a7c9c836bfc17f', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650309', NULL);
INSERT INTO `sys_role_permission` VALUES ('3d88e0a334fb6d544f85d0c30d6eeb90', 'f6817f48af4fb3af11b9e8bf182f618b', '841057b8a1bef8f6b4b20f9a618a7fa6', NULL);
INSERT INTO `sys_role_permission` VALUES ('3e08263f361d98edbe25c9290c78ddea', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650110', NULL);
INSERT INTO `sys_role_permission` VALUES ('3e2bd37c85e3921ffcf3604a2a152d96', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650296', NULL);
INSERT INTO `sys_role_permission` VALUES ('3e9cf14ec9a860e418e0f992f3abd3e1', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedb1ab2c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('3f5e29b9627d4dc89810f91a58ce5105', 'f6817f48af4fb3af11b9e8bf182f618b', '6d5d7b5b70e558d0a35217345f6272bb', NULL);
INSERT INTO `sys_role_permission` VALUES ('4118831a4573c8ae05563dad34cd0116', 'f6817f48af4fb3af11b9e8bf182f618b', '44fc1a91c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('41bc075ededc76e512bae90d1dc26eb5', 'f6817f48af4fb3af11b9e8bf182f618b', '35347efba25fe5f5d51ed7e7f413ba13', NULL);
INSERT INTO `sys_role_permission` VALUES ('41ca4dae1277c4e16b169718128742d2', 'f6817f48af4fb3af11b9e8bf182f618b', '4d0ec7b0c9a45cbac2cbb94cf436c698', NULL);
INSERT INTO `sys_role_permission` VALUES ('41e45c24a2ebff8d1f00ecee125873ff', 'f6817f48af4fb3af11b9e8bf182f618b', '2c8da9e0ca120a74c8d0a7b1afca6385', NULL);
INSERT INTO `sys_role_permission` VALUES ('4204f91fb61911ba8ce40afa7c02369f', 'f6817f48af4fb3af11b9e8bf182f618b', '3f915b2769fc80648e92d04e84ca059d', NULL);
INSERT INTO `sys_role_permission` VALUES ('4237cd0bf2ac2ec27f7466dbf19b4b36', 'f6817f48af4fb3af11b9e8bf182f618b', '5c8042bd6c601270b2bbd9b20bccc68b', NULL);
INSERT INTO `sys_role_permission` VALUES ('4237d2297ed4d35a5fe885a77021ec80', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072852', NULL);
INSERT INTO `sys_role_permission` VALUES ('429aaffedc6d4ca4fdc30d338d7100f1', 'f6817f48af4fb3af11b9e8bf182f618b', '2c903d20dc895eb5f497c9cad101d696', NULL);
INSERT INTO `sys_role_permission` VALUES ('437516d7c091d50dc1b0f3060ee5666c', 'f6817f48af4fb3af11b9e8bf182f618b', '9d729d3ec96411e9a5541866daea904c', NULL);
INSERT INTO `sys_role_permission` VALUES ('4376bac18417264271561a468364ca78', 'f6817f48af4fb3af11b9e8bf182f618b', '185350169f00a0fc6322f5670486bcfb', NULL);
INSERT INTO `sys_role_permission` VALUES ('438b2304e57bfcf461900477fc26551a', 'f6817f48af4fb3af11b9e8bf182f618b', 'a582fca3a031b0131687185f3dbf9bdf', NULL);
INSERT INTO `sys_role_permission` VALUES ('439568ff7db6f329bf6dd45b3dfc9456', 'f6817f48af4fb3af11b9e8bf182f618b', '7593c9e3523a17bca83b8d7fe8a34e58', NULL);
INSERT INTO `sys_role_permission` VALUES ('440cb834215fa14e3ab2b2c2d48c1378', 'f6817f48af4fb3af11b9e8bf182f618b', '266', NULL);
INSERT INTO `sys_role_permission` VALUES ('4418bf90cbc74098d43be5f45eb15ae6', 'f6817f48af4fb3af11b9e8bf182f618b', '51b030f1f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('4429e1b54952198282d8ed1babf85f44', 'f6817f48af4fb3af11b9e8bf182f618b', 'e9390b3892f99cb99c98818a8c52ce6b', NULL);
INSERT INTO `sys_role_permission` VALUES ('4433f43a53af76bc238a2238a88c4d7d', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650112', NULL);
INSERT INTO `sys_role_permission` VALUES ('446e287c727c2789ea2470aa2f138d9f', '42067dd7be032cf6daaa20fc0db5de70', '687546bb3339518cb864259b886d828e', NULL);
INSERT INTO `sys_role_permission` VALUES ('45203d65a85c3f38ed78e1da725934b0', 'f6817f48af4fb3af11b9e8bf182f618b', 'e9f400113da76f56d9d4486d2fa14f71', NULL);
INSERT INTO `sys_role_permission` VALUES ('4530228b9ac45356533812359e67468f', 'f6817f48af4fb3af11b9e8bf182f618b', '0121185d733b9262e068f87bf27c8348', NULL);
INSERT INTO `sys_role_permission` VALUES ('4635f5f446e718bd1b7d4158b43f62a6', '42067dd7be032cf6daaa20fc0db5de70', '00480b0f1ac338d1e79e49092be3ddf5', NULL);
INSERT INTO `sys_role_permission` VALUES ('46c58611ec5de0e20ff6234199ef6d55', 'f6817f48af4fb3af11b9e8bf182f618b', 'c0e2c2b3de82184c0a85d6d5ccd08e53', NULL);
INSERT INTO `sys_role_permission` VALUES ('474d48a0d1df7c1eefb6811b4b613981', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fd67f1f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('47512ad47bb19717469548588a7f48cd', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072841', NULL);
INSERT INTO `sys_role_permission` VALUES ('475c393c6d5027cf45503f4287f22489', 'f6817f48af4fb3af11b9e8bf182f618b', '55ba7baefd62f32d5e49a346fd4eaee8', NULL);
INSERT INTO `sys_role_permission` VALUES ('47ea4a77680274539229224e98fcc0e3', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109572', NULL);
INSERT INTO `sys_role_permission` VALUES ('47ff46ba929fae83fd860adffccb7f0e', 'f6817f48af4fb3af11b9e8bf182f618b', '92756460f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('484025e8fa85a2bfd89e263204d9c75d', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650116', NULL);
INSERT INTO `sys_role_permission` VALUES ('486712c20f708a1525dc4e6c73ab1ba1', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650127', NULL);
INSERT INTO `sys_role_permission` VALUES ('4869c8a040b45c01daab594fb329c5c2', 'f6817f48af4fb3af11b9e8bf182f618b', '4b71af06dce9266eb21bc0d5d02d533b', NULL);
INSERT INTO `sys_role_permission` VALUES ('4877cc9e185e5fe1ee002554d050bf39', 'f6817f48af4fb3af11b9e8bf182f618b', '89c9127ff57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('496594d18adc77427de039bfd81adcac', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072861', NULL);
INSERT INTO `sys_role_permission` VALUES ('4992f94b76aa5d3ff9068c03e77f29ec', 'f6817f48af4fb3af11b9e8bf182f618b', '9b10f360c7ae7ebd447d69d1972f780d', NULL);
INSERT INTO `sys_role_permission` VALUES ('4b12de326410c008647e3d98990a0e09', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072876', NULL);
INSERT INTO `sys_role_permission` VALUES ('4bd6998b7825b26a98b530716fdaa0eb', 'f6817f48af4fb3af11b9e8bf182f618b', '7d2741e59d6502bfae2490cf178dc2fe', NULL);
INSERT INTO `sys_role_permission` VALUES ('4bf5a27db72182ce7b00b1e12228e586', 'f6817f48af4fb3af11b9e8bf182f618b', '07ecfe0dc5cbb08aeb73e21ab6015727', NULL);
INSERT INTO `sys_role_permission` VALUES ('4bf9edf21810ca07bae21fae253480ac', 'f6817f48af4fb3af11b9e8bf182f618b', '51b112cef57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('4c2cf75005707ab2ed5cda391ce82f32', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650119', NULL);
INSERT INTO `sys_role_permission` VALUES ('4cba45ac0b2f0dfdfb020b46ac6eca21', 'f6817f48af4fb3af11b9e8bf182f618b', 'd14835c851bca0d60d80b0a94ab2a956', NULL);
INSERT INTO `sys_role_permission` VALUES ('4cc90f899a1dba6a8e84fe9cdfffe012', 'f6817f48af4fb3af11b9e8bf182f618b', '51b0daa8f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('4d55cbfd042094efc33780ae12e7e69d', 'f6817f48af4fb3af11b9e8bf182f618b', 'f16d9931584856a0f079d6813046a6c0', NULL);
INSERT INTO `sys_role_permission` VALUES ('4e0de542c66676254fa3ecebde1debbb', 'f6817f48af4fb3af11b9e8bf182f618b', 'ab3976af247defdfcd5a43018199b6f3', NULL);
INSERT INTO `sys_role_permission` VALUES ('4e7abfb68b9f65db8f55735530513df5', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650093', NULL);
INSERT INTO `sys_role_permission` VALUES ('50c2d2200745c18e11b7b5199187fb01', 'f6817f48af4fb3af11b9e8bf182f618b', '8371c1d7248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('5136c66877d8a4fccf18d72a47c9f707', 'f6817f48af4fb3af11b9e8bf182f618b', '54faebabc95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('514c5b985fe1b4c7a92a674a9a4c2feb', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234071', NULL);
INSERT INTO `sys_role_permission` VALUES ('5184c8e70a3352b2ec0d06f7f74d3699', '42067dd7be032cf6daaa20fc0db5de70', 'b02b475c7df0805606eb74fee7a91b60', NULL);
INSERT INTO `sys_role_permission` VALUES ('51b11ce979730f8ce8606da16e4d69bb', 'f6817f48af4fb3af11b9e8bf182f618b', 'e8af452d8948ea49d37c934f5100ae6a', NULL);
INSERT INTO `sys_role_permission` VALUES ('51c9585f164e358d37b784a43c6261f6', 'f6817f48af4fb3af11b9e8bf182f618b', '3d72958f8609e26287591cdcb6676612', NULL);
INSERT INTO `sys_role_permission` VALUES ('51cb0fa73dd7726ea853e7cbd811d884', '42067dd7be032cf6daaa20fc0db5de70', '9502685863ab87f0ad1134142788a385', NULL);
INSERT INTO `sys_role_permission` VALUES ('52094c7cffd71def24388496b16421bc', 'f6817f48af4fb3af11b9e8bf182f618b', 'ec5a8aba43b896a59e79c02e7e65ae1f', NULL);
INSERT INTO `sys_role_permission` VALUES ('52ac28e4ef1d8d7f06c23b676c6f924a', 'f6817f48af4fb3af11b9e8bf182f618b', '9d72d97bc96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('52e0806a39c23d1df788056c38b4fab1', 'f6817f48af4fb3af11b9e8bf182f618b', '02a0d96dc95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('52ee3b632f3fc984b942427ce1e3d736', 'f6817f48af4fb3af11b9e8bf182f618b', '8b3bff2eee6f1939147f5c68292a1642', NULL);
INSERT INTO `sys_role_permission` VALUES ('52f5c82194a351e93c991274de049ee9', 'f6817f48af4fb3af11b9e8bf182f618b', '457cc40cbd4e6929d110e0a7ab38dddb', NULL);
INSERT INTO `sys_role_permission` VALUES ('53205951ce7204e14111df527471fd7c', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef392b0df57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('5470ca695f0968d4ed5fb6644fff466f', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650130', NULL);
INSERT INTO `sys_role_permission` VALUES ('5553eb3396214cc775f6f88c9fa5b918', 'f6817f48af4fb3af11b9e8bf182f618b', '37db9a649c18df9b08d2129887411b2b', NULL);
INSERT INTO `sys_role_permission` VALUES ('557ccb9b2b0aec22d638bc9f5b4ccf09', 'f6817f48af4fb3af11b9e8bf182f618b', '295a856c545eb7caeffd86f9282c2d02', NULL);
INSERT INTO `sys_role_permission` VALUES ('558342597c8e6354c6cfbebb4de47ec2', 'f6817f48af4fb3af11b9e8bf182f618b', '02a167f8c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('559fcacf5e6ff63d84300707cfcfca2b', 'f6817f48af4fb3af11b9e8bf182f618b', '56ea9622b9ceff1a1915293c573b9118', NULL);
INSERT INTO `sys_role_permission` VALUES ('55b8dfe4766fbfad1fd09dfef7fefed2', 'f6817f48af4fb3af11b9e8bf182f618b', 'd66cb9c6256511eabd371866daea903d', NULL);
INSERT INTO `sys_role_permission` VALUES ('55c1e7bbcafe2025551d293a7a898b90', 'f6817f48af4fb3af11b9e8bf182f618b', '97850494c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('572cdf209eb6d7610f014cf7254a8199', 'f6817f48af4fb3af11b9e8bf182f618b', '54fbf35bc95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('57ba3a3d6b5fbf50841bd1fd9ce4fe9d', 'f6817f48af4fb3af11b9e8bf182f618b', '86906f18850abf90b50a2b157f467bae', NULL);
INSERT INTO `sys_role_permission` VALUES ('58200f14f263785ba61d5f9fccddf201', 'f6817f48af4fb3af11b9e8bf182f618b', 'a51572479f2b306e5ca73e2aa1e9b537', NULL);
INSERT INTO `sys_role_permission` VALUES ('58431255db6d6e4afc39d29fb014b262', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650108', NULL);
INSERT INTO `sys_role_permission` VALUES ('58dc400d9f55c2ce39ce5f43b42a2e85', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072845', NULL);
INSERT INTO `sys_role_permission` VALUES ('5961001fc82cf436865cd7179360f433', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650126', NULL);
INSERT INTO `sys_role_permission` VALUES ('5980e84818688df909fa1e2fa681c48c', 'f6817f48af4fb3af11b9e8bf182f618b', '5a2a5bae86e51d6e1a5cab23b5288f6f', NULL);
INSERT INTO `sys_role_permission` VALUES ('59c1047d2a6cabe018e4885209663c04', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedbae99c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('5abc5075547166e7899c23ca129f7f67', 'f6817f48af4fb3af11b9e8bf182f618b', '254', NULL);
INSERT INTO `sys_role_permission` VALUES ('5acd605285e152c05967fff60462b63a', 'f6817f48af4fb3af11b9e8bf182f618b', 'd85f62bcc95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('5ae7d37be87a3c8166e00d37e240f06b', 'f6817f48af4fb3af11b9e8bf182f618b', '8365f217248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('5b17eebbb98c7a13d36b9c057c9e4083', 'f6817f48af4fb3af11b9e8bf182f618b', 'e4a98ba5f6d6538f7b6f0b2dab6f8d74', NULL);
INSERT INTO `sys_role_permission` VALUES ('5bc1e19f5117bc951aa87702ee262374', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315343', NULL);
INSERT INTO `sys_role_permission` VALUES ('5c20f6ec16bae7f03b2061f60091dfd3', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650308', NULL);
INSERT INTO `sys_role_permission` VALUES ('5c6c8ea8aa4ba578d7ec14f2476f88c2', 'f6817f48af4fb3af11b9e8bf182f618b', '4aa2bc3fa68b1496559f367f0c318351', NULL);
INSERT INTO `sys_role_permission` VALUES ('5d5115c9305d5defe73083ccda31a8f7', 'f6817f48af4fb3af11b9e8bf182f618b', 'd85f03c2c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('5d6663e838a6f2d14e7f39bfcb2fe7c5', 'f6817f48af4fb3af11b9e8bf182f618b', 'e326715ce4a348bebc54926e28f51852', NULL);
INSERT INTO `sys_role_permission` VALUES ('5df274318b3ff88915cf890b52a708d4', 'f6817f48af4fb3af11b9e8bf182f618b', 'afcb0e188084725e91f93d2f08b71d59', NULL);
INSERT INTO `sys_role_permission` VALUES ('5e5d520b622dad3387d8ae6433c6bd69', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650120', NULL);
INSERT INTO `sys_role_permission` VALUES ('5e9889e6f85521ffef6c09b55517e470', 'f6817f48af4fb3af11b9e8bf182f618b', '1669c6b126159f1c11816cd48519fb1a', NULL);
INSERT INTO `sys_role_permission` VALUES ('5e9bc59d1ea8b3391faa6468791a0bd2', '42067dd7be032cf6daaa20fc0db5de70', '917f1dfb9a26ee9f42851828b0ce8759', NULL);
INSERT INTO `sys_role_permission` VALUES ('5f035634c977e26d935051fb52a67ba9', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650297', NULL);
INSERT INTO `sys_role_permission` VALUES ('5fbf033c6441c0c745a0b074737bed23', 'f6817f48af4fb3af11b9e8bf182f618b', '54fb8b10c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('5ff92022ba312806282dfff0bab609cf', 'f6817f48af4fb3af11b9e8bf182f618b', '424097c10f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('602bee0652bbe8bdcd935f44debba8dc', 'f6817f48af4fb3af11b9e8bf182f618b', '9e48f501b98d550042da13f25c15456f', NULL);
INSERT INTO `sys_role_permission` VALUES ('619d5101bb230caa68938011e2d0668a', 'f6817f48af4fb3af11b9e8bf182f618b', '837e11b1248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('61b448c47ba0c8b39c66b93d2b3ebcf6', 'f6817f48af4fb3af11b9e8bf182f618b', '7cd5a9756fc0fe34d1ed42e372d24304', NULL);
INSERT INTO `sys_role_permission` VALUES ('61e888725b36122ac7292cb9fded4ac0', 'f6817f48af4fb3af11b9e8bf182f618b', '3a5288ce36cb87cee2e9b1024740a7d3', NULL);
INSERT INTO `sys_role_permission` VALUES ('61f7946ed73f81223a31e4b884f5512a', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650091', NULL);
INSERT INTO `sys_role_permission` VALUES ('623dc85ae8184ec5e2b0d9ed462ce1e6', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650100', NULL);
INSERT INTO `sys_role_permission` VALUES ('63dacdaabad793d87a129b303ea12b04', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedc43d2c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('644d305c11e1f5772017cb2ac6b017ba', 'f6817f48af4fb3af11b9e8bf182f618b', 'e40bc14d1337b42a9ea003b13f1d6903', NULL);
INSERT INTO `sys_role_permission` VALUES ('64c381bb1509f92a54ef0146c3d2344e', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650098', NULL);
INSERT INTO `sys_role_permission` VALUES ('65f14d8f1cb51019495a3507b3ec9485', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650125', NULL);
INSERT INTO `sys_role_permission` VALUES ('66921273de71090787f053c6cf826e94', 'f6817f48af4fb3af11b9e8bf182f618b', 'bf4ca1a42c82821f8acaa9901ef94ff1', NULL);
INSERT INTO `sys_role_permission` VALUES ('66b029a821acd14076a3926549e4b2e9', 'f6817f48af4fb3af11b9e8bf182f618b', '9d747791c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('6730aefa8fe8d2eb7cd47981dad7b2d3', 'f6817f48af4fb3af11b9e8bf182f618b', '99e403692ce0d3886c55fcfd0afc4e04', NULL);
INSERT INTO `sys_role_permission` VALUES ('679625e0a41ff0203fe0294538889f41', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233989', NULL);
INSERT INTO `sys_role_permission` VALUES ('686f55005680fb47eff96fd3ef26aeac', 'f6817f48af4fb3af11b9e8bf182f618b', '0a0d6e95026990fbdd6b20454778292c', NULL);
INSERT INTO `sys_role_permission` VALUES ('68d7dc56187c03d60dc3f0598071aa9f', 'f6817f48af4fb3af11b9e8bf182f618b', 'fc810a2267dd183e4ef7c71cc60f4670', NULL);
INSERT INTO `sys_role_permission` VALUES ('68e8f24ea9e7b2b5ca4275f5a1ff382c', '42067dd7be032cf6daaa20fc0db5de70', '2b33b76dc377b19af871dd6ee19d2fbf', NULL);
INSERT INTO `sys_role_permission` VALUES ('697cf544ca44946d70f5fd3c0db392ce', 'f6817f48af4fb3af11b9e8bf182f618b', '46da2f9daad1f06568b272fdaaaa2749', NULL);
INSERT INTO `sys_role_permission` VALUES ('69f7beda65fd6490922d5dc1d7858a79', 'f6817f48af4fb3af11b9e8bf182f618b', '944abf0a8fc22fe1f1154a389a574154', NULL);
INSERT INTO `sys_role_permission` VALUES ('6a2e99180fb2f766eba7b34b2a3f068b', 'f6817f48af4fb3af11b9e8bf182f618b', 'ebb80859b94f56e90056112568bd8776', NULL);
INSERT INTO `sys_role_permission` VALUES ('6a850cb0977e226ed4fa57330fdb59f7', 'f6817f48af4fb3af11b9e8bf182f618b', '82a640ed28e0fd1bfd6a94afa196cd34', NULL);
INSERT INTO `sys_role_permission` VALUES ('6a8b5897fbc3dc3b8f64e07c9f9ecf67', 'f6817f48af4fb3af11b9e8bf182f618b', '44fc7046c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('6ab115d961559ccc3926a1d2e94bfe88', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072859', NULL);
INSERT INTO `sys_role_permission` VALUES ('6aea3dff3044d78894860415e8582277', 'f6817f48af4fb3af11b9e8bf182f618b', '89679642865f8e9a26b2705bde1b3ecd', NULL);
INSERT INTO `sys_role_permission` VALUES ('6c1c359e62737c030a07cc70ac78f87d', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315344', NULL);
INSERT INTO `sys_role_permission` VALUES ('6c2734252fe8b78f9f347aaca1218eb8', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315331', NULL);
INSERT INTO `sys_role_permission` VALUES ('6c7c9e6b3c30009c5f2ac0c26e80ea34', 'f6817f48af4fb3af11b9e8bf182f618b', '7c52650b3a17b28a254ebb85b82a21b6', NULL);
INSERT INTO `sys_role_permission` VALUES ('6cc55092a0d27732a2209030ac0d50c1', 'f6817f48af4fb3af11b9e8bf182f618b', '2b967c8cf57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('6ce476cc00af9eababc1f5efac5ee6e7', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072842', NULL);
INSERT INTO `sys_role_permission` VALUES ('6d7111a7137700e0d1eac21b884aa9fb', 'f6817f48af4fb3af11b9e8bf182f618b', '02a13964c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('6dc0f1d7a03dd85ef93f83c640d2f20c', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650302', NULL);
INSERT INTO `sys_role_permission` VALUES ('6df1fa8463edb94f779406670fc3c932', 'f6817f48af4fb3af11b9e8bf182f618b', 'a87e8d3bf95ca099795688e74030cf13', NULL);
INSERT INTO `sys_role_permission` VALUES ('6e630b499916f7b5b48346ba2da56aea', 'f6817f48af4fb3af11b9e8bf182f618b', 'dfa5186614ae3d7c507d31757dc5ec98', NULL);
INSERT INTO `sys_role_permission` VALUES ('6f21c126a6dc948ee863d4e90f48a82c', 'f6817f48af4fb3af11b9e8bf182f618b', 'eef56601511ffb1ce55db47aa8ed113b', NULL);
INSERT INTO `sys_role_permission` VALUES ('6f3246610b89b82843b84f7a79649d56', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109569', NULL);
INSERT INTO `sys_role_permission` VALUES ('6f3838e08a49d4bb04c797d7d434b1d0', 'f6817f48af4fb3af11b9e8bf182f618b', 'a24599834645c78496a71ce8f1ef0de3', NULL);
INSERT INTO `sys_role_permission` VALUES ('6f45b60950ae19c193657b14fd6686c3', 'f6817f48af4fb3af11b9e8bf182f618b', '3fb9354c421fae70db4dab63f810f44b', NULL);
INSERT INTO `sys_role_permission` VALUES ('6fb6bcb7ef798415aadd92009028b683', 'f6817f48af4fb3af11b9e8bf182f618b', '8d1ebd663688965f1fd86a2f0ead3416', NULL);
INSERT INTO `sys_role_permission` VALUES ('708cb98a315fbc9a1949ba435fdd4727', 'f6817f48af4fb3af11b9e8bf182f618b', 'f8f459faafd2617304c134ba2633ba48', NULL);
INSERT INTO `sys_role_permission` VALUES ('70e84f851f366f4dd8fa8bc7a9e6737a', 'f6817f48af4fb3af11b9e8bf182f618b', '60a92d350f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('71cdf2918c2873359bc1e81084ade81b', 'f6817f48af4fb3af11b9e8bf182f618b', '1375114e3293cd58c30209b4cc0095fb', NULL);
INSERT INTO `sys_role_permission` VALUES ('7221e55f5d3472b6c549da6ec1061b0e', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072860', NULL);
INSERT INTO `sys_role_permission` VALUES ('72fb544a5afbb03c462f564dcdc6d5e4', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315337', NULL);
INSERT INTO `sys_role_permission` VALUES ('73c54f1beb31d79ce072e292efb04396', 'f6817f48af4fb3af11b9e8bf182f618b', '2ee758036c22a50d1dd8683e3257ba85', NULL);
INSERT INTO `sys_role_permission` VALUES ('73cc00d87d54a71afcb968e8824af403', 'f6817f48af4fb3af11b9e8bf182f618b', 'b39c5e343c738ffa98b119cafc2250c0', NULL);
INSERT INTO `sys_role_permission` VALUES ('7440d5374813c6f015e6b862c0f486fc', '42067dd7be032cf6daaa20fc0db5de70', '46d9d0fea03e3e96dc33feea92d77009', NULL);
INSERT INTO `sys_role_permission` VALUES ('74abd9ede30b1caf3b1abf8e584d4db7', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef3aaf8ef57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('77d504fc122f18804645cffdd93f3ec0', 'ffd719f9044fe50a92f6b276e84ea5a1', '41a25497a1233d4b58a59478e243843b', NULL);
INSERT INTO `sys_role_permission` VALUES ('7832dfef30f17599b4639d262c9757cb', 'f6817f48af4fb3af11b9e8bf182f618b', '297890f2517bef4c07ac59e72b43f03b', NULL);
INSERT INTO `sys_role_permission` VALUES ('7911b900dd2408ac580ca09b9a4436e0', 'f6817f48af4fb3af11b9e8bf182f618b', '82cbd4452cab4ed2cd6b64204e1b701b', NULL);
INSERT INTO `sys_role_permission` VALUES ('7a5dec7efeb335712b22be5640cbaf02', 'f6817f48af4fb3af11b9e8bf182f618b', 'b1dcbc88173f11ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('7a6f4a9198b40e0a46e6bea98f002911', 'f6817f48af4fb3af11b9e8bf182f618b', '1ffadfd3dd15a4f0ea96e7836aa79e04', NULL);
INSERT INTO `sys_role_permission` VALUES ('7ac0b39be229b16729557901247a4a06', '42067dd7be032cf6daaa20fc0db5de70', '75cf9998e92f142b13e8fca515efb294', NULL);
INSERT INTO `sys_role_permission` VALUES ('7b2bd60507a0b9e3e07d0a25b9e49a6b', 'f6817f48af4fb3af11b9e8bf182f618b', '250744493abb694c32de804355d2db80', NULL);
INSERT INTO `sys_role_permission` VALUES ('7c032a66290c38b66794dd30276ce246', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650303', NULL);
INSERT INTO `sys_role_permission` VALUES ('7c03ecef2832957796c7c5ff486d19ce', '42067dd7be032cf6daaa20fc0db5de70', '1433eb7e7cda93dba8ce9c25414b466e', NULL);
INSERT INTO `sys_role_permission` VALUES ('7c076ab815c8b9f18799afa917d10dd4', 'f6817f48af4fb3af11b9e8bf182f618b', '41a25497a1233d4b58a59478e243843b', NULL);
INSERT INTO `sys_role_permission` VALUES ('7ce232209eefbc13c88da0043ce15d95', 'f6817f48af4fb3af11b9e8bf182f618b', 'd85e78c3c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('7d189bb500f1812f5a04b58b45980fd7', 'f6817f48af4fb3af11b9e8bf182f618b', '9717956a6cb66e47ad14d00e3e7a5489', NULL);
INSERT INTO `sys_role_permission` VALUES ('7e050f8f4412280325a67e40aa2d410a', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef3a2ef8f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('7f4aaadfe0e5ada18aa52f9102066478', 'f6817f48af4fb3af11b9e8bf182f618b', '5fa9362c669039bbbebabdb7ab170a9f', NULL);
INSERT INTO `sys_role_permission` VALUES ('8052def1fe3e822aafebb7eabb48e1af', 'f6817f48af4fb3af11b9e8bf182f618b', '44fbdf13c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('80c22bd68aec2b5f4ad44e61a84aed36', 'f6817f48af4fb3af11b9e8bf182f618b', 'c2cdf1b36d417d9abe4c5120024e5098', NULL);
INSERT INTO `sys_role_permission` VALUES ('8137661a3d1d178b1363508f5b5c72ef', 'f6817f48af4fb3af11b9e8bf182f618b', '9d732aadc96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('81fb53174b2dcb19b830f1fcbd71bc1d', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fde7a4f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('8215f1f5e55f5d1780bf8337ae3e8741', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650124', NULL);
INSERT INTO `sys_role_permission` VALUES ('8238846cd402f7f6486715055f52b3cb', '42067dd7be032cf6daaa20fc0db5de70', 'a87e8d3bf95ca099795688e74030cf13', NULL);
INSERT INTO `sys_role_permission` VALUES ('8246a07ae9804b899b05258ef87cc182', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315336', NULL);
INSERT INTO `sys_role_permission` VALUES ('82ae5ac1bff4843dffb3ed8aeb959ce0', 'f6817f48af4fb3af11b9e8bf182f618b', '838f4794248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('8321110477b466d4f026c4bc283a681d', 'f6817f48af4fb3af11b9e8bf182f618b', '54fc3214c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('83a10de249327256594abad42899e5c6', 'f6817f48af4fb3af11b9e8bf182f618b', '02a10b44c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('83ebb967b65b7b9a0f60f8b7b82e0ca8', 'f6817f48af4fb3af11b9e8bf182f618b', '186', NULL);
INSERT INTO `sys_role_permission` VALUES ('83ebd024d033438da53dbb1ca011621d', 'f6817f48af4fb3af11b9e8bf182f618b', 'c127c076f58fb3f4d90d788c26f4758c', NULL);
INSERT INTO `sys_role_permission` VALUES ('84422e304e987feb2f58196af1bad4a4', 'f6817f48af4fb3af11b9e8bf182f618b', 'fb8a9e68862b6760a1885c2e9026bd1c', NULL);
INSERT INTO `sys_role_permission` VALUES ('8470f379d05fb1b6b711b0b03df9fbf7', 'f6817f48af4fb3af11b9e8bf182f618b', '629fd857c95e11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('84955543e513bdc31be29bad51d2768c', 'f6817f48af4fb3af11b9e8bf182f618b', 'b2b8e841b21d9f774edef90d11fc4b80', NULL);
INSERT INTO `sys_role_permission` VALUES ('84e4a80d73d537d0ae0bbcf011950888', 'f6817f48af4fb3af11b9e8bf182f618b', '53a9230444d33de28aa11cc108fb1dba', NULL);
INSERT INTO `sys_role_permission` VALUES ('85986bd617238a20f685680248b5e875', 'f6817f48af4fb3af11b9e8bf182f618b', '4353f8087dcc2a3edfe9d6bc212f43ab', NULL);
INSERT INTO `sys_role_permission` VALUES ('85e775072869e19cde6acfaa1eb77d18', 'f6817f48af4fb3af11b9e8bf182f618b', '9d73cc99c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('85f9753788d0d91331a018c19b50df10', 'f6817f48af4fb3af11b9e8bf182f618b', '542b95c7c96011e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('866d41d475a6ab837e27c387cdcf6722', 'f6817f48af4fb3af11b9e8bf182f618b', '60b488140f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('8696cbaf29aad5c198e16af632a35359', 'f6817f48af4fb3af11b9e8bf182f618b', 'dbb587cef856d70aaddb5dad78e4359b', NULL);
INSERT INTO `sys_role_permission` VALUES ('86b9e727ba948c169a6840d7b7be1e31', 'f6817f48af4fb3af11b9e8bf182f618b', 'f01eb6db7c927cc41c6ab84a33312bbf', NULL);
INSERT INTO `sys_role_permission` VALUES ('86cf896177015b4f62a96b1da7f55042', 'f6817f48af4fb3af11b9e8bf182f618b', '252cbf90a254f48572505d15f603c158', NULL);
INSERT INTO `sys_role_permission` VALUES ('871528daa3fc428a33dfc422fb7486c4', 'f6817f48af4fb3af11b9e8bf182f618b', 'ea6ea0cf6e145a09e7ebc1221f957434', NULL);
INSERT INTO `sys_role_permission` VALUES ('871c21c19a23e832d0074e95fee8fc30', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072848', NULL);
INSERT INTO `sys_role_permission` VALUES ('88c68459541895e1990e80666bd0042c', 'f6817f48af4fb3af11b9e8bf182f618b', 'dc53aea60e0d577b72fb1f6c3a9d3dd9', NULL);
INSERT INTO `sys_role_permission` VALUES ('8914b55a3af35ec037b2d00c223a1f83', 'f6817f48af4fb3af11b9e8bf182f618b', '51b15233f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('8934e348e2a8ec89d5d6d63d511743ab', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650099', NULL);
INSERT INTO `sys_role_permission` VALUES ('89dfc29e559526bcdf0a2b04449a0e96', 'f6817f48af4fb3af11b9e8bf182f618b', 'f75c0707b872abe1948979716af1ebc2', NULL);
INSERT INTO `sys_role_permission` VALUES ('89e71526332a53f422596a3af660c1f6', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072840', NULL);
INSERT INTO `sys_role_permission` VALUES ('8a1f9650b740a7af0baf8a8584a4a6ea', 'f6817f48af4fb3af11b9e8bf182f618b', 'cfa6dc88b4fe11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('8a2e20e9e966226f16cb55ff34fad578', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650121', NULL);
INSERT INTO `sys_role_permission` VALUES ('8ae6b55c89c67acf73c49492c53c7d1d', 'f6817f48af4fb3af11b9e8bf182f618b', 'ae59abafff5ce0b7946a3a2f58a92afc', NULL);
INSERT INTO `sys_role_permission` VALUES ('8bd78f5858d94d85d09d040d61293f5d', 'f6817f48af4fb3af11b9e8bf182f618b', 'efaf97806e9f97930561d4ea48014f34', NULL);
INSERT INTO `sys_role_permission` VALUES ('8c2be2ac5967f047b66d993f78ba4b5a', 'f6817f48af4fb3af11b9e8bf182f618b', 'cd93dc9b0f6c11eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('8c7b5c9ff8a8926947f197511e4fc92b', '42067dd7be032cf6daaa20fc0db5de70', '9c668a89347fbf6df9850ca577d2fe78', NULL);
INSERT INTO `sys_role_permission` VALUES ('8c82caf4c4fdc8b8ac19adeedc319bb2', 'f6817f48af4fb3af11b9e8bf182f618b', 'b1d8042f173f11ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('8d34ab57a3a97b69149faa0a0ff1c93c', 'f6817f48af4fb3af11b9e8bf182f618b', 'e5e86226ace9aafa1c5c52787cac9997', NULL);
INSERT INTO `sys_role_permission` VALUES ('8d49681784519d9bd9f05865e0d9342c', 'f6817f48af4fb3af11b9e8bf182f618b', '777a6311d752d0ac94ee7e9dc1ca75ad', NULL);
INSERT INTO `sys_role_permission` VALUES ('8d669b68fa3b28376ae74a7f3f4374ba', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650088', NULL);
INSERT INTO `sys_role_permission` VALUES ('8e44a32d98448703629c1f5e90842af3', 'f6817f48af4fb3af11b9e8bf182f618b', 'b9832a0db4fe11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('8e60eb6c66222c40c457511060052e2a', 'f6817f48af4fb3af11b9e8bf182f618b', '836bc570248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('8edb69ae64770533724f1f687e7cea35', 'f6817f48af4fb3af11b9e8bf182f618b', '2b96f8bcf57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('8f380ee031f3d2eb851eb88d0848944f', 'f6817f48af4fb3af11b9e8bf182f618b', '33568cc73ed707435070c3d2031c0b7d', NULL);
INSERT INTO `sys_role_permission` VALUES ('8fea4f2c9fbdcb40f9d3c7dec23d6826', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650092', NULL);
INSERT INTO `sys_role_permission` VALUES ('90c087b8d89a6d994530f8ee0d7f1ac9', 'f6817f48af4fb3af11b9e8bf182f618b', '9785a538c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('90d0be85b2a65499f97f972a59cf94c9', 'f6817f48af4fb3af11b9e8bf182f618b', '67dc56b7a46b35f9ef77a7e632871d6e', NULL);
INSERT INTO `sys_role_permission` VALUES ('92114512078728a95947fe4e58295150', 'f6817f48af4fb3af11b9e8bf182f618b', '4c1a9da32c5fc13ad7b361f548fb6d8b', NULL);
INSERT INTO `sys_role_permission` VALUES ('933d756b5c30a04e71e9a13887b01b73', 'f6817f48af4fb3af11b9e8bf182f618b', 'aedbf679b5773c1f25e9f7b10111da73', NULL);
INSERT INTO `sys_role_permission` VALUES ('93b6260a2da42137707012941061a481', 'f6817f48af4fb3af11b9e8bf182f618b', '500ab24562107290c0dfa15e3c89cb3d', NULL);
INSERT INTO `sys_role_permission` VALUES ('93be38939f0dced679b2aa7a321f2240', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650307', NULL);
INSERT INTO `sys_role_permission` VALUES ('960e939513f4c4eea0dd6c5bb13e4d81', 'f6817f48af4fb3af11b9e8bf182f618b', 'cfd66dcde9e10c64bb4db7f8be65b7dd', NULL);
INSERT INTO `sys_role_permission` VALUES ('963275f74e12a4cddaec3296618bbd23', 'f6817f48af4fb3af11b9e8bf182f618b', '92fde62d207a5feaf57ac5f9d51ed31a', NULL);
INSERT INTO `sys_role_permission` VALUES ('97240f3ffcaf361e8d896f6567816780', 'f6817f48af4fb3af11b9e8bf182f618b', '83895165248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('97ad1c1daf66a93f969bc7ad5bd41628', 'f6817f48af4fb3af11b9e8bf182f618b', '986b4beba5f0ed08a85704c310a47a42', NULL);
INSERT INTO `sys_role_permission` VALUES ('980171fda43adfe24840959b1d048d4d', 'f6817f48af4fb3af11b9e8bf182f618b', 'd7d6e2e4e2934f2c9385a623fd98c6f3', NULL);
INSERT INTO `sys_role_permission` VALUES ('983ea3e7d08026ee9b4e657928c93e52', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650298', NULL);
INSERT INTO `sys_role_permission` VALUES ('98ac764dcb78ad21a18207724bd33af7', 'f6817f48af4fb3af11b9e8bf182f618b', 'ba0434e07659daf6a269f3d59c43d87f', NULL);
INSERT INTO `sys_role_permission` VALUES ('9a1061337133dc35a49f3454c338a0be', 'f6817f48af4fb3af11b9e8bf182f618b', '20bac7164e0984ce890111b3220f34d5', NULL);
INSERT INTO `sys_role_permission` VALUES ('9a693f866f14a867e3162d29275cf806', 'f6817f48af4fb3af11b9e8bf182f618b', '792cb118ab1aaf20707c0a0925b7f4d1', NULL);
INSERT INTO `sys_role_permission` VALUES ('9ccc8e8271901e83ca157f62d2036d66', 'f6817f48af4fb3af11b9e8bf182f618b', '7ca03187c3b50da4eb3d3220acf2a5b2', NULL);
INSERT INTO `sys_role_permission` VALUES ('9cdf2013f5de8c5f9b00ab6457be89b6', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234068', NULL);
INSERT INTO `sys_role_permission` VALUES ('9d4b14cbde868de7264d4415e2fc8a59', 'f6817f48af4fb3af11b9e8bf182f618b', 'd7c49ca71b2cb8888e9ad21b5781038a', NULL);
INSERT INTO `sys_role_permission` VALUES ('9db7a463cf7ee3c1ed43b76df91fb16e', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650311', NULL);
INSERT INTO `sys_role_permission` VALUES ('9dc9fbae30722c20386348fec24a8d94', 'f6817f48af4fb3af11b9e8bf182f618b', '2f2145d29f875dce23d0501871c1470f', NULL);
INSERT INTO `sys_role_permission` VALUES ('9e14b3429b3f5459eaa6ee21b5b1244a', 'f6817f48af4fb3af11b9e8bf182f618b', '0c86ebd2b9b1e8edeeac93345d02a2f2', NULL);
INSERT INTO `sys_role_permission` VALUES ('9e979e70fe3e327b8911e819301eca87', 'f6817f48af4fb3af11b9e8bf182f618b', '58e6fde034d82910c5e8191a002c7c78', NULL);
INSERT INTO `sys_role_permission` VALUES ('9e9e5842f73f4d24ed526b3c6d6b15a5', 'f6817f48af4fb3af11b9e8bf182f618b', '38a2487289528887814529f5cc2efcac', NULL);
INSERT INTO `sys_role_permission` VALUES ('9f0c7d46d64e30c26abf3c147ce696c4', 'f6817f48af4fb3af11b9e8bf182f618b', 'e08cb190ef230d5d4f03824198773950', NULL);
INSERT INTO `sys_role_permission` VALUES ('9fcb707ec4d407cb32559b073be327f4', 'f6817f48af4fb3af11b9e8bf182f618b', '927428cff57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('a08543f7fe0fd6ed3bb0e4a46bfa3636', 'f6817f48af4fb3af11b9e8bf182f618b', '8eda7017c4d9911048b8920b76923c50', NULL);
INSERT INTO `sys_role_permission` VALUES ('a0e19a52f33a56f41dd57102033fda23', 'f6817f48af4fb3af11b9e8bf182f618b', '2c5be372675642721d0f2cceaca244cb', NULL);
INSERT INTO `sys_role_permission` VALUES ('a0f4915073e1d0391a624a2133753b07', 'f6817f48af4fb3af11b9e8bf182f618b', '54dd5457a3190740005c1bfec55b1c34', NULL);
INSERT INTO `sys_role_permission` VALUES ('a10eb15de2e375ec95d80f1fc2c07d9d', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650131', NULL);
INSERT INTO `sys_role_permission` VALUES ('a1cfcdcee9386d367022ca8c67ac85ac', 'f6817f48af4fb3af11b9e8bf182f618b', '0a10c325d326f2449c7227e58780b551', NULL);
INSERT INTO `sys_role_permission` VALUES ('a1e23ed9c74a0d7e0f35a8c3f6847690', 'f6817f48af4fb3af11b9e8bf182f618b', '8056ee4f0249b805ba6ff538002cf1db', NULL);
INSERT INTO `sys_role_permission` VALUES ('a249328605bf55b70ed36c2a995e6b35', 'f6817f48af4fb3af11b9e8bf182f618b', 'e04ba926174911eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('a3ce45de45b0c5bdf5a7a935265df89e', 'f6817f48af4fb3af11b9e8bf182f618b', '687546bb3339518cb864259b886d828e', NULL);
INSERT INTO `sys_role_permission` VALUES ('a3ee358e248a8118e7b7f591c715b294', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234067', NULL);
INSERT INTO `sys_role_permission` VALUES ('a4a89b974598d3f9930712d7aa80ab7b', 'f6817f48af4fb3af11b9e8bf182f618b', 'cd92c9a00f6c11eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('a4cae93249279cbbfb965a554962e769', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072877', NULL);
INSERT INTO `sys_role_permission` VALUES ('a4fd7d570e33e7e69ba0fcda1f3d3696', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef39ef5ef57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('a5c2f80263a617925d0ca97e581c99c2', 'f6817f48af4fb3af11b9e8bf182f618b', '243bc749b94d7fb642e0ec2d0641292b', NULL);
INSERT INTO `sys_role_permission` VALUES ('a6bfd4463c53e908338c53772ff36b40', 'f6817f48af4fb3af11b9e8bf182f618b', 'd66cb9c6256511eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('a75aa07f9fc2c14c2fa856bbf82de8dc', 'f6817f48af4fb3af11b9e8bf182f618b', '6b9359bc95768e530c2dc03a9b4e6549', NULL);
INSERT INTO `sys_role_permission` VALUES ('a80fc7d7b94c6908657740f5497ba3ad', 'f6817f48af4fb3af11b9e8bf182f618b', '55eb10f60f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('a9489cc72a1ecfd08823ae65a0281b45', 'f6817f48af4fb3af11b9e8bf182f618b', '6bf77c1f8268bec197b0ace3f824e618', NULL);
INSERT INTO `sys_role_permission` VALUES ('a9941650ef3f1f97e567b4bfc7873fda', 'f6817f48af4fb3af11b9e8bf182f618b', '9d739920c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('ac75f2a2611ce4fde92b01a7b093b91a', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072851', NULL);
INSERT INTO `sys_role_permission` VALUES ('ad2b0a5b9a7055ecf276ba59314dd808', 'f6817f48af4fb3af11b9e8bf182f618b', '9d742f14c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('ad5cd3afd77013468c7d860bad205267', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fce945f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('ae410e0dbfa39a23f1196b4673ebde58', 'f6817f48af4fb3af11b9e8bf182f618b', '17de50df552afe9a485b4a7a42b92f4b', NULL);
INSERT INTO `sys_role_permission` VALUES ('aefd0862336a8c6ee3e32adcb7bbd519', 'f6817f48af4fb3af11b9e8bf182f618b', '2b96bbdef57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('af28b225f446142350d5413fd1d41502', 'f6817f48af4fb3af11b9e8bf182f618b', 'cd930fac0f6c11eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('af4d4951c3748dbefeb1d5aec26e2f3f', 'f6817f48af4fb3af11b9e8bf182f618b', 'a505997437f7ecbb1366da07339965c2', NULL);
INSERT INTO `sys_role_permission` VALUES ('af60ac8fafd807ed6b6b354613b9ccbc', 'f6817f48af4fb3af11b9e8bf182f618b', '58857ff846e61794c69208e9d3a85466', NULL);
INSERT INTO `sys_role_permission` VALUES ('af9226e233854992d4bb8c3dc71f114b', 'f6817f48af4fb3af11b9e8bf182f618b', '4e705ec2bae549e7a0d3d77b20e0e65a', NULL);
INSERT INTO `sys_role_permission` VALUES ('b00602a66455be785a0bf8caa0202e83', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072880', NULL);
INSERT INTO `sys_role_permission` VALUES ('b1b8cc56e2412e6b448a0339f61462cd', 'f6817f48af4fb3af11b9e8bf182f618b', '31b0c18ad056a9413d22cd6d17f6d7dd', NULL);
INSERT INTO `sys_role_permission` VALUES ('b1e3b1e9d95788468f8afc63db82e4ce', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedb552fc95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('b286d9ee5e27d35e01541e47b8b0eea2', 'f6817f48af4fb3af11b9e8bf182f618b', 'd07a2c87a451434c99ab06296727ec4f', NULL);
INSERT INTO `sys_role_permission` VALUES ('b28a86cae7456ba625dc793fe5ac951f', 'f6817f48af4fb3af11b9e8bf182f618b', '7bb1b1d6a5703ad5b4f646bc2820b79d', NULL);
INSERT INTO `sys_role_permission` VALUES ('b2e6ef23caedb00f620ac0b9337f146c', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedbfb6ec95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('b378d21c4c78b2bcca4c9a47b869fadf', 'f6817f48af4fb3af11b9e8bf182f618b', '978572bcc95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('b3a72a851f8453cb55813eb0eb1ceba3', 'f6817f48af4fb3af11b9e8bf182f618b', '54fb255bc95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('b417c591d19f75ad2808b305dd4c0f7e', 'f6817f48af4fb3af11b9e8bf182f618b', '9cc63b975604e244d2847562250fe845', NULL);
INSERT INTO `sys_role_permission` VALUES ('b51a46f031c93e7e05167725385e7780', 'f6817f48af4fb3af11b9e8bf182f618b', '97854488c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('b5477d3c0b7d219a3d76a86f459fcd9d', 'f6817f48af4fb3af11b9e8bf182f618b', '65e956ed484d376f9b0e39616fc453c8', NULL);
INSERT INTO `sys_role_permission` VALUES ('b59bb93c1529172a88877c1050c7a1d2', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109574', NULL);
INSERT INTO `sys_role_permission` VALUES ('b5d395958ec54c591c20c9a04949ecd9', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650132', NULL);
INSERT INTO `sys_role_permission` VALUES ('b6d66c44044d069b48ca92d5f1356d9d', 'f6817f48af4fb3af11b9e8bf182f618b', '209099ec5cfdf3527e56d1e251b73246', NULL);
INSERT INTO `sys_role_permission` VALUES ('b7c7d74fb0c8fdc036f33d8bc747059b', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedbd5b6c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('b846b970f150f8dfc7439b1d75c30db3', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233984', NULL);
INSERT INTO `sys_role_permission` VALUES ('b9679b8e383dadc83ec1d39b7c1f2d6f', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072881', NULL);
INSERT INTO `sys_role_permission` VALUES ('ba8a26097d9c7e19c9cd4299539b1076', '42067dd7be032cf6daaa20fc0db5de70', 'a98f3fb5ae21a59bca67c912f851c851', NULL);
INSERT INTO `sys_role_permission` VALUES ('bafb1a2120ee4271d26180f66ac1ec14', 'f6817f48af4fb3af11b9e8bf182f618b', '45e6f92a1c9925e65c0b4cfa78c8ad70', NULL);
INSERT INTO `sys_role_permission` VALUES ('bba5ee31fe17d154d0cae77d691b9293', 'f6817f48af4fb3af11b9e8bf182f618b', '24ec6ac10c1c714cb634dc1c2c31aeef', NULL);
INSERT INTO `sys_role_permission` VALUES ('bbd7c9c879d6ce3d67c1bbd58f5fe3ff', 'f6817f48af4fb3af11b9e8bf182f618b', '5782f266f77b9238523ce5b2995f6c46', NULL);
INSERT INTO `sys_role_permission` VALUES ('bc81b1ffcdc9976787a21d7312636366', 'f6817f48af4fb3af11b9e8bf182f618b', '45a694d02340b02dbd79a4d4d07e213c', NULL);
INSERT INTO `sys_role_permission` VALUES ('bd64c70a3f22be75545f7f0c26561239', 'f6817f48af4fb3af11b9e8bf182f618b', '0778f6225fdb8672ddb211c35bd60ef8', NULL);
INSERT INTO `sys_role_permission` VALUES ('bda383dbc32403e1caeb7c613683d721', 'f6817f48af4fb3af11b9e8bf182f618b', 'fd2fdd5601c73dcc0d3a79f980762384', NULL);
INSERT INTO `sys_role_permission` VALUES ('bdb79da1a739dbd159b7e32ac328a969', 'f6817f48af4fb3af11b9e8bf182f618b', 'cfaa60f6b4fe11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('bfba1f62705d415d624b1dabe859faa4', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650111', NULL);
INSERT INTO `sys_role_permission` VALUES ('bfe97e2eaaac17b66d5ffc230411bd7e', 'f6817f48af4fb3af11b9e8bf182f618b', '9cb1c9da8245ffd6c419e10f9a36e6ac', NULL);
INSERT INTO `sys_role_permission` VALUES ('bffc152ba14a935427588acff2eb3e39', 'f6817f48af4fb3af11b9e8bf182f618b', '81605bdbf277b8abecca8859acaff469', NULL);
INSERT INTO `sys_role_permission` VALUES ('c1846da3401f8bf3e8b69bfa53b41651', 'f6817f48af4fb3af11b9e8bf182f618b', 'aeea36a5ebe84fe62caa508d41ee831b', NULL);
INSERT INTO `sys_role_permission` VALUES ('c1d43f026aa0a95beff67456bcd82e26', '42067dd7be032cf6daaa20fc0db5de70', 'aeea36a5ebe84fe62caa508d41ee831b', NULL);
INSERT INTO `sys_role_permission` VALUES ('c25be992d71ef4819e0c7b91655e375c', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072879', NULL);
INSERT INTO `sys_role_permission` VALUES ('c274590d666cbbdbd491fbb29c127b5c', 'f6817f48af4fb3af11b9e8bf182f618b', '269ad65388bedddeffdd74933aee9508', NULL);
INSERT INTO `sys_role_permission` VALUES ('c2bcbdf70d82d7cab40cb450ee4baed3', 'f6817f48af4fb3af11b9e8bf182f618b', '2b973946f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('c2e4db2065dd72d53ebe8363e8ad45ba', 'f6817f48af4fb3af11b9e8bf182f618b', 'e2cae59af78b1875ce1e98cf6396aa56', NULL);
INSERT INTO `sys_role_permission` VALUES ('c3173f3bda04657d5ab0c91d31af3ee3', 'f6817f48af4fb3af11b9e8bf182f618b', '2a868301174a11eabd371866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('c358b9ced3700d42552443a61bf97f32', 'f6817f48af4fb3af11b9e8bf182f618b', '14981bd2f511bea5ca3f884643698f5f', NULL);
INSERT INTO `sys_role_permission` VALUES ('c40fdecb3e71f29d99098a4b486fb9da', 'f6817f48af4fb3af11b9e8bf182f618b', '839a61ca248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('c45fd53d9ae9663aaeca83373040653a', 'f6817f48af4fb3af11b9e8bf182f618b', '1433eb7e7cda93dba8ce9c25414b466e', NULL);
INSERT INTO `sys_role_permission` VALUES ('c4842d0d742d5eddff890f07e29a7447', 'f6817f48af4fb3af11b9e8bf182f618b', 'dd1d9b6bbb1d14567c114a64079c9a9a', NULL);
INSERT INTO `sys_role_permission` VALUES ('c5231bce715888830fd102a670c0d81c', 'f6817f48af4fb3af11b9e8bf182f618b', '57b6600d29098c98b24c127492816813', NULL);
INSERT INTO `sys_role_permission` VALUES ('c573d106c84767a4ab04d9534c68687b', '42067dd7be032cf6daaa20fc0db5de70', '3aa925b75cbfe81200b868920a1b5341', NULL);
INSERT INTO `sys_role_permission` VALUES ('c5b19081e211eed861ab7e702535de04', 'f6817f48af4fb3af11b9e8bf182f618b', '2b95ed6ff57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('c63c4835158a634a1d221269df983c15', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650299', NULL);
INSERT INTO `sys_role_permission` VALUES ('c64f1c8dddb4d93a334e9dd5569a5ee7', 'f6817f48af4fb3af11b9e8bf182f618b', 'e97541507b46d40481730c4a1665cfae', NULL);
INSERT INTO `sys_role_permission` VALUES ('c6a04f4eaef96514e41931d1ff51b44d', 'f6817f48af4fb3af11b9e8bf182f618b', '9d739920c96411e9a5541866daea90hc', NULL);
INSERT INTO `sys_role_permission` VALUES ('c83f8c5a44700260ea77ee6f13cd286a', 'f6817f48af4fb3af11b9e8bf182f618b', '8394d1af248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('c8d7c84e0667e0e6ee204a631d46aa22', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072844', NULL);
INSERT INTO `sys_role_permission` VALUES ('c91ec76a09994885afe5f108bad52d93', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072856', NULL);
INSERT INTO `sys_role_permission` VALUES ('c9e8404dea270d9735c4dd8199f1103d', 'f6817f48af4fb3af11b9e8bf182f618b', '09f8040d74d41ec1675194c85eab145f', NULL);
INSERT INTO `sys_role_permission` VALUES ('ca0fc88a2a51da3721eacad6ad921f88', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650089', NULL);
INSERT INTO `sys_role_permission` VALUES ('ca1b39ca849f3995f99737c71ca27846', 'f6817f48af4fb3af11b9e8bf182f618b', 'a5f426df800ac0994dad0573d1f2018c', NULL);
INSERT INTO `sys_role_permission` VALUES ('cd2750f3dcb00f6ee29dbbd92258ca3a', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072890', NULL);
INSERT INTO `sys_role_permission` VALUES ('cd3a968849d03a896c47762de5a566d9', 'f6817f48af4fb3af11b9e8bf182f618b', '48e67acd481c5db6e049c07f503d53f4', NULL);
INSERT INTO `sys_role_permission` VALUES ('cdd7dc4683b3986ff1ef4e10dd7eddfe', 'f6817f48af4fb3af11b9e8bf182f618b', '3baf1a24b2ddb5a01146cc3a981a442b', NULL);
INSERT INTO `sys_role_permission` VALUES ('ce014a60e4746d88136862d78f64cabf', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712234070', NULL);
INSERT INTO `sys_role_permission` VALUES ('ce825133110dfd5e7b952fd70008816b', 'f6817f48af4fb3af11b9e8bf182f618b', '198', NULL);
INSERT INTO `sys_role_permission` VALUES ('cf2daf453ef58e7d50d4ab58e3288ede', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712233985', NULL);
INSERT INTO `sys_role_permission` VALUES ('d01c043706e29fba1f0e1319459bcd9f', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedadab8c95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('d07dfd818fdeeebbb239cbc59665d3c2', 'f6817f48af4fb3af11b9e8bf182f618b', '4ab34dbb92cf7bed23971f00e4887b53', NULL);
INSERT INTO `sys_role_permission` VALUES ('d08a43540f8f6a1a969d1372aff5d250', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fe2d8cf57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('d0cdb5cfeb509457e35bce908a1b28a5', 'f6817f48af4fb3af11b9e8bf182f618b', 'e742f43f3a6562a7843478b3f20f132d', NULL);
INSERT INTO `sys_role_permission` VALUES ('d1aeafb1b8e10df4c253a2c2c9af2f75', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650114', NULL);
INSERT INTO `sys_role_permission` VALUES ('d2246b94ff17b817e058741db5d4dced', 'f6817f48af4fb3af11b9e8bf182f618b', '97414ebb4fec58cba9c5efb2be564a6b', NULL);
INSERT INTO `sys_role_permission` VALUES ('d325d622824879d49e1b257e26656ca0', 'f6817f48af4fb3af11b9e8bf182f618b', 'f51a3580bd41e6c6783d4c1ae309ba01', NULL);
INSERT INTO `sys_role_permission` VALUES ('d329a609977c08507195f2a51c50a018', 'f6817f48af4fb3af11b9e8bf182f618b', '2b33b76dc377b19af871dd6ee19d2fbf', NULL);
INSERT INTO `sys_role_permission` VALUES ('d39b3dc4587a0804525e78b503bc1545', 'f6817f48af4fb3af11b9e8bf182f618b', 'b522d7a72caed89f4798bb33a100763d', NULL);
INSERT INTO `sys_role_permission` VALUES ('d3a5f8f50391a6936dd747004758049c', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650094', NULL);
INSERT INTO `sys_role_permission` VALUES ('d401a583c848631efa6eef9b0125b90c', 'f6817f48af4fb3af11b9e8bf182f618b', 'c20d7808599498bed3b73c66188d64e2', NULL);
INSERT INTO `sys_role_permission` VALUES ('d43592a8b32fea20e891d89c9eb68a66', 'f6817f48af4fb3af11b9e8bf182f618b', '411a574503022d6068040f4648090f6a', NULL);
INSERT INTO `sys_role_permission` VALUES ('d4e521a1300ec91ca6463ff93f239006', 'f6817f48af4fb3af11b9e8bf182f618b', '7a0e5bbe4c21612c6c3584b4b68f50e1', NULL);
INSERT INTO `sys_role_permission` VALUES ('d55fa88b3adfe04e94e9b20dbdc18f0d', 'f6817f48af4fb3af11b9e8bf182f618b', '54a742b44d4d251702fa609f53ea4378', NULL);
INSERT INTO `sys_role_permission` VALUES ('d5e857fa9583f2a32614b6dba6aced01', 'ffd719f9044fe50a92f6b276e84ea5a1', '75cf9998e92f142b13e8fca515efb294', NULL);
INSERT INTO `sys_role_permission` VALUES ('d60b0425b6c0424a59e97f38a405c8e3', 'f6817f48af4fb3af11b9e8bf182f618b', 'd85eb1a6c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('d6f46834d820d9d8614bf81e2d9af98b', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072839', NULL);
INSERT INTO `sys_role_permission` VALUES ('d71eada6eac6662787abf8116f5ab5ab', 'f6817f48af4fb3af11b9e8bf182f618b', '6746571a0ce75f1ff80a91a0ddd78149', NULL);
INSERT INTO `sys_role_permission` VALUES ('d7c2b5f9dcd419f7c628aea4b805a9a8', 'f6817f48af4fb3af11b9e8bf182f618b', '542c8966c96011e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('d7e97c62cdd1fc37b0638433f7f33f7f', 'f6817f48af4fb3af11b9e8bf182f618b', '85fd5790c7151f3bf28569b301e650ca', NULL);
INSERT INTO `sys_role_permission` VALUES ('d83e31c9b7eb13a7242c3f8f667e0943', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072889', NULL);
INSERT INTO `sys_role_permission` VALUES ('d881498c77a80e4d04a7d55c0acc66a9', 'f6817f48af4fb3af11b9e8bf182f618b', '89ca8d66f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('d92bffa1f75d3ca3391ad0a56965a6f4', 'f6817f48af4fb3af11b9e8bf182f618b', '870dd08bf5a07f6fe82482ae0643cc14', NULL);
INSERT INTO `sys_role_permission` VALUES ('d9a30f07e4d2236cd766ae32f4774a0e', 'f6817f48af4fb3af11b9e8bf182f618b', '46db53bb9959fa1d55cfa97d6bf9cbb6', NULL);
INSERT INTO `sys_role_permission` VALUES ('d9ed9355a6bc6f0f10b10e267e08aac1', 'f6817f48af4fb3af11b9e8bf182f618b', 'bedc1fffc95d11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('da5da11db1ef8bcea87502f9db48aca1', '42067dd7be032cf6daaa20fc0db5de70', '5bc8d07b414cbed031cb7fd768335228', NULL);
INSERT INTO `sys_role_permission` VALUES ('db9489424f394a9cb0ffd4f02a10fc61', 'f6817f48af4fb3af11b9e8bf182f618b', '8fd8f7402fbfd35dd7503d7cb27b6783', NULL);
INSERT INTO `sys_role_permission` VALUES ('dcaf5769e96f8654130f9ac842b0a88c', 'f6817f48af4fb3af11b9e8bf182f618b', '54faebabc95f11e9a5541866ead0sdc', NULL);
INSERT INTO `sys_role_permission` VALUES ('dd23eca9c4f9ff5dbcda1ab4bb470f45', 'f6817f48af4fb3af11b9e8bf182f618b', 'd85edab8c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('ddc537291e17dc3a320b5d9eefa9b238', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650113', NULL);
INSERT INTO `sys_role_permission` VALUES ('de5f48faee58bd47b0bdc51813f684ec', 'f6817f48af4fb3af11b9e8bf182f618b', 'c9fda672f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('de8b41b5ca5020c473031047beb8fac8', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650122', NULL);
INSERT INTO `sys_role_permission` VALUES ('ded6097c3e47eae97f210431c16877ae', 'f6817f48af4fb3af11b9e8bf182f618b', '9d73fa99c96411e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('df1328473039e7d56240ca100fcfdb99', 'f6817f48af4fb3af11b9e8bf182f618b', '542cbb02c96011e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('df3b58252965e1368f2770d69fcb7ded', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650304', NULL);
INSERT INTO `sys_role_permission` VALUES ('df4bebeed99370d783d51d925d384f6a', 'f6817f48af4fb3af11b9e8bf182f618b', '09d96874255ebc707b59db8ff6ce97c7', NULL);
INSERT INTO `sys_role_permission` VALUES ('df77a52b2a36245fadd2550ebb74f6cc', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650109', NULL);
INSERT INTO `sys_role_permission` VALUES ('e027109eea413786336bbb20baec921a', 'f6817f48af4fb3af11b9e8bf182f618b', 'b1cb0a3fedf7ed0e4653cb5a229837ee', NULL);
INSERT INTO `sys_role_permission` VALUES ('e1273ba913e17c999a19a43439cc189a', 'f6817f48af4fb3af11b9e8bf182f618b', 'd5a29a5bc5bc9cc79a627c4dc154d6dd', NULL);
INSERT INTO `sys_role_permission` VALUES ('e1ba40c03d7a453ef6dc3a851995f1a0', 'f6817f48af4fb3af11b9e8bf182f618b', 'a7c5de6e681677997a8c835e35d12c5d', NULL);
INSERT INTO `sys_role_permission` VALUES ('e1f746ce708eb079de2d7998d27cc831', 'f6817f48af4fb3af11b9e8bf182f618b', 'be4b00ad263f0d061a7ec8679f18e5dd', NULL);
INSERT INTO `sys_role_permission` VALUES ('e33e196b07f0c2025cd314801cf075e4', 'f6817f48af4fb3af11b9e8bf182f618b', 'ef3a6f57f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('e48ed2394642f26c5a8eaad102b39e77', 'f6817f48af4fb3af11b9e8bf182f618b', '7136a81818440deb5031f036b47d1da6', NULL);
INSERT INTO `sys_role_permission` VALUES ('e4d695aaba3c44ea9e664d8045324886', 'f6817f48af4fb3af11b9e8bf182f618b', '0edcc70970d9cdecd068a8cdac980d24', NULL);
INSERT INTO `sys_role_permission` VALUES ('e5566da256187711a6948094d4a4774b', '42067dd7be032cf6daaa20fc0db5de70', '2a0587478a5c9c1a41504aaec77b8079', NULL);
INSERT INTO `sys_role_permission` VALUES ('e55b4621ec1c8ffa066ea0f0b29324b3', 'f6817f48af4fb3af11b9e8bf182f618b', '54faebabc95f11e9a5541866aea90sdc', NULL);
INSERT INTO `sys_role_permission` VALUES ('e578861cab9cab736b226c997fd1822c', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650306', NULL);
INSERT INTO `sys_role_permission` VALUES ('e58a3c3e9821ef3b5ff161e83cbdb0a2', 'f6817f48af4fb3af11b9e8bf182f618b', '65930947a789154ae614b5736b104fed', NULL);
INSERT INTO `sys_role_permission` VALUES ('e5dab7832dbeefdbe19b882f937f5f95', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315335', NULL);
INSERT INTO `sys_role_permission` VALUES ('e65baf1c3961022685d8b977023bbca4', 'f6817f48af4fb3af11b9e8bf182f618b', '542bdc3dc96011e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('e69332cf407fca87407c455a231796f0', 'f6817f48af4fb3af11b9e8bf182f618b', '51b06d1af57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('e6bfb891ccbe4c927260f158c2b88277', 'f6817f48af4fb3af11b9e8bf182f618b', '45e6f92a1c9925e65c0b4cfa78c8ad71', NULL);
INSERT INTO `sys_role_permission` VALUES ('e6e73fcefb319bd6ed42efd7b40c3145', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072882', NULL);
INSERT INTO `sys_role_permission` VALUES ('e6fa6d52a80be0728cae51f432b4f9e7', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650305', NULL);
INSERT INTO `sys_role_permission` VALUES ('e72d3c5e175dd3b364646a9542bc6aa5', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650095', NULL);
INSERT INTO `sys_role_permission` VALUES ('e8acbda6eeb5b8e516fe05bd02dd5f6a', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315328', NULL);
INSERT INTO `sys_role_permission` VALUES ('e9d15f8ee507484e2fadf8bdb75ac877', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650133', NULL);
INSERT INTO `sys_role_permission` VALUES ('e9e3a898a157614829f60211c20ca7a1', '42067dd7be032cf6daaa20fc0db5de70', '20bac7164e0984ce890111b3220f34d5', NULL);
INSERT INTO `sys_role_permission` VALUES ('ea3cc0938ba39f6c15c7a361cb8f8dc5', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650118', NULL);
INSERT INTO `sys_role_permission` VALUES ('ea7d8f6affa7c290a1d38570ad44edad', 'f6817f48af4fb3af11b9e8bf182f618b', 'bd99008ee81efc336ef740c17e94422b', NULL);
INSERT INTO `sys_role_permission` VALUES ('ec0197cad3473a4acb52d5d57bfdbf59', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315329', NULL);
INSERT INTO `sys_role_permission` VALUES ('ec1501597aff55502e2644ca7a3911e8', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072849', NULL);
INSERT INTO `sys_role_permission` VALUES ('ec3fc7864c563e230d5fb17303f3c13c', 'f6817f48af4fb3af11b9e8bf182f618b', '00480b0f1ac338d1e79e49092be3ddf5', NULL);
INSERT INTO `sys_role_permission` VALUES ('ecdd72fe694e6bba9c1d9fc925ee79de', 'f6817f48af4fb3af11b9e8bf182f618b', '45c966826eeff4c99b8f8ebfe74511fc', NULL);
INSERT INTO `sys_role_permission` VALUES ('ed1d9de105dac206e0f83587985e3f52', 'f6817f48af4fb3af11b9e8bf182f618b', '9c668a89347fbf6df9850ca577d2fe78', NULL);
INSERT INTO `sys_role_permission` VALUES ('ed8df8b1ec03e5cc8683c32d11a09f63', 'f6817f48af4fb3af11b9e8bf182f618b', '46d9d0fea03e3e96dc33feea92d77009', NULL);
INSERT INTO `sys_role_permission` VALUES ('ed958e70ea7011f1823500ffa02a8b12', '2126325068479787009', '2002028810124587009', NULL);
INSERT INTO `sys_role_permission` VALUES ('ed958f2cea7011f1823500ffa02a8b12', '2126325068479787009', '0a0d6e95026990fbdd6b20454778292c', NULL);
INSERT INTO `sys_role_permission` VALUES ('eda48904568355fd4a7742c0216dc084', 'f6817f48af4fb3af11b9e8bf182f618b', 'c992862b14d0b16b234ed972ea4389d5', NULL);
INSERT INTO `sys_role_permission` VALUES ('edc8646279467e17fd77e92cedbf159c', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315345', NULL);
INSERT INTO `sys_role_permission` VALUES ('ede1fbb06de2efed76d9e0050c4cc6b8', 'f6817f48af4fb3af11b9e8bf182f618b', '83781e1f248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('ee198298e6eb6bf3e96455fbfbe53e7e', 'f6817f48af4fb3af11b9e8bf182f618b', '621c32807c8b371ac36bcdad7a27a023', NULL);
INSERT INTO `sys_role_permission` VALUES ('eea3bd030ed29f8490ea607efabfa60a', '42067dd7be032cf6daaa20fc0db5de70', '472a6e7eff7092400b0000cf28b3a5d8', NULL);
INSERT INTO `sys_role_permission` VALUES ('eef906dd144e0c336c736fca01548a36', 'f6817f48af4fb3af11b9e8bf182f618b', '373c10785ce9e220f6b2e51f1f2b48db', NULL);
INSERT INTO `sys_role_permission` VALUES ('ef2b94c692fc64cb4c6735328aab7e14', 'f6817f48af4fb3af11b9e8bf182f618b', 'b3aaf7dda40f294a1b41d3620d1a1cd2', NULL);
INSERT INTO `sys_role_permission` VALUES ('ef5910cc0d9340f330447891461b46a6', 'f6817f48af4fb3af11b9e8bf182f618b', '9274e0c5f57511e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('ef7417a0dd642166c71350208b93ff94', 'f6817f48af4fb3af11b9e8bf182f618b', '84de96541c5b148d4bff5a4d1db3d96f', NULL);
INSERT INTO `sys_role_permission` VALUES ('f02e0af203d345508f5c81d00caacd13', 'f6817f48af4fb3af11b9e8bf182f618b', '993429648b5d920db68ddad714f0843c', NULL);
INSERT INTO `sys_role_permission` VALUES ('f0497124648298cbac224234e380417d', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650310', NULL);
INSERT INTO `sys_role_permission` VALUES ('f190dcbabe3d7bd372f90a6697863127', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315330', NULL);
INSERT INTO `sys_role_permission` VALUES ('f1d6fe6f6a3b68615ac60c675d353c7a', 'f6817f48af4fb3af11b9e8bf182f618b', '89c9d8bff57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('f2042e5e0d8f5cb3c6d402176ac223ea', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072847', NULL);
INSERT INTO `sys_role_permission` VALUES ('f2067374f21f949e2094f881456bab4a', 'f6817f48af4fb3af11b9e8bf182f618b', '26240996048109570', NULL);
INSERT INTO `sys_role_permission` VALUES ('f237a0264d743bc6f8e5fbd12130b1f8', 'f6817f48af4fb3af11b9e8bf182f618b', '192', NULL);
INSERT INTO `sys_role_permission` VALUES ('f24f5bf1d3387ad914a66396af913bf8', 'f6817f48af4fb3af11b9e8bf182f618b', '9297d72823f360aa0455f9d85b187e42', NULL);
INSERT INTO `sys_role_permission` VALUES ('f291f11981a77f4401d5c29dd5a5a31a', '42067dd7be032cf6daaa20fc0db5de70', '209099ec5cfdf3527e56d1e251b73246', NULL);
INSERT INTO `sys_role_permission` VALUES ('f2db34d3eae164b928ab89dba10090da', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315341', NULL);
INSERT INTO `sys_role_permission` VALUES ('f36f4d8f53eb115350ccb34e9eb2fe5d', 'f6817f48af4fb3af11b9e8bf182f618b', '5070405470712315333', NULL);
INSERT INTO `sys_role_permission` VALUES ('f385fd544184411fef65dd6110e665ed', 'f6817f48af4fb3af11b9e8bf182f618b', '9ab7476ce4b94962d05aed1d41911b80', NULL);
INSERT INTO `sys_role_permission` VALUES ('f39011e16c718080d55a9a925ac78569', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650117', NULL);
INSERT INTO `sys_role_permission` VALUES ('f3d39da8182863e65516d7cdaae70962', 'f6817f48af4fb3af11b9e8bf182f618b', 'ec2280dd73924b918a99e03ebcbdf864', NULL);
INSERT INTO `sys_role_permission` VALUES ('f428563ccf0be2385890b5485d5ffccd', 'f6817f48af4fb3af11b9e8bf182f618b', '285665195cc31c4800c4d3dcb77e3b4e', NULL);
INSERT INTO `sys_role_permission` VALUES ('f5ffe31f9faf50e4d06396a5669e5fdf', 'f6817f48af4fb3af11b9e8bf182f618b', '533362d0552b7e6eb24a9844346980df', NULL);
INSERT INTO `sys_role_permission` VALUES ('f6854ebbdb65cb0281faaa207fe87611', 'f6817f48af4fb3af11b9e8bf182f618b', '7fb0820cc2515e38dc9ac264de3728b2', NULL);
INSERT INTO `sys_role_permission` VALUES ('f760bfbc2af888f0d779b47f3ca163eb', 'f6817f48af4fb3af11b9e8bf182f618b', '83839a65248811ebac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('f78b5ad467d38b7663347a07dce54427', 'f6817f48af4fb3af11b9e8bf182f618b', '89c95fb1f57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('f7f4be517336f4c02bcdfcbe39e2466b', '42067dd7be032cf6daaa20fc0db5de70', '5a2a5bae86e51d6e1a5cab23b5288f6f', NULL);
INSERT INTO `sys_role_permission` VALUES ('f887e94af6a3a875da5ce88e9a2d1412', 'f6817f48af4fb3af11b9e8bf182f618b', '99e7b623d43c822a5c5da691afc3daa2', NULL);
INSERT INTO `sys_role_permission` VALUES ('f8d40b95dcc2bcd2a0721d1319ee036d', 'f6817f48af4fb3af11b9e8bf182f618b', '2b97725bf57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('f9373222575f3e1cd0f689e07dec3198', 'f6817f48af4fb3af11b9e8bf182f618b', '9502685863ab87f0ad1134142788a385', NULL);
INSERT INTO `sys_role_permission` VALUES ('f9afa81db5a68f144421142d516c9b7f', 'f6817f48af4fb3af11b9e8bf182f618b', '8501b65eb8371226a9b4b31c5ea2a5f0', NULL);
INSERT INTO `sys_role_permission` VALUES ('f9ce0b6c9661cc0dd29f7dd9d5a5bfa2', 'f6817f48af4fb3af11b9e8bf182f618b', '164', NULL);
INSERT INTO `sys_role_permission` VALUES ('fa78ab611322f370f6d6f300a0ae1bb1', 'f6817f48af4fb3af11b9e8bf182f618b', 'e2c53f79a203307d85f07dbfb40c8d21', NULL);
INSERT INTO `sys_role_permission` VALUES ('faf438d90b43b54451fa0faf1047cd60', 'f6817f48af4fb3af11b9e8bf182f618b', '042fcdfa0ec300cd7ae0094df617f947', NULL);
INSERT INTO `sys_role_permission` VALUES ('fb7198e784f96e197cd3c2f669adc879', 'f6817f48af4fb3af11b9e8bf182f618b', '26309744683650300', NULL);
INSERT INTO `sys_role_permission` VALUES ('fbfd2b314459d0e7c1ccd15ab36055b4', 'f6817f48af4fb3af11b9e8bf182f618b', '54fbbf24c95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('fc0e70f83455830ecd247fe986dadcc0', 'f6817f48af4fb3af11b9e8bf182f618b', '51b0a58cf57611e98ecb1866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('fe2304f3a9dcfce3df1311e8af2dcb2c', 'f6817f48af4fb3af11b9e8bf182f618b', '60ba325f0f6b11eaac9e7cd30ae43888', NULL);
INSERT INTO `sys_role_permission` VALUES ('ff0aa7195d7c6752f50d38cd896b6d2e', 'f6817f48af4fb3af11b9e8bf182f618b', '54fc60ddc95f11e9a5541866daea903c', NULL);
INSERT INTO `sys_role_permission` VALUES ('ff4e5aefc89e910ed5eda1d3bb886b3d', 'f6817f48af4fb3af11b9e8bf182f618b', '26398150814072846', NULL);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录账号',
  `realname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `salt` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'md5密码盐',
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `birthday` datetime NULL DEFAULT NULL COMMENT '生日',
  `sex` int NULL DEFAULT NULL COMMENT '性别（1：男 2：女）',
  `email` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电子邮件',
  `phone` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
  `org_code` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '部门code',
  `status` int NULL DEFAULT NULL COMMENT '状态(1：正常  2：冻结 ）',
  `del_flag` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '删除状态（0，正常，1已删除）',
  `sign_mobile` int NULL DEFAULT NULL COMMENT '手持端是否可以登录（0：否 1：是）',
  `created_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `created` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `last_upd_by` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `last_upd` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `signature` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '签名',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `index_user_name`(`username` ASC) USING BTREE,
  INDEX `index_user_status`(`status` ASC) USING BTREE,
  INDEX `index_user_del_flag`(`del_flag` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES ('2000023758203748351', 'admin', '管理员', 'cf2d4bbf11944ae5', 'K7p11bSF', NULL, '2025-12-13 00:00:00', 1, '17796706221@163.com', '17796706221', NULL, 1, '0', NULL, 'admin', '2021-04-30 11:17:00', 'admin', '2026-11-28 19:58:18', 'VLBR75umb7aOvOUBiV4quNVSez/t4hCtAM+VafzN0husmZhzJ+JixInRJVagbHEHu4wVh28ht99k/cnGsLewvQ==');
INSERT INTO `sys_user` VALUES ('2131188766449049602', 'zhouqingwei', 'zhouqingwei', '0a43366e97bb79e43979e096d9c195b9', 'Lb2RKqpO', NULL, '1999-08-04 00:00:00', 1, 'zqingwei99@gmail.com', '15234094512', NULL, 1, '0', NULL, 'admin', '2026-12-11 08:46:12', NULL, NULL, 'liFNlQXewiEoJo2NRY87WbQe0WJQulPAH6FbgS4IV76kmrwf+AMJqwRRN7iUnialCz/njHz/ZQnAWRBi1DVmGQ==');
INSERT INTO `sys_user` VALUES ('2131189364028317698', '123', '231', '140f287589686a8a', 'gdQew5SG', NULL, NULL, NULL, NULL, NULL, NULL, 1, '1', NULL, 'admin', '2026-12-11 08:48:35', NULL, NULL, 'Vmg4slIItCfAmrUbiqh/ol5w+DtbLglGg8LjXzD5FPYfj2yxoJFEburqD7mk5OkfxGkkGftOECYDTfDZ5GnAJg==');

-- ----------------------------
-- Table structure for sys_user_depart
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_depart`;
CREATE TABLE `sys_user_depart`  (
  `ID` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'id',
  `user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  `dep_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '部门id',
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `index_depart_groupk_userid`(`user_id` ASC) USING BTREE,
  INDEX `index_depart_groupkorgid`(`dep_id` ASC) USING BTREE,
  INDEX `index_depart_groupk_uidanddid`(`user_id` ASC, `dep_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_depart
-- ----------------------------

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键id',
  `user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  `role_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index2_groupuu_user_id`(`user_id` ASC) USING BTREE,
  INDEX `index2_groupuu_ole_id`(`role_id` ASC) USING BTREE,
  INDEX `index2_groupuu_useridandroleid`(`user_id` ASC, `role_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES ('1986112700000000004', '1986112700000000001', '1986112700000000003');
INSERT INTO `sys_user_role` VALUES ('1986112700000000005', '1986112700000000002', '1986112700000000003');
INSERT INTO `sys_user_role` VALUES ('88932eef25aeb1a628df222bbaa40dba', '2000023758203748351', 'f6817f48af4fb3af11b9e8bf182f618b');
INSERT INTO `sys_user_role` VALUES ('2126325384923246594', '2126325384923246593', '2126325068479787009');
INSERT INTO `sys_user_role` VALUES ('2131188766520352770', '2131188766449049602', '2126325068479787009');
INSERT INTO `sys_user_role` VALUES ('2131189364028317699', '2131189364028317698', '2126325068479787009');

-- ----------------------------
-- Table structure for television_category
-- ----------------------------
DROP TABLE IF EXISTS `television_category`;
CREATE TABLE `television_category`  (
  `id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created` datetime NOT NULL COMMENT '创建时间',
  `last_upd` datetime NOT NULL COMMENT '修改时间',
  `created_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者ID',
  `last_upd_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改者ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '观影分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of television_category
-- ----------------------------
INSERT INTO `television_category` VALUES ('3ad1f2b1ccd70d5dbd7', '英美剧', 20, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('4c5b664ae77a95cb0e8', '动画', 50, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('54d88511cf9b2ba651e', '日剧', 40, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('59b00ddde3ef175a0b8', '电影', 60, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('767ae36ebc801a7637c', '纪录片', 70, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('a1cc8b7aea72cb48cbb', '国产剧', 10, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('d61df20c816dc8b04ef', '德剧', 80, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_category` VALUES ('e44fbf04fd8b6188b83', '韩剧', 30, NULL, '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');

-- ----------------------------
-- Table structure for television_record
-- ----------------------------
DROP TABLE IF EXISTS `television_record`;
CREATE TABLE `television_record`  (
  `id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键ID',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '剧名',
  `episode` int NULL DEFAULT 0 COMMENT '集数',
  `watch_status` int NOT NULL DEFAULT 0 COMMENT '观看状态：0-未开始，1-正在追，2-已结束',
  `rating` decimal(3, 1) NULL DEFAULT NULL COMMENT '评分(1-10分，带有一位小数点)',
  `category_id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类ID',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始观看时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束观看时间',
  `remark` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created` datetime NOT NULL COMMENT '创建时间',
  `last_upd` datetime NOT NULL COMMENT '修改时间',
  `created_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者ID',
  `last_upd_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改者ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_name`(`name` ASC) USING BTREE,
  INDEX `idx_watch_status`(`watch_status` ASC) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_start_time`(`start_time` ASC) USING BTREE,
  INDEX `idx_end_time`(`end_time` ASC) USING BTREE,
  INDEX `idx_created_by`(`created_by` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '追剧记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of television_record
-- ----------------------------
INSERT INTO `television_record` VALUES ('023102960339240e581', '泰坦尼克号', 1, 0, 9.0, '59b00ddde3ef175a0b8', NULL, NULL, '1997年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 19:07:02', '2026-12-12 19:46:58', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('03a37c50718c583400b', '新生', 10, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2024年 · 优酷 · https://v.youku.com/video?s=addde89044c9491a92f7', '2026-12-12 19:07:02', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('1bb90cfb76f10fd440c', '泪之女王', 16, 2, NULL, 'e44fbf04fd8b6188b83', '2026-12-08 19:46:23', '2026-12-18 19:46:42', '2024年 · Netflix · https://www.netflix.com/tudum/queen-of-tears', '2026-12-12 18:59:26', '2026-12-12 19:46:45', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('2b17c315cd1ee01dc39', '疯狂动物城', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2016年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('2be4361ecbc36cb3ab8', '肖申克的救赎', 1, 1, NULL, '59b00ddde3ef175a0b8', '2026-12-12 19:08:11', '2026-12-12 19:18:50', '1994年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:18:51', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('2dccb9338a9e1c51759', '你是我的荣耀', 32, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2021年 · 腾讯视频 WeTV · https://wetv.vip/zh-cn/play/u37kgfnfzs73kiu', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('3160e4c940e0a84dfb9', '暗黑 第一季', 10, 0, NULL, 'd61df20c816dc8b04ef', NULL, NULL, '2017年 · Netflix · https://www.netflix.com/title/80100172', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('33bfd5c27393e26d973', '我的阿勒泰', 8, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2024年 · 爱奇艺 · https://www.iqiyi.com/v_lx3ok0c6fc.html', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('3826a9b9c0ac4f2e271', '地球脉动 第二季', 6, 0, NULL, '767ae36ebc801a7637c', NULL, NULL, '2016年 · BBC Earth · https://www.bbcearth.com/shows/planet-earth-ii', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('48ce72ababf89ef7d5a', '我在他乡挺好的', 12, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2021年 · 芒果TV · https://www.mgtv.com/h/362723.html', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('4bf6fe9f612f739c237', '楚门的世界', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '1998年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('57d7bcef3d12ca7400b', '星际穿越', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2014年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('58aff12bb1422544444', '千与千寻', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2001年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('69b6ef4890b0d9a696b', '苦尽柑来遇见你', 16, 0, NULL, 'e44fbf04fd8b6188b83', NULL, NULL, '2025年 · Netflix · https://www.netflix.com/sg-zh/title/81681535', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('69bed73d97d230c56be', '警察荣誉', 38, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2022年 · 爱奇艺 · https://www.iqiyi.com/lib/m_6558207158713414.html', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('73d9bfe985c7cc4b5d1', '辛德勒的名单', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '1993年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('7b87061d891be62537c', '机器人总动员', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2008年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('7e4c7f096559cbb1cbd', '弥留之国的爱丽丝 第一季', 8, 0, NULL, '54d88511cf9b2ba651e', NULL, NULL, '2020年 · Netflix · https://www.netflix.com/title/80200575', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('7f4c95e26de9072d075', '无间道', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2002年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('7f4eb9a272049de1efe', '工作细胞 第一季', 14, 0, NULL, '4c5b664ae77a95cb0e8', NULL, NULL, '2018年 · 哔哩哔哩（含特别篇） · https://www.bilibili.com/bangumi/play/ep232465', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('81bc85d4e1b29b2d02c', '雾山五行', 7, 0, NULL, '4c5b664ae77a95cb0e8', NULL, NULL, '2020年 · 哔哩哔哩（全篇合计） · https://www.bilibili.com/bangumi/play/ss33323', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('8334007bdfdd1d98d65', '灵笼 第二季', 12, 0, NULL, '4c5b664ae77a95cb0e8', NULL, NULL, '2025年 · 哔哩哔哩 · https://www.bilibili.com/bangumi/play/ep813112', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('9122aa108068f407ce8', '舌尖上的中国 第一季', 7, 0, NULL, '767ae36ebc801a7637c', NULL, NULL, '2012年 · 央视网 · https://tv.cctv.com/2017/01/19/VIDAtIyRXSWBaJGZ1itGdZFE170119.shtml', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('9804680aeae4b358954', '羊毛战记 第一季', 10, 0, NULL, '3ad1f2b1ccd70d5dbd7', NULL, NULL, '2023年 · Apple TV · https://tv.apple.com/us/episode/outside/umc.cmc.45e23gxb68hveg0fh1g7ztk0i?showId=umc.cmc.3yksgc857px0k0rqe5zd4jice', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('9989fa2c2a07327530c', '我们的星球 第一季', 8, 0, NULL, '767ae36ebc801a7637c', NULL, NULL, '2019年 · Netflix · https://www.netflix.com/title/80049832', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('9d1320bcd9f91f7330a', '放牛班的春天', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2004年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('a25ce72a9f5c1af6c8d', '辉夜大小姐想让我告白 第一季', 12, 0, NULL, '4c5b664ae77a95cb0e8', NULL, NULL, '2019年 · 哔哩哔哩 · https://www.bilibili.com/bangumi/play/ep259781', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('a5dbbe06cc14d6969ac', '时光代理人 第一季', 12, 0, NULL, '4c5b664ae77a95cb0e8', NULL, NULL, '2021年 · 哔哩哔哩（含番外） · https://www.bilibili.com/bangumi/play/ss35220', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('a690174657e8cccca79', '流人 第一季', 6, 0, NULL, '3ad1f2b1ccd70d5dbd7', NULL, NULL, '2022年 · Apple TV · https://tv.apple.com/gb/episode/follies/umc.cmc.4bjo748dolp8g7tiuhe93jw54?showId=umc.cmc.2szz3fdt71tl1ulnbp8utgq5o', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('aebf3d8380e2848622b', '星期三 第一季', 8, 0, NULL, '3ad1f2b1ccd70d5dbd7', NULL, NULL, '2022年 · Netflix · https://www.netflix.com/tudum/wednesday', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('af9fee420c212e46a7f', '航拍中国 第一季', 6, 0, NULL, '767ae36ebc801a7637c', NULL, NULL, '2017年 · 央视网 · https://tv.cctv.com/2023/07/12/VIDAciwuya4VL1KC7HosOrC1230712.shtml', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('beb2aa9a0cc6f6b2c30', '莲花楼', 40, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2023年 · 爱奇艺 · https://www.iqiyi.com/v_25ltrdm1rl8.html', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('cd35194febf0149e014', '棋魂', 36, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2020年 · 爱奇艺 · https://www.iqiyi.com/a_1cmg22yqts9.html', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('d21eb71fd7064277bd9', '中国奇谭', 8, 0, NULL, '4c5b664ae77a95cb0e8', NULL, NULL, '2023年 · 哔哩哔哩 · https://www.bilibili.com/bangumi/play/ep706666', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('df3097a40e3bd92574e', '梦华录', 40, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2022年 · 腾讯视频 WeTV · https://wetv.vip/zh-cn/play/o5fcepqss9muv1v', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('dffb5a797439d6a69d5', '边水往事', 21, 0, NULL, 'a1cc8b7aea72cb48cbb', NULL, NULL, '2024年 · 优酷 · https://v.youku.com/v_show/id_XNjQyMDc1NzkxMg%3D%3D?s=dece837b948642578ab1', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('e3886eb9473c9a9ea67', '霸王别姬', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '1993年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('e4bc2043847ee593194', '盗梦空间', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2010年 · 豆瓣电影 · https://movie.douban.com/top250', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('e91e525dd3d3f82c7c8', 'First Love 初恋', 9, 0, NULL, '54d88511cf9b2ba651e', NULL, NULL, '2022年 · Netflix · https://www.netflix.com/jp/title/81137509', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('eed659c0bf8b9a927a6', '让子弹飞', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2010年 · 豆瓣电影 · https://movie.douban.com/top250?start=25', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('f964a29b2aeb714bef6', '足球教练 第一季', 10, 0, NULL, '3ad1f2b1ccd70d5dbd7', NULL, NULL, '2020年 · Apple TV · https://tv.apple.com/us/episode/the-hope-that-kills-you/umc.cmc.58hq6ewsq55y7i28rz2l9mqwv?showId=umc.cmc.vtoh0mn0xn7t3c643xqonfzy', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record` VALUES ('fea3fc4f5e4c2dad119', '我不是药神', 1, 0, NULL, '59b00ddde3ef175a0b8', NULL, NULL, '2018年 · 豆瓣电影 · https://movie.douban.com/top250?start=25', '2026-12-12 18:59:26', '2026-12-12 19:07:02', '2000023758203748351', '2000023758203748351');

-- ----------------------------
-- Table structure for television_record_tag
-- ----------------------------
DROP TABLE IF EXISTS `television_record_tag`;
CREATE TABLE `television_record_tag`  (
  `id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键ID',
  `record_id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '追剧记录ID',
  `tag_id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标签ID',
  `created` datetime NOT NULL COMMENT '创建时间',
  `last_upd` datetime NOT NULL COMMENT '修改时间',
  `created_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者ID',
  `last_upd_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改者ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_record_tag`(`record_id` ASC, `tag_id` ASC) USING BTREE,
  INDEX `idx_record_id`(`record_id` ASC) USING BTREE,
  INDEX `idx_tag_id`(`tag_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '追剧记录标签关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of television_record_tag
-- ----------------------------
INSERT INTO `television_record_tag` VALUES ('00f17b28da7cc93ba63', '9989fa2c2a07327530c', '2ae5b783a484678338f', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('024980c4ec4ae71e47c', 'd21eb71fd7064277bd9', 'ca6ef14d9a7c1346450', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('03ce62d4c29ade57fa6', '9d1320bcd9f91f7330a', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('05f42216a206906628b', 'd21eb71fd7064277bd9', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('0701bf74eb7a7c147c7', '03a37c50718c583400b', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('0a94810c812e7222bf3', '2dccb9338a9e1c51759', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('0c33b0f313ee7f42541', '81bc85d4e1b29b2d02c', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('0f9c87ee702a6962c9d', 'eed659c0bf8b9a927a6', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('0fd060594b9267d02c3', '81bc85d4e1b29b2d02c', 'cfd7e39444419980209', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('102ccd3c74de2a6a2a5', '58aff12bb1422544444', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('10838cce862ecaeb166', 'e4bc2043847ee593194', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('13443c35c52955f6e3e', '69bed73d97d230c56be', '8fa6eb2af92239c62ac', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('170e3f467fae82901a8', '7f4c95e26de9072d075', 'cadeafdc93c9e0bbd9a', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('17f836b6dc459510bd1', '4bf6fe9f612f739c237', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('1986112700000003080', '1986112700000002080', '1986112700000000324', '2026-08-27 08:00:00', '2026-08-27 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003081', '1986112700000002081', '1986112700000000344', '2026-08-26 08:00:00', '2026-08-26 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003082', '1986112700000002082', '1986112700000000324', '2026-08-25 08:00:00', '2026-09-02 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003083', '1986112700000002083', '1986112700000000344', '2026-08-24 08:00:00', '2026-09-01 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003084', '1986112700000002084', '1986112700000000324', '2026-08-23 08:00:00', '2026-08-31 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003085', '1986112700000002085', '1986112700000000344', '2026-08-22 08:00:00', '2026-08-22 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003086', '1986112700000002086', '1986112700000000324', '2026-08-21 08:00:00', '2026-08-21 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003087', '1986112700000002087', '1986112700000000344', '2026-08-20 08:00:00', '2026-08-28 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003088', '1986112700000002088', '1986112700000000324', '2026-08-19 08:00:00', '2026-08-27 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003089', '1986112700000002089', '1986112700000000344', '2026-08-18 08:00:00', '2026-08-26 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003090', '1986112700000002090', '1986112700000000324', '2026-08-17 08:00:00', '2026-08-17 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003091', '1986112700000002091', '1986112700000000344', '2026-08-16 08:00:00', '2026-08-16 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003092', '1986112700000002092', '1986112700000000324', '2026-08-15 08:00:00', '2026-08-23 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003093', '1986112700000002093', '1986112700000000344', '2026-08-14 08:00:00', '2026-08-22 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003094', '1986112700000002094', '1986112700000000324', '2026-08-13 08:00:00', '2026-08-21 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003095', '1986112700000002095', '1986112700000000344', '2026-08-12 08:00:00', '2026-08-12 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003096', '1986112700000002096', '1986112700000000324', '2026-08-11 08:00:00', '2026-08-11 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003097', '1986112700000002097', '1986112700000000344', '2026-08-10 08:00:00', '2026-08-18 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1986112700000003098', '1986112700000002098', '1986112700000000324', '2026-08-09 08:00:00', '2026-08-17 08:00:00', '1986112700000000001', '1986112700000000001');
INSERT INTO `television_record_tag` VALUES ('1986112700000003099', '1986112700000002099', '1986112700000000344', '2026-08-08 08:00:00', '2026-08-16 08:00:00', '1986112700000000002', '1986112700000000002');
INSERT INTO `television_record_tag` VALUES ('1cee5a669e3444b0bdb', '4bf6fe9f612f739c237', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('1d731ef826631ac8c78', '8334007bdfdd1d98d65', 'cfd7e39444419980209', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131710365061324801', '2be4361ecbc36cb3ab8', '30b68e343c76243ab4e', '2026-12-12 19:18:51', '2026-12-12 19:18:51', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131710365061324802', '2be4361ecbc36cb3ab8', 'cadeafdc93c9e0bbd9a', '2026-12-12 19:18:51', '2026-12-12 19:18:51', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131710365061324803', '2be4361ecbc36cb3ab8', 'fb178a5b9a195d8ffc4', '2026-12-12 19:18:51', '2026-12-12 19:18:51', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131717386691125250', '1bb90cfb76f10fd440c', '948f3342e4a6ecd9a99', '2026-12-12 19:46:45', '2026-12-12 19:46:45', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131717386691125251', '1bb90cfb76f10fd440c', 'fcd1457d765e1928dd4', '2026-12-12 19:46:45', '2026-12-12 19:46:45', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131717439237365761', '023102960339240e581', '30b68e343c76243ab4e', '2026-12-12 19:46:58', '2026-12-12 19:46:58', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131717439237365762', '023102960339240e581', 'aa1b127eb2fc7c22537', '2026-12-12 19:46:58', '2026-12-12 19:46:58', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131717439237365763', '023102960339240e581', 'fb178a5b9a195d8ffc4', '2026-12-12 19:46:58', '2026-12-12 19:46:58', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2131717439300280322', '023102960339240e581', 'fcd1457d765e1928dd4', '2026-12-12 19:46:58', '2026-12-12 19:46:58', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2220fa890953ab6fad4', 'cd35194febf0149e014', 'd9ac46a2fccddc62291', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('28bbecce1d911c3478b', '73d9bfe985c7cc4b5d1', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('299f8c80e37263adf70', '2b17c315cd1ee01dc39', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2b46fd7e33e830eb207', '57d7bcef3d12ca7400b', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2bdc47648e860b3e525', '8334007bdfdd1d98d65', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('2e0bc54cdaa5b384e52', '81bc85d4e1b29b2d02c', 'ca6ef14d9a7c1346450', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('30e9ed04da8c92c0711', 'a690174657e8cccca79', '76fdfcda85fbea77f46', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('318843b0135d8699c8a', 'fea3fc4f5e4c2dad119', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('377c13ad932590be2ff', '7f4c95e26de9072d075', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('3b8aae22b5776b57ecf', '9d1320bcd9f91f7330a', '5fe6a10c4aaf816e80d', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('3d3690ba136c019519c', '2b17c315cd1ee01dc39', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('3d4c2cefa5a6a3a2750', 'af9fee420c212e46a7f', '2ae5b783a484678338f', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('4089cdfe75e8906ab5e', '8334007bdfdd1d98d65', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('4467504fcf0b5d0e147', '9122aa108068f407ce8', 'e5a3838f4984b69d6b2', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('452b1edc306073c1351', '69b6ef4890b0d9a696b', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('46403404b5c63a545a0', 'dffb5a797439d6a69d5', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('47a64a2e2c76bd4523e', 'fea3fc4f5e4c2dad119', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('4d9a05609d17534df79', '2b17c315cd1ee01dc39', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('53240d410cc99ddaa1f', 'a25ce72a9f5c1af6c8d', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('564d781eb91d065e51d', 'a690174657e8cccca79', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('5a6fe61396012a571b2', '4bf6fe9f612f739c237', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('5afb6bec6e79a8ce873', 'df3097a40e3bd92574e', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('5d352496f0bf42d04cb', 'aebf3d8380e2848622b', 'ca6ef14d9a7c1346450', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('5d42630185f00cd3d5a', '7f4eb9a272049de1efe', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('65bb9f4c0851d313a5c', '48ce72ababf89ef7d5a', '8fa6eb2af92239c62ac', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('65cc290226c5e1087df', 'a5dbbe06cc14d6969ac', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('65dee79e30ced7e8eea', 'a25ce72a9f5c1af6c8d', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('6723555a99c05d95d65', 'aebf3d8380e2848622b', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('6afd70b2521088e6fee', 'df3097a40e3bd92574e', '6ce2d3fa9c6da6f18b5', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('6e9c8e040497a576c57', 'e3886eb9473c9a9ea67', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('7207e373c734f13525c', '7e4c7f096559cbb1cbd', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('72ca91413f2e698837e', 'af9fee420c212e46a7f', '5a2fd538ec6ee0127f9', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('7386875ceab73546345', 'beb2aa9a0cc6f6b2c30', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('73c4249fce9511b2e08', '9804680aeae4b358954', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('74e0d6e787f391693bf', 'cd35194febf0149e014', 'ca6ef14d9a7c1346450', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('770d8c667a7697126dc', 'e3886eb9473c9a9ea67', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('7774d278165bcb19b21', '58aff12bb1422544444', 'ca6ef14d9a7c1346450', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('79554e2f017fe9ede0f', 'beb2aa9a0cc6f6b2c30', '1f778988b274461359b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('809bf44e60166dfe3b5', '7b87061d891be62537c', 'ae4156a87e44348511b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('877bf83fd5fd325d497', 'eed659c0bf8b9a927a6', 'de864368260c220659c', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('881af4c27afc58dfeb8', 'e4bc2043847ee593194', 'ae4156a87e44348511b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('8d51812483287a452aa', '33bfd5c27393e26d973', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('8e78969d4d01ceca1ce', '9804680aeae4b358954', 'ae4156a87e44348511b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('8f7d61a9e35b1120112', 'a25ce72a9f5c1af6c8d', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('936e01a8f8faea92700', '9122aa108068f407ce8', '5a2fd538ec6ee0127f9', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('93d72b36d5b9dc4d989', '7b87061d891be62537c', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('99fdd5be6959ae84f66', '73d9bfe985c7cc4b5d1', 'cd9b2c2cbe5cd85fe69', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('9d282768fff6ce39a44', '9804680aeae4b358954', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('a2d380da636afa455b8', '7f4eb9a272049de1efe', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('a46ab1181d7c60b6e4c', 'cd35194febf0149e014', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('a5d4e04f028fe7d3292', 'df3097a40e3bd92574e', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('ae2063e4acbab314745', 'f964a29b2aeb714bef6', 'd9ac46a2fccddc62291', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b145e71b207bcc00996', '58aff12bb1422544444', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b5d58363f1c44862788', '69bed73d97d230c56be', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b61a0699ca72487b2da', 'a5dbbe06cc14d6969ac', 'ca6ef14d9a7c1346450', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b6f67a0252d1cb52bc8', '69b6ef4890b0d9a696b', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b762d4c394b81265eab', 'e3886eb9473c9a9ea67', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b91eb8e0d7edb31989e', '58aff12bb1422544444', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b94831cb29e5e646458', 'eed659c0bf8b9a927a6', 'cfd7e39444419980209', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('b9c87d5f6662bccc2b8', '69b6ef4890b0d9a696b', '6ddd01405b7c9933a22', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('bb2bd749a7e6b1e6b00', '73d9bfe985c7cc4b5d1', '1fd95ac75cb638ba4e9', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('bc30a98aab4e6fc5391', 'e4bc2043847ee593194', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('c777ae7c921f5bbd8f1', '7f4c95e26de9072d075', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('c875be35ac9ff4c351c', '3826a9b9c0ac4f2e271', '2ae5b783a484678338f', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('c98a84fada2990c2b2e', 'fea3fc4f5e4c2dad119', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('cd75bed63995bb2ec94', '48ce72ababf89ef7d5a', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('ce2f07af9a9ff539534', 'a5dbbe06cc14d6969ac', '11d672ad00cd2c0fd18', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('ceda8ed3d0c2539f7ed', 'e4bc2043847ee593194', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('d0331ee56894bb97eec', '7e4c7f096559cbb1cbd', '76fdfcda85fbea77f46', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('d0c1cd73b844bdf6ea3', '7f4c95e26de9072d075', '76fdfcda85fbea77f46', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('d3ee723d786e640cc69', '7e4c7f096559cbb1cbd', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('d6420f6103a9a3caf7e', '57d7bcef3d12ca7400b', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('d8b851a7e71880ea0ac', 'beb2aa9a0cc6f6b2c30', '6ce2d3fa9c6da6f18b5', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('da045b90f1a5d8c5f8e', '57d7bcef3d12ca7400b', 'ae4156a87e44348511b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('da6fc1b25d44265b59a', '3826a9b9c0ac4f2e271', '5a2fd538ec6ee0127f9', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('dab59b6544e6bf4cf62', '57d7bcef3d12ca7400b', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e2ec4852d285d82e160', 'aebf3d8380e2848622b', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e4679dc9fea6987519f', 'eed659c0bf8b9a927a6', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e4c84012d4d9785aac7', '9989fa2c2a07327530c', '5a2fd538ec6ee0127f9', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e53844c818190ceef9d', 'eed659c0bf8b9a927a6', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e72c620e23fe31bc604', 'e91e525dd3d3f82c7c8', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e8581be9e8cf9d6f26c', 'e91e525dd3d3f82c7c8', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('e9462338dc530849278', '3160e4c940e0a84dfb9', '76fdfcda85fbea77f46', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('ebfd43248cc1a813da1', '33bfd5c27393e26d973', 'fcd1457d765e1928dd4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('ef459759af0f0c5aea2', '7b87061d891be62537c', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('ef7c2e6c24dedf9fe63', 'f964a29b2aeb714bef6', '948f3342e4a6ecd9a99', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f39006c970182246e0b', '73d9bfe985c7cc4b5d1', '30b68e343c76243ab4e', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f3e4277a3240fe8a855', '3160e4c940e0a84dfb9', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f4457a5d6a44446efbd', '7b87061d891be62537c', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f4a394aba6d2b637501', '2b17c315cd1ee01dc39', 'ae4156a87e44348511b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f61611ee81d37880c56', 'dffb5a797439d6a69d5', 'ae4156a87e44348511b', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f761e1ded293ef9ceab', 'e4bc2043847ee593194', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f831799bb48acb69e01', '03a37c50718c583400b', '687fc3cb4237aee7322', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('f9e48a92dbf5080599b', '3160e4c940e0a84dfb9', '4db1e4d0f622b07fcff', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_record_tag` VALUES ('fd9ac94feec7ca35764', '9d1320bcd9f91f7330a', 'fb178a5b9a195d8ffc4', '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');

-- ----------------------------
-- Table structure for television_tag
-- ----------------------------
DROP TABLE IF EXISTS `television_tag`;
CREATE TABLE `television_tag`  (
  `id` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标签名称',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created` datetime NOT NULL COMMENT '创建时间',
  `last_upd` datetime NOT NULL COMMENT '修改时间',
  `created_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者ID',
  `last_upd_by` varchar(19) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改者ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_tag_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '观影标签表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of television_tag
-- ----------------------------
INSERT INTO `television_tag` VALUES ('11d672ad00cd2c0fd18', '动画', 110, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('1f778988b274461359b', '武侠', 150, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('1fd95ac75cb638ba4e9', '战争', 170, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('2ae5b783a484678338f', '自然', 250, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('30b68e343c76243ab4e', '电影', 120, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('4db1e4d0f622b07fcff', '科幻', 80, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('5a2fd538ec6ee0127f9', '纪录片', 130, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('5fe6a10c4aaf816e80d', '音乐', 220, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('687fc3cb4237aee7322', '悬疑', 50, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('6ce2d3fa9c6da6f18b5', '古装', 140, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('6ddd01405b7c9933a22', '家庭', 210, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('76fdfcda85fbea77f46', '惊悚', 70, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('8fa6eb2af92239c62ac', '都市', 200, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('948f3342e4a6ecd9a99', '喜剧', 20, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('aa1b127eb2fc7c22537', '灾难', 180, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('ae4156a87e44348511b', '冒险', 100, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('ca6ef14d9a7c1346450', '奇幻', 90, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('cadeafdc93c9e0bbd9a', '犯罪', 60, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('cd9b2c2cbe5cd85fe69', '历史', 160, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('cfd7e39444419980209', '动作', 30, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('d9ac46a2fccddc62291', '运动', 230, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('de864368260c220659c', '西部', 190, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('e5a3838f4984b69d6b2', '美食', 240, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('fb178a5b9a195d8ffc4', '剧情', 10, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');
INSERT INTO `television_tag` VALUES ('fcd1457d765e1928dd4', '爱情', 40, NULL, '2026-12-12 18:59:26', '2026-12-12 18:59:26', '2000023758203748351', '2000023758203748351');

SET FOREIGN_KEY_CHECKS = 1;
