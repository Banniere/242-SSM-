/*
 Navicat Premium Data Transfer

 Source Server         : balabala
 Source Server Type    : MySQL
 Source Server Version : 80031
 Source Host           : localhost:3306
 Source Schema         : springbootxnj6l

 Target Server Type    : MySQL
 Target Server Version : 80031
 File Encoding         : 65001

 Date: 13/05/2023 08:38:14
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '配置文件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'upload/picture1.jpg');
INSERT INTO `config` VALUES (2, 'picture2', 'upload/picture2.jpg');
INSERT INTO `config` VALUES (3, 'picture3', 'upload/picture3.jpg');

-- ----------------------------
-- Table structure for gonggaoxinxi
-- ----------------------------
DROP TABLE IF EXISTS `gonggaoxinxi`;
CREATE TABLE `gonggaoxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonggaobiaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '公告标题',
  `gonggaoleixing` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '公告类型',
  `gonggaotupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '公告图片',
  `gonggaoneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '公告内容',
  `faburiqi` date NULL DEFAULT NULL COMMENT '发布日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '公告信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gonggaoxinxi
-- ----------------------------
INSERT INTO `gonggaoxinxi` VALUES (13, '2023-03-17 21:09:16', '四川省“9·5”泸定地震抗震救灾捐赠公告', '公告', 'upload/1682566415459.jpg', '2022年9月5日12时52分，四川省甘孜州泸定县发生6.8级地震，给当地及周边地区人民群众的生命财产造成重大损失。一方有难，八方支援。四川灾情牵动着全国人民的心，社会各界纷纷行动起来，通过省市（州）红十字会、慈善（总）会、基金会等捐赠善款，奉献爱心。\n现将部分捐款的单位和个人名单予以公告，代表灾区人民向所有捐赠单位和个人表示衷心感谢和诚挚敬意！\n四川省民政厅\n四川省红十字会\n2022年9月', '2023-03-17');
INSERT INTO `gonggaoxinxi` VALUES (14, '2023-03-17 21:09:16', '地震无情人有情，助力灾区，黄金搭档在行动！！！ ', '资讯', 'upload/1682566489835.jpg', '6月17日22时55分\n\n四川宜宾长宁县突发6.0级地震\n\n震源深度16千米\n\n\n\n据报导，截至6月19日18时\n\n本次地震已造成\n\n长宁县、珙县、高县等区县受灾\n\n13人死亡、226人受伤\n\n受灾人民超24万之多\n\n这些触命惊心的数字\n\n让无数人瞬间泪目\n\n在天灾面前，生命显得极其脆弱\n\n一方有难，八方支援', '2023-03-17');
INSERT INTO `gonggaoxinxi` VALUES (15, '2023-03-17 21:09:16', '一方有难，八方支援！首批救援物资一天内运抵。', '资讯', 'upload/gonggaoxinxi_gonggaotupian5.jpg', '黄金搭档乳饮品启动应急机制，联合就近经销商，出动救灾车于6月20日赶赴灾区，下午4时抵达宜宾长宁硐底中学物资发放点，将物资移交灾区物资接收点，后续物资也在继续组织中。', '2023-03-17');
INSERT INTO `gonggaoxinxi` VALUES (16, '2023-03-18 21:09:16', '关于领取救灾物资的通知', '通知', 'upload/1682566604766.jpg', '各镇人民政府（街道办事处）、区级有关单位：\n\n近期，我办集中采购了一批救灾物资，主要为移动式发电机、排水泵、移动式升降照明灯等。为进一步补充基层救灾物资，快速有效处置灾情险情，按照“保障部门需求，镇街总体平衡、受灾严重地区适当倾斜”原则，决定将相关救灾物资发放到各镇街和有关部门，具体通知如下。\n\n一、领取时间：2月23日-25日，具体见附件1。\n\n二、领取地点：东钱湖镇莫高路44号（公交东钱湖环卫站附近）。\n\n三、领取方式：各镇街、部门自行派货车前往领取，因物资质量比较重，建议派员3-4人。\n\n四、领取数量：见附件2。\n\n五、相关要求：\n\n（一）救灾物资用于灾情抢险，各镇街、部门要结合实际向一线倾斜，真正把救灾物资充实到需要的地方；\n\n（二）做好设施设备安装调试工作，在汛前及时组织演练，并定期做好维护保养；\n\n（三）如遇质量问题，请及时于我办联系；\n\n（四）各镇街、部门请确定物资领取联络员一名，填写附件3，并于2月23日15时前报送区防指办。联系人：周丽倩，联系电话：89298341。\n\n附件：1.救灾物资领取时间表\n\n2.救灾物资数量分配表\n\n3.镇街（部门）联络员登记表\n\n                                                                                     宁波市鄞州区减灾委员会办公室                                                                                                                     2022年2月21日', '2023-03-18');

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
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'token表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'abo', 'users', '管理员', 'j0jl5i5grnjw2irvf5lhn9etbghmgcu1', '2023-02-23 20:09:51', '2023-05-11 23:19:09');
INSERT INTO `token` VALUES (2, 1, 'abo', 'users', '管理员', 'vq287efgryp2f20bp40pwg137de6s2x6', '2023-02-23 20:09:51', '2023-02-23 21:09:51');
INSERT INTO `token` VALUES (3, 1677154272874, 'qwer', 'yonghu', '用户', 'e97bbmxlh554o2egs9cvuvcbmlr6ub87', '2023-02-23 20:11:30', '2023-05-11 23:40:22');
INSERT INTO `token` VALUES (4, 1679553829374, 'yiyi', 'yonghu', '用户', 'tea0v8r8dysnfkufj69fs8cxo9utj9z5', '2023-03-23 14:43:59', '2023-04-27 12:50:36');
INSERT INTO `token` VALUES (5, 1679906096374, 'asd', 'yonghu', '用户', 's1hyf22zfusy4g7hcqfegagkg415axjx', '2023-03-27 16:35:07', '2023-03-27 17:39:20');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员', '2023-03-16 21:09:17');

-- ----------------------------
-- Table structure for wuzichuku
-- ----------------------------
DROP TABLE IF EXISTS `wuzichuku`;
CREATE TABLE `wuzichuku`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chukubianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '出库编号',
  `wuzimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资名称',
  `wuzifenlei` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资分类',
  `wuzitupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资图片',
  `wuzishuliang` int NOT NULL COMMENT '物资数量',
  `chukuriqi` date NULL DEFAULT NULL COMMENT '出库日期',
  `chukuleixing` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '出库类型',
  `chukubeizhu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '出库备注',
  `yonghuming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `chukubianhao`(`chukubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1682567859114 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '物资出库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuzichuku
-- ----------------------------
INSERT INTO `wuzichuku` VALUES (1, '2023-04-19 11:53:22', '11111111', '口罩', '物资分类1', 'upload/wuzixinxi_wuzitupian1.jpg', 100, '2023-04-20', '自动', '用户申领', 'qwer', 'yyy', '12345678910');
INSERT INTO `wuzichuku` VALUES (1682567859113, '2023-04-27 11:57:38', '1682567839740', '帐篷', '物资分类2', 'upload/wuzixinxi_wuzitupian4.jpg', 20, '2023-04-27', '类型1', '撒大苏打', 'fghj', '666', '12345678910');

-- ----------------------------
-- Table structure for wuziruku
-- ----------------------------
DROP TABLE IF EXISTS `wuziruku`;
CREATE TABLE `wuziruku`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `rukubianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '入库编号',
  `wuzimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资名称',
  `wuzifenlei` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资分类',
  `wuzitupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资图片',
  `wuzishuliang` int NOT NULL COMMENT '物资数量',
  `rukuriqi` date NULL DEFAULT NULL COMMENT '入库日期',
  `rukubeizhu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '入库备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `rukubianhao`(`rukubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1683814762174 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '物资入库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuziruku
-- ----------------------------
INSERT INTO `wuziruku` VALUES (41, '2023-03-17 21:09:16', '1111111111', '口罩', '物资分类1', 'upload/wuziruku_wuzitupian1.jpg', 1000, '2023-03-17', '入库备注1');
INSERT INTO `wuziruku` VALUES (42, '2023-03-18 21:09:16', '2222222222', '棉被', '物资分类2', 'upload/wuziruku_wuzitupian2.jpg', 2000, '2023-03-18', '入库备注2');
INSERT INTO `wuziruku` VALUES (43, '2023-03-19 21:09:16', '3333333333', '矿泉水', '物资分类3', 'upload/wuziruku_wuzitupian3.jpg', 30000, '2023-03-19', '入库备注3');
INSERT INTO `wuziruku` VALUES (44, '2023-03-19 21:09:16', '4444444444', '帐篷', '物资分类2', 'upload/1682567122580.jpg', 400, '2023-03-19', '入库备注4');
INSERT INTO `wuziruku` VALUES (45, '2023-03-19 21:09:16', '5555555555', '药品', '物资分类1', 'upload/1682567168008.jpg', 500, '2023-03-19', '入库备注5');
INSERT INTO `wuziruku` VALUES (46, '2023-03-20 21:09:16', '6666666666', '食物', '物资分类6', 'upload/1682567191763.jpg', 6000, '2023-03-20', '入库备注6');
INSERT INTO `wuziruku` VALUES (1683814762173, '2023-05-11 22:19:21', '1683814759139', '口罩', '物资分类1', 'upload/wuzixinxi_wuzitupian1.jpg', 0, '2023-05-11', '');

-- ----------------------------
-- Table structure for wuzishenling
-- ----------------------------
DROP TABLE IF EXISTS `wuzishenling`;
CREATE TABLE `wuzishenling`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shenlingdanhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '申领单号',
  `wuzimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资名称',
  `wuzifenlei` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资分类',
  `wuzitupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资图片',
  `wuzishuliang` int NULL DEFAULT NULL COMMENT '物资数量',
  `shenlingshuliang` int NOT NULL COMMENT '申领数量',
  `shenlingshuoming` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '申领说明',
  `shenlingriqi` date NULL DEFAULT NULL COMMENT '申领日期',
  `yonghuming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  `sfsh` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shenlingdanhao`(`shenlingdanhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1682567502675 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '物资申领' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuzishenling
-- ----------------------------
INSERT INTO `wuzishenling` VALUES (1682567365026, '2023-04-27 11:49:24', '1682567348469', '口罩', '物资分类1', 'upload/wuzixinxi_wuzitupian1.jpg', 1000, 100, '紧急需求', '2023-04-27', 'qwer', 'yyy', '12345678910', '是', '可以通过');
INSERT INTO `wuzishenling` VALUES (1682567390156, '2023-04-27 11:49:49', '1682567378596', '棉被', '物资分类2', 'upload/1682566779972.jpg', 2000, 50, '物资不够', '2023-04-27', 'qwer', 'yyy', '12345678910', '否', '');
INSERT INTO `wuzishenling` VALUES (1682567414913, '2023-04-27 11:50:14', '1682567399724', '矿泉水', '物资分类3', 'upload/1682566827058.jpg', 30000, 500, '缺乏水源', '2023-04-27', 'qwer', 'yyy', '12345678910', '否', '');
INSERT INTO `wuzishenling` VALUES (1682567485654, '2023-04-27 11:51:25', '1682567455083', '食物', '物资分类6', 'upload/1682566932365.jpg', 6000, 500, '缺少食物', '2023-04-27', 'yiyi', '王一一', '13838338338', '否', '');
INSERT INTO `wuzishenling` VALUES (1682567502674, '2023-04-27 11:51:41', '1682567489524', '帐篷', '物资分类2', 'upload/wuzixinxi_wuzitupian4.jpg', 400, 20, '没地方住', '2023-04-27', 'yiyi', '王一一', '13838338338', '否', '');

-- ----------------------------
-- Table structure for wuzixinxi
-- ----------------------------
DROP TABLE IF EXISTS `wuzixinxi`;
CREATE TABLE `wuzixinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `wuzimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '物资名称',
  `wuzifenlei` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '物资分类',
  `wuzitupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资图片',
  `wuziguige` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资规格',
  `wuzipinpai` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '物资品牌',
  `wuzishuliang` int NOT NULL COMMENT '物资数量',
  `wuzixiangqing` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '物资详情',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '物资信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuzixinxi
-- ----------------------------
INSERT INTO `wuzixinxi` VALUES (31, '2023-03-17 21:09:16', '口罩', '物资分类1', 'upload/wuzixinxi_wuzitupian1.jpg', '物资规格1', '物资品牌1', 1000, '物资详情1');
INSERT INTO `wuzixinxi` VALUES (32, '2023-03-16 21:09:16', '棉被', '物资分类2', 'upload/1682566779972.jpg', '物资规格2', '物资品牌2', 2000, '物资详情2');
INSERT INTO `wuzixinxi` VALUES (33, '2023-03-17 21:09:16', '矿泉水', '物资分类3', 'upload/1682566827058.jpg', '物资规格3', '物资品牌3', 30000, '物资详情3');
INSERT INTO `wuzixinxi` VALUES (34, '2023-03-17 21:09:16', '帐篷', '物资分类2', 'upload/wuzixinxi_wuzitupian4.jpg', '物资规格2', '物资品牌4', 380, '物资详情4');
INSERT INTO `wuzixinxi` VALUES (35, '2023-03-18 21:09:16', '药品', '物资分类1', 'upload/1682566896249.jpg', '物资规格5', '物资品牌5', 500, '物资详情5');
INSERT INTO `wuzixinxi` VALUES (36, '2023-03-17 21:09:16', '食物', '物资分类6', 'upload/1682566932365.jpg', '物资规格6', '物资品牌6', 6000, '物资详情6');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `yonghuming`(`yonghuming`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1682566697512 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES (1677154272874, '2023-02-23 20:11:12', 'qwer', 'e10adc3949ba59abbe56e057f20f883e', 'yyy', '女', 'upload/1679905505611.jpg', '12345678910');
INSERT INTO `yonghu` VALUES (1679553829374, '2023-03-23 14:43:49', 'yiyi', 'e10adc3949ba59abbe56e057f20f883e', '王一一', '男', 'upload/1679905514740.jpg', '13838338338');
INSERT INTO `yonghu` VALUES (1681753355336, '2023-04-18 01:42:35', 'asdf', 'e10adc3949ba59abbe56e057f20f883e', '王一一', '男', 'upload/1682566667369.jpg', '13838338383');
INSERT INTO `yonghu` VALUES (1682566697511, '2023-04-27 11:38:17', 'fghj', 'e10adc3949ba59abbe56e057f20f883e', '666', '女', 'upload/1682566691318.jpg', '12345678910');

SET FOREIGN_KEY_CHECKS = 1;
