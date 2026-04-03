mysqldump: [Warning] Using a password on the command line interface can be insecure.
-- MySQL dump 10.13  Distrib 9.1.0, for Win64 (x86_64)
--
-- Host: localhost    Database: club_management_system
-- ------------------------------------------------------
-- Server version	9.1.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `activities`
--

DROP TABLE IF EXISTS `activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activities` (
  `activity_id` int NOT NULL AUTO_INCREMENT COMMENT '活动ID',
  `club_id` int NOT NULL COMMENT '所属社团ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '活动标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '活动描述',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `location` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动地点',
  `max_participants` int DEFAULT NULL COMMENT '最大参与人数',
  `fee` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '活动费用',
  `status` enum('upcoming','ongoing','finished','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'upcoming' COMMENT '状态',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  PRIMARY KEY (`activity_id`),
  KEY `idx_club` (`club_id`),
  KEY `idx_start_time` (`start_time`),
  KEY `idx_status` (`status`),
  KEY `idx_club_time` (`club_id`,`start_time`),
  CONSTRAINT `activities_ibfk_1` FOREIGN KEY (`club_id`) REFERENCES `clubs` (`club_id`) ON DELETE CASCADE,
  CONSTRAINT `activities_chk_1` CHECK ((`fee` >= 0)),
  CONSTRAINT `activities_chk_2` CHECK (((`max_participants` is null) or (`max_participants` > 0)))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activities`
--

LOCK TABLES `activities` WRITE;
/*!40000 ALTER TABLE `activities` DISABLE KEYS */;
INSERT INTO `activities` VALUES (1,1,'Python编程入门讲座','面向零基础同学的Python编程入门课程','2026-02-01 14:00:00','2026-02-01 16:00:00','科技楼301',50,0.00,'upcoming','2026-01-25 01:05:34'),(2,1,'算法竞赛月赛','本月算法竞赛，涵盖数据结构和算法题目','2026-02-15 09:00:00','2026-02-15 12:00:00','机房A',30,10.00,'upcoming','2026-01-25 01:05:34'),(3,1,'Web开发实战工作坊','学习HTML/CSS/JavaScript基础，完成小项目','2026-01-15 14:00:00','2026-01-15 17:00:00','科技楼301',40,20.00,'finished','2026-01-25 01:05:34'),(4,2,'校园风光摄影外拍','春季校园摄影活动，捕捉美丽瞬间','2026-03-10 08:00:00','2026-03-10 12:00:00','校园各处',20,0.00,'upcoming','2026-01-25 01:05:34'),(5,2,'人像摄影技巧讲座','专业摄影师讲解人像摄影构图与用光','2026-02-20 19:00:00','2026-02-20 21:00:00','艺术楼205',30,15.00,'upcoming','2026-01-25 01:05:34'),(6,3,'新生友谊赛','新老成员篮球友谊赛','2026-01-28 15:00:00','2026-01-28 17:00:00','体育馆篮球场',20,0.00,'upcoming','2026-01-25 01:05:34'),(7,3,'校际篮球联赛','与兄弟院校进行篮球比赛','2026-03-15 14:00:00','2026-03-15 17:00:00','体育馆',15,30.00,'upcoming','2026-01-25 01:05:34'),(8,4,'英语口语角-旅游主题','讨论旅游经历，练习英语口语','2026-01-26 19:00:00','2026-01-26 20:30:00','图书馆报告厅',40,0.00,'upcoming','2026-01-25 01:05:34'),(9,4,'英语电影赏析','观看经典英文电影，讨论剧情和文化','2026-02-10 19:00:00','2026-02-10 21:30:00','图书馆报告厅',50,5.00,'upcoming','2026-01-25 01:05:34'),(10,5,'Cosplay活动筹备会','讨论下个月Cosplay活动的准备工作','2026-01-30 18:00:00','2026-01-30 20:00:00','学生活动中心',25,0.00,'upcoming','2026-01-25 01:05:34'),(11,5,'动漫展参观','组团参观市区动漫展','2026-03-20 09:00:00','2026-03-20 18:00:00','市会展中心',30,80.00,'upcoming','2026-01-25 01:05:34'),(12,1,'测试发布活动','测试','2026-01-25 23:56:00','2026-01-26 23:56:00','1',1,1.00,'upcoming','2026-01-25 23:56:19');
/*!40000 ALTER TABLE `activities` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validate_activity_time_insert` BEFORE INSERT ON `activities` FOR EACH ROW BEGIN
    -- 如果设置了结束时间，检查时间逻辑
    IF NEW.end_time IS NOT NULL AND NEW.end_time <= NEW.start_time THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '活动结束时间必须晚于开始时间';
    END IF;
    
    -- 检查开始时间是否在未来（可选，根据需求启用）
    -- IF NEW.start_time < NOW() THEN
    --     SIGNAL SQLSTATE '45000'
    --     SET MESSAGE_TEXT = '活动开始时间不能早于当前时间';
    -- END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validate_activity_time_update` BEFORE UPDATE ON `activities` FOR EACH ROW BEGIN
    -- 如果设置了结束时间，检查时间逻辑
    IF NEW.end_time IS NOT NULL AND NEW.end_time <= NEW.start_time THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '活动结束时间必须晚于开始时间';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `attendances`
--

DROP TABLE IF EXISTS `attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendances` (
  `attendance_id` int NOT NULL AUTO_INCREMENT COMMENT '签到ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `activity_id` int NOT NULL COMMENT '活动ID',
  `check_in_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '签到时间',
  PRIMARY KEY (`attendance_id`),
  UNIQUE KEY `uk_user_activity` (`user_id`,`activity_id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_activity` (`activity_id`),
  CONSTRAINT `attendances_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `attendances_ibfk_2` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`activity_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动签到记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendances`
--

LOCK TABLES `attendances` WRITE;
/*!40000 ALTER TABLE `attendances` DISABLE KEYS */;
INSERT INTO `attendances` VALUES (1,7,3,'2026-01-15 13:55:00'),(2,8,3,'2026-01-15 14:02:00');
/*!40000 ALTER TABLE `attendances` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_update_registration_after_checkin` AFTER INSERT ON `attendances` FOR EACH ROW BEGIN
    -- 更新对应的报名记录状态为已参加
    UPDATE registrations
    SET status = 'attended'
    WHERE user_id = NEW.user_id 
      AND activity_id = NEW.activity_id
      AND status = 'registered';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `backups`
--

DROP TABLE IF EXISTS `backups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `backups` (
  `backup_id` int NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint DEFAULT NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('success','failed') COLLATE utf8mb4_unicode_ci DEFAULT 'success',
  PRIMARY KEY (`backup_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backups`
--

LOCK TABLES `backups` WRITE;
/*!40000 ALTER TABLE `backups` DISABLE KEYS */;
/*!40000 ALTER TABLE `backups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `club_audit_log`
--

DROP TABLE IF EXISTS `club_audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `club_audit_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `club_id` int NOT NULL,
  `old_status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new_status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_club` (`club_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社团审核日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club_audit_log`
--

LOCK TABLES `club_audit_log` WRITE;
/*!40000 ALTER TABLE `club_audit_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `club_audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clubs`
--

DROP TABLE IF EXISTS `clubs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clubs` (
  `club_id` int NOT NULL AUTO_INCREMENT COMMENT '社团ID',
  `club_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '社团名称',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '社团简介',
  `president_id` int NOT NULL COMMENT '社长ID',
  `founded_date` date DEFAULT NULL COMMENT '成立日期',
  `location` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动场地',
  `contact` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `status` enum('pending','active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '状态: pending-待审核, active-活跃, inactive-停用',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`club_id`),
  KEY `idx_status` (`status`),
  KEY `idx_president` (`president_id`),
  CONSTRAINT `clubs_ibfk_1` FOREIGN KEY (`president_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社团信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clubs`
--

LOCK TABLES `clubs` WRITE;
/*!40000 ALTER TABLE `clubs` DISABLE KEYS */;
INSERT INTO `clubs` VALUES (1,'计算机协会','专注于计算机技术学习与交流，定期举办编程竞赛、技术讲座等活动',2,'2020-09-01','科技楼301','13800000101','active','2026-01-25 01:05:33'),(2,'摄影社','用镜头记录美好瞬间，定期组织外拍活动和摄影展',3,'2020-10-15','艺术楼205','13800000102','active','2026-01-25 01:05:33'),(3,'篮球社','篮球运动爱好者的聚集地，每周三次训练，不定期比赛',4,'2020-09-10','体育馆篮球场','13800000103','active','2026-01-25 01:05:33'),(4,'英语角','提供英语口语交流平台，每周举办主题讨论活动',5,'2020-11-01','图书馆报告厅','13800000104','active','2026-01-25 01:05:33'),(5,'动漫社','动漫文化交流与创作，定期举办cosplay活动和动漫展',6,'2021-03-15','学生活动中心','13800000105','active','2026-01-25 01:05:33');
/*!40000 ALTER TABLE `clubs` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_log_club_status_change` AFTER UPDATE ON `clubs` FOR EACH ROW BEGIN
    -- 如果状态发生变化，记录日志
    IF OLD.status != NEW.status THEN
        INSERT INTO club_audit_log(club_id, old_status, new_status)
        VALUES (NEW.club_id, OLD.status, NEW.status);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_prevent_delete_club_with_members` BEFORE DELETE ON `clubs` FOR EACH ROW BEGIN
    DECLARE v_member_count INT;
    
    -- 统计活跃成员数
    SELECT COUNT(*) INTO v_member_count
    FROM memberships
    WHERE club_id = OLD.club_id 
      AND status = 'active';
    
    -- 如果还有活跃成员，不允许删除
    IF v_member_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '该社团还有活跃成员，无法删除';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `memberships`
--

DROP TABLE IF EXISTS `memberships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `memberships` (
  `membership_id` int NOT NULL AUTO_INCREMENT COMMENT '成员关系ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `club_id` int NOT NULL COMMENT '社团ID',
  `join_date` date NOT NULL DEFAULT (curdate()) COMMENT '加入日期',
  `status` enum('pending','active','rejected','quit') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '状态',
  `role` enum('member','president','vice_president') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member' COMMENT '社团内角色',
  PRIMARY KEY (`membership_id`),
  UNIQUE KEY `uk_user_club` (`user_id`,`club_id`),
  KEY `idx_status` (`status`),
  KEY `idx_user` (`user_id`),
  KEY `idx_club` (`club_id`),
  CONSTRAINT `memberships_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `memberships_ibfk_2` FOREIGN KEY (`club_id`) REFERENCES `clubs` (`club_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社团成员关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `memberships`
--

LOCK TABLES `memberships` WRITE;
/*!40000 ALTER TABLE `memberships` DISABLE KEYS */;
INSERT INTO `memberships` VALUES (1,2,1,'2020-09-01','active','president'),(2,3,2,'2020-10-15','active','president'),(3,4,3,'2020-09-10','active','president'),(4,5,4,'2020-11-01','active','president'),(5,6,5,'2021-03-15','active','president'),(6,7,1,'2021-09-05','active','member'),(7,8,1,'2021-09-06','active','member'),(8,9,1,'2021-09-10','active','member'),(9,10,1,'2022-09-01','active','member'),(10,11,2,'2021-10-20','active','member'),(11,12,2,'2021-10-21','active','member'),(12,13,2,'2022-03-15','active','member'),(13,14,3,'2021-09-15','active','member'),(14,15,3,'2021-09-16','active','member'),(15,16,3,'2022-09-10','active','member'),(16,7,3,'2022-09-12','active','member'),(17,8,4,'2021-11-05','active','member'),(18,9,4,'2021-11-06','active','member'),(19,11,4,'2022-03-20','active','member'),(20,12,5,'2021-03-20','active','member'),(21,13,5,'2021-03-22','active','member'),(22,14,5,'2022-09-15','active','member'),(23,15,1,'2026-01-20','active','member'),(24,16,2,'2026-01-22','pending','member'),(25,7,2,'2026-01-25','pending','member'),(26,7,4,'2026-01-26','pending','member');
/*!40000 ALTER TABLE `memberships` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_check_club_president_insert` BEFORE INSERT ON `memberships` FOR EACH ROW BEGIN
    DECLARE v_president_count INT;
    
    -- 如果新插入的角色是社长
    IF NEW.role = 'president' THEN
        -- 检查该社团是否已有社长
        SELECT COUNT(*) INTO v_president_count
        FROM memberships
        WHERE club_id = NEW.club_id 
          AND role = 'president' 
          AND status = 'active';
        
        IF v_president_count > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '该社团已有社长，一个社团只能有一个社长';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_check_club_president_update` BEFORE UPDATE ON `memberships` FOR EACH ROW BEGIN
    DECLARE v_president_count INT;
    
    -- 如果将角色更新为社长
    IF NEW.role = 'president' AND OLD.role != 'president' THEN
        -- 检查该社团是否已有社长
        SELECT COUNT(*) INTO v_president_count
        FROM memberships
        WHERE club_id = NEW.club_id 
          AND role = 'president' 
          AND status = 'active'
          AND membership_id != NEW.membership_id;
        
        IF v_president_count > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '该社团已有社长，一个社团只能有一个社长';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT COMMENT '缴费ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `activity_id` int NOT NULL COMMENT '活动ID',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  `payment_time` datetime DEFAULT NULL COMMENT '支付时间',
  `status` enum('pending','paid','refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '状态',
  PRIMARY KEY (`payment_id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_activity` (`activity_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`activity_id`) ON DELETE CASCADE,
  CONSTRAINT `payments_chk_1` CHECK ((`amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动缴费记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,7,2,10.00,'2026-01-22 10:05:00','paid'),(2,9,2,10.00,'2026-01-22 11:10:00','paid'),(3,7,3,20.00,'2026-01-10 10:05:00','paid'),(4,8,3,20.00,'2026-01-10 11:05:00','paid'),(5,9,3,20.00,'2026-01-10 12:05:00','refunded'),(6,11,5,15.00,NULL,'pending'),(7,14,7,30.00,'2026-01-25 10:05:00','paid');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_prevent_modify_paid_amount` BEFORE UPDATE ON `payments` FOR EACH ROW BEGIN
    -- 如果状态是已支付，不允许修改金额
    IF OLD.status = 'paid' AND NEW.amount != OLD.amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '已支付的费用不允许修改金额';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `registrations`
--

DROP TABLE IF EXISTS `registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registrations` (
  `registration_id` int NOT NULL AUTO_INCREMENT COMMENT '报名ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `activity_id` int NOT NULL COMMENT '活动ID',
  `registration_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '报名时间',
  `status` enum('registered','cancelled','attended') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'registered' COMMENT '状态',
  PRIMARY KEY (`registration_id`),
  UNIQUE KEY `uk_user_activity` (`user_id`,`activity_id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_activity` (`activity_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `registrations_ibfk_2` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`activity_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动报名表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registrations`
--

LOCK TABLES `registrations` WRITE;
/*!40000 ALTER TABLE `registrations` DISABLE KEYS */;
INSERT INTO `registrations` VALUES (1,7,1,'2026-01-20 10:00:00','cancelled'),(2,8,1,'2026-01-20 11:00:00','registered'),(3,9,1,'2026-01-20 12:00:00','registered'),(4,10,1,'2026-01-21 09:00:00','registered'),(5,7,2,'2026-01-22 10:00:00','registered'),(6,9,2,'2026-01-22 11:00:00','registered'),(7,7,3,'2026-01-10 10:00:00','attended'),(8,8,3,'2026-01-10 11:00:00','attended'),(9,9,3,'2026-01-10 12:00:00','cancelled'),(10,11,4,'2026-02-01 10:00:00','registered'),(11,12,4,'2026-02-01 11:00:00','registered'),(12,13,4,'2026-02-02 09:00:00','registered'),(13,14,6,'2026-01-25 10:00:00','registered'),(14,15,6,'2026-01-25 11:00:00','registered'),(15,16,6,'2026-01-25 12:00:00','registered'),(16,7,6,'2026-01-25 13:00:00','cancelled'),(17,8,8,'2026-01-24 10:00:00','registered'),(18,9,8,'2026-01-24 11:00:00','registered'),(19,11,8,'2026-01-24 12:00:00','registered');
/*!40000 ALTER TABLE `registrations` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_check_activity_capacity` BEFORE INSERT ON `registrations` FOR EACH ROW BEGIN
    DECLARE v_max_participants INT;
    DECLARE v_current_count INT;
    
    -- 获取活动的最大参与人数
    SELECT max_participants INTO v_max_participants
    FROM activities
    WHERE activity_id = NEW.activity_id;
    
    -- 如果设置了人数限制
    IF v_max_participants IS NOT NULL THEN
        -- 统计当前报名人数（不包括已取消的）
        SELECT COUNT(*) INTO v_current_count
        FROM registrations
        WHERE activity_id = NEW.activity_id 
          AND status = 'registered';
        
        -- 检查是否超员
        IF v_current_count >= v_max_participants THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '活动已满员，无法报名';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_create_payment_record` AFTER INSERT ON `registrations` FOR EACH ROW BEGIN
    DECLARE v_fee DECIMAL(10,2);
    
    -- 获取活动费用
    SELECT fee INTO v_fee
    FROM activities
    WHERE activity_id = NEW.activity_id;
    
    -- 如果活动收费，创建支付记录
    IF v_fee > 0 THEN
        INSERT INTO payments(user_id, activity_id, amount, status)
        VALUES (NEW.user_id, NEW.activity_id, v_fee, 'pending')
        ON DUPLICATE KEY UPDATE status = 'pending';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_settings` (
  `setting_id` int NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_settings`
--

LOCK TABLES `system_settings` WRITE;
/*!40000 ALTER TABLE `system_settings` DISABLE KEYS */;
INSERT INTO `system_settings` VALUES (1,'club_require_approval','true','社团创建是否需要审核','社团管理','2026-01-26 00:16:33'),(2,'max_club_count','100','系统最大社团数量','社团管理','2026-01-26 00:16:33'),(3,'default_max_participants','50','活动默认最大参与人数','活动管理','2026-01-26 00:16:33'),(4,'email_notification_enabled','false','是否启用邮件通知','系统通知','2026-01-26 00:16:33'),(5,'system_maintenance_mode','false','系统维护模式','系统设置','2026-01-26 00:16:33');
/*!40000 ALTER TABLE `system_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `student_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '学号',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码(加密存储)',
  `real_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '真实姓名',
  `role` enum('member','president','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member' COMMENT '角色',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱地址',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `student_id` (`student_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2020001','admin','e10adc3949ba59abbe56e057f20f883e','张管理','admin','13800000001','admin@university.edu','2026-01-25 01:05:33'),(2,'2020101','president1','e10adc3949ba59abbe56e057f20f883e','李明','president','13800000101','liming@university.edu','2026-01-25 01:05:33'),(3,'2020102','president2','e10adc3949ba59abbe56e057f20f883e','王芳','president','13800000102','wangfang@university.edu','2026-01-25 01:05:33'),(4,'2020103','president3','e10adc3949ba59abbe56e057f20f883e','刘强','president','13800000103','liuqiang@university.edu','2026-01-25 01:05:33'),(5,'2020104','president4','e10adc3949ba59abbe56e057f20f883e','陈红','president','13800000104','chenhong@university.edu','2026-01-25 01:05:33'),(6,'2020105','president5','e10adc3949ba59abbe56e057f20f883e','赵云','president','13800000105','zhaoyun@university.edu','2026-01-25 01:05:33'),(7,'2021001','member1','e10adc3949ba59abbe56e057f20f883e','孙小明','member','13900000001','sunxm@university.edu','2026-01-25 01:05:33'),(8,'2021002','member2','e10adc3949ba59abbe56e057f20f883e','周小红','member','13900000002','zhouxh@university.edu','2026-01-25 01:05:33'),(9,'2021003','member3','e10adc3949ba59abbe56e057f20f883e','吴小强','member','13900000003','wuxq@university.edu','2026-01-25 01:05:33'),(10,'2021004','member4','e10adc3949ba59abbe56e057f20f883e','郑小丽','member','13900000004','zhengxl@university.edu','2026-01-25 01:05:33'),(11,'2021005','member5','e10adc3949ba59abbe56e057f20f883e','钱小军','member','13900000005','qianxj@university.edu','2026-01-25 01:05:33'),(12,'2022001','member6','e10adc3949ba59abbe56e057f20f883e','冯小雅','member','13900000006','fengxy@university.edu','2026-01-25 01:05:33'),(13,'2022002','member7','e10adc3949ba59abbe56e057f20f883e','卫小龙','member','13900000007','weixl@university.edu','2026-01-25 01:05:33'),(14,'2022003','member8','e10adc3949ba59abbe56e057f20f883e','蒋小燕','member','13900000008','jiangxy@university.edu','2026-01-25 01:05:33'),(15,'2022004','member9','e10adc3949ba59abbe56e057f20f883e','沈小波','member','13900000009','shenxb@university.edu','2026-01-25 01:05:33'),(16,'2022005','member10','e10adc3949ba59abbe56e057f20f883e','韩小梅','member','13900000010','hanxm@university.edu','2026-01-25 01:05:33');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_activity_registrations`
--

DROP TABLE IF EXISTS `v_activity_registrations`;
/*!50001 DROP VIEW IF EXISTS `v_activity_registrations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_activity_registrations` AS SELECT 
 1 AS `registration_id`,
 1 AS `activity_id`,
 1 AS `activity_title`,
 1 AS `start_time`,
 1 AS `location`,
 1 AS `fee`,
 1 AS `activity_status`,
 1 AS `user_id`,
 1 AS `student_id`,
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `registration_time`,
 1 AS `registration_status`,
 1 AS `club_id`,
 1 AS `club_name`,
 1 AS `is_checked_in`,
 1 AS `is_paid`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_activity_statistics`
--

DROP TABLE IF EXISTS `v_activity_statistics`;
/*!50001 DROP VIEW IF EXISTS `v_activity_statistics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_activity_statistics` AS SELECT 
 1 AS `activity_id`,
 1 AS `title`,
 1 AS `club_id`,
 1 AS `club_name`,
 1 AS `start_time`,
 1 AS `end_time`,
 1 AS `location`,
 1 AS `max_participants`,
 1 AS `fee`,
 1 AS `status`,
 1 AS `registration_count`,
 1 AS `attendance_count`,
 1 AS `paid_count`,
 1 AS `unpaid_count`,
 1 AS `total_income`,
 1 AS `is_full`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_club_members`
--

DROP TABLE IF EXISTS `v_club_members`;
/*!50001 DROP VIEW IF EXISTS `v_club_members`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_club_members` AS SELECT 
 1 AS `membership_id`,
 1 AS `club_id`,
 1 AS `club_name`,
 1 AS `club_status`,
 1 AS `user_id`,
 1 AS `student_id`,
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `email`,
 1 AS `join_date`,
 1 AS `membership_status`,
 1 AS `club_role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_club_statistics`
--

DROP TABLE IF EXISTS `v_club_statistics`;
/*!50001 DROP VIEW IF EXISTS `v_club_statistics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_club_statistics` AS SELECT 
 1 AS `club_id`,
 1 AS `club_name`,
 1 AS `status`,
 1 AS `president_name`,
 1 AS `president_phone`,
 1 AS `founded_date`,
 1 AS `location`,
 1 AS `member_count`,
 1 AS `pending_applications`,
 1 AS `total_activities`,
 1 AS `active_activities`,
 1 AS `latest_activity_time`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_president_pending_tasks`
--

DROP TABLE IF EXISTS `v_president_pending_tasks`;
/*!50001 DROP VIEW IF EXISTS `v_president_pending_tasks`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_president_pending_tasks` AS SELECT 
 1 AS `president_id`,
 1 AS `club_id`,
 1 AS `club_name`,
 1 AS `task_type`,
 1 AS `task_id`,
 1 AS `task_description`,
 1 AS `task_time`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_activities`
--

DROP TABLE IF EXISTS `v_user_activities`;
/*!50001 DROP VIEW IF EXISTS `v_user_activities`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_activities` AS SELECT 
 1 AS `user_id`,
 1 AS `student_id`,
 1 AS `real_name`,
 1 AS `joined_clubs_count`,
 1 AS `registered_activities_count`,
 1 AS `attended_activities_count`,
 1 AS `total_paid_amount`,
 1 AS `pending_payment_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'club_management_system'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_approve_membership` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_approve_membership`(
    IN p_membership_id INT,
    IN p_approved TINYINT
)
BEGIN
    DECLARE v_status VARCHAR(20);
    
    -- 参数验证
    IF p_approved = 1 THEN
        SET v_status = 'active';
    ELSE
        SET v_status = 'rejected';
    END IF;
    
    -- 更新成员状态
    UPDATE memberships 
    SET status = v_status
    WHERE membership_id = p_membership_id AND status = 'pending';
    
    -- 检查是否更新成功
    IF ROW_COUNT() > 0 THEN
        SELECT CONCAT('成员关系ID ', p_membership_id, ' 已', 
                     IF(p_approved = 1, '批准', '拒绝')) AS result;
    ELSE
        SELECT '更新失败：记录不存在或状态不是待审核' AS result;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cancel_activity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cancel_activity`(
    IN p_activity_id INT
)
BEGIN
    DECLARE v_activity_count INT;
    DECLARE v_refund_count INT;
    
    -- 开启事务
    START TRANSACTION;
    
    -- 检查活动是否存在且可取消
    SELECT COUNT(*) INTO v_activity_count
    FROM activities
    WHERE activity_id = p_activity_id 
      AND status IN ('upcoming', 'ongoing');
    
    IF v_activity_count = 0 THEN
        SELECT '活动不存在或已结束，无法取消' AS result;
        ROLLBACK;
    ELSE
        -- 更新活动状态为已取消
        UPDATE activities
        SET status = 'cancelled'
        WHERE activity_id = p_activity_id;
        
        -- 退还所有已支付的费用
        UPDATE payments
        SET status = 'refunded'
        WHERE activity_id = p_activity_id 
          AND status = 'paid';
        
        SET v_refund_count = ROW_COUNT();
        
        -- 取消所有报名
        UPDATE registrations
        SET status = 'cancelled'
        WHERE activity_id = p_activity_id 
          AND status = 'registered';
        
        COMMIT;
        
        SELECT CONCAT('活动已取消，共退款 ', v_refund_count, ' 笔') AS result;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_check_in` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_in`(
    IN p_user_id INT,
    IN p_activity_id INT
)
BEGIN
    DECLARE v_is_registered TINYINT;
    DECLARE v_activity_status VARCHAR(20);
    
    -- 检查是否已报名
    SELECT COUNT(*) INTO v_is_registered
    FROM registrations
    WHERE user_id = p_user_id 
      AND activity_id = p_activity_id 
      AND status = 'registered';
    
    -- 检查活动状态
    SELECT status INTO v_activity_status
    FROM activities
    WHERE activity_id = p_activity_id;
    
    IF v_is_registered = 0 THEN
        SELECT '您未报名此活动，无法签到' AS result, 0 AS success;
    ELSEIF v_activity_status NOT IN ('upcoming', 'ongoing') THEN
        SELECT '活动未开始或已结束，无法签到' AS result, 0 AS success;
    ELSE
        -- 插入签到记录
        INSERT INTO attendances(user_id, activity_id)
        VALUES (p_user_id, p_activity_id)
        ON DUPLICATE KEY UPDATE check_in_time = CURRENT_TIMESTAMP;
        
        -- 更新报名状态为已参加
        UPDATE registrations
        SET status = 'attended'
        WHERE user_id = p_user_id AND activity_id = p_activity_id;
        
        SELECT '签到成功！' AS result, 1 AS success;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_club_statistics` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_club_statistics`(
    IN p_club_id INT
)
BEGIN
    -- 基本信息
    SELECT 
        c.club_name AS '社团名称',
        c.status AS '状态',
        u.real_name AS '社长',
        c.founded_date AS '成立日期',
        c.location AS '活动场地'
    FROM clubs c
    JOIN users u ON c.president_id = u.user_id
    WHERE c.club_id = p_club_id;
    
    -- 成员统计
    SELECT 
        COUNT(CASE WHEN status = 'active' THEN 1 END) AS '活跃成员数',
        COUNT(CASE WHEN status = 'pending' THEN 1 END) AS '待审核申请数',
        COUNT(CASE WHEN status = 'rejected' THEN 1 END) AS '已拒绝申请数',
        COUNT(CASE WHEN status = 'quit' THEN 1 END) AS '已退出成员数'
    FROM memberships
    WHERE club_id = p_club_id;
    
    -- 活动统计
    SELECT 
        COUNT(*) AS '总活动数',
        COUNT(CASE WHEN status = 'upcoming' THEN 1 END) AS '即将开始',
        COUNT(CASE WHEN status = 'ongoing' THEN 1 END) AS '进行中',
        COUNT(CASE WHEN status = 'finished' THEN 1 END) AS '已结束',
        COUNT(CASE WHEN status = 'cancelled' THEN 1 END) AS '已取消'
    FROM activities
    WHERE club_id = p_club_id;
    
    -- 财务统计
    SELECT 
        COALESCE(SUM(p.amount), 0) AS '总收入金额',
        COUNT(CASE WHEN p.status = 'paid' THEN 1 END) AS '已收费用笔数',
        COUNT(CASE WHEN p.status = 'pending' THEN 1 END) AS '待收费用笔数'
    FROM activities a
    LEFT JOIN payments p ON a.activity_id = p.activity_id AND p.status = 'paid'
    WHERE a.club_id = p_club_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pay_activity_fee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pay_activity_fee`(
    IN p_user_id INT,
    IN p_activity_id INT
)
BEGIN
    DECLARE v_payment_count INT;
    
    -- 检查待支付记录是否存在
    SELECT COUNT(*) INTO v_payment_count
    FROM payments
    WHERE user_id = p_user_id 
      AND activity_id = p_activity_id 
      AND status = 'pending';
    
    IF v_payment_count = 0 THEN
        SELECT '没有待支付的费用' AS result, 0 AS success;
    ELSE
        -- 更新支付状态
        UPDATE payments
        SET status = 'paid', 
            payment_time = CURRENT_TIMESTAMP
        WHERE user_id = p_user_id 
          AND activity_id = p_activity_id 
          AND status = 'pending';
        
        SELECT '支付成功！' AS result, 1 AS success;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_register_activity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_register_activity`(
    IN p_user_id INT,
    IN p_activity_id INT
)
BEGIN
    DECLARE v_max_participants INT;
    DECLARE v_current_count INT;
    DECLARE v_activity_status VARCHAR(20);
    DECLARE v_fee DECIMAL(10,2);
    DECLARE v_is_member TINYINT;
    DECLARE v_club_id INT;
    
    -- 获取活动信息
    SELECT max_participants, status, fee, club_id
    INTO v_max_participants, v_activity_status, v_fee, v_club_id
    FROM activities
    WHERE activity_id = p_activity_id;
    
    -- 检查活动是否存在
    IF v_activity_status IS NULL THEN
        SELECT '活动不存在' AS result, 0 AS success;
    -- 检查活动状态
    ELSEIF v_activity_status != 'upcoming' THEN
        SELECT '活动不在报名期，无法报名' AS result, 0 AS success;
    ELSE
        -- 检查是否是社团成员
        SELECT COUNT(*) INTO v_is_member
        FROM memberships
        WHERE user_id = p_user_id 
          AND club_id = v_club_id 
          AND status = 'active';
        
        IF v_is_member = 0 THEN
            SELECT '您不是该社团成员，无法报名' AS result, 0 AS success;
        ELSE
            -- 检查人数限制
            IF v_max_participants IS NOT NULL THEN
                SELECT COUNT(*) INTO v_current_count
                FROM registrations
                WHERE activity_id = p_activity_id 
                  AND status = 'registered';
                
                IF v_current_count >= v_max_participants THEN
                    SELECT '活动已满员，无法报名' AS result, 0 AS success;
                ELSE
                    -- 插入报名记录
                    INSERT INTO registrations(user_id, activity_id, status)
                    VALUES (p_user_id, p_activity_id, 'registered');
                    
                    -- 如果有费用，创建待支付记录
                    IF v_fee > 0 THEN
                        INSERT INTO payments(user_id, activity_id, amount, status)
                        VALUES (p_user_id, p_activity_id, v_fee, 'pending');
                        
                        SELECT CONCAT('报名成功！需支付费用: ¥', v_fee) AS result, 1 AS success;
                    ELSE
                        SELECT '报名成功！' AS result, 1 AS success;
                    END IF;
                END IF;
            ELSE
                -- 无人数限制，直接报名
                INSERT INTO registrations(user_id, activity_id, status)
                VALUES (p_user_id, p_activity_id, 'registered');
                
                IF v_fee > 0 THEN
                    INSERT INTO payments(user_id, activity_id, amount, status)
                    VALUES (p_user_id, p_activity_id, v_fee, 'pending');
                    
                    SELECT CONCAT('报名成功！需支付费用: ¥', v_fee) AS result, 1 AS success;
                ELSE
                    SELECT '报名成功！' AS result, 1 AS success;
                END IF;
            END IF;
        END IF;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_activity_registrations`
--

/*!50001 DROP VIEW IF EXISTS `v_activity_registrations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_activity_registrations` AS select `r`.`registration_id` AS `registration_id`,`r`.`activity_id` AS `activity_id`,`a`.`title` AS `activity_title`,`a`.`start_time` AS `start_time`,`a`.`location` AS `location`,`a`.`fee` AS `fee`,`a`.`status` AS `activity_status`,`r`.`user_id` AS `user_id`,`u`.`student_id` AS `student_id`,`u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`r`.`registration_time` AS `registration_time`,`r`.`status` AS `registration_status`,`c`.`club_id` AS `club_id`,`c`.`club_name` AS `club_name`,(case when (`att`.`attendance_id` is not null) then '是' else '否' end) AS `is_checked_in`,(case when ((`p`.`payment_id` is not null) and (`p`.`status` = 'paid')) then '是' else '否' end) AS `is_paid` from (((((`registrations` `r` join `users` `u` on((`r`.`user_id` = `u`.`user_id`))) join `activities` `a` on((`r`.`activity_id` = `a`.`activity_id`))) join `clubs` `c` on((`a`.`club_id` = `c`.`club_id`))) left join `attendances` `att` on(((`r`.`user_id` = `att`.`user_id`) and (`r`.`activity_id` = `att`.`activity_id`)))) left join `payments` `p` on(((`r`.`user_id` = `p`.`user_id`) and (`r`.`activity_id` = `p`.`activity_id`)))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_activity_statistics`
--

/*!50001 DROP VIEW IF EXISTS `v_activity_statistics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_activity_statistics` AS select `a`.`activity_id` AS `activity_id`,`a`.`title` AS `title`,`a`.`club_id` AS `club_id`,`c`.`club_name` AS `club_name`,`a`.`start_time` AS `start_time`,`a`.`end_time` AS `end_time`,`a`.`location` AS `location`,`a`.`max_participants` AS `max_participants`,`a`.`fee` AS `fee`,`a`.`status` AS `status`,count(distinct `r`.`user_id`) AS `registration_count`,count(distinct `att`.`user_id`) AS `attendance_count`,count(distinct (case when ((`a`.`fee` > 0) and (`p`.`status` = 'paid')) then `p`.`user_id` end)) AS `paid_count`,count(distinct (case when ((`a`.`fee` > 0) and ((`p`.`status` is null) or (`p`.`status` = 'pending')) and (`r`.`status` = 'registered')) then `r`.`user_id` end)) AS `unpaid_count`,coalesce(sum((case when (`p`.`status` = 'paid') then `p`.`amount` else 0 end)),0) AS `total_income`,(case when ((`a`.`max_participants` is not null) and (count(distinct `r`.`user_id`) >= `a`.`max_participants`)) then '是' else '否' end) AS `is_full` from ((((`activities` `a` join `clubs` `c` on((`a`.`club_id` = `c`.`club_id`))) left join `registrations` `r` on(((`a`.`activity_id` = `r`.`activity_id`) and (`r`.`status` = 'registered')))) left join `attendances` `att` on((`a`.`activity_id` = `att`.`activity_id`))) left join `payments` `p` on((`a`.`activity_id` = `p`.`activity_id`))) group by `a`.`activity_id`,`a`.`title`,`a`.`club_id`,`c`.`club_name`,`a`.`start_time`,`a`.`end_time`,`a`.`location`,`a`.`max_participants`,`a`.`fee`,`a`.`status` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_club_members`
--

/*!50001 DROP VIEW IF EXISTS `v_club_members`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_club_members` AS select `m`.`membership_id` AS `membership_id`,`m`.`club_id` AS `club_id`,`c`.`club_name` AS `club_name`,`c`.`status` AS `club_status`,`m`.`user_id` AS `user_id`,`u`.`student_id` AS `student_id`,`u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`u`.`email` AS `email`,`m`.`join_date` AS `join_date`,`m`.`status` AS `membership_status`,`m`.`role` AS `club_role` from ((`memberships` `m` join `users` `u` on((`m`.`user_id` = `u`.`user_id`))) join `clubs` `c` on((`m`.`club_id` = `c`.`club_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_club_statistics`
--

/*!50001 DROP VIEW IF EXISTS `v_club_statistics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_club_statistics` AS select `c`.`club_id` AS `club_id`,`c`.`club_name` AS `club_name`,`c`.`status` AS `status`,`p`.`real_name` AS `president_name`,`p`.`phone` AS `president_phone`,`c`.`founded_date` AS `founded_date`,`c`.`location` AS `location`,count(distinct (case when (`m`.`status` = 'active') then `m`.`user_id` end)) AS `member_count`,count(distinct (case when (`m`.`status` = 'pending') then `m`.`membership_id` end)) AS `pending_applications`,count(distinct `a`.`activity_id`) AS `total_activities`,count(distinct (case when (`a`.`status` in ('upcoming','ongoing')) then `a`.`activity_id` end)) AS `active_activities`,max(`a`.`start_time`) AS `latest_activity_time` from (((`clubs` `c` left join `users` `p` on((`c`.`president_id` = `p`.`user_id`))) left join `memberships` `m` on((`c`.`club_id` = `m`.`club_id`))) left join `activities` `a` on((`c`.`club_id` = `a`.`club_id`))) group by `c`.`club_id`,`c`.`club_name`,`c`.`status`,`p`.`real_name`,`p`.`phone`,`c`.`founded_date`,`c`.`location` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_president_pending_tasks`
--

/*!50001 DROP VIEW IF EXISTS `v_president_pending_tasks`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_president_pending_tasks` AS select `c`.`president_id` AS `president_id`,`c`.`club_id` AS `club_id`,`c`.`club_name` AS `club_name`,'成员申请' AS `task_type`,`m`.`membership_id` AS `task_id`,concat(`u`.`real_name`,'(',`u`.`student_id`,')申请加入') AS `task_description`,`m`.`join_date` AS `task_time` from ((`clubs` `c` join `memberships` `m` on((`c`.`club_id` = `m`.`club_id`))) join `users` `u` on((`m`.`user_id` = `u`.`user_id`))) where (`m`.`status` = 'pending') union all select `c`.`president_id` AS `president_id`,`c`.`club_id` AS `club_id`,`c`.`club_name` AS `club_name`,'即将开始的活动' AS `task_type`,`a`.`activity_id` AS `task_id`,concat(`a`.`title`,' - ',date_format(`a`.`start_time`,'%Y-%m-%d %H:%i')) AS `task_description`,`a`.`start_time` AS `task_time` from (`clubs` `c` join `activities` `a` on((`c`.`club_id` = `a`.`club_id`))) where ((`a`.`status` = 'upcoming') and (`a`.`start_time` > now())) order by `task_time` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_activities`
--

/*!50001 DROP VIEW IF EXISTS `v_user_activities`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_activities` AS select `u`.`user_id` AS `user_id`,`u`.`student_id` AS `student_id`,`u`.`real_name` AS `real_name`,count(distinct `m`.`club_id`) AS `joined_clubs_count`,count(distinct `r`.`activity_id`) AS `registered_activities_count`,count(distinct `att`.`activity_id`) AS `attended_activities_count`,coalesce(sum((case when (`p`.`status` = 'paid') then `p`.`amount` else 0 end)),0) AS `total_paid_amount`,coalesce(sum((case when (`p`.`status` = 'pending') then `p`.`amount` else 0 end)),0) AS `pending_payment_amount` from ((((`users` `u` left join `memberships` `m` on(((`u`.`user_id` = `m`.`user_id`) and (`m`.`status` = 'active')))) left join `registrations` `r` on(((`u`.`user_id` = `r`.`user_id`) and (`r`.`status` = 'registered')))) left join `attendances` `att` on((`u`.`user_id` = `att`.`user_id`))) left join `payments` `p` on((`u`.`user_id` = `p`.`user_id`))) where (`u`.`role` in ('member','president')) group by `u`.`user_id`,`u`.`student_id`,`u`.`real_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-26  1:03:08
