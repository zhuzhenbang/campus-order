CREATE DATABASE  IF NOT EXISTS `campus_order` ;
USE `campus_order`;

DROP TABLE IF EXISTS `address_book`;
CREATE TABLE `address_book` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `consignee` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '收货人',
  `sex` varchar(2) COLLATE utf8_bin DEFAULT NULL COMMENT '性别',
  `phone` varchar(11) COLLATE utf8_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4  DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT '0' COMMENT '默认 0 否 1是',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='地址簿';

DROP TABLE IF EXISTS `category`;
CREATE TABLE `category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` int DEFAULT NULL COMMENT '类型   1 菜品分类 2 套餐分类',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '分类名称',
  `sort` int NOT NULL DEFAULT '0' COMMENT '顺序',
  `status` int DEFAULT NULL COMMENT '分类状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_category_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='菜品及套餐分类';

INSERT INTO `category` VALUES (11,1,'粉面小吃',10,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (12,1,'主食米饭',9,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (13,2,'人气套餐',12,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (15,2,'经济套餐',13,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (16,1,'江西小炒',4,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (17,1,'特色硬菜',5,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (18,1,'蒸菜瓦罐',6,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (19,1,'时令蔬菜',7,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (20,1,'招牌鱼类',8,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `category` VALUES (21,1,'例汤甜品',11,1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);

DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '菜品名称',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `price` decimal(10,2) DEFAULT NULL COMMENT '菜品价格',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `description` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '描述信息',
  `status` int DEFAULT '1' COMMENT '0 停售 1 起售',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_dish_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='菜品';

INSERT INTO `dish` VALUES (46,'南昌拌粉',11,6.00,'','南昌经典早餐，配萝卜干',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (47,'瓦罐汤',11,5.00,'','南昌特色煨汤，每日现煨',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (48,'拌粉加蛋',11,8.00,'','南昌拌粉加卤蛋',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (49,'米饭',12,2.00,'','精选大米',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (50,'馒头',12,1.00,'','手工白面馒头',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (51,'藜蒿炒腊肉',16,28.00,'','江西名菜，鄱阳湖藜蒿配腊肉',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (52,'井冈烟笋炒肉',16,26.00,'','井冈山烟笋，农家风味',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (53,'莲花血鸭',16,32.00,'','萍乡莲花传统名菜',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (54,'清炒油麦菜',19,8.00,'','当日时蔬',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (55,'蒜蓉娃娃菜',19,10.00,'','蒜香娃娃菜',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (56,'清炒西兰花',19,12.00,'','清脆西兰花',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (57,'手撕包菜',19,8.00,'','手撕圆白菜',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (58,'鄱阳湖胖鱼头',20,42.00,'','鄱阳湖鱼头，剁椒蒸',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (59,'红烧鲫鱼',20,26.00,'','香辣红烧',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (60,'啤酒鸭',17,32.00,'','啤酒焖鸭，肉质酥烂',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (61,'米粉蒸肉',18,28.00,'','传统蒸菜',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (62,'瓦罐煨鸡汤',18,18.00,'','瓦罐慢煨土鸡汤',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (63,'白糖糕',11,3.00,'','南昌传统小吃',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (64,'绿豆汤',21,4.00,'','解暑绿豆汤',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (65,'辣椒炒肉',16,18.00,'','江西家常菜，香辣下饭',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (66,'酸豆角肉沫',16,16.00,'','开胃小炒',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (67,'香干炒肉',16,16.00,'','豆香浓郁',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (68,'紫菜蛋花汤',21,4.00,'','清淡例汤',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);
INSERT INTO `dish` VALUES (69,'冬瓜排骨汤',21,12.00,'','营养例汤',1,'2026-11-20 10:00:00','2026-11-20 10:00:00',1,1);

DROP TABLE IF EXISTS `dish_flavor`;
CREATE TABLE `dish_flavor` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '口味名称',
  `value` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '口味数据list',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='菜品口味关系表';

INSERT INTO `dish_flavor` VALUES (1,51,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (2,51,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (3,52,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (4,52,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (5,53,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (6,53,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (7,58,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (8,58,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (9,59,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (10,59,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (11,60,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (12,60,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (13,61,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (14,65,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (15,65,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (16,66,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (17,67,'辣度','["不辣","微辣","中辣","重辣"]');
INSERT INTO `dish_flavor` VALUES (18,46,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (19,47,'温度','["热饮","常温","去冰"]');
INSERT INTO `dish_flavor` VALUES (20,62,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (21,63,'甜度','["无糖","少糖","半糖","多糖","全糖"]');
INSERT INTO `dish_flavor` VALUES (22,64,'甜度','["无糖","少糖","半糖","多糖","全糖"]');
INSERT INTO `dish_flavor` VALUES (23,68,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');
INSERT INTO `dish_flavor` VALUES (24,69,'忌口','["不要葱","不要蒜","不要香菜","不要辣"]');

DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) COLLATE utf8_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) COLLATE utf8_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) COLLATE utf8_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) COLLATE utf8_bin NOT NULL COMMENT '身份证号',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='员工信息';

INSERT INTO `employee` VALUES (1,'管理员','admin','123456','13812312312','1','110101199001010047',1,'2022-02-15 15:51:20','2022-02-17 09:16:20',10,1);

DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '名字',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `order_id` bigint NOT NULL COMMENT '订单id',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='订单明细表';

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `number` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '订单号',
  `status` int NOT NULL DEFAULT '1' COMMENT '订单状态 1待付款 2待接单 3已接单 4派送中 5已完成 6已取消 7退款',
  `user_id` bigint NOT NULL COMMENT '下单用户',
  `address_book_id` bigint NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime DEFAULT NULL COMMENT '结账时间',
  `pay_method` int NOT NULL DEFAULT '1' COMMENT '支付方式 1微信,2支付宝',
  `pay_status` tinyint NOT NULL DEFAULT '0' COMMENT '支付状态 0未支付 1已支付 2退款',
  `amount` decimal(10,2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) COLLATE utf8_bin DEFAULT NULL COMMENT '备注',
  `phone` varchar(11) COLLATE utf8_bin DEFAULT NULL COMMENT '手机号',
  `address` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '地址',
  `user_name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '用户名称',
  `consignee` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '收货人',
  `cancel_reason` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '订单取消原因',
  `rejection_reason` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '订单拒绝原因',
  `cancel_time` datetime DEFAULT NULL COMMENT '订单取消时间',
  `estimated_delivery_time` datetime DEFAULT NULL COMMENT '预计送达时间',
  `delivery_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '配送状态  1立即送出  0选择具体时间',
  `delivery_time` datetime DEFAULT NULL COMMENT '送达时间',
  `pack_amount` int DEFAULT NULL COMMENT '打包费',
  `tableware_number` int DEFAULT NULL COMMENT '餐具数量',
  `tableware_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '餐具数量状态  1按餐量提供  0选择具体数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='订单表';

DROP TABLE IF EXISTS `setmeal`;
CREATE TABLE `setmeal` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10,2) NOT NULL COMMENT '套餐价格',
  `status` int DEFAULT '1' COMMENT '售卖状态 0:停售 1:起售',
  `description` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_setmeal_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='套餐';

DROP TABLE IF EXISTS `setmeal_dish`;
CREATE TABLE `setmeal_dish` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '菜品名称 （冗余字段）',
  `price` decimal(10,2) DEFAULT NULL COMMENT '菜品单价（冗余字段）',
  `copies` int DEFAULT NULL COMMENT '菜品份数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='套餐菜品关系';

DROP TABLE IF EXISTS `shopping_cart`;
CREATE TABLE `shopping_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '商品名称',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `user_id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='购物车';

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(45) COLLATE utf8_bin DEFAULT NULL COMMENT '微信用户唯一标识',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) COLLATE utf8_bin DEFAULT NULL COMMENT '手机号',
  `sex` varchar(2) COLLATE utf8_bin DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) COLLATE utf8_bin DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) COLLATE utf8_bin DEFAULT NULL COMMENT '头像',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8_bin COMMENT='用户信息';