-- ------------------------------------------------------
-- 东海校园论坛 - 全新数据库 donghai
-- 不含旧数据，仅：7 个校园板块、管理员与 AI 助手账号、校园知识库示例
-- 在 MySQL 中执行本脚本后，项目连接库名 donghai
-- ------------------------------------------------------

/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET FOREIGN_KEY_CHECKS=0 */;

DROP DATABASE IF EXISTS `donghai`;
CREATE DATABASE `donghai` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `donghai`;

-- ------------------------------------------------------
-- 用户表（必须先建，post/reply 等依赖）
-- ------------------------------------------------------
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(255) NOT NULL COMMENT '密码（MD5加密）',
  `email` varchar(100) NOT NULL COMMENT '邮箱',
  `nickname` varchar(50) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像URL',
  `bio` varchar(500) DEFAULT NULL COMMENT '个人简介',
  `role` varchar(20) NOT NULL DEFAULT 'USER' COMMENT '角色：USER-普通用户，ADMIN-管理员',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态：0-禁用，1-正常，2-禁言',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_email` (`email`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户表';

-- 管理员账号 admin / 密码 123456（MD5）；AI 助手（发帖自动回复、@AI 用）
INSERT INTO `user` (`username`, `password`, `email`, `nickname`, `avatar`, `bio`, `role`, `status`) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', 'admin@donghai.edu.cn', '管理员', NULL, NULL, 'ADMIN', 1),
('AI助手', '', 'ai@forum.com', 'AI智能助手', 'https://img.icons8.com/color/96/artificial-intelligence.png', '我是校园助手，基于校园知识库为您解答。', 'USER', 1);

-- ------------------------------------------------------
-- 板块表
-- ------------------------------------------------------
CREATE TABLE `category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '板块ID',
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL COMMENT '板块描述',
  `icon` varchar(255) DEFAULT NULL COMMENT '图标URL',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序号',
  `post_count` int NOT NULL DEFAULT '0' COMMENT '帖子数量',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`),
  KEY `idx_status_sort` (`status`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='板块表';

INSERT INTO `category` (`name`, `description`, `sort_order`, `post_count`, `status`) VALUES
('校园问答', '学业、办事、生活各类问题互助解答', 1, 0, 1),
('学习资料', '笔记、真题、复习资料分享', 2, 0, 1),
('互助搭子', '组队学习、拼车、约球、找室友等', 3, 0, 1),
('八卦讨论', '校园趣事、吐槽、闲聊', 4, 0, 1),
('失物招领', '寻物启事与招领信息', 5, 0, 1),
('美食分享', '食堂、周边美食推荐与探店', 6, 0, 1),
('二手闲置', '教材、日用品、电子产品等闲置交易', 7, 0, 1);

-- ------------------------------------------------------
-- 帖子表
-- ------------------------------------------------------
CREATE TABLE `post` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '帖子ID',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `content` text NOT NULL COMMENT '内容',
  `category_id` bigint NOT NULL COMMENT '板块ID',
  `author_id` bigint NOT NULL COMMENT '作者ID',
  `view_count` int NOT NULL DEFAULT '0' COMMENT '浏览数',
  `reply_count` int NOT NULL DEFAULT '0' COMMENT '回复数',
  `like_count` int NOT NULL DEFAULT '0' COMMENT '点赞数',
  `is_top` int NOT NULL DEFAULT '0' COMMENT '是否置顶：0-否，1-是',
  `is_essence` int NOT NULL DEFAULT '0' COMMENT '是否精华：0-否，1-是',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态：0-已删除，1-正常，2-锁定',
  `last_reply_time` datetime DEFAULT NULL COMMENT '最后回复时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_category_status` (`category_id`,`status`),
  KEY `idx_author_status` (`author_id`,`status`),
  KEY `idx_status_top_create` (`status`,`is_top`,`create_time`),
  CONSTRAINT `fk_post_author` FOREIGN KEY (`author_id`) REFERENCES `user` (`id`),
  CONSTRAINT `fk_post_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='帖子表';

-- ------------------------------------------------------
-- 帖子收藏表
-- ------------------------------------------------------
CREATE TABLE `post_favorite` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_post_user` (`post_id`,`user_id`),
  KEY `idx_user` (`user_id`),
  CONSTRAINT `fk_post_favorite_post` FOREIGN KEY (`post_id`) REFERENCES `post` (`id`),
  CONSTRAINT `fk_post_favorite_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='帖子收藏表';

-- ------------------------------------------------------
-- 帖子点赞表
-- ------------------------------------------------------
CREATE TABLE `post_like` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_post_user` (`post_id`,`user_id`),
  KEY `idx_user` (`user_id`),
  CONSTRAINT `fk_post_like_post` FOREIGN KEY (`post_id`) REFERENCES `post` (`id`),
  CONSTRAINT `fk_post_like_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='帖子点赞表';

-- ------------------------------------------------------
-- 回复表
-- ------------------------------------------------------
CREATE TABLE `reply` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '回复ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '回复用户ID',
  `content` text NOT NULL COMMENT '回复内容',
  `parent_id` bigint DEFAULT NULL COMMENT '父回复ID',
  `reply_to_user_id` bigint DEFAULT NULL COMMENT '被回复用户ID',
  `like_count` int NOT NULL DEFAULT '0' COMMENT '点赞数',
  `is_ai` int NOT NULL DEFAULT '0' COMMENT '是否AI回复：0-否，1-是',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态：0-已删除，1-正常',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_post_status` (`post_id`,`status`),
  KEY `idx_user` (`user_id`),
  KEY `idx_parent` (`parent_id`),
  KEY `fk_reply_to_user` (`reply_to_user_id`),
  CONSTRAINT `fk_reply_parent` FOREIGN KEY (`parent_id`) REFERENCES `reply` (`id`),
  CONSTRAINT `fk_reply_post` FOREIGN KEY (`post_id`) REFERENCES `post` (`id`),
  CONSTRAINT `fk_reply_to_user` FOREIGN KEY (`reply_to_user_id`) REFERENCES `user` (`id`),
  CONSTRAINT `fk_reply_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='回复表';

-- ------------------------------------------------------
-- 举报表
-- ------------------------------------------------------
CREATE TABLE `report` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '举报ID',
  `report_type` int NOT NULL COMMENT '举报类型：1-帖子，2-回复',
  `target_id` bigint NOT NULL COMMENT '被举报内容ID',
  `reporter_id` bigint NOT NULL COMMENT '举报人ID',
  `reason` varchar(500) NOT NULL COMMENT '举报原因',
  `status` int NOT NULL DEFAULT '0' COMMENT '处理状态：0-待处理，1-已处理，2-已驳回',
  `handle_result` varchar(500) DEFAULT NULL COMMENT '处理结果',
  `handler_id` bigint DEFAULT NULL COMMENT '处理人ID',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_reporter` (`reporter_id`),
  KEY `idx_handler` (`handler_id`),
  CONSTRAINT `fk_report_handler` FOREIGN KEY (`handler_id`) REFERENCES `user` (`id`),
  CONSTRAINT `fk_report_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='举报表';

-- ------------------------------------------------------
-- 知识库表（校园知识库，供 RAG 使用）
-- ------------------------------------------------------
CREATE TABLE `knowledge_document` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` varchar(100) DEFAULT NULL,
  `content` text NOT NULL,
  `create_time` datetime(6) NOT NULL,
  `title` varchar(200) NOT NULL,
  `update_time` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `knowledge_document` (`title`, `category`, `content`, `create_time`, `update_time`) VALUES
('2024-2025校历', '校历', '东海大学2024-2025学年校历。第一学期：报到9月1-2日，上课9月3日，寒假1月18日开始。第二学期：报到2月17-18日，上课2月19日，暑假7月5日开始。选课第一轮6月1-15日（秋季）、第二轮1月5-15日（春季）。补考开学前一周周末。', NOW(6), NOW(6)),
('学院信息', '学院信息', '东海大学学院：信息科学与技术学院（信息楼A座301-310，电话010-12345678）；经济管理学院（经管楼B座）；人文学院（文科楼C座）；法学院（法学楼D座）。办公时间周一至周五8:30-11:30、14:00-17:00，周三下午不对外。', NOW(6), NOW(6)),
('食堂', '食堂信息', '第一食堂学苑餐厅：宿舍区1号楼南侧，6:30-22:30，校园卡/微信。第二食堂美食广场：教学楼A区对面，7:00-23:00，含清真。第三食堂留学生餐厅：国际交流中心东侧。充值：各食堂服务台或企业微信校园卡充值。', NOW(6), NOW(6)),
('教学楼', '教学楼信息', '教学楼A-H。A楼公共教学，B楼理科，C楼文科，D楼信息技术楼（机房15间，7:00-23:00，机房22:00关）。E-H为各学院专用。失物招领在A楼一楼服务台。通宵自习室A楼101-105。', NOW(6), NOW(6)),
('图书馆', '图书馆信息', '东海大学图书馆：3.5万平方米，阅览座位3500个。开放时间周一至周五8:00-22:30，周六日9:00-22:00，期末复习周至23:30。本科生借15册/30天。咨询电话010-12345679。', NOW(6), NOW(6));

/*!40014 SET FOREIGN_KEY_CHECKS=1 */;
