/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80100 (8.1.0)
 Source Host           : localhost:3306
 Source Schema         : beauty_salon_db

 Target Server Type    : MySQL
 Target Server Version : 80100 (8.1.0)
 File Encoding         : 65001

 Date: 06/03/2024 22:35:57
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bs_appraise
-- ----------------------------
DROP TABLE IF EXISTS `bs_appraise`;
CREATE TABLE `bs_appraise`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '2' COMMENT '类型 0评价 1回复 2留言',
  `parent_id` int NULL DEFAULT NULL COMMENT '父评价id',
  `user_id` bigint UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `order_id` bigint UNSIGNED NULL DEFAULT NULL COMMENT '订单id',
  `project_id` bigint UNSIGNED NULL DEFAULT NULL COMMENT '项目id',
  `score` int NULL DEFAULT 0 COMMENT '分数',
  `comment` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评论内容',
  `pics` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '评论图片',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `doctor_id` bigint NOT NULL DEFAULT 0 COMMENT '医师id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '评价表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bs_appraise
-- ----------------------------
INSERT INTO `bs_appraise` VALUES (1, '0', NULL, 2, 4, 3, 4, '特别好', NULL, '18888888888', '2024-03-05 00:58:26', '18888888888', '2024-03-05 00:58:26', '0', NULL, 3);
INSERT INTO `bs_appraise` VALUES (2, '0', NULL, 2, 7, 6, 5, '好好好好', NULL, '18888888888', '2024-03-05 14:55:09', '18888888888', '2024-03-05 14:55:09', '0', NULL, 6);
INSERT INTO `bs_appraise` VALUES (3, '2', NULL, 2, NULL, NULL, 0, '服务很好', NULL, '18888888888', '2024-03-05 15:38:52', '18888888888', '2024-03-05 15:38:52', '0', NULL, 3);
INSERT INTO `bs_appraise` VALUES (4, '2', 3, 3, NULL, NULL, 0, '谢谢', NULL, 'doctor1', '2024-03-05 17:41:05', 'doctor1', '2024-03-05 17:41:05', '0', NULL, 3);
INSERT INTO `bs_appraise` VALUES (5, '0', NULL, 2, 3, 3, 5, '很好', NULL, '18888888888', '2024-03-06 22:29:35', '18888888888', '2024-03-06 22:29:35', '0', NULL, 3);
INSERT INTO `bs_appraise` VALUES (6, '2', NULL, 2, NULL, NULL, 0, '哈哈姐姐家', NULL, '18888888888', '2024-03-06 22:30:07', '18888888888', '2024-03-06 22:30:07', '0', NULL, 6);
INSERT INTO `bs_appraise` VALUES (7, '2', 3, 3, NULL, NULL, 0, '123', NULL, 'doctor1', '2024-03-06 22:31:51', 'doctor1', '2024-03-06 22:31:51', '0', NULL, 3);

-- ----------------------------
-- Table structure for bs_cart
-- ----------------------------
DROP TABLE IF EXISTS `bs_cart`;
CREATE TABLE `bs_cart`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `goods_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `cart_num` int UNSIGNED NULL DEFAULT 0 COMMENT '商品数量',
  `checked` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '是否选中购物车 0-未选中 1-已选中',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '购物车表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bs_cart
-- ----------------------------
INSERT INTO `bs_cart` VALUES (1, 2, 26, 1, '0', '18888888888', '2024-03-05 21:20:21', '18888888888', '2024-03-05 22:15:57', '2', NULL);
INSERT INTO `bs_cart` VALUES (2, 2, 27, 1, '0', '18888888888', '2024-03-05 21:22:27', '18888888888', '2024-03-05 22:15:57', '2', NULL);
INSERT INTO `bs_cart` VALUES (3, 2, 27, 1, '0', '18888888888', '2024-03-06 18:51:13', '18888888888', '2024-03-06 18:51:13', '0', NULL);
INSERT INTO `bs_cart` VALUES (4, 2, 27, 1, '0', '18888888888', '2024-03-06 18:51:47', '18888888888', '2024-03-06 18:51:47', '0', NULL);
INSERT INTO `bs_cart` VALUES (5, 2, 27, 1, '0', '18888888888', '2024-03-06 18:51:49', '18888888888', '2024-03-06 18:51:49', '0', NULL);
INSERT INTO `bs_cart` VALUES (6, 2, 27, 1, '0', '18888888888', '2024-03-06 18:55:07', '18888888888', '2024-03-06 18:55:07', '0', NULL);
INSERT INTO `bs_cart` VALUES (7, 2, 26, 1, '0', '18888888888', '2024-03-06 22:30:24', '18888888888', '2024-03-06 22:30:24', '0', NULL);

-- ----------------------------
-- Table structure for bs_category
-- ----------------------------
DROP TABLE IF EXISTS `bs_category`;
CREATE TABLE `bs_category`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型 0-项目 1-商品',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `pid` bigint UNSIGNED NULL DEFAULT NULL COMMENT '父类别',
  `sort` int NULL DEFAULT NULL COMMENT '顺序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `cover` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '封面',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bs_category
-- ----------------------------
INSERT INTO `bs_category` VALUES (1, '0', '皮肤管理', 0, NULL, 'admin', '2024-02-29 21:35:50', 'admin', '2024-03-02 12:14:52', '0', NULL, '/profile/upload/2024/03/02/f66c13b8bdf1fb0c9134112a062fb439_20240302121450A001.jpeg');
INSERT INTO `bs_category` VALUES (2, '0', '身体管理', 0, NULL, 'admin', '2024-02-29 21:36:02', 'admin', '2024-03-02 12:15:03', '0', NULL, '/profile/upload/2024/03/02/cec831012521d4dfc2007bd31019b725_20240302121501A002.jpeg');
INSERT INTO `bs_category` VALUES (3, '0', '外形管理', 0, NULL, 'admin', '2024-02-29 21:36:15', 'admin', '2024-03-02 12:15:08', '0', NULL, '/profile/upload/2024/03/02/620239678b94574146f9393cf395ad81_20240302121506A003.jpg');
INSERT INTO `bs_category` VALUES (4, '0', '深层清洁', 1, NULL, 'admin', '2024-02-29 21:37:18', 'admin', '2024-02-29 21:37:18', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (5, '0', '光子嫩肤', 1, NULL, 'admin', '2024-02-29 21:40:38', 'admin', '2024-02-29 21:40:38', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (6, '0', '古法头疗', 2, NULL, 'admin', '2024-02-29 21:40:52', 'admin', '2024-02-29 21:40:52', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (7, '0', '美甲', 3, NULL, 'admin', '2024-02-29 21:41:00', 'admin', '2024-02-29 21:41:00', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (8, '0', '热玛吉抗衰', 1, NULL, 'admin', '2024-02-29 21:41:24', 'admin', '2024-02-29 21:41:24', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (9, '1', '面膜', 0, NULL, 'admin', '2024-03-05 18:18:35', 'admin', '2024-03-05 18:18:35', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (10, '1', '洗面奶', 0, NULL, 'admin', '2024-03-05 18:18:45', 'admin', '2024-03-05 18:18:45', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (11, '1', '水乳霜精华', 0, NULL, 'admin', '2024-03-05 18:19:01', 'admin', '2024-03-05 18:19:01', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (12, '1', '洗发水', 0, NULL, 'admin', '2024-03-05 18:19:08', 'admin', '2024-03-05 18:19:08', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (13, '1', '脱毛仪', 0, NULL, 'admin', '2024-03-05 18:19:16', 'admin', '2024-03-05 18:19:16', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (14, '1', '按摩精油', 0, NULL, 'admin', '2024-03-05 18:19:23', 'admin', '2024-03-05 18:19:23', '0', NULL, NULL);
INSERT INTO `bs_category` VALUES (15, '1', '按摩仪', 0, NULL, 'admin', '2024-03-05 18:19:31', 'admin', '2024-03-05 18:19:31', '0', NULL, NULL);

-- ----------------------------
-- Table structure for bs_order
-- ----------------------------
DROP TABLE IF EXISTS `bs_order`;
CREATE TABLE `bs_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL DEFAULT 0 COMMENT '用户id',
  `project_id` bigint NOT NULL COMMENT '项目id',
  `order_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单类型 0-项目 1-商品',
  `order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '订单状态 0待支付 1已支付 2已完成 3已取消',
  `total_num` int NULL DEFAULT 0 COMMENT '订单总数',
  `total_price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '订单总价',
  `delivery_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人姓名',
  `delivery_phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人电话',
  `delivery_address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人地址',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `schedule_id` bigint NULL DEFAULT NULL COMMENT '排班id',
  `work_date` date NULL DEFAULT NULL COMMENT '排班日期',
  `start_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '结束时间',
  `doctor_id` bigint NOT NULL DEFAULT 0 COMMENT '医师id',
  `is_evaluate` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '是否评价 0-否 1-是',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bs_order
-- ----------------------------
INSERT INTO `bs_order` VALUES (1, 2, 3, '0', '1764568029977169915', '3', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-04 15:56:59', '18888888888', '2024-03-04 17:46:14', '0', NULL, 1, '2024-03-03', '09:00', '10:00', 3, '0');
INSERT INTO `bs_order` VALUES (2, 2, 3, '0', '1764568029977169916', '3', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-04 15:59:32', '18888888888', '2024-03-04 17:47:04', '0', NULL, 2, '2024-03-03', '10:00', '11:00', 3, '0');
INSERT INTO `bs_order` VALUES (3, 2, 3, '0', '1764568029977169917', '2', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-04 16:03:01', '18888888888', '2024-03-06 22:29:35', '0', NULL, 3, '2024-03-03', '11:00', '12:00', 3, '1');
INSERT INTO `bs_order` VALUES (4, 2, 3, '0', '1764568029977169918', '2', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-04 16:04:45', '18888888888', '2024-03-05 00:58:26', '0', NULL, 4, '2024-03-03', '12:00', '13:00', 3, '1');
INSERT INTO `bs_order` VALUES (5, 2, 3, '0', '1764568029977169919', '1', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-04 16:04:50', '18888888888', '2024-03-04 16:04:50', '0', NULL, 6, '2024-03-03', '13:00', '14:00', 3, '0');
INSERT INTO `bs_order` VALUES (6, 2, 3, '0', '1764568029977169920', '1', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-04 16:26:17', '18888888888', '2024-03-04 16:26:17', '0', NULL, 7, '2024-03-03', '14:00', '15:00', 3, '0');
INSERT INTO `bs_order` VALUES (7, 2, 6, '0', '1764905280154177536', '2', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-05 14:46:24', '18888888888', '2024-03-05 14:55:09', '0', NULL, 10, '2024-03-03', '09:00', '10:00', 6, '1');
INSERT INTO `bs_order` VALUES (8, 2, 26, '1', '1765002413108637696', '1', 1, 360.00, NULL, NULL, NULL, '18888888888', '2024-03-05 21:12:22', '18888888888', '2024-03-05 21:12:22', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (9, 2, 25, '1', '1765015995246571520', '1', 1, 68.00, NULL, NULL, NULL, '18888888888', '2024-03-05 22:06:20', '18888888888', '2024-03-05 22:06:20', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (10, 2, 25, '1', '1765016296015917056', '1', 1, 68.00, NULL, NULL, NULL, '18888888888', '2024-03-05 22:07:32', '18888888888', '2024-03-05 22:07:32', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (11, 2, 27, '1', '1765016842760220672', '1', 1, 169.00, NULL, NULL, NULL, '18888888888', '2024-03-05 22:09:42', '18888888888', '2024-03-05 22:09:42', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (12, 2, 26, '1', '1765016842785386496', '1', 1, 360.00, NULL, NULL, NULL, '18888888888', '2024-03-05 22:09:42', '18888888888', '2024-03-05 22:09:42', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (15, 2, 27, '1', '1765018415255072768', '1', 1, 169.00, NULL, NULL, NULL, '18888888888', '2024-03-05 22:15:57', '18888888888', '2024-03-05 22:15:57', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (16, 2, 26, '1', '1765018415464787968', '1', 1, 360.00, NULL, NULL, NULL, '18888888888', '2024-03-05 22:15:57', '18888888888', '2024-03-05 22:15:57', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (17, 2, 3, '0', '1765380616159563776', '1', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-06 22:15:13', '18888888888', '2024-03-06 22:15:13', '0', NULL, 8, '2024-03-03', '15:00', '16:00', 3, '0');
INSERT INTO `bs_order` VALUES (19, 2, 25, '1', '1765382283621937152', '1', 1, 68.00, NULL, NULL, NULL, '18888888888', '2024-03-06 22:21:50', '18888888888', '2024-03-06 22:21:50', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');
INSERT INTO `bs_order` VALUES (20, 2, 3, '0', '1765384045250588672', '1', 0, 388.00, NULL, NULL, NULL, '18888888888', '2024-03-06 22:28:50', '18888888888', '2024-03-06 22:28:50', '0', NULL, 9, '2024-03-03', '16:00', '17:00', 3, '0');
INSERT INTO `bs_order` VALUES (21, 2, 26, '1', '1765384472713080832', '1', 1, 360.00, NULL, NULL, NULL, '18888888888', '2024-03-06 22:30:32', '18888888888', '2024-03-06 22:30:32', '0', NULL, NULL, NULL, NULL, NULL, 0, '0');

-- ----------------------------
-- Table structure for bs_project
-- ----------------------------
DROP TABLE IF EXISTS `bs_project`;
CREATE TABLE `bs_project`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型 0-项目 1-商品',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `image` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '项目图片',
  `descript` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '项目简介',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '项目详情',
  `category_id` bigint UNSIGNED NULL DEFAULT NULL COMMENT '分类id',
  `price` decimal(8, 2) NULL DEFAULT 0.00 COMMENT '项目价格',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '项目表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bs_project
-- ----------------------------
INSERT INTO `bs_project` VALUES (1, '0', '果酸换肤', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 3);
INSERT INTO `bs_project` VALUES (2, '0', '小针拉面皮手术', '/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg', '小针拉面皮手术', '光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。', 5, 288.00, 0, 'admin', '2024-02-29 21:54:34', 'admin', '2024-03-02 22:54:41', '0', NULL, 3);
INSERT INTO `bs_project` VALUES (3, '0', '太极汤', '/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg', '解毒祛瘀', '调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发', 6, 388.00, 0, 'admin', '2024-02-29 21:55:36', 'admin', '2024-03-02 22:56:15', '0', NULL, 3);
INSERT INTO `bs_project` VALUES (4, '0', '果酸换肤1', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 4);
INSERT INTO `bs_project` VALUES (5, '0', '小针拉面皮手术1', '/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg', '小针拉面皮手术', '光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。', 5, 288.00, 0, 'admin', '2024-02-29 21:54:34', 'admin', '2024-03-02 22:54:45', '0', NULL, 5);
INSERT INTO `bs_project` VALUES (6, '0', '太极汤1', '/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg', '解毒祛瘀', '调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发', 6, 388.00, 0, 'admin', '2024-02-29 21:55:36', 'admin', '2024-03-02 22:54:18', '0', NULL, 6);
INSERT INTO `bs_project` VALUES (7, '0', '果酸换肤2', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 7);
INSERT INTO `bs_project` VALUES (8, '0', '小针拉面皮手术2', '/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg', '小针拉面皮手术', '光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。', 5, 288.00, 0, 'admin', '2024-02-29 21:54:34', 'admin', '2024-03-02 22:54:50', '0', NULL, 8);
INSERT INTO `bs_project` VALUES (9, '0', '太极汤2', '/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg', '解毒祛瘀', '调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发', 6, 388.00, 0, 'admin', '2024-02-29 21:55:36', 'admin', '2024-03-02 22:54:22', '0', NULL, 9);
INSERT INTO `bs_project` VALUES (10, '0', '果酸换肤3', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 10);
INSERT INTO `bs_project` VALUES (11, '0', '小针拉面皮手术3', '/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg', '小针拉面皮手术', '光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。', 5, 288.00, 0, 'admin', '2024-02-29 21:54:34', 'admin', '2024-02-29 22:02:48', '0', NULL, 11);
INSERT INTO `bs_project` VALUES (12, '0', '太极汤3', '/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg', '解毒祛瘀', '调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发', 6, 388.00, 0, 'admin', '2024-02-29 21:55:36', 'admin', '2024-03-02 22:54:26', '0', NULL, 12);
INSERT INTO `bs_project` VALUES (13, '0', '果酸换肤4', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 13);
INSERT INTO `bs_project` VALUES (14, '0', '小针拉面皮手术4', '/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg', '小针拉面皮手术', '光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。', 5, 288.00, 0, 'admin', '2024-02-29 21:54:34', 'admin', '2024-02-29 22:02:48', '0', NULL, 14);
INSERT INTO `bs_project` VALUES (15, '0', '太极汤4', '/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg', '解毒祛瘀', '调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发', 6, 388.00, 0, 'admin', '2024-02-29 21:55:36', 'admin', '2024-03-02 22:54:30', '0', NULL, 4);
INSERT INTO `bs_project` VALUES (16, '0', '果酸换肤5', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 5);
INSERT INTO `bs_project` VALUES (17, '0', '小针拉面皮手术5', '/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg', '小针拉面皮手术', '光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。', 5, 288.00, 0, 'admin', '2024-02-29 21:54:34', 'admin', '2024-02-29 22:02:48', '0', NULL, 6);
INSERT INTO `bs_project` VALUES (18, '0', '太极汤5', '/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg', '解毒祛瘀', '调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发', 6, 388.00, 0, 'admin', '2024-02-29 21:55:36', 'admin', '2024-03-02 22:54:34', '0', NULL, 7);
INSERT INTO `bs_project` VALUES (19, '0', '果酸换肤6', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 8);
INSERT INTO `bs_project` VALUES (20, '0', '果酸换肤7', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 9);
INSERT INTO `bs_project` VALUES (21, '0', '果酸换肤8', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 10);
INSERT INTO `bs_project` VALUES (22, '0', '果酸换肤9', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 11);
INSERT INTO `bs_project` VALUES (23, '0', '果酸换肤10', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 12);
INSERT INTO `bs_project` VALUES (24, '0', '果酸换肤11', '/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg', '果酸换肤', '果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。', 4, 188.00, 0, 'admin', '2024-02-29 21:51:21', 'admin', '2024-02-29 22:03:21', '0', NULL, 13);
INSERT INTO `bs_project` VALUES (25, '1', '蒂佳婷面膜', '/profile/upload/2024/03/05/edbf988b03c226d035dec6b94df2115c_20240305183652A001.jpeg', '蒂佳婷（Dr.Jart）水动力活力水润蓝丸面膜5片/盒 玻尿酸补水保湿 男女护肤品', '<p><span style=\"color: rgb(102, 102, 102);\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/RhXRytuXOHYU1cKMYGxvqA.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/QdUNmvVpqeMtjrwqCjCKhg.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/FmOW3GCGclQDMZJ6x88q2w.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/7JLIafsJhP-9KAc5yJANSg.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/0AnXiWVG2erpkTd6lnW1qA.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/NzMw0HbpPlbFldjmpGlXhg.jpg\"></span></p>', 9, 68.00, 0, 'admin', '2024-03-05 19:49:11', 'admin', '2024-03-05 19:49:11', '0', NULL, NULL);
INSERT INTO `bs_project` VALUES (26, '1', '雅诗兰黛(Estee Lauder)红石榴洗面奶125ml 鲜亮焕采泡沫洁面乳 延缓氧化 卸妆洁面二合一', '/profile/upload/2024/03/05/66awV33vGdNB2f6LBvJofQ_20240305195236A001.jpg', '净彻排浊，一支双效。蕴含强吸附力“磁性粘土”，深入肌肤里层清洁', '<p><span style=\"color: rgb(102, 102, 102);\"><img src=\"https://image.suning.cn/uimg/sop/commodity/157872703368098537660228_x.jpg\"><img src=\"https://image.suning.cn/uimg/sop/commodity/262374670679499519302107_x.jpg\"><img src=\"https://image.suning.cn/uimg/sop/commodity/154228210219755508251087_x.jpg\"><img src=\"https://image.suning.cn/uimg/sop/commodity/943670790641913480634055_x.jpg\"><img src=\"https://image.suning.cn/uimg/sop/commodity/188665822011816708706769_x.jpg\"></span></p>', 10, 360.00, 0, 'admin', '2024-03-05 19:52:58', 'admin', '2024-03-05 19:52:58', '0', NULL, NULL);
INSERT INTO `bs_project` VALUES (27, '1', 'Kiehl’s 科颜氏亚马逊白泥净肤净致面膜 125ml/罐 提亮肤色 清洁面膜', '/profile/upload/2024/03/05/Tamy0ztuyJ1706836478228_20240305195420A002.png', '面膜内含有亚马逊白泥、翠叶芦荟萃取等肌肤净致成分，能够有效帮助肌肤净化毛孔，深层清洁肌肤', '<p><span style=\"color: rgb(102, 102, 102);\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/e3kIep1UuO0fj-RS4S9XRA.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ve9uDV7uEZQOXiwRy5MQhA.jpg\"><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6ip_0WdRfATeIqWme_YOwg.jpg\"></span></p>', 9, 169.00, 0, 'admin', '2024-03-05 19:54:26', 'admin', '2024-03-05 19:54:26', '0', NULL, NULL);

-- ----------------------------
-- Table structure for bs_schedule
-- ----------------------------
DROP TABLE IF EXISTS `bs_schedule`;
CREATE TABLE `bs_schedule`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `project_id` bigint NULL DEFAULT NULL COMMENT '项目id',
  `work_date` date NULL DEFAULT NULL COMMENT '排班日期',
  `start_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '结束时间',
  `status` int NULL DEFAULT 0 COMMENT '状态 0可预约 1已预约',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '排班表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bs_schedule
-- ----------------------------
INSERT INTO `bs_schedule` VALUES (1, 3, '2024-03-03', '09:00', '10:00', 1, 'admin', '2024-02-29 22:04:25', '18888888888', '2024-03-04 15:56:59', '0', NULL);
INSERT INTO `bs_schedule` VALUES (2, 3, '2024-03-03', '10:00', '11:00', 1, 'admin', '2024-02-29 22:22:12', '18888888888', '2024-03-04 15:59:32', '0', NULL);
INSERT INTO `bs_schedule` VALUES (3, 3, '2024-03-03', '11:00', '12:00', 1, 'admin', '2024-02-29 22:22:23', '18888888888', '2024-03-04 16:03:01', '0', NULL);
INSERT INTO `bs_schedule` VALUES (4, 3, '2024-03-03', '12:00', '13:00', 1, 'admin', '2024-02-29 22:22:51', '18888888888', '2024-03-04 16:04:44', '0', NULL);
INSERT INTO `bs_schedule` VALUES (5, 3, '2024-03-04', '09:00', '10:00', 0, 'admin', '2024-03-03 15:53:01', 'admin', '2024-03-03 15:53:01', '0', NULL);
INSERT INTO `bs_schedule` VALUES (6, 3, '2024-03-03', '13:00', '14:00', 1, 'admin', '2024-03-03 17:00:50', '18888888888', '2024-03-04 16:04:50', '0', NULL);
INSERT INTO `bs_schedule` VALUES (7, 3, '2024-03-03', '14:00', '15:00', 1, 'admin', '2024-03-03 17:00:59', '18888888888', '2024-03-04 16:26:16', '0', NULL);
INSERT INTO `bs_schedule` VALUES (8, 3, '2024-03-03', '15:00', '16:00', 1, 'admin', '2024-03-03 17:01:10', '18888888888', '2024-03-06 22:15:11', '0', NULL);
INSERT INTO `bs_schedule` VALUES (9, 3, '2024-03-03', '16:00', '17:00', 1, 'admin', '2024-03-03 17:01:19', '18888888888', '2024-03-06 22:28:50', '0', NULL);
INSERT INTO `bs_schedule` VALUES (10, 6, '2024-03-03', '09:00', '10:00', 1, 'admin', '2024-03-05 12:53:10', '18888888888', '2024-03-05 14:46:22', '0', NULL);
INSERT INTO `bs_schedule` VALUES (11, 6, '2024-03-03', '10:00', '11:00', 0, 'admin', '2024-03-05 12:54:38', 'admin', '2024-03-05 12:54:38', '0', NULL);
INSERT INTO `bs_schedule` VALUES (12, 6, '2024-03-03', '11:00', '12:00', 0, 'admin', '2024-03-05 12:54:46', 'admin', '2024-03-05 12:54:46', '0', NULL);
INSERT INTO `bs_schedule` VALUES (13, 3, '2024-03-06', '09:00', '10:00', 0, 'admin', '2024-03-06 10:40:00', 'admin', '2024-03-06 10:40:00', '0', NULL);
INSERT INTO `bs_schedule` VALUES (14, 3, '2024-03-03', '17:00', '18:00', 0, 'admin', '2024-03-03 17:01:19', 'admin', '2024-03-03 17:01:19', '0', NULL);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (17, 'bs_appraise', '评价表', NULL, NULL, 'BsAppraise', 'crud', '', 'com.beautysalon.bs', 'bs', 'appraise', '评价', 'ruoyi', '0', '/', '{\"parentMenuId\":2003}', 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04', NULL);
INSERT INTO `gen_table` VALUES (18, 'bs_cart', '购物车表', NULL, NULL, 'BsCart', 'crud', '', 'com.beautysalon.bs', 'bs', 'cart', '购物车', 'ruoyi', '0', '/', '{\"parentMenuId\":2002}', 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52', NULL);
INSERT INTO `gen_table` VALUES (19, 'bs_category', '分类表', NULL, NULL, 'BsCategory', 'crud', '', 'com.beautysalon.bs', 'bs', 'category', '分类', 'ruoyi', '0', '/', '{\"parentMenuId\":2001}', 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31', NULL);
INSERT INTO `gen_table` VALUES (20, 'bs_order', '订单表', NULL, NULL, 'BsOrder', 'crud', '', 'com.beautysalon.bs', 'bs', 'order', '订单', 'ruoyi', '0', '/', '{\"parentMenuId\":2002}', 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48', NULL);
INSERT INTO `gen_table` VALUES (21, 'bs_order_info', '订单详情表', NULL, NULL, 'BsOrderInfo', 'crud', '', 'com.beautysalon.bs', 'bs', 'info', '订单详情', 'ruoyi', '0', '/', '{\"parentMenuId\":2002}', 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11', NULL);
INSERT INTO `gen_table` VALUES (22, 'bs_project', '项目表', NULL, NULL, 'BsProject', 'crud', '', 'com.beautysalon.bs', 'bs', 'project', '项目', 'ruoyi', '0', '/', '{\"parentMenuId\":2001}', 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56', NULL);
INSERT INTO `gen_table` VALUES (25, 'bs_appointment', '预约表', NULL, NULL, 'BsAppointment', 'crud', '', 'com.beautysalon.bs', 'bs', 'appointment', '预约', 'ruoyi', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10', NULL);
INSERT INTO `gen_table` VALUES (26, 'bs_schedule', '排班表', NULL, NULL, 'BsSchedule', 'crud', '', 'com.beautysalon.bs', 'bs', 'schedule', '排班', 'ruoyi', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:31', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 325 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (196, 17, 'id', '主键', 'bigint unsigned', 'String', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', NULL, '', 1, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (197, 17, 'type', '类型 0评价 1回复 2留言', 'char(1)', 'String', 'type', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'appraise_type', 2, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (198, 17, 'parent_id', '父评价id', 'int', 'Long', 'parentId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (199, 17, 'user_id', '用户id', 'bigint unsigned', 'String', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', NULL, '', 4, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (200, 17, 'order_id', '订单id', 'bigint unsigned', 'String', 'orderId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', NULL, '', 5, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (201, 17, 'project_id', '项目id', 'bigint unsigned', 'String', 'projectId', '0', '0', '1', '1', '1', '1', '1', 'EQ', NULL, '', 6, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (202, 17, 'score', '分数', 'int', 'Long', 'score', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (203, 17, 'comment', '评论内容', 'varchar(50)', 'String', 'comment', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'textarea', '', 8, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (204, 17, 'pics', '评论图片', 'text', 'String', 'pics', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'imageUpload', '', 9, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (205, 17, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (206, 17, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (207, 17, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (208, 17, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (209, 17, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (210, 17, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 15, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:07:04');
INSERT INTO `gen_table_column` VALUES (211, 18, 'id', '主键', 'bigint unsigned', 'String', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', NULL, '', 1, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (212, 18, 'user_id', '用户ID', 'bigint unsigned', 'String', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', NULL, '', 2, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (213, 18, 'goods_id', '商品id', 'bigint', 'Long', 'goodsId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (214, 18, 'cart_num', '商品数量', 'int unsigned', 'String', 'cartNum', '0', '0', NULL, '1', '1', '1', '1', 'EQ', NULL, '', 4, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (215, 18, 'checked', '是否选中购物车 0-未选中 1-已选中', 'char(1)', 'String', 'checked', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (216, 18, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (217, 18, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (218, 18, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (219, 18, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (220, 18, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (221, 18, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 11, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:08:52');
INSERT INTO `gen_table_column` VALUES (222, 19, 'id', '主键', 'bigint unsigned', 'String', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', NULL, '', 1, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (223, 19, 'type', '类型 0-项目 1-商品', 'char(1)', 'String', 'type', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'select', 'project_type', 2, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (224, 19, 'name', '名称', 'varchar(16)', 'String', 'name', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (225, 19, 'pid', '父类别', 'bigint unsigned', 'String', 'pid', '0', '0', NULL, '1', '1', '1', '1', 'EQ', NULL, '', 4, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (226, 19, 'sort', '顺序', 'int', 'Long', 'sort', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (227, 19, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (228, 19, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (229, 19, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (230, 19, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (231, 19, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (232, 19, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 11, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:09:31');
INSERT INTO `gen_table_column` VALUES (233, 20, 'id', '主键', 'bigint', 'Long', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (234, 20, 'user_id', '用户id', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (235, 20, 'order_no', '订单号', 'varchar(32)', 'String', 'orderNo', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (236, 20, 'order_type', '订单类型 0-项目 1-商品', 'char(1)', 'String', 'orderType', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'select', 'project_type', 4, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (237, 20, 'status', '订单状态 0待支付 1已支付 2已完成 3已取消', 'char(1)', 'String', 'status', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'select', 'order_status', 5, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (238, 20, 'total_num', '订单总数', 'int', 'Long', 'totalNum', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (239, 20, 'total_price', '订单总价', 'decimal(10,2)', 'BigDecimal', 'totalPrice', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (240, 20, 'delivery_name', '收货人姓名', 'varchar(64)', 'String', 'deliveryName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (241, 20, 'delivery_phone', '收货人电话', 'varchar(32)', 'String', 'deliveryPhone', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (242, 20, 'delivery_address', '收货人地址', 'varchar(64)', 'String', 'deliveryAddress', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (243, 20, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (244, 20, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (245, 20, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 13, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (246, 20, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 14, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (247, 20, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 15, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (248, 20, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 16, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:33:48');
INSERT INTO `gen_table_column` VALUES (249, 21, 'id', '主键', 'bigint unsigned', 'String', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', NULL, '', 1, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (250, 21, 'order_id', '订单id', 'bigint', 'Long', 'orderId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (251, 21, 'project_id', '项目id', 'bigint', 'Long', 'projectId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (252, 21, 'name', '项目名称', 'varchar(128)', 'String', 'name', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (253, 21, 'image', '项目图片', 'varchar(256)', 'String', 'image', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'imageUpload', '', 5, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (254, 21, 'price', '项目价格', 'decimal(10,2)', 'BigDecimal', 'price', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-02-29 17:58:55', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (255, 21, 'pay_num', '购买数量', 'int', 'Long', 'payNum', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (256, 21, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (257, 21, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (258, 21, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (259, 21, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (260, 21, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (261, 21, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 13, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:11');
INSERT INTO `gen_table_column` VALUES (262, 22, 'id', '主键', 'bigint', 'Long', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (263, 22, 'type', '类型 0-项目 1-商品', 'char(1)', 'String', 'type', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'select', 'project_type', 2, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (264, 22, 'name', '名称', 'varchar(32)', 'String', 'name', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (265, 22, 'image', '项目图片', 'varchar(256)', 'String', 'image', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'imageUpload', '', 4, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (266, 22, 'descript', '项目简介', 'varchar(255)', 'String', 'descript', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'textarea', '', 5, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (267, 22, 'detail', '项目详情', 'text', 'String', 'detail', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'editor', '', 6, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (268, 22, 'category_id', '分类id', 'bigint unsigned', 'String', 'categoryId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', NULL, '', 7, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (269, 22, 'price', '项目价格', 'decimal(8,2)', 'BigDecimal', 'price', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (270, 22, 'sort', '排序', 'int', 'Long', 'sort', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (271, 22, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (272, 22, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (273, 22, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (274, 22, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (275, 22, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (276, 22, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 15, 'admin', '2024-02-29 17:58:56', '', '2024-02-29 18:34:56');
INSERT INTO `gen_table_column` VALUES (301, 25, 'id', '主键', 'bigint', 'Long', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (302, 25, 'schedule_id', '排班id', 'bigint', 'Long', 'scheduleId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (303, 25, 'user_id', '用户id', 'bigint', 'Long', 'userId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (304, 25, 'work_date', '排班日期', 'date', 'Date', 'workDate', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 4, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (305, 25, 'start_time', '开始时间', 'varchar(20)', 'String', 'startTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (306, 25, 'end_time', '结束时间', 'varchar(20)', 'String', 'endTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (307, 25, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (308, 25, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (309, 25, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (310, 25, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (311, 25, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (312, 25, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 12, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:10');
INSERT INTO `gen_table_column` VALUES (313, 26, 'id', '主键', 'bigint', 'Long', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:31');
INSERT INTO `gen_table_column` VALUES (314, 26, 'project_id', '项目id', 'bigint', 'Long', 'projectId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:31');
INSERT INTO `gen_table_column` VALUES (315, 26, 'work_date', '排班日期', 'date', 'Date', 'workDate', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 3, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:31');
INSERT INTO `gen_table_column` VALUES (316, 26, 'start_time', '开始时间', 'varchar(20)', 'String', 'startTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (317, 26, 'end_time', '结束时间', 'varchar(20)', 'String', 'endTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (318, 26, 'status', '状态 0可预约 1已预约', 'int', 'Long', 'status', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'select', 'appointment_status', 6, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (319, 26, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (320, 26, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (321, 26, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (322, 26, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (323, 26, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');
INSERT INTO `gen_table_column` VALUES (324, 26, 'remark', '备注', 'varchar(50)', 'String', 'remark', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 12, 'admin', '2024-02-29 18:11:48', '', '2024-02-29 18:35:32');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'false', 'Y', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-13 17:36:46', '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-13 17:36:54', '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 120 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 0, '评价', '0', 'appraise_type', NULL, 'default', 'N', '0', 'admin', '2024-01-10 22:16:14', 'admin', '2024-02-29 18:01:17', NULL);
INSERT INTO `sys_dict_data` VALUES (101, 1, '回复', '1', 'appraise_type', NULL, 'default', 'N', '0', 'admin', '2024-01-10 22:16:53', 'admin', '2024-02-29 18:01:25', NULL);
INSERT INTO `sys_dict_data` VALUES (102, 0, '项目', '0', 'project_type', NULL, 'default', 'N', '0', 'admin', '2024-01-10 22:38:38', 'admin', '2024-02-29 18:02:22', NULL);
INSERT INTO `sys_dict_data` VALUES (103, 1, '商品', '1', 'project_type', NULL, 'default', 'N', '0', 'admin', '2024-01-10 23:31:37', 'admin', '2024-02-29 18:02:28', NULL);
INSERT INTO `sys_dict_data` VALUES (107, 0, '待支付', '0', 'order_status', NULL, 'primary', 'N', '0', 'admin', '2024-01-13 12:24:26', 'admin', '2024-02-29 18:03:08', NULL);
INSERT INTO `sys_dict_data` VALUES (108, 1, '已支付', '1', 'order_status', NULL, 'success', 'N', '0', 'admin', '2024-01-13 12:24:37', 'admin', '2024-02-29 18:03:17', NULL);
INSERT INTO `sys_dict_data` VALUES (109, 2, '留言', '2', 'appraise_type', NULL, 'default', 'N', '0', 'admin', '2024-02-29 18:01:34', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (110, 2, '已完成', '2', 'order_status', NULL, 'info', 'N', '0', 'admin', '2024-02-29 18:03:29', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (111, 3, '已取消', '3', 'order_status', NULL, 'warning', 'N', '0', 'admin', '2024-02-29 18:03:41', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (112, 0, '可预约', '0', 'appointment_status', NULL, 'success', 'N', '0', 'admin', '2024-02-29 18:04:51', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (113, 1, '已预约', '1', 'appointment_status', NULL, 'danger', 'N', '0', 'admin', '2024-02-29 18:04:59', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (114, 0, '油性', '0', 'skin_type', NULL, 'default', 'N', '0', 'admin', '2024-03-04 00:42:30', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (115, 1, '中性', '1', 'skin_type', NULL, 'default', 'N', '0', 'admin', '2024-03-04 00:42:37', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (116, 2, '干性', '2', 'skin_type', NULL, 'default', 'N', '0', 'admin', '2024-03-04 00:42:43', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (117, 3, '混合性', '3', 'skin_type', NULL, 'default', 'N', '0', 'admin', '2024-03-04 00:42:50', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (118, 4, '敏感性', '4', 'skin_type', NULL, 'default', 'N', '0', 'admin', '2024-03-04 00:42:56', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (119, 5, '问题性', '5', 'skin_type', NULL, 'default', 'N', '0', 'admin', '2024-03-04 00:43:02', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 105 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '评价类型', 'appraise_type', '0', 'admin', '2024-01-10 22:15:44', 'admin', '2024-02-29 18:00:32', NULL);
INSERT INTO `sys_dict_type` VALUES (101, '项目类型', 'project_type', '0', 'admin', '2024-01-10 22:36:50', 'admin', '2024-02-29 18:02:12', NULL);
INSERT INTO `sys_dict_type` VALUES (102, '订单状态', 'order_status', '0', 'admin', '2024-01-13 12:24:12', 'admin', '2024-02-29 18:02:55', NULL);
INSERT INTO `sys_dict_type` VALUES (103, '预约状态', 'appointment_status', '0', 'admin', '2024-02-29 18:04:32', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (104, '肤质', 'skin_type', '0', 'admin', '2024-03-04 00:41:15', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2023-12-08 23:17:28', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2023-12-08 23:17:28', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2023-12-08 23:17:28', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 314 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '退出成功', '2024-01-08 23:47:59');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-08 23:48:07');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-10 20:34:26');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-10 21:53:31');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '1', '验证码错误', '2024-01-10 23:31:00');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-10 23:31:07');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '1', '验证码错误', '2024-01-11 13:01:04');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-11 13:01:10');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-12 17:47:10');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 13:29:16');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 13:31:23');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '1', '验证码错误', '2024-01-13 13:44:52');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 13:44:59');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 16:21:50');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '1', '验证码错误', '2024-01-13 16:33:27');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 16:33:36');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 16:34:51');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '退出成功', '2024-01-13 16:36:31');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '退出成功', '2024-01-13 17:37:07');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-13 17:38:14');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 17:48:57');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 17:49:38');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 20:54:23');
INSERT INTO `sys_logininfor` VALUES (123, '13529312478', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '注册成功', '2024-01-13 21:59:08');
INSERT INTO `sys_logininfor` VALUES (124, '13529312478', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 22:01:25');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 12:13:09');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 12:32:05');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 13:09:57');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-14 13:26:32');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 13:28:10');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 00:23:24');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 10:37:00');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 12:13:04');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 12:13:10');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 12:13:34');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 12:14:14');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 14:36:17');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 14:36:20');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 14:40:23');
INSERT INTO `sys_logininfor` VALUES (139, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 14:40:26');
INSERT INTO `sys_logininfor` VALUES (140, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 14:58:46');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 20:46:09');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 21:38:45');
INSERT INTO `sys_logininfor` VALUES (143, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 21:39:16');
INSERT INTO `sys_logininfor` VALUES (144, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 21:39:19');
INSERT INTO `sys_logininfor` VALUES (145, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 00:40:23');
INSERT INTO `sys_logininfor` VALUES (146, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 20:07:45');
INSERT INTO `sys_logininfor` VALUES (147, 'admin', '192.168.0.107', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-01-16 20:36:21');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '192.168.0.107', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-01-16 20:36:39');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '192.168.0.107', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-01-16 20:40:06');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 20:48:27');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 20:49:24');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 21:20:12');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-16 21:44:20');
INSERT INTO `sys_logininfor` VALUES (154, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 21:55:05');
INSERT INTO `sys_logininfor` VALUES (155, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 21:56:24');
INSERT INTO `sys_logininfor` VALUES (156, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-16 21:59:29');
INSERT INTO `sys_logininfor` VALUES (157, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-16 22:07:47');
INSERT INTO `sys_logininfor` VALUES (158, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-17 18:07:12');
INSERT INTO `sys_logininfor` VALUES (159, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-18 19:57:30');
INSERT INTO `sys_logininfor` VALUES (160, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-20 14:36:28');
INSERT INTO `sys_logininfor` VALUES (161, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-20 14:44:13');
INSERT INTO `sys_logininfor` VALUES (162, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-20 16:16:49');
INSERT INTO `sys_logininfor` VALUES (163, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-20 16:26:09');
INSERT INTO `sys_logininfor` VALUES (164, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-21 11:51:47');
INSERT INTO `sys_logininfor` VALUES (165, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-21 12:56:27');
INSERT INTO `sys_logininfor` VALUES (166, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-21 13:05:48');
INSERT INTO `sys_logininfor` VALUES (167, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-01-21 13:42:39');
INSERT INTO `sys_logininfor` VALUES (168, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-21 13:42:45');
INSERT INTO `sys_logininfor` VALUES (169, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-22 19:18:21');
INSERT INTO `sys_logininfor` VALUES (170, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 15:13:17');
INSERT INTO `sys_logininfor` VALUES (171, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 20:47:06');
INSERT INTO `sys_logininfor` VALUES (172, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 20:47:12');
INSERT INTO `sys_logininfor` VALUES (173, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 21:46:36');
INSERT INTO `sys_logininfor` VALUES (174, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-25 21:47:53');
INSERT INTO `sys_logininfor` VALUES (175, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-26 17:34:01');
INSERT INTO `sys_logininfor` VALUES (176, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-27 11:01:11');
INSERT INTO `sys_logininfor` VALUES (177, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-27 11:55:13');
INSERT INTO `sys_logininfor` VALUES (178, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-27 12:01:50');
INSERT INTO `sys_logininfor` VALUES (179, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-27 12:01:54');
INSERT INTO `sys_logininfor` VALUES (180, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:38:55');
INSERT INTO `sys_logininfor` VALUES (181, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-01-27 12:39:01');
INSERT INTO `sys_logininfor` VALUES (182, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:39:06');
INSERT INTO `sys_logininfor` VALUES (183, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:52:23');
INSERT INTO `sys_logininfor` VALUES (184, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:55:46');
INSERT INTO `sys_logininfor` VALUES (185, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-02-28 21:59:45');
INSERT INTO `sys_logininfor` VALUES (186, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-02-29 12:12:45');
INSERT INTO `sys_logininfor` VALUES (187, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-02-29 17:28:17');
INSERT INTO `sys_logininfor` VALUES (188, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-02-29 20:54:49');
INSERT INTO `sys_logininfor` VALUES (189, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-03-01 12:33:05');
INSERT INTO `sys_logininfor` VALUES (190, 'zs', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '1', '密码输入错误1次', '2024-03-01 15:31:54');
INSERT INTO `sys_logininfor` VALUES (191, 'zs', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '1', '用户不存在/密码错误', '2024-03-01 15:31:54');
INSERT INTO `sys_logininfor` VALUES (192, 'zs', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-01 15:32:05');
INSERT INTO `sys_logininfor` VALUES (193, 'zs', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-01 16:38:31');
INSERT INTO `sys_logininfor` VALUES (194, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 11:32:13');
INSERT INTO `sys_logininfor` VALUES (195, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-03-02 12:01:05');
INSERT INTO `sys_logininfor` VALUES (196, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 12:17:24');
INSERT INTO `sys_logininfor` VALUES (197, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-03-02 14:31:38');
INSERT INTO `sys_logininfor` VALUES (198, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 14:45:46');
INSERT INTO `sys_logininfor` VALUES (199, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 21:53:48');
INSERT INTO `sys_logininfor` VALUES (200, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 22:06:04');
INSERT INTO `sys_logininfor` VALUES (201, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 22:16:47');
INSERT INTO `sys_logininfor` VALUES (202, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 22:20:51');
INSERT INTO `sys_logininfor` VALUES (203, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 22:23:32');
INSERT INTO `sys_logininfor` VALUES (204, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-02 22:27:25');
INSERT INTO `sys_logininfor` VALUES (205, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 10:57:35');
INSERT INTO `sys_logininfor` VALUES (206, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 12:13:49');
INSERT INTO `sys_logininfor` VALUES (207, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 12:28:44');
INSERT INTO `sys_logininfor` VALUES (208, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 12:43:47');
INSERT INTO `sys_logininfor` VALUES (209, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-03-03 15:52:44');
INSERT INTO `sys_logininfor` VALUES (210, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 18:01:25');
INSERT INTO `sys_logininfor` VALUES (211, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 18:15:05');
INSERT INTO `sys_logininfor` VALUES (212, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-03 18:53:21');
INSERT INTO `sys_logininfor` VALUES (213, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 18:53:23');
INSERT INTO `sys_logininfor` VALUES (214, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-03 18:53:46');
INSERT INTO `sys_logininfor` VALUES (215, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 18:53:54');
INSERT INTO `sys_logininfor` VALUES (216, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-03 18:59:00');
INSERT INTO `sys_logininfor` VALUES (217, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-04 00:46:16');
INSERT INTO `sys_logininfor` VALUES (218, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 12:39:39');
INSERT INTO `sys_logininfor` VALUES (219, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 12:39:42');
INSERT INTO `sys_logininfor` VALUES (220, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 12:39:51');
INSERT INTO `sys_logininfor` VALUES (221, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 12:39:54');
INSERT INTO `sys_logininfor` VALUES (222, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 12:39:57');
INSERT INTO `sys_logininfor` VALUES (223, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 12:40:36');
INSERT INTO `sys_logininfor` VALUES (224, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-04 12:40:55');
INSERT INTO `sys_logininfor` VALUES (225, 'ls', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '注册成功', '2024-03-04 12:58:49');
INSERT INTO `sys_logininfor` VALUES (226, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 14:02:47');
INSERT INTO `sys_logininfor` VALUES (227, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 15:16:30');
INSERT INTO `sys_logininfor` VALUES (228, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 15:54:20');
INSERT INTO `sys_logininfor` VALUES (229, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 16:05:01');
INSERT INTO `sys_logininfor` VALUES (230, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 16:26:09');
INSERT INTO `sys_logininfor` VALUES (231, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 17:30:28');
INSERT INTO `sys_logininfor` VALUES (232, 'doctor1', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 17:32:17');
INSERT INTO `sys_logininfor` VALUES (233, 'doctor1', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-04 17:32:41');
INSERT INTO `sys_logininfor` VALUES (234, 'doctor2', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 17:32:49');
INSERT INTO `sys_logininfor` VALUES (235, 'doctor2', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-04 17:32:57');
INSERT INTO `sys_logininfor` VALUES (236, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 17:32:58');
INSERT INTO `sys_logininfor` VALUES (237, 'doctor1', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 18:05:24');
INSERT INTO `sys_logininfor` VALUES (238, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 18:08:47');
INSERT INTO `sys_logininfor` VALUES (239, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-04 18:09:24');
INSERT INTO `sys_logininfor` VALUES (240, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 18:09:26');
INSERT INTO `sys_logininfor` VALUES (241, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-04 18:11:28');
INSERT INTO `sys_logininfor` VALUES (242, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-04 18:11:29');
INSERT INTO `sys_logininfor` VALUES (243, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 01:00:02');
INSERT INTO `sys_logininfor` VALUES (244, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-05 01:05:35');
INSERT INTO `sys_logininfor` VALUES (245, 'doctor1', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 01:05:49');
INSERT INTO `sys_logininfor` VALUES (246, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 12:01:27');
INSERT INTO `sys_logininfor` VALUES (247, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-05 14:47:12');
INSERT INTO `sys_logininfor` VALUES (248, 'doctor4', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 14:47:19');
INSERT INTO `sys_logininfor` VALUES (249, 'doctor4', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-05 14:47:29');
INSERT INTO `sys_logininfor` VALUES (250, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 14:47:31');
INSERT INTO `sys_logininfor` VALUES (251, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-03-05 14:54:48');
INSERT INTO `sys_logininfor` VALUES (252, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 14:54:50');
INSERT INTO `sys_logininfor` VALUES (253, 'doctor1', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 17:35:04');
INSERT INTO `sys_logininfor` VALUES (254, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 17:46:05');
INSERT INTO `sys_logininfor` VALUES (255, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 17:46:23');
INSERT INTO `sys_logininfor` VALUES (256, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 17:50:45');
INSERT INTO `sys_logininfor` VALUES (257, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-03-05 18:09:07');
INSERT INTO `sys_logininfor` VALUES (258, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 20:09:06');
INSERT INTO `sys_logininfor` VALUES (259, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 21:21:59');
INSERT INTO `sys_logininfor` VALUES (260, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 22:05:41');
INSERT INTO `sys_logininfor` VALUES (261, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 22:16:25');
INSERT INTO `sys_logininfor` VALUES (262, '18888888888', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-05 22:18:31');
INSERT INTO `sys_logininfor` VALUES (263, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '退出成功', '2024-03-06 10:38:52');
INSERT INTO `sys_logininfor` VALUES (264, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-03-06 10:39:39');
INSERT INTO `sys_logininfor` VALUES (265, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 11:47:38');
INSERT INTO `sys_logininfor` VALUES (266, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 12:08:48');
INSERT INTO `sys_logininfor` VALUES (267, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 12:19:11');
INSERT INTO `sys_logininfor` VALUES (268, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 12:20:40');
INSERT INTO `sys_logininfor` VALUES (269, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 12:26:03');
INSERT INTO `sys_logininfor` VALUES (270, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 12:32:19');
INSERT INTO `sys_logininfor` VALUES (271, '18888888888', '192.168.0.105', '内网IP', 'Chrome 9', 'Windows 8', '0', '登录成功', '2024-03-06 12:35:34');
INSERT INTO `sys_logininfor` VALUES (272, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 12:43:34');
INSERT INTO `sys_logininfor` VALUES (273, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 13:14:13');
INSERT INTO `sys_logininfor` VALUES (274, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 13:16:07');
INSERT INTO `sys_logininfor` VALUES (275, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 13:23:43');
INSERT INTO `sys_logininfor` VALUES (276, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 13:26:41');
INSERT INTO `sys_logininfor` VALUES (277, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 13:28:19');
INSERT INTO `sys_logininfor` VALUES (278, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 13:30:46');
INSERT INTO `sys_logininfor` VALUES (279, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 15:07:26');
INSERT INTO `sys_logininfor` VALUES (280, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 17:52:14');
INSERT INTO `sys_logininfor` VALUES (281, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 17:53:54');
INSERT INTO `sys_logininfor` VALUES (282, '18888888888', '192.168.0.105', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-03-06 18:02:27');
INSERT INTO `sys_logininfor` VALUES (283, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 18:40:38');
INSERT INTO `sys_logininfor` VALUES (284, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 18:40:46');
INSERT INTO `sys_logininfor` VALUES (285, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 18:44:24');
INSERT INTO `sys_logininfor` VALUES (286, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 18:44:41');
INSERT INTO `sys_logininfor` VALUES (287, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 20:53:30');
INSERT INTO `sys_logininfor` VALUES (288, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 20:56:12');
INSERT INTO `sys_logininfor` VALUES (289, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 21:17:20');
INSERT INTO `sys_logininfor` VALUES (290, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 21:27:52');
INSERT INTO `sys_logininfor` VALUES (291, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 21:36:48');
INSERT INTO `sys_logininfor` VALUES (292, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 21:41:27');
INSERT INTO `sys_logininfor` VALUES (293, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 21:51:47');
INSERT INTO `sys_logininfor` VALUES (294, '18888888888', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-06 21:55:16');
INSERT INTO `sys_logininfor` VALUES (295, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:00:13');
INSERT INTO `sys_logininfor` VALUES (296, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:02:11');
INSERT INTO `sys_logininfor` VALUES (297, '18888888888', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-03-06 22:03:26');
INSERT INTO `sys_logininfor` VALUES (298, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:12:22');
INSERT INTO `sys_logininfor` VALUES (299, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:13:10');
INSERT INTO `sys_logininfor` VALUES (300, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-03-06 22:13:45');
INSERT INTO `sys_logininfor` VALUES (301, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:14:07');
INSERT INTO `sys_logininfor` VALUES (302, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-03-06 22:14:18');
INSERT INTO `sys_logininfor` VALUES (303, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:14:50');
INSERT INTO `sys_logininfor` VALUES (304, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:18:21');
INSERT INTO `sys_logininfor` VALUES (305, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:20:16');
INSERT INTO `sys_logininfor` VALUES (306, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:21:11');
INSERT INTO `sys_logininfor` VALUES (307, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:26:34');
INSERT INTO `sys_logininfor` VALUES (308, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:28:30');
INSERT INTO `sys_logininfor` VALUES (309, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-03-06 22:31:03');
INSERT INTO `sys_logininfor` VALUES (310, 'doctor1', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:31:14');
INSERT INTO `sys_logininfor` VALUES (311, 'doctor1', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-03-06 22:31:58');
INSERT INTO `sys_logininfor` VALUES (312, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:32:26');
INSERT INTO `sys_logininfor` VALUES (313, '18888888888', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-03-06 22:34:09');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2094 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 97, 'system', NULL, '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-10 20:45:29', '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 98, 'monitor', NULL, '', 1, 0, 'M', '1', '0', '', 'monitor', 'admin', '2024-01-08 23:45:26', 'admin', '2024-02-29 20:54:58', '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 99, 'tool', NULL, '', 1, 0, 'M', '1', '0', '', 'tool', 'admin', '2024-01-08 23:45:26', 'admin', '2024-02-29 20:55:02', '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2024-01-08 23:45:26', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2024-01-08 23:45:26', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2024-01-08 23:45:26', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '1', '0', 'system:dept:list', 'tree', 'admin', '2024-01-08 23:45:26', 'admin', '2024-02-29 20:55:29', '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '1', '0', 'system:post:list', 'post', 'admin', '2024-01-08 23:45:26', 'admin', '2024-02-29 20:55:25', '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2024-01-08 23:45:26', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2024-01-08 23:45:26', 'admin', '2024-03-01 12:33:44', '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', 1, 0, 'C', '1', '0', 'system:notice:list', 'message', 'admin', '2024-01-08 23:45:26', 'admin', '2024-02-29 20:55:13', '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '1', '0', '', 'log', 'admin', '2024-01-08 23:45:26', 'admin', '2024-02-29 20:55:08', '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2024-01-08 23:45:26', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2024-01-08 23:45:26', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2024-01-08 23:45:26', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2024-01-08 23:45:26', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2024-01-08 23:45:26', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2024-01-08 23:45:26', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2024-01-08 23:45:26', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2024-01-08 23:45:26', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2024-01-08 23:45:26', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2024-01-08 23:45:26', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2024-01-08 23:45:26', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '排班设置', 0, 1, 'schedule', NULL, NULL, 1, 0, 'M', '0', '0', '', 'form', 'admin', '2024-01-10 20:45:12', 'admin', '2024-02-29 18:11:16', '');
INSERT INTO `sys_menu` VALUES (2001, '项目管理', 0, 2, 'project', NULL, NULL, 1, 0, 'M', '0', '0', '', 'shopping', 'admin', '2024-01-10 20:46:13', 'admin', '2024-02-29 18:09:51', '');
INSERT INTO `sys_menu` VALUES (2002, '订单管理', 0, 3, 'order', NULL, NULL, 1, 0, 'M', '0', '0', '', 'list', 'admin', '2024-01-10 20:47:03', 'admin', '2024-02-29 18:10:54', '');
INSERT INTO `sys_menu` VALUES (2003, '评价管理', 0, 4, 'customer', NULL, NULL, 1, 0, 'M', '0', '0', '', 'peoples', 'admin', '2024-01-10 20:48:38', 'admin', '2024-02-29 18:39:51', '');
INSERT INTO `sys_menu` VALUES (2046, '排班', 2000, 1, 'schedule', 'bs/schedule/index', NULL, 1, 0, 'C', '0', '0', 'bs:schedule:list', '#', 'admin', '2024-02-29 18:36:19', '', NULL, '排班菜单');
INSERT INTO `sys_menu` VALUES (2047, '排班查询', 2046, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:schedule:query', '#', 'admin', '2024-02-29 18:36:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2048, '排班新增', 2046, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:schedule:add', '#', 'admin', '2024-02-29 18:36:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2049, '排班修改', 2046, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:schedule:edit', '#', 'admin', '2024-02-29 18:36:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2050, '排班删除', 2046, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:schedule:remove', '#', 'admin', '2024-02-29 18:36:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2051, '排班导出', 2046, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:schedule:export', '#', 'admin', '2024-02-29 18:36:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2052, '项目', 2001, 1, 'project', 'bs/project/index', NULL, 1, 0, 'C', '0', '0', 'bs:project:list', '#', 'admin', '2024-02-29 18:36:26', '', NULL, '项目菜单');
INSERT INTO `sys_menu` VALUES (2053, '项目查询', 2052, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:project:query', '#', 'admin', '2024-02-29 18:36:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2054, '项目新增', 2052, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:project:add', '#', 'admin', '2024-02-29 18:36:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2055, '项目修改', 2052, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:project:edit', '#', 'admin', '2024-02-29 18:36:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2056, '项目删除', 2052, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:project:remove', '#', 'admin', '2024-02-29 18:36:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2057, '项目导出', 2052, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:project:export', '#', 'admin', '2024-02-29 18:36:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2058, '订单', 2002, 1, 'order', 'bs/order/index', NULL, 1, 0, 'C', '0', '0', 'bs:order:list', '#', 'admin', '2024-02-29 18:36:32', '', NULL, '订单菜单');
INSERT INTO `sys_menu` VALUES (2059, '订单查询', 2058, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:order:query', '#', 'admin', '2024-02-29 18:36:32', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2060, '订单新增', 2058, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:order:add', '#', 'admin', '2024-02-29 18:36:32', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2061, '订单修改', 2058, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:order:edit', '#', 'admin', '2024-02-29 18:36:32', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2062, '订单删除', 2058, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:order:remove', '#', 'admin', '2024-02-29 18:36:32', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2063, '订单导出', 2058, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:order:export', '#', 'admin', '2024-02-29 18:36:32', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2070, '分类', 2001, 1, 'category', 'bs/category/index', NULL, 1, 0, 'C', '0', '0', 'bs:category:list', '#', 'admin', '2024-02-29 18:36:46', '', NULL, '分类菜单');
INSERT INTO `sys_menu` VALUES (2071, '分类查询', 2070, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:category:query', '#', 'admin', '2024-02-29 18:36:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2072, '分类新增', 2070, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:category:add', '#', 'admin', '2024-02-29 18:36:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2073, '分类修改', 2070, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:category:edit', '#', 'admin', '2024-02-29 18:36:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2074, '分类删除', 2070, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:category:remove', '#', 'admin', '2024-02-29 18:36:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2075, '分类导出', 2070, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:category:export', '#', 'admin', '2024-02-29 18:36:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2076, '购物车', 2002, 1, 'cart', 'bs/cart/index', NULL, 1, 0, 'C', '1', '1', 'bs:cart:list', '#', 'admin', '2024-02-29 18:36:53', 'admin', '2024-03-06 10:33:34', '购物车菜单');
INSERT INTO `sys_menu` VALUES (2077, '购物车查询', 2076, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:cart:query', '#', 'admin', '2024-02-29 18:36:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2078, '购物车新增', 2076, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:cart:add', '#', 'admin', '2024-02-29 18:36:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2079, '购物车修改', 2076, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:cart:edit', '#', 'admin', '2024-02-29 18:36:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2080, '购物车删除', 2076, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:cart:remove', '#', 'admin', '2024-02-29 18:36:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2081, '购物车导出', 2076, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:cart:export', '#', 'admin', '2024-02-29 18:36:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2082, '评价', 2003, 1, 'appraise', 'bs/appraise/index', NULL, 1, 0, 'C', '0', '0', 'bs:appraise:list', '#', 'admin', '2024-02-29 18:37:00', '', NULL, '评价菜单');
INSERT INTO `sys_menu` VALUES (2083, '评价查询', 2082, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:appraise:query', '#', 'admin', '2024-02-29 18:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2084, '评价新增', 2082, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:appraise:add', '#', 'admin', '2024-02-29 18:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2085, '评价修改', 2082, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:appraise:edit', '#', 'admin', '2024-02-29 18:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2086, '评价删除', 2082, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:appraise:remove', '#', 'admin', '2024-02-29 18:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2087, '评价导出', 2082, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'bs:appraise:export', '#', 'admin', '2024-02-29 18:37:00', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 384 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (197, '用户头像', 2, 'com.beautysalon.web.controller.system.SysProfileController.avatar()', 'POST', 1, 'admin', NULL, '/system/user/profile/avatar', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2024/02/28/blob_20240228220749A001.png\",\"code\":200}', 0, NULL, '2024-02-28 22:07:49', 70);
INSERT INTO `sys_oper_log` VALUES (198, '代码生成', 3, 'com.beautysalon.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', NULL, '/tool/gen/1,2,3,4,5,6,7', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:28:26', 48);
INSERT INTO `sys_oper_log` VALUES (199, '代码生成', 6, 'com.beautysalon.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"bs_user_appointment,bs_user_schedule,bs_category\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:37:54', 142);
INSERT INTO `sys_oper_log` VALUES (200, '代码生成', 6, 'com.beautysalon.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"bs_goods,bs_order,bs_order_info\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:38:08', 124);
INSERT INTO `sys_oper_log` VALUES (201, '代码生成', 6, 'com.beautysalon.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"bs_cart,bs_message,bs_appraise\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:38:13', 90);
INSERT INTO `sys_oper_log` VALUES (202, '代码生成', 3, 'com.beautysalon.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', NULL, '/tool/gen/11,12,13', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:42:27', 16);
INSERT INTO `sys_oper_log` VALUES (203, '代码生成', 3, 'com.beautysalon.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', NULL, '/tool/gen/8,9,10,14,15,16', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:43:31', 17);
INSERT INTO `sys_oper_log` VALUES (204, '代码生成', 6, 'com.beautysalon.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"bs_order_info,bs_appraise,bs_category,bs_project,bs_user_appointment,bs_user_schedule,bs_order,bs_cart\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 17:58:56', 227);
INSERT INTO `sys_oper_log` VALUES (205, '字典类型', 2, 'com.beautysalon.web.controller.system.SysDictTypeController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 22:15:44\",\"dictId\":100,\"dictName\":\"评价类型\",\"dictType\":\"appraise_type\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:00:32', 20);
INSERT INTO `sys_oper_log` VALUES (206, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 22:16:14\",\"default\":false,\"dictCode\":100,\"dictLabel\":\"评价\",\"dictSort\":0,\"dictType\":\"appraise_type\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:00:45', 12);
INSERT INTO `sys_oper_log` VALUES (207, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 22:16:14\",\"default\":false,\"dictCode\":100,\"dictLabel\":\"评价\",\"dictSort\":0,\"dictType\":\"appraise_type\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:01:17', 11);
INSERT INTO `sys_oper_log` VALUES (208, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 22:16:53\",\"default\":false,\"dictCode\":101,\"dictLabel\":\"回复\",\"dictSort\":1,\"dictType\":\"appraise_type\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:01:25', 10);
INSERT INTO `sys_oper_log` VALUES (209, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"留言\",\"dictSort\":2,\"dictType\":\"appraise_type\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:01:34', 8);
INSERT INTO `sys_oper_log` VALUES (210, '字典类型', 2, 'com.beautysalon.web.controller.system.SysDictTypeController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 22:36:50\",\"dictId\":101,\"dictName\":\"项目类型\",\"dictType\":\"project_type\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:12', 19);
INSERT INTO `sys_oper_log` VALUES (211, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 22:38:38\",\"default\":false,\"dictCode\":102,\"dictLabel\":\"项目\",\"dictSort\":0,\"dictType\":\"project_type\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:22', 11);
INSERT INTO `sys_oper_log` VALUES (212, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-10 23:31:37\",\"default\":false,\"dictCode\":103,\"dictLabel\":\"商品\",\"dictSort\":1,\"dictType\":\"project_type\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:28', 10);
INSERT INTO `sys_oper_log` VALUES (213, '字典类型', 3, 'com.beautysalon.web.controller.system.SysDictDataController.remove()', 'DELETE', 1, 'admin', NULL, '/system/dict/data/104', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:30', 16);
INSERT INTO `sys_oper_log` VALUES (214, '字典类型', 3, 'com.beautysalon.web.controller.system.SysDictDataController.remove()', 'DELETE', 1, 'admin', NULL, '/system/dict/data/105', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:31', 12);
INSERT INTO `sys_oper_log` VALUES (215, '字典类型', 3, 'com.beautysalon.web.controller.system.SysDictDataController.remove()', 'DELETE', 1, 'admin', NULL, '/system/dict/data/106', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:31', 9);
INSERT INTO `sys_oper_log` VALUES (216, '字典类型', 2, 'com.beautysalon.web.controller.system.SysDictTypeController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-13 12:24:12\",\"dictId\":102,\"dictName\":\"订单状态\",\"dictType\":\"order_status\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:02:55', 17);
INSERT INTO `sys_oper_log` VALUES (217, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-13 12:24:26\",\"default\":false,\"dictCode\":107,\"dictLabel\":\"待支付\",\"dictSort\":0,\"dictType\":\"order_status\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:03:08', 9);
INSERT INTO `sys_oper_log` VALUES (218, '字典数据', 2, 'com.beautysalon.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-01-13 12:24:37\",\"default\":false,\"dictCode\":108,\"dictLabel\":\"已支付\",\"dictSort\":1,\"dictType\":\"order_status\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:03:17', 10);
INSERT INTO `sys_oper_log` VALUES (219, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已完成\",\"dictSort\":2,\"dictType\":\"order_status\",\"dictValue\":\"2\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:03:29', 8);
INSERT INTO `sys_oper_log` VALUES (220, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已取消\",\"dictSort\":3,\"dictType\":\"order_status\",\"dictValue\":\"3\",\"listClass\":\"warning\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:03:41', 8);
INSERT INTO `sys_oper_log` VALUES (221, '字典类型', 1, 'com.beautysalon.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"预约状态\",\"dictType\":\"appointment_status\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:04:32', 7);
INSERT INTO `sys_oper_log` VALUES (222, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"可预约\",\"dictSort\":0,\"dictType\":\"appointment_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:04:51', 7);
INSERT INTO `sys_oper_log` VALUES (223, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已预约\",\"dictSort\":1,\"dictType\":\"appointment_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:04:59', 7);
INSERT INTO `sys_oper_log` VALUES (224, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"appraise\",\"className\":\"BsAppraise\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":196,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"类型 0评价 1回复 2留言\",\"columnId\":197,\"columnName\":\"type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"appraise_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ParentId\",\"columnComment\":\"父评价id\",\"columnId\":198,\"columnName\":\"parent_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"parentId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":true,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":true},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":199,\"columnName\":\"user_id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"String\",\"list\":true,\"params\":{},', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:04', 65);
INSERT INTO `sys_oper_log` VALUES (225, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2041', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:52', 13);
INSERT INTO `sys_oper_log` VALUES (226, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2042', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:53', 10);
INSERT INTO `sys_oper_log` VALUES (227, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2043', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:54', 8);
INSERT INTO `sys_oper_log` VALUES (228, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2044', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:55', 10);
INSERT INTO `sys_oper_log` VALUES (229, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2045', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:56', 10);
INSERT INTO `sys_oper_log` VALUES (230, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2040', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:07:58', 8);
INSERT INTO `sys_oper_log` VALUES (231, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2011', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:01', 9);
INSERT INTO `sys_oper_log` VALUES (232, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2012', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:02', 8);
INSERT INTO `sys_oper_log` VALUES (233, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2013', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:03', 9);
INSERT INTO `sys_oper_log` VALUES (234, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2014', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:04', 8);
INSERT INTO `sys_oper_log` VALUES (235, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2015', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:05', 8);
INSERT INTO `sys_oper_log` VALUES (236, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2010', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:06', 11);
INSERT INTO `sys_oper_log` VALUES (237, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"cart\",\"className\":\"BsCart\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":211,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户ID\",\"columnId\":212,\"columnName\":\"user_id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"GoodsId\",\"columnComment\":\"商品id\",\"columnId\":213,\"columnName\":\"goods_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"goodsId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CartNum\",\"columnComment\":\"商品数量\",\"columnId\":214,\"columnName\":\"cart_num\",\"columnType\":\"int unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"cartNum\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:08:52', 44);
INSERT INTO `sys_oper_log` VALUES (238, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"category\",\"className\":\"BsCategory\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":222,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"类型 0-项目 1-商品\",\"columnId\":223,\"columnName\":\"type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"project_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"名称\",\"columnId\":224,\"columnName\":\"name\",\"columnType\":\"varchar(16)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Pid\",\"columnComment\":\"父类别\",\"columnId\":225,\"columnName\":\"pid\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"pid\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"require', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:09:31', 40);
INSERT INTO `sys_oper_log` VALUES (239, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-10 20:46:13\",\"icon\":\"shopping\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2001,\"menuName\":\"项目管理\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"project\",\"perms\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:09:51', 15);
INSERT INTO `sys_oper_log` VALUES (240, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2023', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:09:58', 7);
INSERT INTO `sys_oper_log` VALUES (241, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2024', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:09:59', 10);
INSERT INTO `sys_oper_log` VALUES (242, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2025', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:00', 8);
INSERT INTO `sys_oper_log` VALUES (243, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2026', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:01', 6);
INSERT INTO `sys_oper_log` VALUES (244, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2027', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:02', 8);
INSERT INTO `sys_oper_log` VALUES (245, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2022', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:04', 11);
INSERT INTO `sys_oper_log` VALUES (246, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2017', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:06', 7);
INSERT INTO `sys_oper_log` VALUES (247, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2018', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:07', 8);
INSERT INTO `sys_oper_log` VALUES (248, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2019', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:08', 10);
INSERT INTO `sys_oper_log` VALUES (249, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2020', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:09', 8);
INSERT INTO `sys_oper_log` VALUES (250, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2021', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:10', 10);
INSERT INTO `sys_oper_log` VALUES (251, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2016', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:12', 9);
INSERT INTO `sys_oper_log` VALUES (252, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2029', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:14', 11);
INSERT INTO `sys_oper_log` VALUES (253, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2030', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:14', 6);
INSERT INTO `sys_oper_log` VALUES (254, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2031', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:15', 8);
INSERT INTO `sys_oper_log` VALUES (255, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2032', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:16', 7);
INSERT INTO `sys_oper_log` VALUES (256, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2033', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:17', 7);
INSERT INTO `sys_oper_log` VALUES (257, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2028', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:18', 9);
INSERT INTO `sys_oper_log` VALUES (258, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2035', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:23', 8);
INSERT INTO `sys_oper_log` VALUES (259, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2036', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:24', 7);
INSERT INTO `sys_oper_log` VALUES (260, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2037', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:24', 7);
INSERT INTO `sys_oper_log` VALUES (261, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2038', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:26', 11);
INSERT INTO `sys_oper_log` VALUES (262, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2039', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:28', 7);
INSERT INTO `sys_oper_log` VALUES (263, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2034', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:29', 8);
INSERT INTO `sys_oper_log` VALUES (264, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2005', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:34', 8);
INSERT INTO `sys_oper_log` VALUES (265, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2006', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:35', 7);
INSERT INTO `sys_oper_log` VALUES (266, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2007', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:36', 8);
INSERT INTO `sys_oper_log` VALUES (267, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2008', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:37', 8);
INSERT INTO `sys_oper_log` VALUES (268, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2009', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:38', 8);
INSERT INTO `sys_oper_log` VALUES (269, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2004', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:40', 9);
INSERT INTO `sys_oper_log` VALUES (270, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-10 20:47:03\",\"icon\":\"list\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2002,\"menuName\":\"订单管理\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"order\",\"perms\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:10:54', 8);
INSERT INTO `sys_oper_log` VALUES (271, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-10 20:45:12\",\"icon\":\"form\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"排班设置\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"schedule\",\"perms\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:11:16', 8);
INSERT INTO `sys_oper_log` VALUES (272, '代码生成', 3, 'com.beautysalon.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', NULL, '/tool/gen/23,24', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:11:44', 10);
INSERT INTO `sys_oper_log` VALUES (273, '代码生成', 6, 'com.beautysalon.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"bs_appointment,bs_schedule\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:11:48', 52);
INSERT INTO `sys_oper_log` VALUES (274, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"BsOrder\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":233,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":234,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OrderNo\",\"columnComment\":\"订单号\",\"columnId\":235,\"columnName\":\"order_no\",\"columnType\":\"varchar(32)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"orderNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OrderType\",\"columnComment\":\"订单类型 0-项目 1-商品\",\"columnId\":236,\"columnName\":\"order_type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"project_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"orderType\",\"javaType\":\"String\",\"list\":tr', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:33:48', 94);
INSERT INTO `sys_oper_log` VALUES (275, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"info\",\"className\":\"BsOrderInfo\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":249,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OrderId\",\"columnComment\":\"订单id\",\"columnId\":250,\"columnName\":\"order_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"orderId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProjectId\",\"columnComment\":\"项目id\",\"columnId\":251,\"columnName\":\"project_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"projectId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"项目名称\",\"columnId\":252,\"columnName\":\"name\",\"columnType\":\"varchar(128)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:34:11', 46);
INSERT INTO `sys_oper_log` VALUES (276, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"project\",\"className\":\"BsProject\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":262,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":22,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"类型 0-项目 1-商品\",\"columnId\":263,\"columnName\":\"type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:56\",\"dictType\":\"project_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":22,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"名称\",\"columnId\":264,\"columnName\":\"name\",\"columnType\":\"varchar(32)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":22,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Image\",\"columnComment\":\"项目图片\",\"columnId\":265,\"columnName\":\"image\",\"columnType\":\"varchar(256)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 17:58:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"image\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"qu', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:34:56', 46);
INSERT INTO `sys_oper_log` VALUES (277, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"appointment\",\"className\":\"BsAppointment\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":301,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ScheduleId\",\"columnComment\":\"排班id\",\"columnId\":302,\"columnName\":\"schedule_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"scheduleId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":303,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkDate\",\"columnComment\":\"排班日期\",\"columnId\":304,\"columnName\":\"work_date\",\"columnType\":\"date\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workDate\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"qu', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:35:10', 38);
INSERT INTO `sys_oper_log` VALUES (278, '代码生成', 2, 'com.beautysalon.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', NULL, '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"schedule\",\"className\":\"BsSchedule\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":313,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProjectId\",\"columnComment\":\"项目id\",\"columnId\":314,\"columnName\":\"project_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"projectId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkDate\",\"columnComment\":\"排班日期\",\"columnId\":315,\"columnName\":\"work_date\",\"columnType\":\"date\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workDate\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StartTime\",\"columnComment\":\"开始时间\",\"columnId\":316,\"columnName\":\"start_time\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 18:11:48\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"startTime\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":fa', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:35:32', 40);
INSERT INTO `sys_oper_log` VALUES (279, '代码生成', 8, 'com.beautysalon.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', NULL, '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"bs_appraise,bs_cart,bs_category,bs_order,bs_order_info,bs_project,bs_appointment,bs_schedule\"}', NULL, 0, NULL, '2024-02-29 18:35:36', 752);
INSERT INTO `sys_oper_log` VALUES (280, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-10 20:48:38\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2003,\"menuName\":\"评价管理\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"customer\",\"perms\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 18:39:51', 49);
INSERT INTO `sys_oper_log` VALUES (281, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":98,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:54:58', 13);
INSERT INTO `sys_oper_log` VALUES (282, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"tool\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":3,\"menuName\":\"系统工具\",\"menuType\":\"M\",\"orderNum\":99,\"params\":{},\"parentId\":0,\"path\":\"tool\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:55:02', 12);
INSERT INTO `sys_oper_log` VALUES (283, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"\",\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"log\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":108,\"menuName\":\"日志管理\",\"menuType\":\"M\",\"orderNum\":9,\"params\":{},\"parentId\":1,\"path\":\"log\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:55:08', 10);
INSERT INTO `sys_oper_log` VALUES (284, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/notice/index\",\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"message\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":107,\"menuName\":\"通知公告\",\"menuType\":\"C\",\"orderNum\":8,\"params\":{},\"parentId\":1,\"path\":\"notice\",\"perms\":\"system:notice:list\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:55:13', 11);
INSERT INTO `sys_oper_log` VALUES (285, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/config/index\",\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"edit\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":106,\"menuName\":\"参数设置\",\"menuType\":\"C\",\"orderNum\":7,\"params\":{},\"parentId\":1,\"path\":\"config\",\"perms\":\"system:config:list\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:55:18', 11);
INSERT INTO `sys_oper_log` VALUES (286, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/post/index\",\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"post\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":104,\"menuName\":\"岗位管理\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":1,\"path\":\"post\",\"perms\":\"system:post:list\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:55:25', 12);
INSERT INTO `sys_oper_log` VALUES (287, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/dept/index\",\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"tree\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":103,\"menuName\":\"部门管理\",\"menuType\":\"C\",\"orderNum\":4,\"params\":{},\"parentId\":1,\"path\":\"dept\",\"perms\":\"system:dept:list\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 20:55:29', 10);
INSERT INTO `sys_oper_log` VALUES (288, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:35:50\",\"id\":\"1\",\"name\":\"皮肤管理\",\"params\":{},\"pid\":\"0\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:35:50\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:35:50', 39);
INSERT INTO `sys_oper_log` VALUES (289, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:36:01\",\"id\":\"2\",\"name\":\"身体管理\",\"params\":{},\"pid\":\"0\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:36:01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:36:01', 5);
INSERT INTO `sys_oper_log` VALUES (290, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:36:14\",\"id\":\"3\",\"name\":\"外形管理\",\"params\":{},\"pid\":\"0\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:36:14\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:36:15', 5);
INSERT INTO `sys_oper_log` VALUES (291, '分类', 2, 'com.beautysalon.bs.controller.BsCategoryController.edit()', 'PUT', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:35:50\",\"delFlag\":\"0\",\"id\":\"1\",\"name\":\"深层清洁\",\"params\":{},\"pid\":\"1\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:36:28\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:36:28', 66);
INSERT INTO `sys_oper_log` VALUES (292, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:37:17\",\"id\":\"4\",\"name\":\"深层清洁\",\"params\":{},\"pid\":\"1\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:37:17\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:37:17', 5);
INSERT INTO `sys_oper_log` VALUES (293, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:40:37\",\"id\":\"5\",\"name\":\"光子嫩肤\",\"params\":{},\"pid\":\"1\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:40:37\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:40:37', 6);
INSERT INTO `sys_oper_log` VALUES (294, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:40:51\",\"id\":\"6\",\"name\":\"古法头疗\",\"params\":{},\"pid\":\"2\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:40:51\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:40:51', 5);
INSERT INTO `sys_oper_log` VALUES (295, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:40:59\",\"id\":\"7\",\"name\":\"美甲\",\"params\":{},\"pid\":\"3\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:40:59\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:40:59', 18);
INSERT INTO `sys_oper_log` VALUES (296, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:41:23\",\"id\":\"8\",\"name\":\"热玛吉抗衰\",\"params\":{},\"pid\":\"1\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:41:23\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:41:23', 6);
INSERT INTO `sys_oper_log` VALUES (297, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":\"4\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:51:20\",\"descript\":\"深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁\",\"detail\":\"<p>深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁深层清洁<img src=\\\"http://localhost:8080/profile/upload/2024/02/29/皮肤管理_20240229215112A001.jpeg\\\"></p>\",\"id\":1,\"image\":\"/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg\",\"name\":\"深层清洁深层清洁深层清洁深层清洁深层清洁\",\"params\":{},\"price\":188,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:51:20\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:51:20', 15);
INSERT INTO `sys_oper_log` VALUES (298, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":\"5\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:54:33\",\"descript\":\"光子嫩肤光子嫩肤光子嫩肤光子嫩肤\",\"detail\":\"<p>光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤光子嫩肤<img src=\\\"http://localhost:8080/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215427A002.jpeg\\\"></p>\",\"id\":2,\"image\":\"/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg\",\"name\":\"光子嫩肤\",\"params\":{},\"price\":288,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:54:33\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:54:33', 40);
INSERT INTO `sys_oper_log` VALUES (299, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":\"6\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:35\",\"descript\":\"古法头疗古法头疗古法头疗古法头疗\",\"detail\":\"<p>古法头疗古法头疗古法头疗古法头疗古法头疗古法头疗古法头疗古法头疗古法头疗古法头疗<img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":3,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"古法头疗古法头疗\",\"params\":{},\"price\":388,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 21:55:35\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 21:55:35', 9);
INSERT INTO `sys_oper_log` VALUES (300, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":\"6\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"净化排毒\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":3,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:01:30\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:01:30', 41);
INSERT INTO `sys_oper_log` VALUES (301, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":\"5\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:54:34\",\"delFlag\":\"0\",\"descript\":\"小针拉面皮手术\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215427A002.jpeg\\\"></p>\",\"id\":2,\"image\":\"/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg\",\"name\":\"小针拉面皮手术\",\"params\":{},\"price\":288,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:02:48\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:02:48', 10);
INSERT INTO `sys_oper_log` VALUES (302, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":\"4\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:51:21\",\"delFlag\":\"0\",\"descript\":\"果酸换肤\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">果酸换肤主要是利用高浓度的果酸涂抹在皮肤上,能够去除老化的角质,还能够促进皮肤的新陈代谢,能够改善脸部皮肤毛孔粗大、油脂分泌旺盛等症状,同时还可以改善皮肤暗黄、粗糙等情况。但在治疗后可能会导致皮肤出现红肿、疼痛等不良反应,患者要在医生的指导下进行治疗,以免对皮肤造成损伤。</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/皮肤管理_20240229215112A001.jpeg\\\"></p>\",\"id\":1,\"image\":\"/profile/upload/2024/02/29/皮肤管理_20240229215115A002.jpeg\",\"name\":\"果酸换肤\",\"params\":{},\"price\":188,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:03:20\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:03:20', 8);
INSERT INTO `sys_oper_log` VALUES (303, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-02-29 22:04:24\",\"endTime\":\"10:00\",\"id\":1,\"params\":{},\"projectId\":3,\"startTime\":\"09:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:04:24\",\"workDate\":\"2024-03-01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:04:24', 29);
INSERT INTO `sys_oper_log` VALUES (304, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"endTime\":\"10:00\",\"params\":{},\"projectId\":3,\"startTime\":\"09:00\",\"workDate\":\"2024-03-01\"}', NULL, 1, '该时间段已排过班', '2024-02-29 22:22:06', 35);
INSERT INTO `sys_oper_log` VALUES (305, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-02-29 22:22:12\",\"endTime\":\"11:00\",\"id\":2,\"params\":{},\"projectId\":3,\"startTime\":\"10:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:22:12\",\"workDate\":\"2024-03-01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:22:12', 23);
INSERT INTO `sys_oper_log` VALUES (306, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-02-29 22:22:23\",\"endTime\":\"12:00\",\"id\":3,\"params\":{},\"projectId\":3,\"startTime\":\"11:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:22:23\",\"workDate\":\"2024-03-01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:22:23', 9);
INSERT INTO `sys_oper_log` VALUES (307, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"endTime\":\"12:00\",\"params\":{},\"projectId\":3,\"startTime\":\"11:00\",\"workDate\":\"2024-03-01\"}', NULL, 1, '该时间段已排过班', '2024-02-29 22:22:46', 7);
INSERT INTO `sys_oper_log` VALUES (308, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-02-29 22:22:50\",\"endTime\":\"13:00\",\"id\":4,\"params\":{},\"projectId\":3,\"startTime\":\"12:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-02-29 22:22:50\",\"workDate\":\"2024-03-01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-02-29 22:22:50', 9);
INSERT INTO `sys_oper_log` VALUES (309, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/config/index\",\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"edit\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":106,\"menuName\":\"参数设置\",\"menuType\":\"C\",\"orderNum\":7,\"params\":{},\"parentId\":1,\"path\":\"config\",\"perms\":\"system:config:list\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-01 12:33:44', 27);
INSERT INTO `sys_oper_log` VALUES (310, '参数管理', 9, 'com.beautysalon.web.controller.system.SysConfigController.refreshCache()', 'DELETE', 1, 'admin', NULL, '/system/config/refreshCache', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-01 12:33:55', 18);
INSERT INTO `sys_oper_log` VALUES (311, '分类', 2, 'com.beautysalon.bs.controller.BsCategoryController.edit()', 'PUT', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"cover\":\"/profile/upload/2024/03/02/f66c13b8bdf1fb0c9134112a062fb439_20240302121450A001.jpeg\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:35:50\",\"delFlag\":\"0\",\"id\":\"1\",\"name\":\"皮肤管理\",\"params\":{},\"pid\":\"0\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 12:14:51\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 12:14:52', 75);
INSERT INTO `sys_oper_log` VALUES (312, '分类', 2, 'com.beautysalon.bs.controller.BsCategoryController.edit()', 'PUT', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"cover\":\"/profile/upload/2024/03/02/cec831012521d4dfc2007bd31019b725_20240302121501A002.jpeg\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:36:02\",\"delFlag\":\"0\",\"id\":\"2\",\"name\":\"身体管理\",\"params\":{},\"pid\":\"0\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 12:15:02\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 12:15:02', 6);
INSERT INTO `sys_oper_log` VALUES (313, '分类', 2, 'com.beautysalon.bs.controller.BsCategoryController.edit()', 'PUT', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"cover\":\"/profile/upload/2024/03/02/620239678b94574146f9393cf395ad81_20240302121506A003.jpg\",\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:36:15\",\"delFlag\":\"0\",\"id\":\"3\",\"name\":\"外形管理\",\"params\":{},\"pid\":\"0\",\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 12:15:07\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 12:15:07', 23);
INSERT INTO `sys_oper_log` VALUES (314, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":3,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:53:59\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:53:59', 33);
INSERT INTO `sys_oper_log` VALUES (315, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":6,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:17\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:17', 6);
INSERT INTO `sys_oper_log` VALUES (316, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":9,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:21\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:21', 6);
INSERT INTO `sys_oper_log` VALUES (317, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":12,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:25', 6);
INSERT INTO `sys_oper_log` VALUES (318, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":15,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:29\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:29', 5);
INSERT INTO `sys_oper_log` VALUES (319, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":18,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:34\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:34', 6);
INSERT INTO `sys_oper_log` VALUES (320, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":5,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:54:34\",\"delFlag\":\"0\",\"descript\":\"光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215427A002.jpeg\\\"></p>\",\"id\":2,\"image\":\"/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg\",\"name\":\"小针拉面皮手术\",\"params\":{},\"price\":288,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:40\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:40', 7);
INSERT INTO `sys_oper_log` VALUES (321, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":5,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:54:34\",\"delFlag\":\"0\",\"descript\":\"光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215427A002.jpeg\\\"></p>\",\"id\":5,\"image\":\"/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg\",\"name\":\"小针拉面皮手术\",\"params\":{},\"price\":288,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:45\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:45', 6);
INSERT INTO `sys_oper_log` VALUES (322, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":5,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:54:34\",\"delFlag\":\"0\",\"descript\":\"光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">光子嫩肤是一种先进的高科技美容项目，采用特定的宽光谱彩光，直接照射于皮肤表面，它可以穿透至皮肤深层，选择性作用于皮下色素或血管，分解色斑，闭合异常的毛细血管，同时光子还能刺激皮下胶原蛋白的增生。</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215427A002.jpeg\\\"></p>\",\"id\":8,\"image\":\"/profile/upload/2024/02/29/4aa8b7908e7e24d9fe17b7aec8996891_20240229215422A001.jpeg\",\"name\":\"小针拉面皮手术\",\"params\":{},\"price\":288,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:54:50\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:54:50', 6);
INSERT INTO `sys_oper_log` VALUES (323, '项目', 2, 'com.beautysalon.bs.controller.BsProjectController.edit()', 'PUT', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":6,\"createBy\":\"admin\",\"createTime\":\"2024-02-29 21:55:36\",\"delFlag\":\"0\",\"descript\":\"解毒祛瘀\",\"detail\":\"<p><span style=\\\"color: rgb(51, 51, 51);\\\">调理头皮油脂平衡,重建头皮屏障功能,改善头皮微环境,修复毛囊营养成分及微量元素,长期使用能使头发乌黑亮丽,强健发根预防脱发</span><img src=\\\"http://localhost:8080/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215530A004.jpg\\\"></p>\",\"id\":3,\"image\":\"/profile/upload/2024/02/29/33baff3fa9227093362dde60bf7c36d0_20240229215526A003.jpg\",\"name\":\"太极汤\",\"params\":{},\"price\":388,\"sort\":0,\"type\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-02 22:56:14\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-02 22:56:14', 6);
INSERT INTO `sys_oper_log` VALUES (324, '角色管理', 1, 'com.beautysalon.web.controller.system.SysRoleController.add()', 'POST', 1, 'admin', NULL, '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptCheckStrictly\":true,\"deptIds\":[],\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[],\"params\":{},\"roleId\":100,\"roleKey\":\"doctor\",\"roleName\":\"医师\",\"roleSort\":0,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 11:39:58', 38);
INSERT INTO `sys_oper_log` VALUES (325, '用户管理', 1, 'com.beautysalon.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"医师1\",\"params\":{},\"postIds\":[],\"roleIds\":[100],\"sex\":\"0\",\"status\":\"0\",\"userId\":3,\"userName\":\"doctor1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 11:40:54', 112);
INSERT INTO `sys_oper_log` VALUES (326, '用户管理', 1, 'com.beautysalon.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"医师2\",\"params\":{},\"postIds\":[],\"roleIds\":[100],\"status\":\"0\",\"userId\":4,\"userName\":\"doctor2\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 11:43:30', 108);
INSERT INTO `sys_oper_log` VALUES (327, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师3\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":5,\"userName\":\"doctor3\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:22:48', 79);
INSERT INTO `sys_oper_log` VALUES (328, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师4\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":6,\"userName\":\"doctor4\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:22:51', 17);
INSERT INTO `sys_oper_log` VALUES (329, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师5\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":7,\"userName\":\"doctor5\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:22:54', 15);
INSERT INTO `sys_oper_log` VALUES (330, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师6\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":8,\"userName\":\"doctor6\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:22:57', 16);
INSERT INTO `sys_oper_log` VALUES (331, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师7\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":9,\"userName\":\"doctor7\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:23:01', 15);
INSERT INTO `sys_oper_log` VALUES (332, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师8\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":10,\"userName\":\"doctor8\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:23:04', 18);
INSERT INTO `sys_oper_log` VALUES (333, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师9\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":11,\"userName\":\"doctor9\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:23:08', 15);
INSERT INTO `sys_oper_log` VALUES (334, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师10\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":12,\"userName\":\"doctor10\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:23:10', 14);
INSERT INTO `sys_oper_log` VALUES (335, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师11\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":13,\"userName\":\"doctor11\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:23:13', 14);
INSERT INTO `sys_oper_log` VALUES (336, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"医师12\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"roleIds\":[100],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":14,\"userName\":\"doctor12\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 12:23:15', 17);
INSERT INTO `sys_oper_log` VALUES (337, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-03 15:53:01\",\"endTime\":\"10:00\",\"id\":5,\"params\":{},\"projectId\":3,\"startTime\":\"09:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-03 15:53:01\",\"workDate\":\"2024-03-04\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 15:53:01', 35);
INSERT INTO `sys_oper_log` VALUES (338, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-03 17:00:50\",\"endTime\":\"14:00\",\"id\":6,\"params\":{},\"projectId\":3,\"startTime\":\"13:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-03 17:00:50\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 17:00:50', 25);
INSERT INTO `sys_oper_log` VALUES (339, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-03 17:00:59\",\"endTime\":\"15:00\",\"id\":7,\"params\":{},\"projectId\":3,\"startTime\":\"14:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-03 17:00:59\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 17:00:59', 7);
INSERT INTO `sys_oper_log` VALUES (340, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-03 17:01:09\",\"endTime\":\"16:00\",\"id\":8,\"params\":{},\"projectId\":3,\"startTime\":\"15:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-03 17:01:09\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 17:01:09', 8);
INSERT INTO `sys_oper_log` VALUES (341, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-03 17:01:18\",\"endTime\":\"17:00\",\"id\":9,\"params\":{},\"projectId\":3,\"startTime\":\"16:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-03 17:01:18\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-03 17:01:18', 8);
INSERT INTO `sys_oper_log` VALUES (342, '字典类型', 1, 'com.beautysalon.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"肤质\",\"dictType\":\"skin_type\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:41:15', 17);
INSERT INTO `sys_oper_log` VALUES (343, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"油性\",\"dictSort\":0,\"dictType\":\"skin_type\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:42:30', 9);
INSERT INTO `sys_oper_log` VALUES (344, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"中性\",\"dictSort\":1,\"dictType\":\"skin_type\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:42:37', 8);
INSERT INTO `sys_oper_log` VALUES (345, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"干性\",\"dictSort\":2,\"dictType\":\"skin_type\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:42:43', 8);
INSERT INTO `sys_oper_log` VALUES (346, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"混合性\",\"dictSort\":3,\"dictType\":\"skin_type\",\"dictValue\":\"3\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:42:50', 7);
INSERT INTO `sys_oper_log` VALUES (347, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"敏感性\",\"dictSort\":4,\"dictType\":\"skin_type\",\"dictValue\":\"4\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:42:56', 8);
INSERT INTO `sys_oper_log` VALUES (348, '字典数据', 1, 'com.beautysalon.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"问题性\",\"dictSort\":5,\"dictType\":\"skin_type\",\"dictValue\":\"5\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 00:43:02', 7);
INSERT INTO `sys_oper_log` VALUES (349, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2089', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 15:46:03', 28);
INSERT INTO `sys_oper_log` VALUES (350, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2090', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 15:46:04', 12);
INSERT INTO `sys_oper_log` VALUES (351, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2091', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 15:46:05', 12);
INSERT INTO `sys_oper_log` VALUES (352, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2092', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 15:46:06', 13);
INSERT INTO `sys_oper_log` VALUES (353, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2093', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 15:46:07', 10);
INSERT INTO `sys_oper_log` VALUES (354, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2088', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 15:46:08', 11);
INSERT INTO `sys_oper_log` VALUES (355, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"age\":26,\"allergyHistory\":\"皮肤瘙痒、长红斑、丘疹\",\"avatar\":\"/profile/avatar/2024/02/28/blob_20240228220749A001.png\",\"balance\":97672,\"createBy\":\"\",\"createTime\":\"2024-01-13 21:59:07\",\"delFlag\":\"0\",\"email\":\"1074237988@qq.com\",\"loginDate\":\"2024-03-04 17:30:28\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"张三\",\"params\":{},\"phonenumber\":\"18888888888\",\"postIds\":[],\"roleIds\":[2],\"roles\":[],\"sex\":\"0\",\"skin\":\"1\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":2,\"userName\":\"18888888888\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 17:31:09', 46);
INSERT INTO `sys_oper_log` VALUES (356, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"age\":20,\"allergyHistory\":\"无过敏史\",\"avatar\":\"\",\"balance\":0,\"createBy\":\"\",\"createTime\":\"2024-03-04 12:58:49\",\"delFlag\":\"0\",\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"ls\",\"params\":{},\"phonenumber\":\"16666666666\",\"postIds\":[],\"roleIds\":[2],\"roles\":[],\"sex\":\"0\",\"skin\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":15,\"userName\":\"ls\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 17:31:24', 20);
INSERT INTO `sys_oper_log` VALUES (357, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"age\":26,\"allergyHistory\":\"皮肤瘙痒、长红斑、丘疹\",\"avatar\":\"/profile/avatar/2024/02/28/blob_20240228220749A001.png\",\"balance\":98448,\"createBy\":\"\",\"createTime\":\"2024-01-13 21:59:07\",\"delFlag\":\"0\",\"email\":\"1074237988@qq.com\",\"loginDate\":\"2024-03-04 18:09:26\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"张三\",\"params\":{},\"phonenumber\":\"18888888888\",\"postIds\":[],\"roleIds\":[2],\"roles\":[],\"sex\":\"0\",\"skin\":\"1\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":2,\"userName\":\"18888888888\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-04 18:10:44', 31);
INSERT INTO `sys_oper_log` VALUES (358, '用户头像', 2, 'com.beautysalon.web.controller.system.SysProfileController.avatar()', 'POST', 1, 'doctor1', NULL, '/system/user/profile/avatar', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png\",\"code\":200}', 0, NULL, '2024-03-05 01:07:30', 63);
INSERT INTO `sys_oper_log` VALUES (359, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png\",\"balance\":0,\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:40:54\",\"delFlag\":\"0\",\"email\":\"\",\"loginDate\":\"2024-03-05 01:05:50\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"美白医师\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"remark\":\"亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评\",\"roleIds\":[100],\"roles\":[{\"admin\":false,\"dataScope\":\"1\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":100,\"roleKey\":\"doctor\",\"roleName\":\"医师\",\"roleSort\":0,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":3,\"userName\":\"doctor1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 12:09:42', 43);
INSERT INTO `sys_oper_log` VALUES (360, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"/profile/avatar/2024/02/28/blob_20240228220749A001.png\",\"balance\":0,\"createBy\":\"admin\",\"createTime\":\"2024-03-03 11:43:30\",\"delFlag\":\"0\",\"email\":\"\",\"loginDate\":\"2024-03-04 17:32:49\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"美白医师\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[],\"remark\":\"国际整形美容协会中国分会会员，整形外科大韩美容学会正式会员，师从于整形外科医生宋儒耀教授，根据求美者的整体条件来进行美学设计，多次受邀参加中韩整形技术研讨会，为人务实低调、崇尚医德，起到养颜美容的效果，并多次以中方主讲嘉宾的身份受邀参与国际性医学美容研讨会，中医药科技发展计划项目1项，主持及参与专著编写、市科研课题多项\",\"roleIds\":[100],\"roles\":[{\"admin\":false,\"dataScope\":\"1\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":100,\"roleKey\":\"doctor\",\"roleName\":\"医师\",\"roleSort\":0,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":4,\"userName\":\"doctor2\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 12:10:08', 17);
INSERT INTO `sys_oper_log` VALUES (361, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-05 12:53:10\",\"endTime\":\"10:00\",\"id\":10,\"params\":{},\"projectId\":6,\"startTime\":\"09:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 12:53:10\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 12:53:10', 56);
INSERT INTO `sys_oper_log` VALUES (362, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-05 12:54:37\",\"endTime\":\"11:00\",\"id\":11,\"params\":{},\"projectId\":6,\"startTime\":\"10:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 12:54:37\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 12:54:37', 27);
INSERT INTO `sys_oper_log` VALUES (363, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-05 12:54:45\",\"endTime\":\"12:00\",\"id\":12,\"params\":{},\"projectId\":6,\"startTime\":\"11:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 12:54:45\",\"workDate\":\"2024-03-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 12:54:45', 8);
INSERT INTO `sys_oper_log` VALUES (364, '用户管理', 2, 'com.beautysalon.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"age\":26,\"allergyHistory\":\"皮肤瘙痒、长红斑、丘疹\",\"avatar\":\"/profile/avatar/2024/02/28/blob_20240228220749A001.png\",\"balance\":98060,\"createBy\":\"\",\"createTime\":\"2024-01-13 21:59:07\",\"delFlag\":\"0\",\"email\":\"1074237988@qq.com\",\"loginDate\":\"2024-03-05 14:47:32\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"张三\",\"params\":{},\"phonenumber\":\"18888888888\",\"postIds\":[],\"roleIds\":[2],\"roles\":[],\"sex\":\"0\",\"skin\":\"1\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":2,\"userName\":\"18888888888\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 14:48:55', 22);
INSERT INTO `sys_oper_log` VALUES (365, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:18:35\",\"id\":\"9\",\"name\":\"面膜\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:18:35\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:18:35', 24);
INSERT INTO `sys_oper_log` VALUES (366, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:18:45\",\"id\":\"10\",\"name\":\"洗面奶\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:18:45\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:18:45', 5);
INSERT INTO `sys_oper_log` VALUES (367, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:19:01\",\"id\":\"11\",\"name\":\"水乳霜精华\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:19:01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:19:01', 5);
INSERT INTO `sys_oper_log` VALUES (368, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:19:07\",\"id\":\"12\",\"name\":\"洗发水\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:19:07\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:19:07', 5);
INSERT INTO `sys_oper_log` VALUES (369, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:19:15\",\"id\":\"13\",\"name\":\"脱毛仪\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:19:15\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:19:15', 4);
INSERT INTO `sys_oper_log` VALUES (370, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:19:22\",\"id\":\"14\",\"name\":\"按摩精油\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:19:22\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:19:22', 6);
INSERT INTO `sys_oper_log` VALUES (371, '分类', 1, 'com.beautysalon.bs.controller.BsCategoryController.add()', 'POST', 1, 'admin', NULL, '/bs/category', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"createTime\":\"2024-03-05 18:19:31\",\"id\":\"15\",\"name\":\"按摩仪\",\"params\":{},\"pid\":0,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 18:19:31\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 18:19:31', 4);
INSERT INTO `sys_oper_log` VALUES (372, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":9,\"createBy\":\"admin\",\"createTime\":\"2024-03-05 19:49:10\",\"descript\":\"蒂佳婷（Dr.Jart）水动力活力水润蓝丸面膜5片/盒 玻尿酸补水保湿 男女护肤品\",\"detail\":\"<p><span style=\\\"color: rgb(102, 102, 102);\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/RhXRytuXOHYU1cKMYGxvqA.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/QdUNmvVpqeMtjrwqCjCKhg.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/FmOW3GCGclQDMZJ6x88q2w.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/7JLIafsJhP-9KAc5yJANSg.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/0AnXiWVG2erpkTd6lnW1qA.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/NzMw0HbpPlbFldjmpGlXhg.jpg\\\"></span></p>\",\"id\":25,\"image\":\"/profile/upload/2024/03/05/edbf988b03c226d035dec6b94df2115c_20240305183652A001.jpeg\",\"name\":\"蒂佳婷面膜\",\"params\":{},\"price\":68,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 19:49:10\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 19:49:10', 33);
INSERT INTO `sys_oper_log` VALUES (373, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":10,\"createBy\":\"admin\",\"createTime\":\"2024-03-05 19:52:41\",\"descript\":\"净彻排浊，一支双效。蕴含强吸附力“磁性粘土”，深入肌肤里层清洁\",\"detail\":\"<p><span style=\\\"color: rgb(102, 102, 102);\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/157872703368098537660228_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/262374670679499519302107_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/154228210219755508251087_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/943670790641913480634055_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/188665822011816708706769_x.jpg\\\"></span></p>\",\"image\":\"/profile/upload/2024/03/05/66awV33vGdNB2f6LBvJofQ_20240305195236A001.jpg\",\"name\":\"雅诗兰黛(Estee Lauder)红石榴洗面奶125ml 鲜亮焕采泡沫洁面乳 延缓氧化 卸妆洁面二合一\",\"params\":{},\"price\":360,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 19:52:41\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'name\' at row 1\r\n### The error may exist in com/beautysalon/bs/mapper/BsProjectMapper.java (best guess)\r\n### The error may involve com.beautysalon.bs.mapper.BsProjectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO bs_project  ( type, name, image, descript, detail, category_id, price,    create_by, create_time, update_by, update_time )  VALUES  ( ?, ?, ?, ?, ?, ?, ?,    ?, ?, ?, ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'name\' at row 1\n; Data truncation: Data too long for column \'name\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'name\' at row 1', '2024-03-05 19:52:41', 98);
INSERT INTO `sys_oper_log` VALUES (374, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":10,\"createBy\":\"admin\",\"createTime\":\"2024-03-05 19:52:57\",\"descript\":\"净彻排浊，一支双效。蕴含强吸附力“磁性粘土”，深入肌肤里层清洁\",\"detail\":\"<p><span style=\\\"color: rgb(102, 102, 102);\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/157872703368098537660228_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/262374670679499519302107_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/154228210219755508251087_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/943670790641913480634055_x.jpg\\\"><img src=\\\"https://image.suning.cn/uimg/sop/commodity/188665822011816708706769_x.jpg\\\"></span></p>\",\"id\":26,\"image\":\"/profile/upload/2024/03/05/66awV33vGdNB2f6LBvJofQ_20240305195236A001.jpg\",\"name\":\"雅诗兰黛(Estee Lauder)红石榴洗面奶125ml 鲜亮焕采泡沫洁面乳 延缓氧化 卸妆洁面二合一\",\"params\":{},\"price\":360,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 19:52:57\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 19:52:57', 11);
INSERT INTO `sys_oper_log` VALUES (375, '项目', 1, 'com.beautysalon.bs.controller.BsProjectController.add()', 'POST', 1, 'admin', NULL, '/bs/project', '127.0.0.1', '内网IP', '{\"categoryId\":9,\"createBy\":\"admin\",\"createTime\":\"2024-03-05 19:54:25\",\"descript\":\"面膜内含有亚马逊白泥、翠叶芦荟萃取等肌肤净致成分，能够有效帮助肌肤净化毛孔，深层清洁肌肤\",\"detail\":\"<p><span style=\\\"color: rgb(102, 102, 102);\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/e3kIep1UuO0fj-RS4S9XRA.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ve9uDV7uEZQOXiwRy5MQhA.jpg\\\"><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6ip_0WdRfATeIqWme_YOwg.jpg\\\"></span></p>\",\"id\":27,\"image\":\"/profile/upload/2024/03/05/Tamy0ztuyJ1706836478228_20240305195420A002.png\",\"name\":\"Kiehl’s 科颜氏亚马逊白泥净肤净致面膜 125ml/罐 提亮肤色 清洁面膜\",\"params\":{},\"price\":169,\"type\":\"1\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-05 19:54:25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-05 19:54:25', 6);
INSERT INTO `sys_oper_log` VALUES (376, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2065', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:07', 27);
INSERT INTO `sys_oper_log` VALUES (377, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2066', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:08', 10);
INSERT INTO `sys_oper_log` VALUES (378, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2067', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:09', 10);
INSERT INTO `sys_oper_log` VALUES (379, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2068', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:10', 9);
INSERT INTO `sys_oper_log` VALUES (380, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2069', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:12', 12);
INSERT INTO `sys_oper_log` VALUES (381, '菜单管理', 3, 'com.beautysalon.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/system/menu/2064', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:13', 9);
INSERT INTO `sys_oper_log` VALUES (382, '菜单管理', 2, 'com.beautysalon.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"bs/cart/index\",\"createTime\":\"2024-02-29 18:36:53\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2076,\"menuName\":\"购物车\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2002,\"path\":\"cart\",\"perms\":\"bs:cart:list\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:33:34', 30);
INSERT INTO `sys_oper_log` VALUES (383, '排班', 1, 'com.beautysalon.bs.controller.BsScheduleController.add()', 'POST', 1, 'admin', NULL, '/bs/schedule', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2024-03-06 10:39:59\",\"endTime\":\"10:00\",\"id\":13,\"params\":{},\"projectId\":3,\"startTime\":\"09:00\",\"updateBy\":\"admin\",\"updateTime\":\"2024-03-06 10:39:59\",\"workDate\":\"2024-03-06\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-03-06 10:39:59', 34);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-09 00:10:11', '普通角色');
INSERT INTO `sys_role` VALUES (100, '医师', 'doctor', 0, '1', 1, 1, '0', '0', 'admin', '2024-03-03 11:39:58', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `balance` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '余额',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `skin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '肤质',
  `allergy_history` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '过敏史',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '超级管理员', '00', '30ENG@163.com', '15888888888', '1', '/profile/avatar/2024/02/28/blob_20240228220749A001.png', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2024-03-06 10:39:40', 'admin', '2024-01-08 23:45:26', '', '2024-03-06 10:39:39', '管理员', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (2, NULL, '18888888888', '张三', '00', '1074237988@qq.com', '18888888888', '0', '/profile/avatar/2024/02/28/blob_20240228220749A001.png', '$2a$10$TletiAanvPAkeyWOkcI0A.coR4WmymLaZAgmJF8eIfxsSJvOwo2vm', '0', '0', '192.168.0.106', '2024-03-06 22:34:10', '', '2024-01-13 21:59:07', 'admin', '2024-03-06 22:34:09', NULL, 95302.00, 26, '1', '皮肤瘙痒、长红斑、丘疹');
INSERT INTO `sys_user` VALUES (3, NULL, 'doctor1', '美白医师', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$GJR.vzRg65mEpvy.s4XYWOTozoMfau8IWs8NbBWFsSmg.3nIDEsv.', '0', '0', '192.168.0.106', '2024-03-06 22:31:15', 'admin', '2024-03-03 11:40:54', 'admin', '2024-03-06 22:31:14', '亚太地区面部整形美容美白外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (4, NULL, 'doctor2', '美白医师', '00', '', '', '0', '/profile/avatar/2024/02/28/blob_20240228220749A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '127.0.0.1', '2024-03-04 17:32:49', 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-05 12:10:08', '国际整形美容美白协会中国分会会员，整形外科大韩美容学会正式会员，师从于整形外科医生宋儒耀教授，根据求美者的整体条件来进行美学设计，多次受邀参加中韩整形技术研讨会，为人务实低调、崇尚医德，起到养颜美容的效果，并多次以中方主讲嘉宾的身份受邀参与国际性医学美容研讨会，中医药科技发展计划项目1项，主持及参与专著编写、市科研课题多项', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (5, NULL, 'doctor3', '医师3', '00', '', '', '0', '/profile/avatar/2024/02/28/blob_20240228220749A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:22:48', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (6, NULL, 'doctor4', '医师4', '00', '', '', '0', '/profile/avatar/2024/02/28/blob_20240228220749A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '127.0.0.1', '2024-03-05 14:47:19', 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-05 14:47:19', '亚太地区面部整形美容美白外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (7, NULL, 'doctor5', '医师5', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:22:54', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (8, NULL, 'doctor6', '医师6', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:22:57', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (9, NULL, 'doctor7', '医师7', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:23:01', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (10, NULL, 'doctor8', '医师8', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:23:04', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (11, NULL, 'doctor9', '医师9', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:23:07', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (12, NULL, 'doctor10', '医师10', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:23:10', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (13, NULL, 'doctor11', '医师11', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:23:13', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (14, NULL, 'doctor12', '医师12', '00', '', '', '0', '/profile/avatar/2024/03/05/1709572050054_20240305010730A001.png', '$2a$10$ZPBbQB2ryAQVfhEDjKEAA.uiuRHdedFdhbL7QHx3yJ.Ank0QvaWd.', '0', '0', '', NULL, 'admin', '2024-03-03 11:43:30', 'admin', '2024-03-03 12:23:15', '亚太地区面部整形美容外科学会会员，根据多年的不断研究，2006-2009年在东莞市大学临川医学院学习，在精细五官整形、微创注射、自体脂肪注射美容等积累了丰富的经验，为患者提供优质的美容服务，具有***的正畸技术和服务理念， 擅长:眼部面部轮廓胸部，其自然逼真的效果受到患者的高度好评，编写了5篇论文，赢得了爱美人士的肯定和好评', 0.00, NULL, NULL, NULL);
INSERT INTO `sys_user` VALUES (15, NULL, 'ls', 'ls', '00', '', '16666666666', '0', '', '$2a$10$FUClMBhZaQxO9C.Mjg0nD.skX9wbcJENfdYNsVDo.GY9Oon/CJQj.', '0', '0', '', NULL, '', '2024-03-04 12:58:49', 'admin', '2024-03-04 17:31:24', NULL, 0.00, 20, '0', '无过敏史');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (3, 100);
INSERT INTO `sys_user_role` VALUES (4, 100);
INSERT INTO `sys_user_role` VALUES (5, 100);
INSERT INTO `sys_user_role` VALUES (6, 100);
INSERT INTO `sys_user_role` VALUES (7, 100);
INSERT INTO `sys_user_role` VALUES (8, 100);
INSERT INTO `sys_user_role` VALUES (9, 100);
INSERT INTO `sys_user_role` VALUES (10, 100);
INSERT INTO `sys_user_role` VALUES (11, 100);
INSERT INTO `sys_user_role` VALUES (12, 100);
INSERT INTO `sys_user_role` VALUES (13, 100);
INSERT INTO `sys_user_role` VALUES (14, 100);
INSERT INTO `sys_user_role` VALUES (15, 2);

SET FOREIGN_KEY_CHECKS = 1;
