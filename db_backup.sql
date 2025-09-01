-- MySQL dump 10.13  Distrib 9.3.0, for macos14.7 (arm64)
--
-- Host: localhost    Database: lunch_app
-- ------------------------------------------------------
-- Server version	8.4.5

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
-- Table structure for table `coupon_logs`
--

DROP TABLE IF EXISTS `coupon_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupon_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type` enum('Fruit Lunch','Food Lunch') NOT NULL,
  `timestamp` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_coupons_employee_id` (`employee_id`),
  CONSTRAINT `coupon_logs_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupon_logs`
--

LOCK TABLES `coupon_logs` WRITE;
/*!40000 ALTER TABLE `coupon_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `coupon_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food_lunch_orders`
--

DROP TABLE IF EXISTS `food_lunch_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_lunch_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `quantity` int DEFAULT '1',
  `last_scanned` datetime DEFAULT CURRENT_TIMESTAMP,
  `date` date NOT NULL,
  `order_type` varchar(20) DEFAULT NULL,
  `room_number` varchar(10) DEFAULT NULL,
  `delivery_time` time DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `delivered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_food_employee_id` (`employee_id`),
  KEY `idx_food_status_date` (`status`,`date`),
  CONSTRAINT `food_lunch_orders_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_lunch_orders`
--

LOCK TABLES `food_lunch_orders` WRITE;
/*!40000 ALTER TABLE `food_lunch_orders` DISABLE KEYS */;
INSERT INTO `food_lunch_orders` VALUES (1,'EMP001','John Doe',1,'2025-07-11 11:48:53','2025-08-09',NULL,NULL,NULL,'2025-08-12 13:05:38','pending',NULL),(2,'EMP002','Alice',1,'2025-07-11 11:48:53','2025-08-09',NULL,NULL,NULL,'2025-08-12 13:05:38','pending',NULL),(3,'EMP001','John Doe',1,'2025-07-11 11:48:53','2025-08-09',NULL,NULL,NULL,'2025-08-12 13:05:38','pending',NULL),(4,'EMP001','John Doe',1,'2025-08-09 16:51:34','2025-08-09',NULL,NULL,NULL,'2025-08-12 13:05:38','pending',NULL),(5,'EMP001','John Doe',1,'2025-08-11 13:32:25','2025-08-11',NULL,NULL,NULL,'2025-08-12 13:05:38','pending',NULL),(6,'EMP001','John Doe',1,'2025-08-11 13:35:30','2025-08-11',NULL,NULL,NULL,'2025-08-12 13:05:38','pending',NULL),(7,'EMP001','John Doe',1,'2025-08-12 13:01:31','2025-08-12',NULL,NULL,NULL,'2025-08-12 13:05:38','accepted',NULL),(8,'EMP001','John Doe',1,'2025-08-12 13:30:10','2025-08-12','cabin','123',NULL,'2025-08-12 13:30:10','accepted',NULL);
/*!40000 ALTER TABLE `food_lunch_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food_lunch_qr_tokens`
--

DROP TABLE IF EXISTS `food_lunch_qr_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_lunch_qr_tokens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_lunch_qr_tokens`
--

LOCK TABLES `food_lunch_qr_tokens` WRITE;
/*!40000 ALTER TABLE `food_lunch_qr_tokens` DISABLE KEYS */;
INSERT INTO `food_lunch_qr_tokens` VALUES (1,'EMP001','EMP001-1754735983662-8r9ot080','2025-08-09 16:14:44','2025-08-09','2025-08-09 10:39:43'),(2,'EMP001','EMP001-1754743043970-yquv0pth','2025-08-09 18:12:24','2025-08-09','2025-08-09 12:37:23'),(3,'EMP001','EMP001-1754743045439-64u6r93x','2025-08-09 18:12:25','2025-08-09','2025-08-09 12:37:25'),(4,'EMP001','EMP001-1754743046126-vvfywdpb','2025-08-09 18:12:26','2025-08-09','2025-08-09 12:37:26'),(5,'EMP001','EMP001-1754743047154-fz2oy3ug','2025-08-09 18:12:27','2025-08-09','2025-08-09 12:37:27'),(6,'EMP001','EMP001-1754743048259-yik8d925','2025-08-09 18:12:28','2025-08-09','2025-08-09 12:37:28'),(7,'EMP001','EMP001-1754743049236-smkn2w8t','2025-08-09 18:12:29','2025-08-09','2025-08-09 12:37:29'),(8,'EMP001','EMP001-1754743049803-uj33y3ba','2025-08-09 18:12:30','2025-08-09','2025-08-09 12:37:29'),(9,'EMP001','EMP001-1754743054001-btw9llhu','2025-08-09 18:12:34','2025-08-09','2025-08-09 12:37:34'),(10,'EMP001','EMP001-1754743054640-w66cf6st','2025-08-09 18:12:35','2025-08-09','2025-08-09 12:37:34'),(11,'EMP001','EMP001-1754743054855-chqjdhzm','2025-08-09 18:12:35','2025-08-09','2025-08-09 12:37:34'),(12,'EMP001','EMP001-1754743055110-v6nvi6lu','2025-08-09 18:12:35','2025-08-09','2025-08-09 12:37:35'),(13,'EMP001','EMP001-1754743055403-1z6y68ua','2025-08-09 18:12:35','2025-08-09','2025-08-09 12:37:35'),(14,'EMP001','EMP001-1754743221698-s06nibbn','2025-08-09 18:15:22','2025-08-09','2025-08-09 12:40:21'),(15,'EMP001','EMP001-1754897458461-epbtgkux','2025-08-11 13:05:58','2025-08-11','2025-08-11 07:30:58'),(16,'EMP001','EMP001-1754897463028-gshvs23m','2025-08-11 13:06:03','2025-08-11','2025-08-11 07:31:03'),(17,'EMP001','EMP001-1754897463797-zj45p3cw','2025-08-11 13:06:04','2025-08-11','2025-08-11 07:31:03'),(18,'EMP001','EMP001-1754897464333-ecn066jk','2025-08-11 13:06:04','2025-08-11','2025-08-11 07:31:04'),(19,'EMP001','EMP001-1754897464611-3vs1f3y0','2025-08-11 13:06:05','2025-08-11','2025-08-11 07:31:04'),(20,'EMP001','EMP001-1754897464806-niegkvwu','2025-08-11 13:06:05','2025-08-11','2025-08-11 07:31:04'),(21,'EMP001','EMP001-1754897773239-64ddn3hl','2025-08-11 13:11:13','2025-08-11','2025-08-11 07:36:13'),(22,'EMP001','EMP001-1754897774575-7cdqsqx7','2025-08-11 13:11:15','2025-08-11','2025-08-11 07:36:14'),(23,'EMP001','EMP001-1754897805379-vl3eitf5','2025-08-11 13:11:45','2025-08-11','2025-08-11 07:36:45'),(24,'EMP001','EMP001-1754898483913-94dzxixs','2025-08-11 13:23:04','2025-08-11','2025-08-11 07:48:03'),(25,'EMP001','EMP001-1754899195815-764xfv53','2025-08-11 13:34:56','2025-08-11','2025-08-11 07:59:55'),(26,'EMP001','EMP001-1754900193344-tsx105f1','2025-08-11 13:51:33','2025-08-11','2025-08-11 08:16:33'),(27,'EMP001','EMP001-1754900392215-j6py4pkc','2025-08-11 13:54:52','2025-08-11','2025-08-11 08:19:52'),(28,'EMP001','EMP001-1754900393122-445aem2f','2025-08-11 13:54:53','2025-08-11','2025-08-11 08:19:53'),(29,'EMP001','EMP001-1754900393564-iedpn0yg','2025-08-11 13:54:54','2025-08-11','2025-08-11 08:19:53'),(30,'EMP001','EMP001-1754900394025-lz3sdtm9','2025-08-11 13:54:54','2025-08-11','2025-08-11 08:19:54'),(31,'EMP001','EMP001-1754900484330-8g93yn5y','2025-08-11 13:56:24','2025-08-11','2025-08-11 08:21:24'),(32,'EMP001','EMP001-1754900558570-vd3uy410','2025-08-11 13:57:39','2025-08-11','2025-08-11 08:22:38'),(33,'EMP001','EMP001-1754900743124-qn07doih','2025-08-11 14:00:43','2025-08-11','2025-08-11 08:25:43'),(34,'EMP001','EMP001-1754908001771-8jju6l2a','2025-08-11 16:01:42','2025-08-11','2025-08-11 10:26:41'),(35,'EMP001','EMP001-1754908043531-decxk9kp','2025-08-11 16:02:24','2025-08-11','2025-08-11 10:27:23'),(36,'EMP001','EMP001-1754908044088-eoumug5g','2025-08-11 16:02:24','2025-08-11','2025-08-11 10:27:24'),(37,'EMP001','EMP001-1754908044347-g3zxgcdi','2025-08-11 16:02:24','2025-08-11','2025-08-11 10:27:24'),(38,'EMP001','EMP001-1754908044488-d67g7tuk','2025-08-11 16:02:24','2025-08-11','2025-08-11 10:27:24'),(39,'EMP001','EMP001-1754908072729-52z59qc7','2025-08-11 16:02:53','2025-08-11','2025-08-11 10:27:52'),(40,'EMP001','EMP001-1754908073452-9uylb0nz','2025-08-11 16:02:53','2025-08-11','2025-08-11 10:27:53'),(41,'EMP001','EMP001-1754908360897-lr44sbwn','2025-08-11 16:07:41','2025-08-11','2025-08-11 10:32:40'),(42,'EMP001','EMP001-1754908818004-cndamf5n','2025-08-11 16:15:18','2025-08-11','2025-08-11 10:40:18'),(44,'EMP001','EMP001-1754909041173-5yfgxg0j','2025-08-11 16:19:01','2025-08-11','2025-08-11 10:44:01'),(45,'EMP001','EMP001-1754910506822-b5udrylb','2025-08-11 16:43:27','2025-08-11','2025-08-11 11:08:26'),(46,'EMP001','EMP001-1754910669489-xkq8l5bv','2025-08-11 16:46:09','2025-08-11','2025-08-11 11:11:09'),(47,'EMP001','EMP001-1754910670464-uxxdk1zh','2025-08-11 16:46:10','2025-08-11','2025-08-11 11:11:10'),(50,'EMP003','EMP003-1754999357180-7969n8xk','2025-08-12 17:24:17','2025-08-12','2025-08-12 11:49:17'),(51,'EMP003','EMP003-1754999359351-pullv25f','2025-08-12 17:24:19','2025-08-12','2025-08-12 11:49:19'),(52,'EMP003','EMP003-1754999359719-jkx10cvt','2025-08-12 17:24:20','2025-08-12','2025-08-12 11:49:19');
/*!40000 ALTER TABLE `food_lunch_qr_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fruit_lunch_orders`
--

DROP TABLE IF EXISTS `fruit_lunch_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fruit_lunch_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `quantity` int DEFAULT '1',
  `last_scanned` datetime DEFAULT CURRENT_TIMESTAMP,
  `room` varchar(50) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `order_type` varchar(20) DEFAULT NULL,
  `room_number` varchar(10) DEFAULT NULL,
  `delivery_time` time DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `delivered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_fruit_employee_id` (`employee_id`),
  KEY `idx_fruit_status_date` (`status`,`date`),
  CONSTRAINT `fruit_lunch_orders_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fruit_lunch_orders`
--

LOCK TABLES `fruit_lunch_orders` WRITE;
/*!40000 ALTER TABLE `fruit_lunch_orders` DISABLE KEYS */;
INSERT INTO `fruit_lunch_orders` VALUES (1,'EMP001','John Doe',1,'2025-07-11 11:52:30',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(2,'EMP002','Alice',1,'2025-07-11 11:52:30',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(3,'EMP001','John Doe',1,'2025-07-11 11:52:30',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(4,'EMP001','John Doe',1,'2025-08-06 04:50:53',NULL,'2025-08-05',NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(5,'EMP001','John Doe',8,'2025-08-06 05:18:12',NULL,'2025-08-06',NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(7,'EMP001','John Doe',1,'2025-08-06 05:15:49',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(8,'EMP001','John Doe',1,'2025-08-06 05:21:28',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(9,'EMP001','John Doe',1,'2025-08-06 05:21:49',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(10,'EMP001','John Doe',1,'2025-08-06 05:22:03',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(11,'EMP001','John Doe',1,'2025-08-06 05:22:22',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(12,'EMP001','John Doe',1,'2025-08-06 05:31:55',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(13,'EMP001','John Doe',1,'2025-08-06 05:59:35',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(14,'EMP001','John Doe',1,'2025-08-09 16:37:57',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(15,'EMP001','John Doe',1,'2025-08-11 16:10:15',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','accepted',NULL),(16,'EMP001','John Doe',1,'2025-08-11 16:10:35',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(17,'EMP001','John Doe',1,'2025-08-11 16:13:52',NULL,NULL,NULL,NULL,NULL,'2025-08-12 13:05:10','pending',NULL),(18,'EMP001','John Doe',1,'2025-08-12 13:01:39',NULL,'2025-08-12',NULL,NULL,NULL,'2025-08-12 13:05:10','accepted',NULL),(19,'EMP001','John Doe',1,'2025-08-12 13:44:15',NULL,NULL,'cabin','305','14:30:00','2025-08-12 13:44:15','pending',NULL),(20,'EMP001','John Doe',1,'2025-08-12 14:57:42',NULL,NULL,'cabin','305','14:30:00','2025-08-12 14:57:42','pending',NULL),(21,'EMP001','John Doe',1,'2025-08-12 14:57:50',NULL,NULL,'cabin','305','14:30:00','2025-08-12 14:57:50','pending',NULL),(22,'EMP003','Alice Sharma',1,'2025-08-12 16:28:24',NULL,NULL,'cabin','123','17:28:00','2025-08-12 16:28:24','pending',NULL),(23,'EMP003','Alice Sharma',1,'2025-08-12 16:38:50',NULL,NULL,'cabin','123','16:38:00','2025-08-12 16:38:50','pending',NULL),(24,'EMP003','Alice Sharma',1,'2025-08-12 16:42:38',NULL,NULL,'dineIn',NULL,NULL,'2025-08-12 16:42:38','pending',NULL),(25,'EMP003','Alice Sharma',1,'2025-08-12 17:15:25',NULL,NULL,'cabin','123','17:15:00','2025-08-12 17:15:25','pending',NULL),(26,'EMP003','Alice Sharma',1,'2025-08-12 17:19:02',NULL,NULL,'cabin','123','17:18:00','2025-08-12 17:19:02','pending',NULL),(27,'EMP003','Alice Sharma',1,'2025-08-13 17:23:27',NULL,NULL,'cabin','123','17:23:00','2025-08-13 17:23:27','pending',NULL);
/*!40000 ALTER TABLE `fruit_lunch_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fruit_menu`
--

DROP TABLE IF EXISTS `fruit_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fruit_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu_date` date NOT NULL,
  `fruits` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fruit_menu`
--

LOCK TABLES `fruit_menu` WRITE;
/*!40000 ALTER TABLE `fruit_menu` DISABLE KEYS */;
INSERT INTO `fruit_menu` VALUES (1,'2025-07-10','[\"Apple\",\"Banana\",\"Papaya\"]'),(2,'2025-07-10','[\"apple\",\"banana\"]'),(3,'2025-07-10','[\"mango\",\"kiwi\"]');
/*!40000 ALTER TABLE `fruit_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lunch_logs`
--

DROP TABLE IF EXISTS `lunch_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lunch_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(10) DEFAULT NULL,
  `scan_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `lunch_logs_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lunch_logs`
--

LOCK TABLES `lunch_logs` WRITE;
/*!40000 ALTER TABLE `lunch_logs` DISABLE KEYS */;
INSERT INTO `lunch_logs` VALUES (1,'EMP001','2025-07-09 17:27:01');
/*!40000 ALTER TABLE `lunch_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `lunch_type` enum('food','fruit') NOT NULL,
  `items` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_date_type` (`date`,`lunch_type`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (2,'2025-07-10','food','[\"Pizza\", \"Pasta\", \"Kurkure\"]'),(3,'2025-07-10','fruit','[\"Guava\", \"Kiwi\", \"Mango\"]'),(6,'2025-07-11','food','[\"dal\", \"roti\", \"rice\"]'),(7,'2025-07-11','fruit','[\"apple\", \"banana\"]'),(12,'2025-08-04','food','[\"dal\", \"roti\", \"rice\"]'),(13,'2025-08-04','fruit','[\"apple\", \"banana\"]'),(14,'2025-08-05','food','[\"dal\", \"roti\", \"pasta\"]'),(15,'2025-08-05','fruit','[\"apple\", \"banana\"]'),(19,'2025-09-01','food','[\"dal\", \"roti\", \"rice\"]'),(20,'2025-09-01','fruit','[\"apple\", \"banana\"]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qr_codes`
--

DROP TABLE IF EXISTS `qr_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qr_codes` (
  `id` varchar(100) NOT NULL,
  `employee_id` varchar(10) DEFAULT NULL,
  `type` enum('fruit','normal') NOT NULL,
  `used` tinyint(1) DEFAULT '0',
  `used_by` varchar(10) DEFAULT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `qr_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `used_by` (`used_by`),
  KEY `idx_qr_used` (`used`),
  CONSTRAINT `qr_codes_ibfk_1` FOREIGN KEY (`used_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qr_codes`
--

LOCK TABLES `qr_codes` WRITE;
/*!40000 ALTER TABLE `qr_codes` DISABLE KEYS */;
INSERT INTO `qr_codes` VALUES ('0058810d-bae8-4e93-9d1c-aaeada8206c1',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:26',NULL),('01781919-0a18-41e4-b2de-d756fe3c8d50',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:20',NULL),('0498952f-12d2-4c29-8add-e21cd161d8a5',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:13',NULL),('05606d8a-8fb4-44af-a5d5-d0204e1d3e54',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:22',NULL),('07ff6979-11f7-431f-bd93-34e153d29ca3',NULL,'fruit',0,NULL,NULL,'2025-07-11 17:59:55',NULL),('09550965-d0e4-485b-befd-a13040eedc97',NULL,'fruit',0,NULL,NULL,'2025-08-04 18:31:06',NULL),('0cee7816-8d88-41cb-911c-6d8f2635e4e2',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:47:54',NULL),('0d976339-9f6f-4b99-82d1-9d2800dab03a',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:29',NULL),('0dab4e1a-d129-407a-b3d2-035a2bae989c',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:53',NULL),('0db3cd01-2fc9-423c-b590-ab8fcf38651c',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:42',NULL),('0dbe71a6-e054-4498-b677-c482cac22a8a',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:22',NULL),('100aed1d-4ee8-4dc9-bb4e-06f217ae447f',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:00:37',NULL),('10557ad5-c61d-4567-8b52-15dcee675f53',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:16:39',NULL),('10b3072c-79ed-4e8a-8744-4949d4c8b4c8',NULL,'fruit',0,NULL,NULL,'2025-08-04 18:31:10',NULL),('129ca97e-3dbb-4ab5-85c0-275eb57f7c4c',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:13',NULL),('1362ef27-76b7-4e2c-9f0d-8b6f33c9ee58',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:15',NULL),('136d4347-5a76-4f15-a93a-d219ab2db5c9',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:28',NULL),('1472358f-e4f3-4b6d-9430-6c39f2fdd86c',NULL,'normal',0,NULL,NULL,'2025-08-04 21:16:01',NULL),('2013805c-ca3b-448b-8c83-257882499b16',NULL,'normal',0,NULL,NULL,'2025-07-11 11:34:46',NULL),('213e7bfc-52c2-4f86-8c16-1e938b302cea',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:34:43',NULL),('2345d3d9-77d4-4658-94b5-81ce65ebd7a3',NULL,'normal',0,NULL,NULL,'2025-08-05 00:34:31',NULL),('237f44ef-0908-4551-b7e0-636fe372c23e',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:52',NULL),('24b5a72c-5ecd-4ead-8343-92fa9041180f',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:27',NULL),('26a561a5-9579-4f22-b7ba-fb576a2d15d0',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:44',NULL),('2748c17f-f1c5-428b-96c6-1807b0ad528f',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:11',NULL),('28e80f21-f393-44a4-8a4c-97a885dd93ca',NULL,'normal',0,NULL,NULL,'2025-08-05 00:15:02',NULL),('28fed0f9-07eb-4854-9be2-c36b381594aa',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:19:50',NULL),('2b0ad21a-65c3-4e09-bbf3-60d8b5074caf',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('2c8e1b11-3300-4776-b355-c12ff092b229',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:19',NULL),('35d60a44-03ff-4bb5-9f13-0f26736effe8',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:47',NULL),('37c26a4f-ccd8-479b-a61a-00f1267cee13',NULL,'normal',0,NULL,NULL,'2025-08-04 21:16:02',NULL),('38657c65-4996-46bb-ae53-c75c8d6311ea',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:36:17',NULL),('388504c0-1d3c-4a95-bfc6-f293b036f161',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:13',NULL),('39b7e16b-1016-409b-87ad-5ae3d83abf01',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:21',NULL),('3b9afee0-cf52-4c29-8f15-ec415a6b764a',NULL,'normal',0,NULL,NULL,'2025-07-11 10:12:57',NULL),('3bf08062-45e9-4d93-a3e5-c46f1f426c04',NULL,'normal',0,NULL,NULL,'2025-07-11 10:12:56',NULL),('3d927c09-e40b-4b48-9e69-2cb67ec9c889',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:46',NULL),('3fb3a5af-2b01-4f4b-b733-7549b4fe798f',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:09',NULL),('43168243-5bf4-431d-b4a3-68a39de162f0',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:29',NULL),('442fa019-aa00-4383-b1dc-61c8f0630951',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:48',NULL),('44c767e8-fcb4-4509-8a15-c2fe89eb0be5',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:44',NULL),('4522f735-0fb3-4eb8-9595-6c3be38afe49',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:36:14',NULL),('45ae59e2-1805-4225-8087-fd8718ad41dd',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('4686ffb6-cab7-425c-a43d-3fc04a5f3b9d',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:44',NULL),('48f6dab2-9f43-4347-b11c-33ec0b4511e1',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:18',NULL),('4911b31c-7e96-483c-b18a-a16624461c4f',NULL,'fruit',0,NULL,NULL,'2025-08-05 11:38:12',NULL),('4b189568-fa1a-46e5-85a8-205255d4ee07',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:45',NULL),('4d1e9ea6-47fc-4be6-94f9-20192b5b6fde',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:48',NULL),('4f78fc72-e472-4611-a868-94a5b6831666',NULL,'normal',0,NULL,NULL,'2025-08-05 00:15:02',NULL),('5751753a-3bb0-4a74-b755-47c2cf34c8ad',NULL,'normal',0,NULL,NULL,'2025-08-05 12:16:40',NULL),('595bf4d3-5498-4648-89f8-8625c2ed86cc',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('5cf095ea-cca4-4119-acdd-804a2b05f8e5',NULL,'normal',0,NULL,NULL,'2025-08-05 00:34:31',NULL),('5d973bce-b146-4e87-b101-39a34ec61c3c',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:55:44',NULL),('5dcdf303-3d9d-4968-8910-63d4dffc2805',NULL,'normal',0,NULL,NULL,'2025-08-05 00:02:29',NULL),('62cf6194-c89a-49a4-8d4a-900dc4ff8804',NULL,'fruit',0,NULL,NULL,'2025-07-11 10:12:53',NULL),('67113286-c6a5-4c59-afc9-6fba31c6ae66',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:20',NULL),('672fb5ff-66e8-4f42-8db0-fa529fa3ef7e',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:24',NULL),('6ac177a0-2ce9-4905-9490-efc4b93a2d8c',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('6c4f8325-6032-4a85-afd9-399213bf1f3d',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:18',NULL),('6dcc8952-2f8b-4c14-9fec-c850d41eb073',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:00:31',NULL),('71769bcf-f922-472e-9e8d-87529e28366b',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:14:59',NULL),('75a97e6d-e580-4c1f-b0df-3bd68e8599d4',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:34:37',NULL),('7b275dbe-9b6c-4685-a34a-805a31f7122e',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:15:00',NULL),('7d051651-8131-4fa5-a89a-5ec3a24dc909',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:23:38',NULL),('7f480a0c-ed8c-4a67-bb30-881682acc702',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:19',NULL),('80adaf61-6b31-4429-a886-a4faf01e824a',NULL,'normal',0,NULL,NULL,'2025-08-05 00:02:28',NULL),('83d43e6f-6854-4db7-b918-33c80438a236',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:20:24',NULL),('85c46e6d-1eb3-4a8e-9889-d343ef660059',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('86b8aa64-cca7-48b9-a496-3d3785a56113',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:23',NULL),('89652413-85ae-460b-b297-82dc1d40fc81',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:15:00',NULL),('8ac024e7-f164-458a-9b66-4da1161527fd',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:20',NULL),('8d02b5e4-c629-421f-96a1-3cb0cfb124bb',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:54:48',NULL),('8f99416a-53e5-48e2-8adf-6b729ee33a1e',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:51',NULL),('9014bd4f-18ee-4472-8d6f-c6ec6bc4af57',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:45:54',NULL),('90433c74-d41f-4804-b3fc-a24271d91210',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:19',NULL),('92491adb-0cc8-4c0f-b9db-701b9cf28459',NULL,'normal',0,NULL,NULL,'2025-08-05 00:02:27',NULL),('949f0f9d-5d9d-4dc8-bbfe-9af1bfcda74f',NULL,'normal',0,NULL,NULL,'2025-07-11 11:34:39',NULL),('962d1d8a-76bb-4e20-bb77-8dbfb71482bc',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:25',NULL),('9944a091-6413-47c4-8e85-1ce2d297ce8d',NULL,'normal',0,NULL,NULL,'2025-07-11 10:12:57',NULL),('9ac84613-eb28-4e01-801e-04f987453ed7',NULL,'normal',0,NULL,NULL,'2025-08-05 00:34:31',NULL),('9b68380f-e37e-46e8-b14e-afb1f1f88413',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:13',NULL),('9c3de1b0-9ab2-4d4f-a231-eb80f5def7df',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:00:34',NULL),('9cad238c-5bde-44c8-ab67-9b4863a3f984',NULL,'fruit',0,NULL,NULL,'2025-07-11 09:34:25',NULL),('9cd79a20-1b7e-497b-b6ca-c4d825f178c7',NULL,'normal',0,NULL,NULL,'2025-07-11 10:12:55',NULL),('9dc66207-d285-4f8f-a747-34c92ace87e3',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:14:57',NULL),('9e1494bb-15ef-4676-b13e-37fc0203db76',NULL,'normal',0,NULL,NULL,'2025-08-05 00:15:01',NULL),('9f2038c1-38e5-4075-9525-d236a69e4f76',NULL,'normal',0,NULL,NULL,'2025-07-11 10:12:56',NULL),('9fba1282-8641-4d36-a8bb-35518eec819d',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:25',NULL),('a4fe2a16-b8dc-44ec-915d-3ed8903631a4',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:26',NULL),('a5682e71-53c8-49dc-926a-a07558a0e895',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:25',NULL),('a63b68b7-23b9-44a0-9de8-467f5e67c471',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:52',NULL),('a7aea7fd-46a6-4364-8f44-7940323ac85d',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:43',NULL),('a7b7d1e4-e66b-4105-83a7-b815e38ffaf0',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:19',NULL),('a839c649-2306-439c-bf00-6b41f002b39f',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:18',NULL),('aa50b540-1fe5-4a14-a89a-637778898720',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:46',NULL),('ab29c7e6-24ed-4404-b25f-3896d6704d02',NULL,'fruit',0,NULL,NULL,'2025-08-04 21:15:57',NULL),('abb500a3-b738-4987-90cc-c69c1cb0b819',NULL,'normal',0,NULL,NULL,'2025-08-05 00:02:29',NULL),('aeaa91e4-a628-40ad-a1ab-0741004df7a3',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:28',NULL),('aeae2ee6-5ff7-40dc-84e7-cfdea70e6c16',NULL,'fruit',0,NULL,NULL,'2025-07-11 10:12:52',NULL),('af0ab5d7-0cea-4aa6-89b5-e57f33f8d60d',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:13',NULL),('af2bc36d-c904-49e6-8257-2008e3390d03',NULL,'normal',0,NULL,NULL,'2025-07-11 11:34:44',NULL),('af631fd7-47dc-4eea-a112-4ca6913e56ea',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:20:28',NULL),('af87f923-aa26-40bc-ba02-94c3d0e0075f',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:28',NULL),('b0ba1784-d0e2-4b5d-8887-ae3f59dd7e8f',NULL,'fruit',1,'ADMIN01','2025-07-11 09:56:30','2025-07-11 09:40:11',NULL),('b0d3a130-8a0e-49d8-ad3b-a80f4f2fd16f',NULL,'fruit',0,NULL,NULL,'2025-07-11 10:12:54',NULL),('b17ff809-a14c-4242-be77-1aa6a5872322',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:44:16',NULL),('ba20106c-6ca2-49b0-8cbb-1fb4257a0542',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:34:40',NULL),('bd06b1ab-8791-46a0-a0e2-ba1b23bfc4ba',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:20:26',NULL),('c2bbc352-1099-42e3-8642-84d6404e30fb',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:44:04',NULL),('c33b28b2-ae07-40aa-97a7-8921710456f6',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:14:59',NULL),('c5f9085c-4bf4-4f9d-8e40-340aeeb694e7',NULL,'normal',0,NULL,NULL,'2025-08-04 21:15:59',NULL),('c6b3910d-1862-45ce-b3ba-1ff0485be6ce',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:47',NULL),('c92f8e22-3f9f-4346-a3ff-f2d980e77283',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:26',NULL),('ca628b22-afd5-430d-8b89-a0fb7eed50f3',NULL,'fruit',0,NULL,NULL,'2025-07-11 09:23:32',NULL),('cdd05315-4825-463c-8284-761e982d5415',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('d32efc30-cb5c-44a1-80b4-4009fd814950',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:55:49',NULL),('d35e9e11-9a23-46eb-bd1f-6d1eb128d136',NULL,'fruit',0,NULL,NULL,'2025-07-11 10:12:54',NULL),('d3efcc68-eb8c-416a-a73e-f20b409f71a5',NULL,'fruit',0,NULL,NULL,'2025-07-11 18:00:35',NULL),('d5f66475-95da-4fb7-b2b8-2637a640c3e6',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:09',NULL),('d753592c-7462-4f3b-872a-026a6c9b7758',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:41',NULL),('d7b8f2f5-8f7a-4748-b215-fdf31c7b8dab',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:21',NULL),('d96ea760-79a8-4ace-858d-8a64e6da0172',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:47',NULL),('db1327c2-f182-4525-ae4c-b58d43c64e13',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:26',NULL),('dcd08e83-e442-4307-967d-a4ea59a367ad',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:36:20',NULL),('dd0d396a-f744-4575-bebb-6586510c68ff',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:25',NULL),('de5185d2-e410-4816-b07d-401ad902d7db',NULL,'fruit',0,NULL,NULL,'2025-07-11 10:12:54',NULL),('de95c4a7-6608-43d3-a2c9-ce938c6d6053',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:50',NULL),('df87452d-4610-42d3-b944-3a4e359c0879',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:20',NULL),('dfe17d22-36c0-4901-8173-9b9afc2298a1',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:25',NULL),('e0678119-c3ab-4b2f-9e34-c114a05c289d',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:34:44',NULL),('e0c54fa1-24e8-4210-aa94-240499205dbe',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:14',NULL),('e12ebcbb-edc2-478c-8408-b96c729f057d',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:19',NULL),('e18d1b81-576a-4ef8-8cc3-c10416a029e7',NULL,'normal',0,NULL,NULL,'2025-08-05 12:53:27',NULL),('e1c1443e-a4a7-4c2b-82ac-a2b469f59d13',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:27',NULL),('e282c15c-04c3-4da5-a884-bf6754169e80',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:38:56',NULL),('e414face-2a78-40ca-9b37-c15bb3bd2a53',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:40',NULL),('e677ee62-dd51-494b-b1ce-86ab06ba620f',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:18',NULL),('e9b64612-e5d0-4c46-ba93-f5d2c81a26e3',NULL,'normal',0,NULL,NULL,'2025-08-05 00:34:31',NULL),('eafe401a-3de5-4b99-963c-485f510fb95f',NULL,'fruit',0,NULL,NULL,'2025-08-04 18:31:08',NULL),('eb113af1-69d0-4d30-97f6-9b74870afdca',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:47:57',NULL),('ed9ee22a-1fdb-405d-a828-6ae01f9ac8c2',NULL,'fruit',0,NULL,NULL,'2025-08-05 21:36:15',NULL),('ef872402-31c8-4721-a8dc-abbf2cc180bb',NULL,'fruit',0,NULL,NULL,'2025-08-05 14:43:55',NULL),('efe21dde-b954-4be5-8467-3608e855f1c0',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:12',NULL),('effb4ad4-5bb8-4d2a-a188-3da78a6699de',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:02:22',NULL),('f0dfeec9-0cef-4c94-851e-0620f79999d6',NULL,'normal',0,NULL,NULL,'2025-08-05 00:34:30',NULL),('f21a2454-6a45-48be-a24e-d9645fe81be6',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:53:49',NULL),('f4c75a2b-5463-43a8-93d8-5f959584e8b0',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:16:41',NULL),('f4d48cfa-54ab-4d58-9536-f6a3ecd43cb9',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:27',NULL),('f4e3268d-3c25-4bee-8c46-93223ef61226',NULL,'fruit',0,NULL,NULL,'2025-08-05 12:45:22',NULL),('f5bd7b3d-6d99-4631-a469-cea89179fc80',NULL,'fruit',0,NULL,NULL,'2025-07-11 11:33:11',NULL),('f8626b90-b82e-40f1-8eb7-93de7b0dca9f',NULL,'fruit',0,NULL,NULL,'2025-08-05 00:34:28',NULL),('fc91f9be-b6fc-47c5-b8d9-8440906793e5',NULL,'normal',0,NULL,NULL,'2025-07-11 11:33:19',NULL),('fdeec805-b708-42ea-91f3-512e61da54c2',NULL,'fruit',0,NULL,NULL,'2025-08-04 18:33:14',NULL),('QR_0f85d4d1-b9a8-40f4-ae9e-dda20d5dd7fc','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:17:19','2025-08-06'),('QR_0f999ddc-6bb1-45e3-967d-b174cff4d4df','EMP001','normal',0,NULL,NULL,'2025-08-06 04:26:08','2025-08-06'),('QR_143d9425-b732-46e4-96a0-7a063274388f','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:05','2025-08-06'),('QR_20c344d7-a2e6-4ddd-a7a8-cbf28c307810','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:18:51','2025-08-06'),('QR_2bed2d9a-4514-42b8-8859-608d29e4fb6a','EMP001','normal',0,NULL,NULL,'2025-08-06 04:33:02','2025-08-06'),('QR_322a00b1-4aad-4029-8ff7-51bced845e0d','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:17:24','2025-08-06'),('QR_34e2ee05-0586-4f84-a2b4-b324ffd466da','EMP001','normal',0,NULL,NULL,'2025-08-06 04:10:36','2025-08-06'),('QR_36c04828-6e2d-423c-a5b0-c30b77c70b9e','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:14','2025-08-06'),('QR_42d2f743-ef94-4be1-ab9d-503cfd56ddd0','EMP001','normal',0,NULL,NULL,'2025-08-06 04:32:48','2025-08-06'),('QR_49d4a0aa-dbfc-4564-9a42-55a0c585f299','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:03','2025-08-06'),('QR_4a7e9e92-bafc-4af6-bc3a-d3dae00173ee','EMP001','normal',0,NULL,NULL,'2025-08-06 04:21:03','2025-08-06'),('QR_4b646a6a-1b87-4168-983d-d337a3c7ea87','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:20:06','2025-08-06'),('QR_4e1fd254-29aa-4d55-8aba-5fa08c2a5f28','EMP001','normal',0,NULL,NULL,'2025-08-06 04:26:07','2025-08-06'),('QR_5792bc06-e333-4d9c-bec7-4958a95dd303','EMP001','normal',0,NULL,NULL,'2025-08-06 04:42:16','2025-08-06'),('QR_5ad5ebcc-3945-4957-b4b3-d78517122134','EMP001','normal',0,NULL,NULL,'2025-08-06 04:26:09','2025-08-06'),('QR_5c67adec-2725-4a57-8029-de3325c21ddc','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:10:34','2025-08-06'),('QR_66821d52-8b28-4151-b178-87dbdbac4001','EMP001','normal',0,NULL,NULL,'2025-08-06 04:33:03','2025-08-06'),('QR_689bfcf0-c78c-4d69-9a64-f30d53fd54d1','EMP001','normal',0,NULL,NULL,'2025-08-06 04:17:22','2025-08-06'),('QR_6951d5c5-0358-4e08-9850-4b4faaa71b2b','EMP001','normal',0,NULL,NULL,'2025-08-06 04:26:07','2025-08-06'),('QR_7791d262-a780-4942-bca6-9731e1f5a0d2','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:21:01','2025-08-06'),('QR_789562b6-ae0b-46b5-89c0-5a42d894674b','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:10','2025-08-06'),('QR_79cd068d-ae70-4b6c-b07e-8701f8d61bd8','EMP001','normal',0,NULL,NULL,'2025-08-06 04:33:03','2025-08-06'),('QR_7b0cbfea-96de-4acb-acd4-af667971323b','EMP001','normal',0,NULL,NULL,'2025-08-06 04:42:15','2025-08-06'),('QR_80f88809-9763-4654-a00c-b3eb33056a9f','EMP001','normal',0,NULL,NULL,'2025-08-06 04:33:01','2025-08-06'),('QR_8926301e-b6e9-4f73-bb39-d22d70276c0e','EMP001','normal',0,NULL,NULL,'2025-08-06 04:20:08','2025-08-06'),('QR_8b598a47-5ba7-4814-bb84-3c2fed4e82e2','EMP001','normal',0,NULL,NULL,'2025-08-06 04:32:49','2025-08-06'),('QR_8e035623-bbc4-49c9-aecc-5ddc4996e1d4','EMP001','normal',0,NULL,NULL,'2025-08-06 04:42:16','2025-08-06'),('QR_915fa5c1-3cfe-439c-a65d-b72d35384276','EMP001','normal',0,NULL,NULL,'2025-08-06 04:32:49','2025-08-06'),('QR_922cd6a6-abaa-49c9-bad2-86b69ea12850','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:02','2025-08-06'),('QR_99e2e4e7-150d-42bd-9397-da624f046922','EMP001','normal',0,NULL,NULL,'2025-08-06 04:17:21','2025-08-06'),('QR_a519566f-2fc3-4716-9205-f3d7c807d394','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:21:22','2025-08-06'),('QR_a90f96c6-96bd-4deb-aae9-477a8e3ad986','EMP001','normal',0,NULL,NULL,'2025-08-06 04:42:16','2025-08-06'),('QR_ae241ac5-fdcc-4e89-b1d3-f9c54eb4aea5','EMP001','normal',0,NULL,NULL,'2025-08-06 04:26:08','2025-08-06'),('QR_b041ff16-5d27-4281-9d6d-bde2f72f888c','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:10','2025-08-06'),('QR_b1f72888-87a5-4851-8730-d06554368b2b','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:03','2025-08-06'),('QR_b5200d9b-83ad-45fb-bdc6-0d11a83fd107','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:17:23','2025-08-06'),('QR_b5f1b07c-b408-4475-83ee-1cfe29eaccbf','EMP001','normal',0,NULL,NULL,'2025-08-06 04:26:06','2025-08-06'),('QR_bff5f043-ec72-4b22-a754-a0843b08ff63','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:21:23','2025-08-06'),('QR_c6681150-d0ca-471d-8729-6a6f6a8c3f0b','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:20:07','2025-08-06'),('QR_cb0b8df1-1cfd-4cee-981a-7781533b3969','EMP001','normal',0,NULL,NULL,'2025-08-06 04:33:04','2025-08-06'),('QR_d6085f72-7614-485c-8c79-8b5c7fa80e6e','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:20:05','2025-08-06'),('QR_dc181a98-cc90-48a0-b527-1db21d97e62e','EMP001','normal',0,NULL,NULL,'2025-08-06 04:33:03','2025-08-06'),('QR_e3e67498-3535-4d4f-99f6-639e79a66316','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:11','2025-08-06'),('QR_e52b9305-e9a3-41e6-aa89-77dc375c01bb','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:26:10','2025-08-06'),('QR_e7650884-de7f-40d3-b217-918513665671','EMP001','normal',0,NULL,NULL,'2025-08-06 04:42:15','2025-08-06'),('QR_e85fad78-823f-4e86-b5c1-7689744f8e62','EMP001','normal',0,NULL,NULL,'2025-08-06 04:10:31','2025-08-05'),('QR_edaf06c4-5bd9-459f-911a-55030ab4f248','EMP001','normal',0,NULL,NULL,'2025-08-06 04:32:46','2025-08-06'),('QR_ef320e60-3028-409b-8850-ddbad664a8d6','EMP001','normal',0,NULL,NULL,'2025-08-06 04:42:14','2025-08-06'),('QR_ffce9469-301f-400d-96b4-d57e5e45e003','EMP001','fruit',0,NULL,NULL,'2025-08-06 04:25:59','2025-08-06'),('test_id',NULL,'fruit',0,NULL,NULL,'2025-07-11 09:21:18',NULL);
/*!40000 ALTER TABLE `qr_codes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qr_scan_logs`
--

DROP TABLE IF EXISTS `qr_scan_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qr_scan_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `qr_id` varchar(255) DEFAULT NULL,
  `scanned_by` varchar(255) DEFAULT NULL,
  `lunch_type` varchar(50) DEFAULT NULL,
  `scanned_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qr_scan_logs`
--

LOCK TABLES `qr_scan_logs` WRITE;
/*!40000 ALTER TABLE `qr_scan_logs` DISABLE KEYS */;
INSERT INTO `qr_scan_logs` VALUES (1,'b0ba1784-d0e2-4b5d-8887-ae3f59dd7e8f','ADMIN01','fruit','2025-07-11 09:56:30');
/*!40000 ALTER TABLE `qr_scan_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `snack_orders`
--

DROP TABLE IF EXISTS `snack_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `snack_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `items` json DEFAULT NULL,
  `status` enum('pending','accepted','declined','delivered') DEFAULT 'pending',
  `requested_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `room` varchar(50) DEFAULT NULL,
  `total` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_snack_employee_id` (`employee_id`),
  CONSTRAINT `snack_orders_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `snack_orders`
--

LOCK TABLES `snack_orders` WRITE;
/*!40000 ALTER TABLE `snack_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `snack_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `snacks`
--

DROP TABLE IF EXISTS `snacks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `snacks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `cost` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `snacks`
--

LOCK TABLES `snacks` WRITE;
/*!40000 ALTER TABLE `snacks` DISABLE KEYS */;
INSERT INTO `snacks` VALUES (9,'chai',13),(10,'juice',20);
/*!40000 ALTER TABLE `snacks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `today_menu`
--

DROP TABLE IF EXISTS `today_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `today_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `items` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `today_menu`
--

LOCK TABLES `today_menu` WRITE;
/*!40000 ALTER TABLE `today_menu` DISABLE KEYS */;
/*!40000 ALTER TABLE `today_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `is_admin` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `is_registered` tinyint(1) DEFAULT '0',
  `email_verified` tinyint(1) DEFAULT '0',
  `firebase_uid` varchar(100) DEFAULT NULL,
  `level` varchar(10) DEFAULT NULL,
  `monthly_limit` int DEFAULT '16',
  `coupons_left` int DEFAULT '16',
  `coupons_used` int DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `last_used` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('ADMIN01','Admin User','admin123',NULL,'IT',1,1,1,1,'firebase-admin-uid',NULL,16,16,0,'2025-07-04 19:06:19',NULL),('EMP001','John Doe','test123',NULL,'Sales',0,1,1,1,'firebase-emp001-uid',NULL,16,0,16,'2025-07-04 19:06:19','2025-08-11 16:13:52'),('EMP002','Rohan Mehta','securepass456','9123456789','HR',0,1,1,0,NULL,NULL,20,8,2,'2025-07-08 18:35:58','2024-07-01 10:00:00'),('EMP003','Alice Sharma','password123','9876543210','IT',0,1,1,0,NULL,NULL,20,4,6,'2025-07-08 18:35:58',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-01 17:59:03
