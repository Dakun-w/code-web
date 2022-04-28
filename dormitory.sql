/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50561
 Source Host           : localhost:3306
 Source Schema         : dormitory

 Target Server Type    : MySQL
 Target Server Version : 50561
 File Encoding         : 65001

 Date: 28/04/2022 10:02:25
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for administrator
-- ----------------------------
DROP TABLE IF EXISTS `administrator`;
CREATE TABLE `administrator`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `uid` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '管理员编号',
  `roleid` smallint(6) NOT NULL COMMENT '角色编号',
  `username` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `randstr` char(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '随机加密串',
  `status` tinyint(1) NOT NULL COMMENT '用户状态',
  `serialnumber` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '编号',
  `buildid` smallint(5) UNSIGNED NULL DEFAULT NULL COMMENT '管理的宿舍id',
  `workstatus` tinyint(1) NOT NULL COMMENT '工作状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of administrator
-- ----------------------------
INSERT INTO `administrator` VALUES (2, '9d73c1a0-49ff-11ec-b4b9-c5317f5ff521', 1, 'admin', '738335d341b80ffa70148716510af14a', '7MsHW', 1, '17204310041', NULL, 1);

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '轮播图id',
  `title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '轮播图标题',
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '轮播图图片地址',
  `status` tinyint(1) NOT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '轮播图表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of banner
-- ----------------------------

-- ----------------------------
-- Table structure for build
-- ----------------------------
DROP TABLE IF EXISTS `build`;
CREATE TABLE `build`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `buildname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '建筑名称',
  `floorcount` int(10) UNSIGNED NOT NULL COMMENT '楼层数',
  `roomcount` int(10) UNSIGNED NOT NULL COMMENT '房间总数',
  `currentdutyadmin` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '当前值班的管理员',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of build
-- ----------------------------
INSERT INTO `build` VALUES (1, '一号楼', 6, 240, '2');
INSERT INTO `build` VALUES (2, '二号楼', 6, 240, '5');
INSERT INTO `build` VALUES (5, '三号楼', 6, 240, '9');

-- ----------------------------
-- Table structure for information
-- ----------------------------
DROP TABLE IF EXISTS `information`;
CREATE TABLE `information`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT,
  `filepath` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `detail` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL,
  `adminid` smallint(5) UNSIGNED NOT NULL,
  `updatetime` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of information
-- ----------------------------
INSERT INTO `information` VALUES (3, '/wangeditor/html/1642300180734KNHHZ.html', '测试2', '测试测试测试', 1, 2, '1642300180414');
INSERT INTO `information` VALUES (4, '/wangeditor/html/1642300197646MAW16.html', '测试3', '测试测试测试', 1, 2, '1642300197641');
INSERT INTO `information` VALUES (5, '/wangeditor/html/16423002402907MGFR.html', '测试4', '测试', 1, 2, '1642300240286');
INSERT INTO `information` VALUES (6, '/wangeditor/html/1642300264356IIHgU.html', '测试测试测试', '12345678', 1, 2, '1642300264352');
INSERT INTO `information` VALUES (7, '/wangeditor/html/1642300476818oh58H.html', '测试测试', '测试测试', 1, 2, '1642300476813');
INSERT INTO `information` VALUES (8, '/wangeditor/html/1642301382999f0t3Y.html', '测试123456', '1234567', 1, 2, '1642301382995');
INSERT INTO `information` VALUES (9, '/wangeditor/html/1642316126262gTEdV.html', '图书馆', '测试', 1, 9, '1642316125886');

-- ----------------------------
-- Table structure for menu
-- ----------------------------
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '菜单名称',
  `icon` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '菜单地址',
  `status` tinyint(1) NOT NULL COMMENT '菜单状态1启用状态0禁用状态',
  `type` tinyint(1) NOT NULL COMMENT '菜单类型1管理模块菜单0非管理模块菜单',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of menu
-- ----------------------------
INSERT INTO `menu` VALUES (2, '角色管理', 'el-icon-question', '/admin/role', 1, 1);
INSERT INTO `menu` VALUES (3, '管理员管理', 'el-icon-user', '/admin/user', 1, 1);
INSERT INTO `menu` VALUES (4, '菜单管理', 'el-icon-s-operation', '/admin/menu', 1, 1);
INSERT INTO `menu` VALUES (5, '宿舍楼管理', 'el-icon-school', '/admin/build', 1, 1);
INSERT INTO `menu` VALUES (6, '宿舍管理', 'el-icon-s-grid', '/admin/room', 1, 1);
INSERT INTO `menu` VALUES (7, '学生管理', 'el-icon-s-custom', '/admin/student', 1, 1);
INSERT INTO `menu` VALUES (8, '轮播图管理', 'el-icon-picture', '/admin/banner', 1, 1);
INSERT INTO `menu` VALUES (9, '学校资讯管理', 'el-icon-tickets', '/admin/information', 1, 1);
INSERT INTO `menu` VALUES (10, '通知公告管理', 'el-icon-s-data', '/admin/notice', 1, 1);
INSERT INTO `menu` VALUES (11, '上报问题管理', 'el-icon-s-comment', '/admin/report', 1, 1);

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `filepath` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `adminid` smallint(5) UNSIGNED NOT NULL,
  `updatetime` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `buildid` smallint(5) UNSIGNED NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '测试测试测试', '/wangeditor/html/1642303138996YzTQV.html', 2, '1642303138687', 1, 1);
INSERT INTO `notice` VALUES (2, '测试测试2', '/wangeditor/html/1642303334225Maxfv.html', 3, '1645550071827', 1, 1);
INSERT INTO `notice` VALUES (3, '测试测试测试', '/wangeditor/html/1642303996015zBmig.html', 9, '1642303995698', 5, 1);
INSERT INTO `notice` VALUES (4, '测试2', '/wangeditor/html/1642304220897BU5lp.html', 9, '1642308501424', 5, 1);
INSERT INTO `notice` VALUES (5, '2022.1.22宿舍卫生表', '/wangeditor/html/1642821353422CUAhX.html', 9, '1642830242189', 5, 1);

-- ----------------------------
-- Table structure for report
-- ----------------------------
DROP TABLE IF EXISTS `report`;
CREATE TABLE `report`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT,
  `reporter` smallint(5) UNSIGNED NOT NULL,
  `detail` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `buildid` smallint(5) UNSIGNED NOT NULL,
  `status` tinyint(1) UNSIGNED ZEROFILL NULL DEFAULT NULL,
  `handlerid` smallint(5) UNSIGNED NULL DEFAULT NULL,
  `roomid` smallint(5) UNSIGNED NOT NULL,
  `createtime` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `handletime` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of report
-- ----------------------------
INSERT INTO `report` VALUES (1, 1, '测试测试', 5, 2, 9, 2, '1642688650101', '1642787562426');
INSERT INTO `report` VALUES (2, 1, '测试测试', 5, 2, 9, 2, '1642688660101', '1642787565155');
INSERT INTO `report` VALUES (3, 1, '测试测试', 5, 2, 9, 2, '1642688670101', '1642787567668');
INSERT INTO `report` VALUES (4, 1, '测试测试', 5, 2, 9, 2, '1642688680101', '1642787569896');
INSERT INTO `report` VALUES (5, 1, '测试测试', 5, 2, 9, 2, '1642787572811', '1642787572844');
INSERT INTO `report` VALUES (6, 1, '123', 5, 1, NULL, 2, '1642787562426', NULL);
INSERT INTO `report` VALUES (7, 1, '123', 5, 2, 9, 2, '1642787565155', '1642788016304');
INSERT INTO `report` VALUES (8, 1, '123', 5, 2, 9, 2, '1642787567668', '1642787900951');
INSERT INTO `report` VALUES (9, 1, '123', 5, 1, NULL, 2, '1642787572844', NULL);
INSERT INTO `report` VALUES (10, 1, '123', 5, 1, NULL, 2, '1642787569896', NULL);
INSERT INTO `report` VALUES (11, 1, '123', 5, 2, 9, 2, '1642787569111', '1642787884382');
INSERT INTO `report` VALUES (12, 1, '测试', 5, 1, NULL, 2, '1642788037739', NULL);
INSERT INTO `report` VALUES (13, 1, '测试', 5, 2, 9, 2, '1642788298806', '1642819884861');
INSERT INTO `report` VALUES (14, 1, '测试', 5, 1, NULL, 2, '1642788515048', NULL);
INSERT INTO `report` VALUES (15, 1, '测试', 5, 2, 9, 2, '1642788543257', '1642819853984');
INSERT INTO `report` VALUES (16, 5, '水龙头漏水', 5, 2, 9, 2, '1642820028776', '1642820065830');
INSERT INTO `report` VALUES (17, 5, '水龙头漏水', 5, 2, 9, 2, '1642820102162', '1642820136839');

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `rolename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色名称',
  `menus` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '菜单权限 存放的是菜单编号，用逗号隔开',
  `status` tinyint(1) NOT NULL COMMENT '角色状态1正常0禁用',
  `type` tinyint(1) NOT NULL COMMENT '角色类型1管理员类型0学生类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of role
-- ----------------------------
INSERT INTO `role` VALUES (1, '超级管理员', '[1,2,3,4,5,6,7,8,9,10,11]', 1, 1);
INSERT INTO `role` VALUES (3, '学生', '[]', 1, 0);
INSERT INTO `role` VALUES (4, '宿舍管理员', '[5,6]', 1, 1);

-- ----------------------------
-- Table structure for room
-- ----------------------------
DROP TABLE IF EXISTS `room`;
CREATE TABLE `room`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `roomnumber` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '房间号',
  `floor` tinyint(4) NOT NULL COMMENT '楼层',
  `buildid` tinyint(4) NOT NULL COMMENT '宿舍楼',
  `occupancy` tinyint(4) NOT NULL COMMENT '已入住人数',
  `volume` tinyint(4) NOT NULL COMMENT '宿舍可入住人数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of room
-- ----------------------------
INSERT INTO `room` VALUES (1, '1-101', 1, 1, 0, 6);
INSERT INTO `room` VALUES (2, '1-133', 1, 5, 1, 6);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `uid` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '管理员编号',
  `roleid` smallint(6) NOT NULL COMMENT '角色编号',
  `username` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `randstr` char(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '随机加密串',
  `status` tinyint(1) NOT NULL COMMENT '用户状态',
  `serialnumber` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '编号',
  `buildid` smallint(5) UNSIGNED NOT NULL,
  `roomid` smallint(5) UNSIGNED NOT NULL,
  `floor` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (1, '4dc24a90-cd83-11ea-87be-2d0427c9aba4', 3, 'admin', '7823e2039b3e89188f6dfc572b2acdbb', 'Nw5of', 1, '17204310041', 5, 2, 1);

SET FOREIGN_KEY_CHECKS = 1;
