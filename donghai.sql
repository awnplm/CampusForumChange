/*
 Navicat Premium Data Transfer

 Source Server         : e
 Source Server Type    : MySQL
 Source Server Version : 80037
 Source Host           : localhost:3306
 Source Schema         : donghai

 Target Server Type    : MySQL
 Target Server Version : 80037
 File Encoding         : 65001

 Date: 19/06/2026 14:02:06
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 先建无外键依赖的基础表：user、category、knowledge_document
-- ============================================================

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码（MD5加密）',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邮箱',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像URL',
  `bio` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '个人简介',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'USER' COMMENT '角色：USER-普通用户，ADMIN-管理员',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-正常，2-禁言',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `uk_email`(`email` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 'admin@donghai.edu.cn', '管理员', NULL, NULL, 'ADMIN', 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `user` VALUES (2, 'AI助手', '', 'ai@forum.com', 'AI智能助手', 'https://img.icons8.com/color/96/artificial-intelligence.png', '我是校园助手，基于校园知识库为您解答。', 'USER', 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `user` VALUES (3, 'ddd', 'e10adc3949ba59abbe56e057f20f883e', '1@qq.com', '二蛋', NULL, NULL, 'USER', 1, '2026-06-16 09:10:47', '2026-06-16 09:10:47');

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '板块ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '板块描述',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标URL',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序号',
  `post_count` int NOT NULL DEFAULT 0 COMMENT '帖子数量',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name` ASC) USING BTREE,
  INDEX `idx_status_sort`(`status` ASC, `sort_order` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '板块表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '校园问答', '学业、办事、生活各类问题互助解答', NULL, 1, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `category` VALUES (2, '学习资料', '笔记、真题、复习资料分享', NULL, 2, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `category` VALUES (3, '互助搭子', '组队学习、拼车、约球、找室友等', NULL, 3, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `category` VALUES (4, '八卦讨论', '校园趣事、吐槽、闲聊', NULL, 4, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `category` VALUES (5, '失物招领', '寻物启事与招领信息', NULL, 5, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `category` VALUES (6, '美食分享', '食堂、周边美食推荐与探店', NULL, 6, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');
INSERT INTO `category` VALUES (7, '二手闲置', '教材、日用品、电子产品等闲置交易', NULL, 7, 0, 1, '2026-03-19 09:02:49', '2026-03-19 09:02:49');

-- ----------------------------
-- Table structure for knowledge_document
-- ----------------------------
DROP TABLE IF EXISTS `knowledge_document`;
CREATE TABLE `knowledge_document`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_time` datetime(6) NOT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `update_time` datetime(6) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of knowledge_document
-- ----------------------------
INSERT INTO `knowledge_document` VALUES (1, '校历', '东海大学2024-2025学年校历。第一学期：报到9月1-2日，上课9月3日，寒假1月18日开始。第二学期：报到2月17-18日，上课2月19日，暑假7月5日开始。选课第一轮6月1-15日（秋季）、第二轮1月5-15日（春季）。补考开学前一周周末。', '2026-03-19 09:02:50.233950', '2024-2025校历', '2026-03-19 09:02:50.233950');
INSERT INTO `knowledge_document` VALUES (2, '学院信息', '东海大学学院：信息科学与技术学院（信息楼A座301-310，电话010-12345678）；经济管理学院（经管楼B座）；人文学院（文科楼C座）；法学院（法学楼D座）。办公时间周一至周五8:30-11:30、14:00-17:00，周三下午不对外。', '2026-03-19 09:02:50.233950', '学院信息', '2026-03-19 09:02:50.233950');
INSERT INTO `knowledge_document` VALUES (3, '食堂信息', '第一食堂学苑餐厅：宿舍区1号楼南侧，6:30-22:30，校园卡/微信。第二食堂美食广场：教学楼A区对面，7:00-23:00，含清真。第三食堂留学生餐厅：国际交流中心东侧。充值：各食堂服务台或企业微信校园卡充值。', '2026-03-19 09:02:50.233950', '食堂', '2026-03-19 09:02:50.233950');
INSERT INTO `knowledge_document` VALUES (4, '教学楼信息', '教学楼A-H。A楼公共教学，B楼理科，C楼文科，D楼信息技术楼（机房15间，7:00-23:00，机房22:00关）。E-H为各学院专用。失物招领在A楼一楼服务台。通宵自习室A楼101-105。', '2026-03-19 09:02:50.233950', '教学楼', '2026-03-19 09:02:50.233950');
INSERT INTO `knowledge_document` VALUES (5, '图书馆信息', '东海大学图书馆：3.5万平方米，阅览座位3500个。开放时间周一至周五8:00-22:30，周六日9:00-22:00，期末复习周至23:30。本科生借15册/30天。咨询电话010-12345679。', '2026-03-19 09:02:50.233950', '图书馆', '2026-03-19 09:02:50.233950');

-- ============================================================
-- 以下表有外键依赖，按依赖顺序排列
-- post 依赖 user + category
-- reply 依赖 post + user（含自引用）
-- post_favorite / post_like 依赖 post + user
-- report 依赖 user
-- ============================================================

-- ----------------------------
-- Table structure for post
-- ----------------------------
DROP TABLE IF EXISTS `post`;
CREATE TABLE `post`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '帖子ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
  `category_id` bigint NOT NULL COMMENT '板块ID',
  `author_id` bigint NOT NULL COMMENT '作者ID',
  `view_count` int NOT NULL DEFAULT 0 COMMENT '浏览数',
  `reply_count` int NOT NULL DEFAULT 0 COMMENT '回复数',
  `like_count` int NOT NULL DEFAULT 0 COMMENT '点赞数',
  `is_top` int NOT NULL DEFAULT 0 COMMENT '是否置顶：0-否，1-是',
  `is_essence` int NOT NULL DEFAULT 0 COMMENT '是否精华：0-否，1-是',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态：0-已删除，1-正常，2-锁定',
  `last_reply_time` datetime NULL DEFAULT NULL COMMENT '最后回复时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_status`(`category_id` ASC, `status` ASC) USING BTREE,
  INDEX `idx_author_status`(`author_id` ASC, `status` ASC) USING BTREE,
  INDEX `idx_status_top_create`(`status` ASC, `is_top` ASC, `create_time` ASC) USING BTREE,
  CONSTRAINT `fk_post_author` FOREIGN KEY (`author_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_post_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '帖子表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of post
-- ----------------------------
INSERT INTO `post` VALUES (1, '【置顶】2026级新生入学报到须知及常见问题解答', '各位2026级新生大家好！欢迎加入东海大学大家庭。报到时间为9月1日-2日，请携带录取通知书、身份证及复印件、一寸免冠照片。火车站有迎新大巴，凭录取通知书免费乘坐。宿舍床铺尺寸为0.9m*1.9m，建议自带床品。', 1, 1, 5420, 128, 350, 1, 1, 1, NULL, '2026-03-19 09:05:00', '2026-03-19 09:05:00');
INSERT INTO `post` VALUES (2, '【置顶】严禁发布任何校外兼职刷单广告！', '近期论坛发现多起以"打字员"、"刷单返利"为名的诈骗广告。请同学们提高警惕，切勿轻信"日赚百元"的虚假宣传。一旦发现此类帖子，系统将直接封禁账号并上报保卫处。', 1, 1, 3101, 45, 210, 1, 0, 1, NULL, '2026-03-19 09:10:00', '2026-06-16 09:10:24');
INSERT INTO `post` VALUES (3, '【置顶】校园论坛发帖规范及违规处罚条例', '为维护良好的社区氛围，请各位同学遵守以下规范：1. 禁止发布广告、诈骗信息；2. 禁止人身攻击、造谣传谣；3. 发帖请选择正确的板块。违规者将根据情节轻重给予删帖、禁言或封号处理。', 1, 1, 4200, 30, 180, 1, 0, 1, NULL, '2026-03-19 09:00:00', '2026-03-19 09:00:00');
INSERT INTO `post` VALUES (4, '求助：高数上册期中测验最后一道大题怎么做？', '如题，就是求那个带绝对值的定积分，我在考场上算了两遍答案都不一样，有没有大佬能分享一下解题思路？感激不尽！', 1, 2, 890, 22, 45, 0, 0, 1, NULL, '2026-03-20 14:20:00', '2026-03-20 14:20:00');
INSERT INTO `post` VALUES (5, '求助：校园网晚上11点断网怎么解决？', '最近校园网总是在晚上11点准时断开，但室友的电脑却没事。我试了重启路由器和电脑，都没用。有没有懂网络的同学帮忙看看？', 1, 2, 430, 7, 10, 0, 0, 1, NULL, '2026-04-02 23:30:00', '2026-04-02 23:30:00');
INSERT INTO `post` VALUES (6, '求助：毕业论文查重率太高怎么办？', '初稿查重率28%，学校要求低于20%。改了一周还是降不下来，有没有同学分享一下降重技巧？', 1, 1, 780, 18, 25, 0, 0, 1, NULL, '2026-04-09 22:40:00', '2026-04-09 22:40:00');
INSERT INTO `post` VALUES (7, '分享：信息学院《数据结构》期末复习笔记（附思维导图）', '熬夜整理了这学期的数据结构笔记，包含链表、树、图的算法实现，以及历年期末真题解析。文件已上传至网盘，链接见评论区。祝大家期末不挂科！', 2, 1, 3200, 89, 280, 0, 1, 1, NULL, '2026-03-21 23:45:00', '2026-03-21 23:45:00');
INSERT INTO `post` VALUES (8, '【资料】英语六级高频词汇800词（带例句）', '距离六级考试还有一个月，整理了历年真题中出现频率最高的800个核心词汇，每个词都配有真题例句和词根词缀记忆法。需要的同学可以私信我获取PDF版本。', 2, 2, 2100, 67, 190, 0, 1, 1, NULL, '2026-03-22 10:30:00', '2026-03-22 10:30:00');
INSERT INTO `post` VALUES (9, '分享：经管学院《微观经济学》期末重点', '根据老师上课强调的内容和往年真题，整理了以下重点章节：第三章消费者行为理论、第四章生产理论、第七章市场结构。建议重点看课后习题第3、5、8题。', 2, 1, 1900, 45, 130, 0, 0, 1, NULL, '2026-04-03 22:00:00', '2026-04-03 22:00:00');
INSERT INTO `post` VALUES (10, '分享：法学院《民法总论》案例集', '整理了这学期老师上课讲的20个经典案例，每个案例都附了法条分析和判决结果。对理解民法概念很有帮助，需要的同学评论区留言。', 2, 2, 1403, 32, 91, 0, 0, 1, NULL, '2026-04-10 21:00:00', '2026-06-16 09:11:11');
INSERT INTO `post` VALUES (11, '组队：下周末去爬白云山，缺2人！', '计划下周六早上7点从学校东门集合，包车前往白云山。预计下午4点下山，晚上在学校周边聚餐。费用AA，目前已有3人，再招2名体力好的同学，男女不限。', 3, 1, 450, 12, 30, 0, 0, 1, NULL, '2026-03-23 19:00:00', '2026-03-23 19:00:00');
INSERT INTO `post` VALUES (12, '找室友：3号楼502空出一个床位', '我们宿舍目前3人，都是信科学院大二的，作息规律不熬夜，不打呼噜。空出的床位靠窗，采光好。希望新室友爱干净，好沟通。有意向的同学可以来502参观。', 3, 2, 670, 8, 25, 0, 0, 1, NULL, '2026-03-24 16:40:00', '2026-03-24 16:40:00');
INSERT INTO `post` VALUES (13, '组队：羽毛球双打，找个搭档！', '本人男，大二，水平中等偏上，每周三、五下午4-6点在体育馆打球。想找个水平相当的男生一起打双打，可以互相切磋。', 3, 2, 380, 6, 15, 0, 0, 1, NULL, '2026-04-04 17:20:00', '2026-04-04 17:20:00');
INSERT INTO `post` VALUES (14, '吐槽：二食堂的麻辣香锅怎么越来越贵了？', '上周吃一份麻辣香锅才18块，今天同样的菜居然要23块！而且分量明显变少了，肉片薄得像纸。有没有人知道是不是换供应商了？', 4, 1, 1800, 56, 120, 0, 0, 1, NULL, '2026-03-25 12:15:00', '2026-03-25 12:15:00');
INSERT INTO `post` VALUES (15, '校园趣事：图书馆门口的流浪猫学会碰瓷了', '今天去图书馆，发现那只橘猫居然躺在入口的台阶上，看到人就翻肚皮。我蹲下来摸它，它居然用爪子扒拉我的鞋带！旁边还有同学在给它喂火腿肠，这猫也太精了吧。', 4, 2, 2300, 34, 180, 0, 0, 1, NULL, '2026-03-26 18:30:00', '2026-03-26 18:30:00');
INSERT INTO `post` VALUES (16, '八卦：听说文学院那个教授要开新课了？', '今天听辅导员说，文学院新来了一位海归博士，下学期要开一门《网络文学与文化研究》的选修课。据说上课风格很幽默，还会用B站视频当案例。有选上的同学来分享一下体验！', 4, 1, 1200, 28, 65, 0, 0, 1, NULL, '2026-04-05 10:45:00', '2026-04-05 10:45:00');
INSERT INTO `post` VALUES (17, '寻物启事：在A楼302教室丢了U盘', '今天下午2-4节在A楼302上《计算机网络》课，下课后发现桌上的白色闪迪U盘不见了。里面存了这学期的所有课件和毕业论文初稿，非常着急！如果有同学捡到，请联系138xxxx1234，必有重谢！', 5, 1, 560, 5, 15, 0, 0, 1, NULL, '2026-03-27 17:00:00', '2026-03-27 17:00:00');
INSERT INTO `post` VALUES (18, '招领：在操场捡到一张校园卡', '今晚8点左右在操场跑道旁捡到一张校园卡，卡号是2024xxxxx，姓名被磨损看不清。请失主带上学生证到3号楼502认领，或者私信我。', 5, 2, 320, 3, 8, 0, 0, 1, NULL, '2026-03-28 20:30:00', '2026-03-28 20:30:00');
INSERT INTO `post` VALUES (19, '寻物：在图书馆丢了蓝牙耳机', '今天下午在图书馆三楼自习区丢了一副AirPods Pro 2，白色盒子，上面贴了个皮卡丘贴纸。如果有人在三楼捡到，请联系139xxxx5678，请喝奶茶！', 5, 2, 410, 4, 10, 0, 0, 1, NULL, '2026-04-06 18:00:00', '2026-04-06 18:00:00');
INSERT INTO `post` VALUES (20, '推荐：学校后街新开的螺蛳粉绝了！', '后街转角那家"柳州老表螺蛳粉"终于开业了！点了招牌加辣加臭套餐，腐竹给得超多，汤底浓郁不腻。关键是老板说凭学生证打8折，一份才12块！爱吃螺蛳粉的同学冲！', 6, 1, 1500, 42, 95, 0, 0, 1, NULL, '2026-03-29 19:20:00', '2026-03-29 19:20:00');
INSERT INTO `post` VALUES (21, '避雷：一食堂二楼的麻辣烫千万别点！', '今天在一食堂二楼点了份麻辣烫，结果吃到一半发现里面有根头发！找阿姨理论，她还态度很差说"你自己掉的"。建议大家以后别去那家了，卫生真的堪忧。', 6, 2, 2800, 78, 210, 0, 0, 1, NULL, '2026-03-30 13:10:00', '2026-03-30 13:10:00');
INSERT INTO `post` VALUES (22, '推荐：三食堂的牛肉面YYDS！', '三食堂留学生餐厅的牛肉面真的绝了！汤底是用牛骨熬的，面条是手工拉的，牛肉给得超多，一碗才15块。就是饭点人太多，建议11点半之前去。', 6, 1, 1600, 38, 105, 0, 0, 1, NULL, '2026-04-07 12:30:00', '2026-04-07 12:30:00');
INSERT INTO `post` VALUES (23, '出：九成新iPad Air 5 + Apple Pencil', '去年9月买的iPad Air 5 256G 星光色，贴了膜带了壳，屏幕无划痕。因为换了Pro所以出掉，送原装Apple Pencil二代和键盘保护套。价格2800，可小刀，限校内面交。', 7, 1, 980, 15, 20, 0, 0, 1, NULL, '2026-03-31 21:00:00', '2026-03-31 21:00:00');
INSERT INTO `post` VALUES (24, '出：考研英语全套资料（张剑黄皮书+恋恋有词）', '考完研了用不上了，张剑黄皮书2026版（含真题解析），朱伟恋恋有词（带网课笔记），还有几本模拟卷。打包50元出，单买也可以，价格好商量。', 7, 2, 650, 9, 12, 0, 0, 1, NULL, '2026-04-01 15:30:00', '2026-04-01 15:30:00');
INSERT INTO `post` VALUES (25, '出：自行车，九成新，骑了不到半年', '去年双十一买的捷安特ATX660，只骑了不到500公里，因为要实习搬去市区所以出掉。原价1298，现价600出，送车锁和尾灯。限校内自提。', 7, 2, 520, 7, 10, 0, 0, 1, NULL, '2026-04-08 20:15:00', '2026-04-08 20:15:00');

-- ----------------------------
-- Table structure for reply
-- ----------------------------
DROP TABLE IF EXISTS `reply`;
CREATE TABLE `reply`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '回复ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '回复用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '回复内容',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父回复ID',
  `reply_to_user_id` bigint NULL DEFAULT NULL COMMENT '被回复用户ID',
  `like_count` int NOT NULL DEFAULT 0 COMMENT '点赞数',
  `is_ai` int NOT NULL DEFAULT 0 COMMENT '是否AI回复：0-否，1-是',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态：0-已删除，1-正常',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_post_status`(`post_id` ASC, `status` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_parent`(`parent_id` ASC) USING BTREE,
  INDEX `fk_reply_to_user`(`reply_to_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_reply_parent` FOREIGN KEY (`parent_id`) REFERENCES `reply` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_reply_post` FOREIGN KEY (`post_id`) REFERENCES `post` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_reply_to_user` FOREIGN KEY (`reply_to_user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_reply_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '回复表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of reply
-- ----------------------------

-- ----------------------------
-- Table structure for post_favorite
-- ----------------------------
DROP TABLE IF EXISTS `post_favorite`;
CREATE TABLE `post_favorite`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_post_user`(`post_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_post_favorite_post` FOREIGN KEY (`post_id`) REFERENCES `post` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_post_favorite_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '帖子收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of post_favorite
-- ----------------------------

-- ----------------------------
-- Table structure for post_like
-- ----------------------------
DROP TABLE IF EXISTS `post_like`;
CREATE TABLE `post_like`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_post_user`(`post_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_post_like_post` FOREIGN KEY (`post_id`) REFERENCES `post` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_post_like_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '帖子点赞表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of post_like
-- ----------------------------
INSERT INTO `post_like` VALUES (1, 10, 3, '2026-06-16 09:11:11');

-- ----------------------------
-- Table structure for report
-- ----------------------------
DROP TABLE IF EXISTS `report`;
CREATE TABLE `report`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '举报ID',
  `report_type` int NOT NULL COMMENT '举报类型：1-帖子，2-回复',
  `target_id` bigint NOT NULL COMMENT '被举报内容ID',
  `reporter_id` bigint NOT NULL COMMENT '举报人ID',
  `reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '举报原因',
  `status` int NOT NULL DEFAULT 0 COMMENT '处理状态：0-待处理，1-已处理，2-已驳回',
  `handle_result` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处理结果',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人ID',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_reporter`(`reporter_id` ASC) USING BTREE,
  INDEX `idx_handler`(`handler_id` ASC) USING BTREE,
  CONSTRAINT `fk_report_handler` FOREIGN KEY (`handler_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_report_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '举报表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of report
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
