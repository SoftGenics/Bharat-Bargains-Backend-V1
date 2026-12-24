-- MySQL dump 10.13  Distrib 8.0.31, for macos12 (x86_64)
--
-- Host: localhost    Database: mattio_bianchi
-- ------------------------------------------------------
-- Server version	8.1.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `addresses_id` int NOT NULL AUTO_INCREMENT,
  `pincode` int NOT NULL,
  `city` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `house_flat_office_no` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `landmark` varchar(255) DEFAULT NULL,
  `contact_name` varchar(255) NOT NULL,
  `mobile_num` bigint NOT NULL,
  `address_type` varchar(255) NOT NULL,
  `user_id` int NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`addresses_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `address_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `registrations` (`user_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (43,804453,'patna','Bihar','00','patna parsa1','parsa','Raj Choudhary',9110189280,'home',3,'2024-11-30 17:11:13','2024-12-31 16:12:39'),(44,804453,'patna','Bihar','00','patna patna','parsa','Raj Choudhary',9110189280,'home',3,'2024-11-30 17:11:46','2024-11-30 17:11:46'),(45,804453,'patna','Bihar','00','patna patna','parsa','Raj Choudhary',9110189280,'home',3,'2024-11-30 17:11:50','2024-11-30 17:11:50'),(46,804453,'patna','Bihar','00','patna','01','Raj Choudhary',9110189245,'home',2,'2024-12-16 11:58:21','2025-04-14 16:13:02'),(47,804453,'patna','Bihar','00','patna parsa1','parsa','Raj Choudhary',9110189280,'home',3,'2025-04-17 12:16:56','2025-04-17 12:16:56'),(49,804453,'patna','Bihar','00','patna','01','Raj Choudhary ji',9110189280,'home',3,'2025-04-17 12:25:31','2025-04-17 12:25:31'),(50,804453,'patna','Bihar','00','patna','01','Raj Choudhary ji',9110189280,'home',3,'2025-04-17 12:25:46','2025-04-17 12:25:46'),(51,804453,'patna','Bihar','00','patna','01','Raj Choudhary ji',9110189280,'home',3,'2025-04-17 12:29:46','2025-04-17 12:29:46'),(58,804453,'patna','Bihar','00','patna','01','Raj Choudhary',9110189280,'home',3,'2025-04-19 17:23:28','2025-04-19 17:23:28'),(59,804453,'patna','Bihar','00','patna','01','Raj Choudhary',9110189280,'work',3,'2025-04-19 18:22:48','2025-04-19 18:22:48'),(60,804453,'patna','Bihar','00','patna','parsa','mahima kumari',9110189245,'home',2,'2025-08-14 16:41:38','2025-08-14 16:41:38'),(67,800027,'patna','Bihar','sivam convent 002','jaganpura','Shivam convent school','Neha kumari',9341358128,'home',1,'2025-09-17 15:32:47','2026-11-24 10:08:57'),(68,804453,'patna','Bihar','00','patna','parsa','abhi kumar',9110189245,'home',2,'2025-09-17 18:02:37','2025-09-17 18:02:37'),(69,804453,'patna','bihar','02','patna','01','raju',9110189245,'home',2,'2026-01-12 14:18:49','2026-01-12 14:18:49');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_users`
--

DROP TABLE IF EXISTS `admin_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_users` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `admin_status` enum('Pending','Approved') NOT NULL DEFAULT 'Pending',
  `role` enum('Admin','Seller_Admin','User') NOT NULL DEFAULT 'User',
  `permissions` json NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_users`
--

LOCK TABLES `admin_users` WRITE;
/*!40000 ALTER TABLE `admin_users` DISABLE KEYS */;
INSERT INTO `admin_users` VALUES (1,'Raj','Choudhary','raaz02256@gmail.com','$2b$10$CU.fwFhurI59e5/zedAjvOrCSKvv.cFxPin1IarCckbhApYXx621q','Approved','Admin','{\"bags\": true, \"eyewear\": true, \"clothing\": true, \"footwear\": true, \"jewellery\": true}','2026-03-13 11:16:52','2026-04-28 12:55:06'),(2,'mahima','kumari','mahima123@gmail.com','$2b$10$QKiV1VaQBjvaLAIvQkoV2OX9bzaWO67h9GbOk3NZpG82ZlE6ST3Ze','Approved','Seller_Admin','{\"bags\": true, \"eyewear\": false, \"clothing\": false, \"footwear\": true, \"jewellery\": false}','2026-03-19 12:52:45','2026-04-24 13:03:15'),(3,'ravi','kumar','ravi123@gmail.com','$2b$10$XbkAerKHAUCT3xcscitOnegtXhlP6mtGUCXPeyM8uqrcZIPQmF9.G','Approved','User','{\"bags\": false, \"eyewear\": true, \"clothing\": true, \"footwear\": false, \"jewellery\": true}','2026-03-21 11:12:33','2026-04-24 13:03:04'),(4,'pooja','kumari','pooja123@gmail.com','$2b$10$czRziZMHVJYdRQOwDy2YNu0V3gUnyOTejYkHYGjlbqGUtzlN/SbeK','Approved','Seller_Admin','{\"bags\": true, \"eyewear\": false, \"clothing\": true, \"footwear\": false, \"jewellery\": true}','2026-03-31 12:38:14','2026-09-25 18:34:01');
/*!40000 ALTER TABLE `admin_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bagsDetails`
--

DROP TABLE IF EXISTS `bagsDetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bagsDetails` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int NOT NULL,
  `main_category` varchar(255) NOT NULL,
  `sub_category` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(255) NOT NULL,
  `product_variant` varchar(255) NOT NULL,
  `brand_name` varchar(255) NOT NULL,
  `color` varchar(255) NOT NULL,
  `price` float NOT NULL,
  `discount_percent` float NOT NULL,
  `description` text NOT NULL,
  `images` json NOT NULL,
  `thumbnail_url` varchar(255) NOT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `video_thumbnail_url` varchar(255) DEFAULT NULL,
  `stock_status` varchar(255) NOT NULL,
  `Flipkart` varchar(1000) DEFAULT NULL,
  `Flipkart_btn_name` varchar(45) DEFAULT NULL,
  `Amazon` varchar(1000) DEFAULT NULL,
  `Amazon_btn_name` varchar(45) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `total_reviews` int DEFAULT NULL,
  `material_type` varchar(255) NOT NULL,
  `size_type` varchar(255) NOT NULL,
  `pattern_type` varchar(255) NOT NULL,
  `closure_type` varchar(255) NOT NULL,
  `same_color_type` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `price_with_gst` float NOT NULL DEFAULT '0',
  `final_display_price` float NOT NULL DEFAULT '0',
  `taxable_price` float NOT NULL DEFAULT '0',
  `discount_amount` float NOT NULL DEFAULT '0',
  `gst_rate` float NOT NULL DEFAULT '0',
  `cgst_rate` float NOT NULL DEFAULT '0',
  `sgst_rate` float NOT NULL DEFAULT '0',
  `igst_rate` float NOT NULL DEFAULT '0',
  `product_gst` float NOT NULL DEFAULT '0',
  `cgst` float NOT NULL DEFAULT '0',
  `sgst` float NOT NULL DEFAULT '0',
  `igst` float NOT NULL DEFAULT '0',
  `seller_state` varchar(255) DEFAULT NULL,
  `delevery_charge` float NOT NULL DEFAULT '0',
  `weight` varchar(225) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `fk_admin_bags` (`admin_id`),
  CONSTRAINT `fk_admin_bags` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`admin_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bagsDetails`
--

LOCK TABLES `bagsDetails` WRITE;
/*!40000 ALTER TABLE `bagsDetails` DISABLE KEYS */;
INSERT INTO `bagsDetails` VALUES (1,1,'purse','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',20005,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763030174885-handbag-1478814_1280.jpg\", \"uploads/1763030174886-hangers-1850082_1280.jpg\", \"uploads/1763030174887-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg\", \"uploads/1763030174888-360_F_755448613_6EfbBonaIOncdfdqrjgJ6WGIpAUWacXn.jpg\"]','uploads/1763030174889-bag-1868758_1280.jpg','uploads/1762423233796-Matteo Bianchi.mp4','uploads/1762423233841-thumbnail.png','5',NULL,NULL,NULL,NULL,4.7,150,'lager','Green-Plated Brass','Pearl','200gm','Green Plated Brass','2025-11-06 10:00:33','2026-04-11 15:50:11',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(2,1,'purse','Women','Blue-Plated Pearl Necklace Set 12','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763030179668-handbag-1478814_1280.jpg\", \"uploads/1763030179670-hangers-1850082_1280.jpg\", \"uploads/1763030179672-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg\", \"uploads/1763030179673-360_F_755448613_6EfbBonaIOncdfdqrjgJ6WGIpAUWacXn.jpg\"]','uploads/1763030179673-bag-1868758_1280.jpg','uploads/1762423241278-Matteo Bianchi.mp4','uploads/1762423241296-thumbnail.png','5',NULL,NULL,NULL,NULL,4.7,150,'lager','Green-Plated Brass','Pearl','200gm','Green Plated Brass','2025-11-06 10:00:41','2026-02-05 13:50:25',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(3,1,'purse','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl1','Tanishq1','Blue',10002,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[]','uploads/1763030163727-bag-1868758_1280.jpg','uploads/1762431310914-Matteo Bianchi.mp4','uploads/1762431310979-thumbnail.png','6',NULL,NULL,NULL,NULL,4.7,150,'lager','Green-Plated Brass','Pearl','200gm','Green Plated Brass','2025-11-06 12:15:10','2026-04-11 12:21:21',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(6,1,'purse','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl1w','Tanishq1','Blue',1000,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1776704087976-Bridal_101.webp\"]','uploads/1776704087977-Bridal_102.jpeg',NULL,NULL,'4',NULL,NULL,NULL,NULL,NULL,NULL,'lager','Green-Plated Brass','Pearl','zip','Green','2026-04-20 16:54:47','2026-04-20 16:54:47',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(8,1,'purse','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl1w','Tanishq1','Blue',2500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1776708973367-Bridal_101.webp\"]','uploads/1776708973367-Bridal_102.jpeg',NULL,NULL,'5',NULL,NULL,'https://www.amazon/bags',NULL,NULL,NULL,'lager','Green-Plated Brass','Pearl','zip','Green','2026-04-20 18:16:13','2026-12-09 16:23:14',2750,2200,2000,500,10,5,5,10,200,100,100,200,'Bihar',82.6,'100');
/*!40000 ALTER TABLE `bagsDetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BargainAttempts`
--

DROP TABLE IF EXISTS `BargainAttempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BargainAttempts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `main_category` enum('products','footwear','jewellery','purse','clothings','eyewear') NOT NULL,
  `offer_price` decimal(10,2) NOT NULL,
  `result` enum('accepted','counter','rejected') NOT NULL,
  `attempt_no` int NOT NULL DEFAULT '1',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `bargainattempts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `registrations` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BargainAttempts`
--

LOCK TABLES `BargainAttempts` WRITE;
/*!40000 ALTER TABLE `BargainAttempts` DISABLE KEYS */;
INSERT INTO `BargainAttempts` VALUES (1,1,91,'products',500.00,'counter',1,'2026-08-03 14:08:51','2026-08-03 14:08:51'),(2,1,91,'products',400.00,'counter',2,'2026-09-05 17:54:16','2026-09-05 17:54:16'),(3,1,91,'products',600.00,'accepted',3,'2026-09-05 17:54:27','2026-09-05 17:54:27'),(4,1,4,'eyewear',500.00,'counter',1,'2026-09-09 11:45:20','2026-09-09 11:45:20'),(5,1,4,'eyewear',1100.00,'accepted',2,'2026-09-09 11:45:38','2026-09-09 11:45:38'),(6,1,6,'purse',400.00,'rejected',1,'2026-09-10 13:40:54','2026-09-10 13:40:54'),(7,1,6,'purse',600.00,'accepted',2,'2026-09-10 13:41:00','2026-09-10 13:41:00'),(8,1,6,'purse',600.00,'accepted',3,'2026-09-10 13:41:04','2026-09-10 13:41:04'),(9,1,6,'purse',600.00,'accepted',4,'2026-09-10 13:41:06','2026-09-10 13:41:06'),(10,1,11,'eyewear',2300.00,'accepted',1,'2026-12-14 14:10:36','2026-12-14 14:10:36');
/*!40000 ALTER TABLE `BargainAttempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brand`
--

DROP TABLE IF EXISTS `brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand` (
  `brand_id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(255) NOT NULL,
  `section` varchar(255) NOT NULL,
  `place` varchar(255) NOT NULL,
  PRIMARY KEY (`brand_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brand`
--

LOCK TABLES `brand` WRITE;
/*!40000 ALTER TABLE `brand` DISABLE KEYS */;
INSERT INTO `brand` VALUES (1,'JEWELRY','section_1','Group_B'),(2,'Eyeglasses for Every Occasion','section_2','Group_B'),(3,'Walk in Style','section_3','Group_B'),(4,'Jewelry for Every Occasion','section_4','Group_B'),(5,'Fashion Handbags','section_5','Group_B'),(6,'Now Open','section_6','Group_B'),(7,'EyePoppin Eyeglasses','section_7','Group_B');
/*!40000 ALTER TABLE `brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carousels`
--

DROP TABLE IF EXISTS `carousels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carousels` (
  `id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(255) DEFAULT NULL,
  `place` varchar(255) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `product_categories` varchar(255) DEFAULT NULL,
  `exact_place` varchar(45) NOT NULL,
  `section` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carousels`
--

LOCK TABLES `carousels` WRITE;
/*!40000 ALTER TABLE `carousels` DISABLE KEYS */;
INSERT INTO `carousels` VALUES (32,'','Group_A','1742319594935-your-perfect-pair-banner.webp','2025-03-07 12:23:32','2025-03-18 17:39:54','','left','section_1'),(33,'','Group_A','1741350319296-crystal-clear-vision-banner.webp','2025-03-07 12:25:19','2025-03-07 12:25:19','','right','section_1'),(34,'','Group_A','1741353080868-text_banner.webp','2025-03-07 13:11:20','2025-03-07 13:11:20','','left','section_2'),(35,'','Group_B','1771423745049-product-banner.webp','2025-03-07 18:02:45','2026-02-18 14:09:05','','center_poster','section_1'),(36,'','Group_B','1771433231808-shoe-banner-design-template-bd3bd4958353755bd39c54f95b6f7f0a_screen.jpeg','2025-03-07 18:04:29','2026-02-18 16:47:11','','center_poster','section_3'),(37,'','Group_C','1771492222381-hq720.jpeg','2025-03-07 18:13:00','2026-02-19 09:10:22','','center_poster','section_2'),(38,'','Group_C','1772117596054-434d7370-583a-4da8-896f-107a47d159f2._CR0,0,3000,600_SX1500_.jpeg','2025-03-07 18:14:09','2026-02-26 14:53:16','','center_poster','section_3'),(39,'','Group_C','1741371296392-EyePoppin.webp','2025-03-07 18:14:56','2025-03-07 18:14:56','','center_poster','section_4'),(40,'','Group_B','1742650562510-computer-glass-men.webp','2025-03-22 13:36:02','2025-03-22 13:36:02','','first','section_2'),(41,'','Group_B','1742650663607-sunglasses-image.webp','2025-03-22 13:37:43','2025-03-22 13:37:43','','second','section_2'),(42,'','Group_B','1742650696374-prescription-glasses.webp','2025-03-22 13:38:16','2025-03-22 13:38:16','','third','section_2'),(43,'','Group_B','1742650755150-zero-power-glasses.webp','2025-03-22 13:39:15','2025-03-22 13:39:15','','forth','section_2'),(44,'','Group_C','1773058318136-mangals1.jpeg','2025-03-22 13:40:46','2026-03-09 12:11:58','','second','section_1'),(45,'',' Group_C','1773058213534-mangals2.jpeg','2025-03-22 13:41:32','2026-03-09 12:10:13','','second','section_1'),(46,'','Group_C','1773058259877-mangals3.jpeg','2025-03-22 13:42:07','2026-03-09 12:10:59','','second','section_1');
/*!40000 ALTER TABLE `carousels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Carts`
--

DROP TABLE IF EXISTS `Carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Carts` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `mobile_num` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `main_category` varchar(255) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `Image` varchar(255) NOT NULL,
  `prescription` varchar(255) DEFAULT NULL,
  `lens_type` varchar(255) DEFAULT NULL,
  `lens_name` varchar(255) DEFAULT NULL,
  `add` varchar(255) DEFAULT NULL,
  `axis` varchar(255) DEFAULT NULL,
  `left_cyl` varchar(255) DEFAULT NULL,
  `left_sph` varchar(255) DEFAULT NULL,
  `right_cyl` varchar(255) DEFAULT NULL,
  `right_sph` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`cart_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Carts`
--

LOCK TABLES `Carts` WRITE;
/*!40000 ALTER TABLE `Carts` DISABLE KEYS */;
INSERT INTO `Carts` VALUES (27,1,'9341358128',1,'footwear',640,1,'uploads/1763646341180-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg',NULL,NULL,NULL,NULL,NULL,'-0.25','-0.00','-0.25','-0.00','2026-09-10 14:49:56','2026-09-10 14:49:56'),(28,1,'9341358128',11,'jewellery',490,2,'uploads/1777290680088-73913-gold-jewellery-set-rahulprakashtilokani-lead.jpeg',NULL,NULL,NULL,NULL,NULL,'-0.25','-0.00','-0.25','-0.00','2026-09-10 14:54:01','2026-09-10 15:07:44'),(31,1,'9341358128',8,'footwear',249,1,'uploads/1792155878934-51Wh5a7y36L._SY695_.jpg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-02 13:10:23','2026-11-02 13:10:23'),(36,1,'9341358128',6,'purse',800,1,'uploads/1776704087977-Bridal_102.jpeg',NULL,NULL,NULL,NULL,NULL,'-0.25','-0.00','-0.25','-0.00','2026-12-09 16:29:58','2026-12-09 16:29:58'),(37,1,'9341358128',10,'jewellery',1236,3,'uploads/1777290493900-360_F_467569281_NyfvKnCKbFDTBfN52SFX2uOWDbI1eZnP.jpg',NULL,NULL,NULL,NULL,NULL,'-0.25','-0.00','-0.25','-0.00','2026-12-09 16:38:45','2026-12-09 16:38:45');
/*!40000 ALTER TABLE `Carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cashfrees`
--

DROP TABLE IF EXISTS `Cashfrees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cashfrees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mobile_number` varchar(255) NOT NULL,
  `main_category` varchar(45) DEFAULT NULL,
  `product_id` varchar(255) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) NOT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `selected_Lens_Or_ProductPrice` int NOT NULL DEFAULT '0',
  `slug` varchar(255) DEFAULT NULL,
  `product_quantity` varchar(255) NOT NULL,
  `selected_address_id` varchar(255) DEFAULT NULL,
  `tracking_number` varchar(255) DEFAULT NULL,
  `orderStatus` enum('pending','accepted','cancel') NOT NULL DEFAULT 'pending',
  `shipment_id` varchar(255) DEFAULT NULL,
  `delivery_status` enum('pending','accepted','pickup_pending','picked_up','in_transit','out_for_delivery','delivered','cancelled','rto','pickup_exception') DEFAULT 'pending',
  `courier_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `label_url` longtext,
  `invoice_url` longtext,
  `pickup_scheduled` tinyint NOT NULL DEFAULT '0',
  `updatedAt` datetime NOT NULL,
  `createdAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cashfrees`
--

LOCK TABLES `Cashfrees` WRITE;
/*!40000 ALTER TABLE `Cashfrees` DISABLE KEYS */;
INSERT INTO `Cashfrees` VALUES (1,'9110189245',NULL,'88',NULL,'ORDER_5f608247a1176238','5114920711256',120,NULL,'1','46',NULL,'pending',NULL,'pending',NULL,NULL,NULL,0,'2025-09-16 16:11:36','2025-09-16 16:11:36'),(2,'9110189245',NULL,'88',NULL,'ORDER_7c083e0e0a15dda1','5114920711295',120,NULL,'1','46',NULL,'pending',NULL,'pending',NULL,NULL,NULL,0,'2025-09-16 16:16:28','2025-09-16 16:16:28'),(3,'9110189245',NULL,'88',NULL,'ORDER_d258334312bf1747','5114920711339',120,NULL,'1','46',NULL,'pending',NULL,'pending',NULL,NULL,NULL,0,'2025-09-16 16:23:52','2025-09-16 16:23:52'),(4,'9110189245',NULL,'88',NULL,'ORDER_0fc455b0c42f219a','5114920711397',120,NULL,'1','46',NULL,'pending',NULL,'pending',NULL,NULL,NULL,0,'2025-09-16 16:41:06','2025-09-16 16:41:06'),(5,'9110189245',NULL,'78',NULL,'ORDER_4576743d32072f52','5114920712025',1840,NULL,'1',NULL,NULL,'pending',NULL,'pending',NULL,NULL,NULL,0,'2025-09-16 17:50:57','2025-09-16 17:50:57'),(6,'9341358128','jewellery','10','gold jewellery','ORDER_6f8c471b8cca7b36','5114920740759',478,NULL,'4','67','7X111795474','accepted','1457905559','delivered','DTDC Air 500gm','https://sr-core-cdn.shiprocket.in/label/s/10868254/019f76a0-c1f3-7885-9d65-20cbb42301cb.pdf','https://sr-core-cdn.shiprocket.in/multichannel-api-invoice/invoices/10868254/Retail00005379b0198-e910-48d7-b66d-847c85ec24c2.pdf',0,'2026-07-25 09:41:24','2025-09-17 13:40:20'),(7,'9110189245',NULL,'88',NULL,'ORDER_55d96ff86d4d7d4d','5114920742655',478,'dtdc','4','46','7D155069823','pending',NULL,'pending',NULL,NULL,NULL,0,'2025-09-18 13:23:35','2025-09-17 18:04:45'),(8,'9341358128',NULL,'90','sunglasses','ORDER_9c123316f2d5fb81','4384306892',1,NULL,'1','67','7X111789646','accepted','1448949246','pickup_exception','DTDC Air 500gm','https://sr-core-cdn.shiprocket.in/label/s/10868254/019f60e6-b149-706e-9cc1-f4eb12ff7730.pdf','https://sr-core-cdn.shiprocket.in/multichannel-api-invoice/invoices/10868254/Retail00003938808bc-1567-4628-88ea-b976d99c772e.pdf',0,'2026-07-22 15:21:02','2025-09-25 10:12:24');
/*!40000 ALTER TABLE `Cashfrees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cetegories`
--

DROP TABLE IF EXISTS `cetegories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cetegories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `categories_name` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cetegories`
--

LOCK TABLES `cetegories` WRITE;
/*!40000 ALTER TABLE `cetegories` DISABLE KEYS */;
INSERT INTO `cetegories` VALUES (1,'Eyewear','2025-03-19 16:01:11','2026-02-13 13:07:15'),(2,'Jewellery','2025-03-19 16:02:19','2026-02-13 13:15:41'),(3,'Purse-Nd-Bags','2025-03-19 16:02:40','2026-02-13 13:24:26'),(4,'Footwear','2025-03-19 16:03:03','2026-02-13 13:25:19'),(5,'Clothings','2025-03-19 16:03:35','2026-02-13 13:25:36');
/*!40000 ALTER TABLE `cetegories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clothingDetails`
--

DROP TABLE IF EXISTS `clothingDetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clothingDetails` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int NOT NULL,
  `main_category` varchar(255) NOT NULL,
  `sub_category` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(255) NOT NULL,
  `product_variant` varchar(255) NOT NULL,
  `brand_name` varchar(255) NOT NULL,
  `color` varchar(255) NOT NULL,
  `price` float NOT NULL,
  `discount_percent` float NOT NULL,
  `description` text NOT NULL,
  `images` json NOT NULL,
  `thumbnail_url` varchar(255) NOT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `video_thumbnail_url` varchar(255) DEFAULT NULL,
  `Flipkart` varchar(1000) DEFAULT NULL,
  `Flipkart_btn_name` varchar(45) DEFAULT NULL,
  `Amazon` varchar(1000) DEFAULT NULL,
  `Amazon_btn_name` varchar(45) DEFAULT NULL,
  `stock_status` varchar(255) NOT NULL,
  `rating` float DEFAULT NULL,
  `total_reviews` int DEFAULT NULL,
  `size` json NOT NULL,
  `material_type` varchar(255) NOT NULL,
  `fabric_type` varchar(255) NOT NULL,
  `fit_type` varchar(255) NOT NULL,
  `pattern_type` varchar(255) NOT NULL,
  `same_color_type` varchar(255) NOT NULL,
  `care_instructions` text NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `price_with_gst` float NOT NULL DEFAULT '0',
  `final_display_price` float NOT NULL DEFAULT '0',
  `taxable_price` float NOT NULL DEFAULT '0',
  `discount_amount` float NOT NULL DEFAULT '0',
  `gst_rate` float NOT NULL DEFAULT '0',
  `cgst_rate` float NOT NULL DEFAULT '0',
  `sgst_rate` float NOT NULL DEFAULT '0',
  `igst_rate` float NOT NULL DEFAULT '0',
  `product_gst` float NOT NULL DEFAULT '0',
  `cgst` float NOT NULL DEFAULT '0',
  `sgst` float NOT NULL DEFAULT '0',
  `igst` float NOT NULL DEFAULT '0',
  `seller_state` varchar(255) DEFAULT NULL,
  `delevery_charge` float NOT NULL DEFAULT '0',
  `weight` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `fk_admin_clothing` (`admin_id`),
  CONSTRAINT `fk_admin_clothing` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`admin_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clothingDetails`
--

LOCK TABLES `clothingDetails` WRITE;
/*!40000 ALTER TABLE `clothingDetails` DISABLE KEYS */;
INSERT INTO `clothingDetails` VALUES (1,1,'clothings','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763548291240-1.png\", \"uploads/1763548291279-2.png\", \"uploads/1763548291300-8.png\", \"uploads/1763548291317-4.png\"]','uploads/1763548291415-hangers-1850082_1280.jpg','uploads/1763548291417-Matteo Bianchi.mp4','uploads/1763548291450-thumbnail.png',NULL,NULL,NULL,NULL,'5',4.7,150,'[\"S\", \"M\", \"L\", \"XL\"]','lager','denim','regular','Pearl','Green Plated Brass','Brass','2025-11-18 11:48:14','2025-11-19 10:31:31',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(2,1,'clothings','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',999,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[]','uploads/1763548299682-hangers-1850082_1280.jpg','uploads/1763548299684-Matteo Bianchi.mp4','uploads/1763548299704-thumbnail.png','https://www.flipkart/clothing',NULL,NULL,'Amazon','5',4.7,150,'[\"S\", \"M\", \"L\", \"XL\"]','lager','denim','regular','Pearl','Green Plated Brass','Brass','2025-11-18 11:49:12','2026-12-09 16:23:55',1178.82,943.06,799.2,199.8,18,9,9,18,143.86,71.93,71.93,143.86,'Bihar',82.6,'100');
/*!40000 ALTER TABLE `clothingDetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extraOffers`
--

DROP TABLE IF EXISTS `extraOffers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extraOffers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `main_category` enum('products','footwear','jewellery','purse','clothings','eyewear') NOT NULL,
  `max_discount_percent` int NOT NULL,
  `attempt_limit` int NOT NULL,
  `counter_buffer` int DEFAULT '20',
  `status` tinyint(1) DEFAULT '1',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extraOffers`
--

LOCK TABLES `extraOffers` WRITE;
/*!40000 ALTER TABLE `extraOffers` DISABLE KEYS */;
INSERT INTO `extraOffers` VALUES (2,'footwear',10,3,10,1,'2026-07-27 11:17:13','2026-07-27 11:17:13'),(3,'jewellery',31,3,20,1,'2026-07-27 11:17:34','2026-07-29 14:40:00'),(9,'clothings',20,5,20,1,'2026-07-29 18:06:24','2026-07-29 18:06:24'),(10,'purse',30,5,70,1,'2026-07-29 18:07:04','2026-07-29 18:21:27'),(11,'eyewear',20,5,20,1,'2026-09-09 11:44:56','2026-09-09 11:44:56');
/*!40000 ALTER TABLE `extraOffers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eyewearDetails`
--

DROP TABLE IF EXISTS `eyewearDetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eyewearDetails` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int NOT NULL,
  `main_category` varchar(255) NOT NULL,
  `sub_category` varchar(255) NOT NULL,
  `eyewear_category` varchar(255) DEFAULT 'sunglasses',
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(255) NOT NULL,
  `product_variant` varchar(255) NOT NULL,
  `brand_name` varchar(255) NOT NULL,
  `color` varchar(255) NOT NULL,
  `price` float NOT NULL,
  `discount_percent` float NOT NULL,
  `description` text NOT NULL,
  `images` json NOT NULL,
  `thumbnail_url` varchar(255) NOT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `video_thumbnail_url` varchar(255) DEFAULT NULL,
  `stock_status` varchar(255) NOT NULL,
  `power` tinyint DEFAULT '0',
  `Flipkart` varchar(1000) DEFAULT NULL,
  `Flipkart_btn_name` varchar(45) DEFAULT NULL,
  `Amazon` varchar(1000) DEFAULT NULL,
  `Amazon_btn_name` varchar(45) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `total_reviews` int DEFAULT NULL,
  `frame_type` varchar(255) DEFAULT NULL,
  `material_type` varchar(255) DEFAULT NULL,
  `lens_power` varchar(255) DEFAULT NULL,
  `lens_type` varchar(255) DEFAULT NULL,
  `size_type` varchar(255) DEFAULT NULL,
  `same_color_type` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `price_with_gst` float NOT NULL DEFAULT '0',
  `final_display_price` float NOT NULL DEFAULT '0',
  `taxable_price` float NOT NULL DEFAULT '0',
  `discount_amount` float NOT NULL DEFAULT '0',
  `gst_rate` float NOT NULL DEFAULT '0',
  `cgst_rate` float NOT NULL DEFAULT '0',
  `sgst_rate` float NOT NULL DEFAULT '0',
  `igst_rate` float NOT NULL DEFAULT '0',
  `product_gst` float NOT NULL DEFAULT '0',
  `cgst` float NOT NULL DEFAULT '0',
  `sgst` float NOT NULL DEFAULT '0',
  `igst` float NOT NULL DEFAULT '0',
  `seller_state` varchar(255) DEFAULT NULL,
  `delevery_charge` float NOT NULL DEFAULT '0',
  `weight` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `fk_admin_eyewearDetails` (`admin_id`),
  CONSTRAINT `fk_admin_eyewearDetails` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`admin_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eyewearDetails`
--

LOCK TABLES `eyewearDetails` WRITE;
/*!40000 ALTER TABLE `eyewearDetails` DISABLE KEYS */;
INSERT INTO `eyewearDetails` VALUES (1,1,'Eyewear','Women','Sunglasses','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763229053782-1.png\", \"uploads/1763229053803-2.png\", \"uploads/1763229053838-8.png\", \"uploads/1763229053857-4.png\"]','uploads/1763229053956-6.png','uploads/1763229054037-Matteo Bianchi.mp4','uploads/1763229054070-thumbnail.png','5',1,NULL,NULL,NULL,NULL,4.7,150,NULL,'fiber',NULL,NULL,'Green-Plated Brass','Green Plated Brass','2025-11-15 17:50:54','2025-11-15 17:50:54',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(2,1,'Eyewear','Women','Sunglasses','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763229059342-1.png\", \"uploads/1763229059356-2.png\", \"uploads/1763229059374-8.png\", \"uploads/1763229059397-4.png\"]','uploads/1763229059487-6.png','uploads/1763229059544-Matteo Bianchi.mp4','uploads/1763229059595-thumbnail.png','5',1,NULL,NULL,NULL,NULL,4.7,150,NULL,'fiber',NULL,NULL,'Green-Plated Brass','Green Plated Brass','2025-11-15 17:50:59','2025-11-15 17:50:59',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(3,1,'Eyewear','Women','PowerGlasses','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763644126340-1.png\", \"uploads/1763644126360-2.png\", \"uploads/1763644126382-8.png\", \"uploads/1763644126411-4.png\"]','uploads/1763644126502-8[1] (1).jpg','uploads/1763644126502-Matteo Bianchi.mp4','uploads/1763644126526-thumbnail.png','5',1,NULL,NULL,NULL,NULL,4.7,150,NULL,'fiber',NULL,NULL,'Green-Plated Brass','Green Plated Brass','2025-11-20 13:08:46','2026-09-15 13:50:38',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(4,1,'Eyewear','Women','PowerGlasses','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763644223545-1.png\", \"uploads/1763644223563-2.png\", \"uploads/1763644223592-8.png\", \"uploads/1763644223640-4.png\"]','uploads/1763644223733-8[1] (1).jpg','uploads/1763644223738-Matteo Bianchi.mp4','uploads/1763644223756-thumbnail.png','5',1,NULL,NULL,NULL,NULL,4.7,150,NULL,'fiber',NULL,NULL,'Green-Plated Brass','Green Plated Brass','2025-11-20 13:10:23','2026-09-15 13:50:27',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(5,1,'Eyewear','Women','PowerGlasses','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1500,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763644315733-1.png\", \"uploads/1763644315752-2.png\", \"uploads/1763644315776-8.png\", \"uploads/1763644315790-4.png\"]','uploads/1763644315849-8[1] (1).jpg','uploads/1763644315849-Matteo Bianchi.mp4','uploads/1763644315874-thumbnail.png','5',0,'https://www.flipkart.com/eyevy-full-rim-square-frame/p/itmddb173ab085aa?pid=FRAG9E5CB78ZGGJU&lid=LSTFRAG9E5CB78ZGGJUATDFYI&marketplace=FLIPKART&q=chasma&store=u73&srno=s_1_3&otracker=search&otracker1=search&fm=Search&iid=fee179dd-7bf5-45cd-a668-f79234242512.FRAG9E5CB78ZGGJU.SEARCH&ppt=sp&ppn=sp&ssid=84woxb0gqo0000001786372682539&qH=38333f5e93669b44&ov_redirect=true','Flipkart','https://www.amazon/eyes','Amazon',4.7,150,'Metio Bianchi','fiber','2x Power sunglasses','Blu Ray Glass','Green-Plated Brass','Green Plated Brass','2025-11-20 13:11:55','2026-09-15 13:50:15',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(8,1,'eyewear','Men','Sunglasses','Test','Test','Test','Test','red',44,-1,'Test','[\"uploads/1788524692098-Screenshot 2026-08-03 at 4.15.00 PM.png\"]','uploads/1788524692113-Screenshot 2026-08-02 at 12.07.17 AM.png',NULL,NULL,'Test',0,NULL,NULL,NULL,NULL,NULL,NULL,'Test','Test','Test','Test','Test','Test','2026-09-04 12:24:52','2026-09-04 12:24:52',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(9,1,'eyewear','Men','Sunglasses','Test','Test1','Test','Test','RED',33,2,'Test','[\"uploads/1788524959550-Screenshot 2026-08-02 at 12.07.17 AM.png\", \"uploads/1788524959569-Screenshot 2026-08-03 at 4.14.42 PM.png\", \"uploads/1788524959587-Screenshot 2026-08-03 at 4.15.00 PM.png\", \"uploads/1788524959599-Screenshot 2026-08-05 at 2.10.00 PM.png\"]','uploads/1788524959601-Screenshot 2026-08-02 at 12.07.17 AM.png',NULL,NULL,'Test',0,NULL,NULL,NULL,NULL,NULL,NULL,'Test','Test','Test','Test','Test','Test1','2026-09-04 12:29:19','2026-09-07 12:03:16',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(11,1,'eyewear','Unisex','Sunglasses','Metteo Bianchi','Matteo Bianchi Adjustable Tint Polarized Sunglasses for Men & Women | 1-9 Gear ND Filter Round Lens | UV400 Protection | Twist Brightness Control | Retro Vacation Sunglasses Beach Mountain Driving','Polarized Adjustable ND Lens','Matteo Bianchi','black',4000,50,'Experience next-level eyewear with Matteo Bianchi Adjustable Tint Sunglasses, designed for modern lifestyle and smart functionality. Featuring advanced 1-9 gear ND filter technology, these sunglasses allow you to control brightness instantly with a smooth twist mechanism, giving you perfect vision in any lighting condition.\r\n\r\nThe polarized UV400 lenses effectively reduce glare and protect your eyes from harmful sun rays, making them ideal for driving, travel, beach vacations, and mountain adventures. The unique rotating lens design not only enhances usability but also adds a bold and premium fashion statement.\r\n\r\nCrafted with a lightweight and durable frame, these retro round sunglasses offer all-day comfort and unisex styling that suits both men and women. Whether you\'re on vacation or exploring outdoors, Matteo Bianchi ensures style, performance, and innovation in one perfect pair.','[\"uploads/1792150197227-51nyw-g9--L._SX679_.jpg\", \"uploads/1792150197228-61yRlT2haaL._SX679_.jpg\", \"uploads/1792150197228-618pIRBFPML._SX679_.jpg\", \"uploads/1792150197234-618QG16QJTL._SX679_.jpg\"]','uploads/1792150197235-61yRlT2haaL._SX679_.jpg','uploads/1792150197235-matteo_video.mp4','uploads/1792150198119-thumbnail_matteo.png','1',0,NULL,NULL,NULL,NULL,NULL,NULL,'Retro Round','Premium Metal Alloy','','Polarized Adjustable ND Lens','Retro Round','Retro Round','2026-10-16 11:29:58','2026-12-09 16:21:39',4720,2360,2000,2000,18,9,9,18,360,180,180,360,'Bihar',82.6,'100');
/*!40000 ALTER TABLE `eyewearDetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `footwearDetails`
--

DROP TABLE IF EXISTS `footwearDetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `footwearDetails` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int NOT NULL,
  `main_category` varchar(255) NOT NULL,
  `sub_category` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(255) NOT NULL,
  `product_variant` varchar(255) NOT NULL,
  `brand_name` varchar(255) NOT NULL,
  `color` varchar(255) NOT NULL,
  `price` float NOT NULL,
  `discount_percent` float NOT NULL,
  `description` text NOT NULL,
  `images` json NOT NULL,
  `thumbnail_url` varchar(255) NOT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `video_thumbnail_url` varchar(255) DEFAULT NULL,
  `stock_status` varchar(255) NOT NULL,
  `Flipkart` varchar(1000) DEFAULT NULL,
  `Flipkart_btn_name` varchar(45) DEFAULT NULL,
  `Amazon` varchar(1000) DEFAULT NULL,
  `Amazon_btn_name` varchar(45) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `total_reviews` int DEFAULT NULL,
  `material_type` varchar(255) NOT NULL,
  `sole_type` varchar(255) NOT NULL,
  `size_type` varchar(255) NOT NULL,
  `closure_type` varchar(255) NOT NULL,
  `same_color_type` varchar(255) NOT NULL,
  `heel_height` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `price_with_gst` float NOT NULL DEFAULT '0',
  `final_display_price` float NOT NULL DEFAULT '0',
  `taxable_price` float NOT NULL DEFAULT '0',
  `discount_amount` float NOT NULL DEFAULT '0',
  `gst_rate` float NOT NULL DEFAULT '0',
  `cgst_rate` float NOT NULL DEFAULT '0',
  `sgst_rate` float NOT NULL DEFAULT '0',
  `igst_rate` float NOT NULL DEFAULT '0',
  `product_gst` float NOT NULL DEFAULT '0',
  `cgst` float NOT NULL DEFAULT '0',
  `sgst` float NOT NULL DEFAULT '0',
  `igst` float NOT NULL DEFAULT '0',
  `seller_state` varchar(255) DEFAULT NULL,
  `delevery_charge` float NOT NULL DEFAULT '0',
  `weight` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `fk_admin_footwear` (`admin_id`),
  CONSTRAINT `fk_admin_footwear` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`admin_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `footwearDetails`
--

LOCK TABLES `footwearDetails` WRITE;
/*!40000 ALTER TABLE `footwearDetails` DISABLE KEYS */;
INSERT INTO `footwearDetails` VALUES (1,1,'footwear','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',800,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763646341174-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg\", \"uploads/1763646341176-handbag-1478814_1280.jpg\", \"uploads/1763646341178-hangers-1850082_1280.jpg\", \"uploads/1763646341179-360_F_755448613_6EfbBonaIOncdfdqrjgJ6WGIpAUWacXn.jpg\"]','uploads/1763646341180-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg','uploads/1763646341180-Matteo Bianchi.mp4','uploads/1763646341197-thumbnail.png','5',NULL,NULL,NULL,NULL,4.7,150,'leder','djnksj','Green-Plated Brass','zip','Green Plated Brass','hkkja','2025-11-20 13:45:41','2025-11-20 13:45:41',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(2,1,'footwear','Women','Blue-Plated Pearl Necklace Set','Traditional','Blue Pearl','Tanishq','Blue',1100,15,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1763646380488-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg\", \"uploads/1763646380488-handbag-1478814_1280.jpg\", \"uploads/1763646380489-hangers-1850082_1280.jpg\", \"uploads/1763646380490-360_F_755448613_6EfbBonaIOncdfdqrjgJ6WGIpAUWacXn.jpg\"]','uploads/1763646380492-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg','uploads/1763646380492-Matteo Bianchi.mp4','uploads/1763646380515-thumbnail.png','5','https://www.flipkart/footwear',NULL,NULL,'Meesho',4.7,150,'leder','djnksj','Green-Plated Brass','zip','Green Plated Brass','hkkja','2025-11-20 13:46:20','2026-09-04 16:04:51',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(7,1,'footwear','Men','Croks','EVA Clogs for Men & Boys | Slip-On Clogs Slippers & Sandals | Lightweight Anti-Slip Waterproof Bathroom Slippers for Wet Floor | Garden, Beach & Outdoor Footwear | Comfortable Breathable Daily Wear','','Metteo Bianchi','black',999,75,'.ANTI-SLIP & WATERPROOF PERFORMANCE, Designed as anti-slip bathroom slippers for men, these slippers for wet floor     provide strong grip. \n.Fully waterproof garden slippers and perfect slippers for bathroom use.','[\"uploads/1792155398601-51NSNpul2DL._SY695_.jpg\", \"uploads/1792155398603-61FkSGQ-JcL._SY695_.jpg\", \"uploads/1792155398610-61tqk4EVUbL._SY695_.jpg\", \"uploads/1792155398622-71xxdxdhLkL._SY695_.jpg\"]','uploads/1792155398628-51NSNpul2DL._SY695_.jpg','uploads/1792155398629-crocks_video.mp4','uploads/1792155399222-thumbnail_crocks.png','4',NULL,NULL,NULL,NULL,NULL,NULL,'EVA (Ethylene Vinyl Acetate)','Flat','','Slip-On with Back Strap','Clogs Sandals','1inch','2026-10-16 12:56:39','2026-10-16 13:59:30',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(8,1,'footwear','Men','Croks','Matteo Bianchi EVA Clogs for Men & Boys | Slip-On Clogs Slippers & Sandals | Lightweight Anti-Slip Waterproof Bathroom Slippers for Wet Floor | Garden, Beach & Outdoor Footwear | Comfortable Breathable Daily Wear','','Matteo Bianchi','white',995,75,'.ANTI-SLIP & WATERPROOF PERFORMANCE, Designed as anti-slip bathroom slippers for men, these slippers for wet floor provide strong grip. \n.Fully waterproof garden slippers and perfect slippers for bathroom use.\n','[\"uploads/1792155878929-51Wh5a7y36L._SY695_.jpg\", \"uploads/1792155878930-61FkSGQ-JcL._SY695_.jpg\", \"uploads/1792155878930-61TQLfBSgrL._SY695_.jpg\", \"uploads/1792155878931-61y5udr5ZdL._SY695_.jpg\", \"uploads/1792155878932-71GNOh2FX0L._SY695_.jpg\", \"uploads/1792155878932-71zOFs2-APL._SY695_.jpg\"]','uploads/1792155878934-51Wh5a7y36L._SY695_.jpg','uploads/1792155878934-crocks_video.mp4','uploads/1792155879025-thumbnail_crocks.png','1',NULL,NULL,NULL,NULL,NULL,NULL,'EVA (Ethylene Vinyl Acetate)','Flat','','Slip-On with Back Strap','Clogs Sandals','1inch','2026-10-16 13:04:39','2026-10-16 13:59:17',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(9,1,'footwear','Men','Croks','Matteo Bianchi EVA Clogs for Men & Boys | Slip-On Clogs Slippers & Sandals | Lightweight Anti-Slip Waterproof Bathroom Slippers for Wet Floor | Garden, Beach & Outdoor Footwear | Comfortable Breathable Daily Wear','','Matteo Bianchi','Blue',997,75,'ANTI-SLIP & WATERPROOF PERFORMANCE, Designed as anti-slip bathroom slippers for men, these slippers for wet floor provide strong grip. Fully waterproof garden slippers and perfect slippers for bathroom use.','[\"uploads/1792156235004-51bN9mVGJ4L._SY695_.jpg\", \"uploads/1792156235004-61f0BODFy4L._SY695_.jpg\", \"uploads/1792156235005-61FkSGQ-JcL._SY695_.jpg\", \"uploads/1792156235007-71NC3DIMTKL._SY695_.jpg\", \"uploads/1792156235008-610Emaayo8L._SY695_.jpg\"]','uploads/1792156235009-51bN9mVGJ4L._SY695_.jpg','uploads/1792156235009-matteo_video.mp4','uploads/1792156235147-thumbnail_crocks.png','1',NULL,NULL,NULL,NULL,NULL,NULL,'EVA (Ethylene Vinyl Acetate)','Flat','','Slip-On with Back Strap','Clogs Sandals','1inch','2026-10-16 13:10:35','2026-10-16 13:59:07',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0,NULL),(10,1,'footwear','Men','Croks','Matteo Bianchi EVA Clogs for Men & Boys | Slip-On Clogs Slippers & Sandals | Lightweight Anti-Slip Waterproof Bathroom Slippers for Wet Floor | Garden, Beach & Outdoor Footwear | Comfortable Breathable Daily Wear','','Matteo Bianch','white',1000,25,'.ANTI-SLIP & WATERPROOF PERFORMANCE Designed as anti-slip bathroom slippers for men, these slippers for wet floor provide strong grip. \n.Fully waterproof garden slippers and perfect slippers for bathroom use.','[\"uploads/1792156580750-51y4OLJqhXL._SY695_.jpg\", \"uploads/1792156580750-61FkSGQ-JcL._SY695_.jpg\", \"uploads/1792156580751-61IpvhQekhL._SY695_.jpg\", \"uploads/1792156580753-61PBs6srXML._SY695_.jpg\", \"uploads/1792156580754-61Xal9QY++L._SY695_.jpg\", \"uploads/1792156580754-61Y6I8F0z5L._SY695_.jpg\"]','uploads/1792156580754-51y4OLJqhXL._SY695_.jpg','uploads/1792156580754-crocks_video.mp4','uploads/1792156580837-thumbnail_crocks.png','1',NULL,NULL,NULL,NULL,NULL,NULL,'EVA (Ethylene Vinyl Acetate)','Flat','','Slip-On with Back Strap','Clogs Sandals','1inch','2026-10-16 13:16:20','2026-12-09 16:24:55',1180,885,750,250,18,9,9,18,135,67.5,67.5,135,'Bihar',82.6,'100');
/*!40000 ALTER TABLE `footwearDetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jewelleryDetails`
--

DROP TABLE IF EXISTS `jewelleryDetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jewelleryDetails` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int NOT NULL,
  `main_category` varchar(255) NOT NULL,
  `sub_category` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(255) NOT NULL,
  `product_variant` varchar(255) NOT NULL,
  `brand_name` varchar(255) NOT NULL,
  `color` varchar(255) NOT NULL,
  `price` float NOT NULL,
  `discount_percent` float NOT NULL,
  `description` text NOT NULL,
  `images` json NOT NULL,
  `thumbnail_url` varchar(255) NOT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `video_thumbnail_url` varchar(255) DEFAULT NULL,
  `stock_status` varchar(255) NOT NULL,
  `Flipkart` varchar(1000) DEFAULT NULL,
  `Flipkart_btn_name` varchar(45) DEFAULT NULL,
  `Amazon` varchar(1000) DEFAULT NULL,
  `Amazon_btn_name` varchar(45) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `total_reviews` int DEFAULT NULL,
  `material_type` varchar(255) DEFAULT NULL,
  `stone_type` varchar(255) DEFAULT NULL,
  `weight` varchar(255) DEFAULT NULL,
  `same_color_type` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `price_with_gst` float NOT NULL DEFAULT '0',
  `final_display_price` float NOT NULL DEFAULT '0',
  `taxable_price` float NOT NULL DEFAULT '0',
  `discount_amount` float NOT NULL DEFAULT '0',
  `gst_rate` float NOT NULL DEFAULT '0',
  `cgst_rate` float NOT NULL DEFAULT '0',
  `sgst_rate` float NOT NULL DEFAULT '0',
  `igst_rate` float NOT NULL DEFAULT '0',
  `product_gst` float NOT NULL DEFAULT '0',
  `cgst` float NOT NULL DEFAULT '0',
  `sgst` float NOT NULL DEFAULT '0',
  `igst` float NOT NULL DEFAULT '0',
  `seller_state` varchar(255) DEFAULT NULL,
  `delevery_charge` float NOT NULL DEFAULT '0',
  PRIMARY KEY (`product_id`),
  KEY `fk_admin_jewellery` (`admin_id`),
  CONSTRAINT `fk_admin_jewellery` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`admin_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jewelleryDetails`
--

LOCK TABLES `jewelleryDetails` WRITE;
/*!40000 ALTER TABLE `jewelleryDetails` DISABLE KEYS */;
INSERT INTO `jewelleryDetails` VALUES (1,1,'Jewellery','Men','chains','Green-Plated Pearl Necklace Set','Golden Pearl','Tanishq','Green',2500,30,'This elegant traditional necklace set is crafted with gold-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1761738314341-12.png\", \"uploads/1761738314356-13.png\", \"uploads/1761738314365-14.png\", \"uploads/1761738314380-Gemini_Generated_Image_54s7b054s7b054s7.png\", \"uploads/1761738314389-Gemini_Generated_Image_597wwu597wwu597w.png\", \"uploads/1761738314403-Gemini_Generated_Image_6jhamt6jhamt6jha.png\", \"uploads/1761738314423-Gemini_Generated_Image_54s7b054s7b054s7 (1).png\", \"uploads/1761738314436-Gemini_Generated_Image_d4mv3cd4mv3cd4mv.png\", \"uploads/1761738314454-Gemini_Generated_Image_q5vcv2q5vcv2q5vc.png\"]','uploads/1761738314465-12.png','uploads/1761738314471-Matteo Bianchi.mp4','uploads/1761738314493-thumbnail.png','5',NULL,NULL,NULL,NULL,4.7,150,'Green-Plated Brass','Pearl','100gm','Green Plated Brass','2025-10-29 11:45:14','2026-09-15 09:56:24',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0),(2,1,'Jewellery','Women','chains','Blue-Plated Pearl Necklace Set','Blue Pearl','Tanishq','Blue',2000,20,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1761739273041-37.png\", \"uploads/1761739273050-39.png\", \"uploads/1761739273055-38.png\", \"uploads/1761739273063-40.png\", \"uploads/1761739273071-Gemini_Generated_Image_2fhau82fhau82fha.png\", \"uploads/1761739273081-Gemini_Generated_Image_8dmyjj8dmyjj8dmy.png\", \"uploads/1761739273106-Gemini_Generated_Image_zbo2tmzbo2tmzbo2.png\", \"uploads/1761739273120-Gemini_Generated_Image_hyfcdkhyfcdkhyfc.png\"]','uploads/1761739273138-37.png','uploads/1761739273150-Matteo Bianchi.mp4','uploads/1761739273185-thumbnail.png','5',NULL,NULL,NULL,NULL,4.7,150,'Blue-Plated Brass','Pearl','100gm','Green Plated Brass','2025-10-29 12:01:13','2026-09-15 09:54:39',0,0,0,0,0,0,0,0,0,0,0,0,NULL,0),(8,1,'Jewellery','Women','chains','Blue-Plated Pearl Necklace Set','Blue Pearl','Tanishq','Blue',2000,15,'This elegant traditional necklace set is crafted with blue-plated brass and embellished with premium pearls. Perfect for weddings and festive occasions.','[\"uploads/1761829200416-37.png\", \"uploads/1761829200423-39.png\", \"uploads/1761829200429-38.png\", \"uploads/1761829200434-40.png\", \"uploads/1761829200441-Gemini_Generated_Image_2fhau82fhau82fha.png\", \"uploads/1761829200454-Gemini_Generated_Image_8dmyjj8dmyjj8dmy.png\", \"uploads/1761829200462-Gemini_Generated_Image_zbo2tmzbo2tmzbo2.png\", \"uploads/1761829200479-Gemini_Generated_Image_hyfcdkhyfcdkhyfc.png\"]','uploads/1761829200487-37.png','uploads/1761829200491-Matteo Bianchi.mp4','uploads/1761829200511-thumbnail.png','5',NULL,NULL,NULL,NULL,4.7,150,'Green-Plated Brass','Pearl','100','Green Plated Brass','2025-10-30 13:00:00','2026-12-09 16:21:00',2060,1751,1700,300,3,1.5,1.5,3,51,25.5,25.5,51,'Bihar',82.6),(10,4,'jewellery','Women','chains','testing','testing','testing','blue',500,20,'testing','[\"uploads/1777290493893-360_F_121818673_6EID5iF76VCCc4aGOLJkd94Phnggre3o.jpg\", \"uploads/1777290493894-360_F_467569281_NyfvKnCKbFDTBfN52SFX2uOWDbI1eZnP.jpg\", \"uploads/1777290493895-banners-1.jpeg\", \"uploads/1777290493897-close-up-shot-of-a-man-wearing-brown-leather-sneakers-with-jeans-legs-of-person-in-boots-standing-on-stone-city-stairs-close-up-urban-rain-shoes-on-the-feet-of-guy-comfortable-casual-men-s-footwear-photo.jpeg\"]','uploads/1777290493900-360_F_467569281_NyfvKnCKbFDTBfN52SFX2uOWDbI1eZnP.jpg','uploads/1777290493901-1748599129367-sunglasses.mp4','uploads/1777290493915-1748601710119-thumbnail.png','10',NULL,NULL,NULL,NULL,NULL,NULL,'testing','testing','300','blue','2026-04-27 11:48:13','2026-12-09 15:53:46',515,412,400,100,3,1.5,1.5,3,12,6,6,12,NULL,82.6),(11,4,'jewellery','Women','party-wear','testing','testing','testing','orange',1000,10,'testing','[\"uploads/1777290680081-73913-gold-jewellery-set-rahulprakashtilokani-lead.jpeg\", \"uploads/1777290680082-banners-1.jpeg\", \"uploads/1777290680083-close-up-shot-of-a-man-wearing-brown-leather-sneakers-with-jeans-legs-of-person-in-boots-standing-on-stone-city-stairs-close-up-urban-rain-shoes-on-the-feet-of-guy-comfortable-casual-men-s-footwear-photo.jpeg\", \"uploads/1777290680085-fast-fashion2.jpeg\"]','uploads/1777290680088-73913-gold-jewellery-set-rahulprakashtilokani-lead.jpeg','uploads/1777290680089-1748599129367-sunglasses.mp4','uploads/1777290680101-1748601710119-thumbnail.png','5','https://www.flipkart/jwelery',NULL,'https://www.amazon/jwelery','Meesho',NULL,NULL,'testing','testing','400','blue','2026-04-27 11:51:20','2026-12-09 15:44:00',1030,927,900,100,3,1.5,1.5,3,27,13.5,13.5,27,NULL,82.6);
/*!40000 ALTER TABLE `jewelleryDetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `LenskartCheckouts`
--

DROP TABLE IF EXISTS `LenskartCheckouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LenskartCheckouts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `add` varchar(255) DEFAULT NULL,
  `axis` varchar(255) DEFAULT NULL,
  `left_cyl` varchar(255) DEFAULT NULL,
  `left_sph` varchar(255) DEFAULT NULL,
  `right_cyl` varchar(255) DEFAULT NULL,
  `right_sph` varchar(255) DEFAULT NULL,
  `selectLansType` varchar(255) DEFAULT NULL,
  `selected_type` varchar(255) DEFAULT NULL,
  `selected_Lens_Or_ProductPrice` float NOT NULL,
  `mobile_number` varchar(255) NOT NULL,
  `tracking_number` varchar(255) DEFAULT NULL,
  `product_id` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `paymentId` int DEFAULT NULL,
  `delivery_status` varchar(45) NOT NULL,
  `frem_color` varchar(45) NOT NULL,
  `lens_color` varchar(45) NOT NULL,
  `product_quantity` varchar(45) NOT NULL,
  `selected_address_id` varchar(45) DEFAULT NULL,
  `slug` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `paymentId` (`paymentId`),
  CONSTRAINT `LenskartCheckouts_ibfk_1` FOREIGN KEY (`paymentId`) REFERENCES `lenskartPayments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LenskartCheckouts`
--

LOCK TABLES `LenskartCheckouts` WRITE;
/*!40000 ALTER TABLE `LenskartCheckouts` DISABLE KEYS */;
INSERT INTO `LenskartCheckouts` VALUES (17,'9','8','-0.75','-0.00','-0.25','-0.00','SingleVision','Blue Block',1519.2,'9110189280','7D155069823','45','2024-12-27 16:05:41','2025-08-27 18:16:28',26,'Processing','','','',NULL,'dtdc'),(18,'','','-0.25','-0.00','-0.25','-0.00','Progressive','Drivex',5680,'9110189280',NULL,'43','2024-12-28 14:09:19','2024-12-28 14:09:19',27,'Processing','','','',NULL,NULL),(19,'66','79','-0.25','-8.50','0.50','-0.00','SingleVision','Photo CR',2599.2,'9110189245',NULL,'44','2024-12-31 07:27:06','2024-12-31 07:27:06',28,'Processing','','','',NULL,NULL),(20,'7','8','0.25','-8.00','-0.25','-9.00','Bifocal','Arc',2540,'9110189245',NULL,'42','2024-12-31 10:02:25','2024-12-31 10:02:25',29,'Processing','','','',NULL,NULL),(23,'4','5','0.25','-9.50','-0.75','-9.25','Bifocal','Photo CR',2519.2,'9110189280',NULL,'45','2024-12-31 16:13:10','2024-12-31 16:13:10',32,'Processing','','','',NULL,NULL),(25,'6','7','-0.25','-0.00','-0.25','-0.00','Plano','Photo CR',2276,'9110189245',NULL,'41','2025-02-17 15:28:06','2025-02-17 15:28:06',34,'Processing','Yellow','Blue','',NULL,NULL),(26,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3360,'9110189245','7D155069823','43','2025-04-10 14:58:29','2025-08-27 18:23:14',43,'Delivered','Brown','Green','2',NULL,'dtdc'),(27,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,2397.6,'9110189245',NULL,'44','2025-04-11 12:50:15','2025-04-11 12:50:15',44,'Processing','Green','Gray','3',NULL,NULL),(28,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,2157.6,'9110189245',NULL,'45','2025-04-12 17:51:45','2025-04-12 17:51:45',45,'Processing','Gray','Orange','3',NULL,NULL),(29,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,719.2,'9110189280',NULL,'45','2025-04-17 12:30:18','2025-04-17 12:30:18',46,'Processing','Gray','Orange','1',NULL,NULL),(30,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189280',NULL,'42','2025-04-17 13:36:34','2025-04-17 13:36:34',47,'Processing','Black','Brown','1',NULL,NULL),(31,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189280',NULL,'42','2025-04-17 18:21:38','2025-04-17 18:21:38',48,'Processing','Black','Brown','1',NULL,NULL),(34,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1680,'9110189280',NULL,'43','2025-04-18 13:09:51','2025-04-18 13:09:51',51,'Processing','Brown','Green','1',NULL,NULL),(35,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,719.2,'9110189280',NULL,'45','2025-04-19 13:27:31','2025-04-19 13:27:31',52,'Processing','Gray','Orange','1','52',NULL),(36,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189280',NULL,'42','2025-04-19 13:40:54','2025-04-19 13:40:54',53,'Processing','Black','Brown','1','52',NULL),(37,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189280',NULL,'42','2025-04-19 17:23:54','2025-04-19 17:23:54',54,'Processing','Black','Brown','1',NULL,NULL),(38,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189280',NULL,'42','2025-04-19 18:23:17','2025-04-19 18:23:17',55,'Processing','Black','Brown','1',NULL,NULL),(39,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1680,'9110189280',NULL,'43','2025-04-19 18:24:31','2025-04-19 18:24:31',56,'Processing','Brown','Green','1','49',NULL),(40,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,719.2,'9110189245',NULL,'45','2025-07-30 14:13:41','2025-07-30 14:13:41',57,'Processing','Gray','Orange','1','46',NULL),(41,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189245',NULL,'42','2025-07-30 14:28:59','2025-07-30 14:28:59',58,'Processing','Black','Brown','1','46',NULL),(42,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1680,'9110189245',NULL,'43','2025-07-30 14:31:12','2025-07-30 14:31:12',59,'Processing','Brown','Green','1','46',NULL),(43,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189245',NULL,'42','2025-07-30 14:34:13','2025-07-30 14:34:13',60,'Delivered','Black','Brown','1','46',NULL),(44,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,476,'9110189245','7D155069823','41','2025-08-14 16:48:32','2025-08-30 14:15:39',63,'Processing','Blue','Black','1','60','dtdc'),(45,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1040,'9110189245','','42','2025-08-14 17:36:50','2025-08-28 17:24:14',68,'Processing','Black','Brown','1','60',''),(49,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,719.2,'9110189245','7D155069823','45','2025-08-27 13:07:38','2025-08-29 13:25:15',74,'Processing','Gray','Orange','1','46','dtdc');
/*!40000 ALTER TABLE `LenskartCheckouts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lenskartPayments`
--

DROP TABLE IF EXISTS `lenskartPayments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lenskartPayments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `razorpay_order_id` varchar(255) NOT NULL,
  `razorpay_payment_id` varchar(255) NOT NULL,
  `razorpay_signature` varchar(255) NOT NULL,
  `date` datetime DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lenskartPayments`
--

LOCK TABLES `lenskartPayments` WRITE;
/*!40000 ALTER TABLE `lenskartPayments` DISABLE KEYS */;
INSERT INTO `lenskartPayments` VALUES (1,'order_PXqeTXPt1OKChR','pay_PXqeyLvUDPDRcH','db8b12f03bb14829359565eb2691d69b3c6c09bfe811bd6678883eef855287fe','2024-12-16 12:30:53','2024-12-16 12:30:53','2024-12-16 12:30:53'),(2,'order_PXrAQ69yHSqnUF','pay_PXrAjD2MVEHcTu','b82289f83190824cf17386258894c775f5c792b54e4d4ba7d1cc161a63f0d911','2024-12-16 13:00:56','2024-12-16 13:00:56','2024-12-16 13:00:56'),(3,'order_PXupjSDaNBgsTJ','pay_PXuqASIbc3EE0w','51070b5133d9f919a4a214a7d97e48a16559e8bcd8dde1be9459747355d6ad79','2024-12-16 16:36:18','2024-12-16 16:36:18','2024-12-16 16:36:18'),(4,'order_PXwH3Iaod7C3Yn','pay_PXwHtlQ94cvEKf','a03f38604a285fc1980279fddc8966f1c10b62ac968b45a322c10826f130a664','2024-12-16 18:01:12','2024-12-16 18:01:12','2024-12-16 18:01:12'),(5,'order_PXwKdX948nK9LG','pay_PXwL08iL6QnhYo','689af18c9191d434416aed7451c99ac806ae50f0f97da5e31110825bff3557e4','2024-12-16 18:04:08','2024-12-16 18:04:08','2024-12-16 18:04:08'),(9,'order_Pbpu0g47ZA1474','pay_PbpuFF1EtQ60M5','fcd94b5b6617983dda8f5100c87178a2f9e6b97c6c492ae71aefa330780e8da6','2024-12-26 14:22:39','2024-12-26 14:22:39','2024-12-26 14:22:39'),(10,'order_PbpwAp3a3nXNJT','pay_PbpwSF56qhdAG3','0fe898cda6dfdba9e2a1ea5aa8eeb351ab484ceec52c3d8b7f82380472ce2b58','2024-12-26 14:24:45','2024-12-26 14:24:45','2024-12-26 14:24:45'),(11,'order_Pbpz6CbmSv0xmP','pay_PbpzFqkkLfpTHX','0d6f0368380c71e5c1ff260de76ff926da1b67822b882df6cfe0b0f96c7d61bd','2024-12-26 14:27:25','2024-12-26 14:27:25','2024-12-26 14:27:25'),(12,'order_Pbq0mk5mG6Lr5W','pay_Pbq1C0yyNX4611','7a45d5e21c43ffd57620687900880b7bdc14abb4c68ddf9cb4465183b2c7f810','2024-12-26 14:29:14','2024-12-26 14:29:14','2024-12-26 14:29:14'),(14,'order_PbqGxACbCQfQeq','pay_PbqH50yalj6bR8','c8c30ae0ce53f5b6e16d2e236da4d27b345bf0162ea8b47ea7a3bbbeda94e95e','2024-12-26 14:44:17','2024-12-26 14:44:17','2024-12-26 14:44:17'),(15,'order_Pbs0vKyvcDyIHg','pay_Pbs12dtmAvEVXx','274f94b6cdb3d7526368ba5d571e31ac6d91d3e155a7151f20ac6b344cd9e217','2024-12-26 16:26:29','2024-12-26 16:26:29','2024-12-26 16:26:29'),(16,'order_Pbs6u3QZaMwZFj','pay_Pbs74kb4s78QZt','067b12174c13617ee52eb48af72bcc1d6843ad585372e430c043016a197415c4','2024-12-26 16:32:12','2024-12-26 16:32:12','2024-12-26 16:32:12'),(17,'order_Pbs9ziUaMTr1E4','pay_PbsA93YUUYKznn','e4bbf60e43ac7e2adc276a689115a7ad8c4644d7f71edfafdefafe534d3a54e3','2024-12-26 16:35:06','2024-12-26 16:35:06','2024-12-26 16:35:06'),(18,'order_PbsJQvhSfkWE1H','pay_PbsJYZqVFcpjcC','cf6c34da34910694c25a86feff6405390cd75aeff272463cec1d36debaf28cf5','2024-12-26 16:44:01','2024-12-26 16:44:01','2024-12-26 16:44:01'),(19,'order_PbsM23mhxI7zyf','pay_PbsMAAwfXBYylO','c739d32863348fdf79902f9d2aeb798068110226e75632caf4abc3ac86529941','2024-12-26 16:46:29','2024-12-26 16:46:29','2024-12-26 16:46:29'),(20,'order_PbsN7xkFonZSiI','pay_PbsNFoF5eYPx2G','6feb84f5daabd93373f0f57f1ff6bc5cd15c6e35516214dcdd3d039cffd55b84','2024-12-26 16:47:31','2024-12-26 16:47:31','2024-12-26 16:47:31'),(21,'order_PcAETjbgRVD7Xa','pay_PcAFSRRUfrqUYY','22712de576bb8587236395a9f5739aadb25ab66bd73cffbd5275c51910a8c470','2024-12-27 10:16:36','2024-12-27 10:16:36','2024-12-27 10:16:36'),(22,'order_PcAGh3EejPvgOC','pay_PcAGwjS2KFEXnH','151282b2b2a6c4f1ebc67bc376285c4434526ec852640094e056b5ba8277e3a6','2024-12-27 10:18:01','2024-12-27 10:18:01','2024-12-27 10:18:01'),(23,'order_PcAQlvplH16HI6','pay_PcAR7kUJutQ5vp','a2548be63fa342dcefb78238517688a6fa984d51145becceb8af5f03988ddb01','2024-12-27 10:27:39','2024-12-27 10:27:39','2024-12-27 10:27:39'),(24,'order_PcAS9TlOnuVIa5','pay_PcASWe564QfURj','77f0f647f7d857ea559105b7053de525764ccd79c930569f6605588de4e63ce7','2024-12-27 10:28:59','2024-12-27 10:28:59','2024-12-27 10:28:59'),(25,'order_PcFkainbhnrf8X','pay_PcFlDy6Jck8heE','281137437bf8ff6666c7ba56307cc5cfa690ca3c2c1cc4437d5109df8c0dfc3a','2024-12-27 15:40:08','2024-12-27 15:40:08','2024-12-27 15:40:08'),(26,'order_PcGBtgg5sNclzg','pay_PcGCCzXogWYeNs','31e4b1e10d5fdf77584a505e558efdaa553d33f50bbc02939a5b71284aa194e6','2024-12-27 16:05:41','2024-12-27 16:05:41','2024-12-27 16:05:41'),(27,'order_PcckC2kQrppKtJ','pay_PcckOj9xXj7xor','a5d156a1f325eb637bc79698df6e0da501ba215c1523e199e337f0385d3249b1','2024-12-28 14:09:19','2024-12-28 14:09:19','2024-12-28 14:09:19'),(28,'order_PdhTxnAUazGec2','pay_PdhUsVDV3QQbTq','71bb13eef9aeb8ca621543e59f1eab731bdd3d23c278d5a6bec47b113f6f6c86','2024-12-31 07:27:06','2024-12-31 07:27:06','2024-12-31 07:27:06'),(29,'order_Pdk8K7RGGO75hB','pay_Pdk8wGZH2qgCSB','ec32f469914d0e5e8f51b67d19b118979fc03646e1f57367c3ac34a59bcafbef','2024-12-31 10:02:25','2024-12-31 10:02:25','2024-12-31 10:02:25'),(30,'order_PdkFjMwXSv8vol','pay_PdkG7rmH90MfJQ','c412c5fdbce62df4dc9593137e2582b4d0e8b61405d0529c41f4c38a4de85433','2024-12-31 10:09:13','2024-12-31 10:09:13','2024-12-31 10:09:13'),(31,'order_PdqQ2ngAag6Az6','pay_PdqQJwBJBfMKSN','3bb0a21e7dc75985695aac3b98bdf359a9309c76fa31ac882679d1e36db92aa5','2024-12-31 16:11:02','2024-12-31 16:11:02','2024-12-31 16:11:02'),(32,'order_PdqSJ5qrNLV7i3','pay_PdqSYz2oNFAiQa','6f430e87ee6d73585c45f31373d3cd24dc3daad05669fd7976672b28379237ef','2024-12-31 16:13:10','2024-12-31 16:13:10','2024-12-31 16:13:10'),(33,'order_PwpJDWoaQsE1Ra','pay_PwpJUEqRFZHuvu','46448927fbe9d673c7df29d8ea95b1eeaa4396b9d1d16309d973af1969b81ea2','2025-02-17 15:26:54','2025-02-17 15:26:54','2025-02-17 15:26:54'),(34,'order_PwpKXzN8bDsBTr','pay_PwpKl8oBxmqEkl','a11adb210e351da75546936f3ac9561afedb8944cd71ac139fa36b41582b85a4','2025-02-17 15:28:06','2025-02-17 15:28:06','2025-02-17 15:28:06'),(43,'order_QHObc4AlOxezol','pay_QHObji25PTsg81','61dff472c633b7038da0bd79d6eb953b1a2e636b71a97861438bc10ae3c6d1de','2025-04-10 14:58:29','2025-04-10 14:58:29','2025-04-10 14:58:29'),(44,'order_QHkx6PrIZ39J6k','pay_QHkxPFwmNcCJYU','5600163e868eb87f6897604718654839e1ad78038a1d985217b751290f331a30','2025-04-11 12:50:15','2025-04-11 12:50:15','2025-04-11 12:50:15'),(45,'order_QIEcq9wvoK4R1c','pay_QIEd0bFRXX3q6T','99397d555b634a29258bee8e245f7c5b1e1f38c7cdae94bb33f37140e5b2c31a','2025-04-12 17:51:45','2025-04-12 17:51:45','2025-04-12 17:51:45'),(46,'order_QK7omedAOdMXVC','pay_QK7p2rLFmy2TiR','2df59395e00caefc409ea27443096c02e143d43e7e4b5529d335c7ebd8e85c1a','2025-04-17 12:30:18','2025-04-17 12:30:18','2025-04-17 12:30:18'),(47,'order_QK8wf5UWodxPXl','pay_QK8x3nGzfHeXze','c40a08093c8c5ce5807d055bfdb5bd5579c51d429bbbc7e51b4df167b112a5ed','2025-04-17 13:36:34','2025-04-17 13:36:34','2025-04-17 13:36:34'),(48,'order_QKDnp1PgdcortB','pay_QKDoAFdQrHoATL','2c38d0ab5443f7a7f391e582fd085bfeba53bf8af041eacab53fd85c2f4445f6','2025-04-17 18:21:38','2025-04-17 18:21:38','2025-04-17 18:21:38'),(49,'order_QKDrpmSswZHi2q','pay_QKDs0OJ2E98CgA','d55e35edc7447836bffb087fe8007caab5e3150f735d27fc042fe5aa23c469b0','2025-04-17 18:25:17','2025-04-17 18:25:17','2025-04-17 18:25:17'),(50,'order_QKWc7xDGUPrLhe','pay_QKWcZ5asNzrmVG','0e7045d98e2274990c9492de6d89c7df0cd0176e767850e90ab360b6bdef91e5','2025-04-18 12:45:49','2025-04-18 12:45:49','2025-04-18 12:45:49'),(51,'order_QKX1SjsfVGaxzR','pay_QKX1wmdKlmBuDk','4c4504ff0f4ae76e2dbbd405c08aeed1fcdd5c2a28a6576addfd66e8c82e9eab','2025-04-18 13:09:51','2025-04-18 13:09:51','2025-04-18 13:09:51'),(52,'order_QKvrN32eGBGTLI','pay_QKvrj3IbirbyIK','e3ad625207236a024943c2fc5ff5e87d8a3e48f9f347b34b00ac225764a309fa','2025-04-19 13:27:31','2025-04-19 13:27:31','2025-04-19 13:27:31'),(53,'order_QKw5flXTHEGE5W','pay_QKw5rni341fH0S','390ab724e55fb389ed42ef59879ce951643ceda1f61f7aa72012468b208c1aba','2025-04-19 13:40:54','2025-04-19 13:40:54','2025-04-19 13:40:54'),(54,'order_QKztI1wC9QoAx2','pay_QKztTFRA6ni8q9','700598a49b5a050e6764bf1bab5e56473741ba7681bef9408ca072dd2c9518e1','2025-04-19 17:23:54','2025-04-19 17:23:54','2025-04-19 17:23:54'),(55,'order_QL0twOpXB1oBqP','pay_QL0uAh9pmgh2Oc','f9b2aac1f14107d1214653a4e4bade7528ea89f5c7c16c6a8805c756c3be25bc','2025-04-19 18:23:17','2025-04-19 18:23:17','2025-04-19 18:23:17'),(56,'order_QL0vIofnZEcvTb','pay_QL0vSUKkYfq5oa','9a62a2bb0adc84b934cefffc0b4dc58c2d68c8d33a79d42cb36da68c6fc80d3c','2025-04-19 18:24:31','2025-04-19 18:24:31','2025-04-19 18:24:31'),(57,'order_QzJ8PrScU9NaLY','pay_QzJ8m3n1Fx4Eid','dc50f7e57123e60f581f1f49dedbf2fab87a164c152fcd246c480aec4feea529','2025-07-30 14:13:41','2025-07-30 14:13:41','2025-07-30 14:13:41'),(58,'order_QzJOff0XdQoS1K','pay_QzJOxaGdq2ygsk','d5073afe691ed4e5ab57694bdc812836280e8fc9403d97e5e1b01a73e5d6154b','2025-07-30 14:28:59','2025-07-30 14:28:59','2025-07-30 14:28:59'),(59,'order_QzJQzZV3iKOScl','pay_QzJRIBZTNzQ3tw','d6ec272ea183418f3b2a7bc6749cb5c4ae677dce3f034e27017f8e2e932391ba','2025-07-30 14:31:12','2025-07-30 14:31:12','2025-07-30 14:31:12'),(60,'order_QzJTmIUo3Nq7tB','pay_QzJUTpLj8rTh35','74432a74364e1ff314e4add429506e106bd5561fe85f4937eb04a3793441be42','2025-07-30 14:34:13','2025-07-30 14:34:13','2025-07-30 14:34:13'),(63,'order_R5Hmn1SwkIbmL9','pay_R5HnAcA34Wp9kL','45c3373971d95164398e552aceef861d81a7654e225041c01381938cd5cec492','2025-08-14 16:48:32','2025-08-14 16:48:32','2025-08-14 16:48:32'),(68,'order_R5Ic1QVKcQbKKa','pay_R5IcBNiKgteWxm','2fe23a941c81e22b8c6cad9dd16a3f5a7aa50299572915a945254dd84eb05bc7','2025-08-14 17:36:50','2025-08-14 17:36:50','2025-08-14 17:36:50'),(71,'order_RAMlUJwsnyhCMq','pay_RAMlotCz6OjHcw','cb54e09f15c734311266fd2ef7bb1a6f0749ce5fcfb9a49e2bb7c737b0c4ae48','2025-08-27 12:55:44','2025-08-27 12:55:44','2025-08-27 12:55:44'),(72,'order_RAMo5dEB54bLIr','pay_RAMoPYpg4CJZlX','90fe06b59dc799347aa932ff66cd5a7c2d4483f2ab232bfbf0377c713ce01fe1','2025-08-27 12:58:11','2025-08-27 12:58:11','2025-08-27 12:58:11'),(73,'order_RAMupzlKHigXyH','pay_RAMv8lP2b7vfYe','773602c4b47ec420aa26bea20e869e51a3c379e447d46d7f2e067b515a8a6c67','2025-08-27 13:04:33','2025-08-27 13:04:33','2025-08-27 13:04:33'),(74,'order_RAMy7pzq5wtYNE','pay_RAMyOUvNj1dfgp','81b98d6f41167f46331ca499dc39a417f7d786b39d102fd712475aac40510675','2025-08-27 13:07:38','2025-08-27 13:07:38','2025-08-27 13:07:38');
/*!40000 ALTER TABLE `lenskartPayments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offer`
--

DROP TABLE IF EXISTS `offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offer` (
  `offer_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text,
  `discountType` varchar(255) NOT NULL,
  `discountValue` float NOT NULL,
  `termsAndConditions` text NOT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`offer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offer`
--

LOCK TABLES `offer` WRITE;
/*!40000 ALTER TABLE `offer` DISABLE KEYS */;
INSERT INTO `offer` VALUES (1,'raaz','fdgfdgdffdgdgdfgfg','buy-one-get-one',20,'dsjjshhjhjd',1),(2,'raaz1','fdgfdgdffdgdgdfgfg','buy-one-get-one',10,'dsjjshhjhjd',1),(3,'raaz5','hk;oihknjb.jbv','buy-one-get-one',20,'dsjjshhjhjd',1),(4,'raaz5','n.kjkkk;l;\';>\",.mn,b','buy-one-get-one',23,'dsjjshhjhjd',1);
/*!40000 ALTER TABLE `offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orderitems`
--

DROP TABLE IF EXISTS `orderitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orderitems` (
  `orderItemId` int NOT NULL AUTO_INCREMENT,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `orderId` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`orderItemId`),
  KEY `orderId` (`orderId`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `orderitems_ibfk_379` FOREIGN KEY (`orderId`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `orderitems_ibfk_380` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderitems`
--

LOCK TABLES `orderitems` WRITE;
/*!40000 ALTER TABLE `orderitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `orderitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` varchar(255) NOT NULL,
  `CustomerAddress` json NOT NULL,
  `PaymentMethod` varchar(50) NOT NULL,
  `TransactionID` varchar(100) NOT NULL,
  `PaymentStatus` varchar(20) NOT NULL,
  `OrderStatus` varchar(20) NOT NULL,
  `shipped` tinyint(1) DEFAULT '0',
  `delivered` tinyint(1) DEFAULT '0',
  `ShippingCost` decimal(10,2) NOT NULL,
  `TrackingNumber` varchar(50) NOT NULL,
  `ExpectedDeliveryDate` datetime NOT NULL,
  `OrderDate` datetime NOT NULL,
  `TotalAmount` decimal(10,2) NOT NULL,
  `DiscountAmount` decimal(10,2) DEFAULT NULL,
  `user_id` int NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `registrationUserId` int DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `user_id` (`user_id`),
  KEY `registrationUserId` (`registrationUserId`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `registrations` (`user_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`registrationUserId`) REFERENCES `registrations` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('AVIK-52-384128','{\"city\": \"patna\", \"state\": \"Bihar\", \"address\": \"parsa\", \"pincode\": 804450, \"user_id\": 1, \"landmark\": \"01\", \"createdAt\": \"2023-11-21T11:05:01.000Z\", \"updatedAt\": \"2023-11-21T11:05:01.000Z\", \"mobile_num\": 9110189252, \"address_type\": \"Home\", \"addresses_id\": 22, \"contact_name\": \"Raj\", \"house_flat_office_no\": \"01\"}','upi','ph12356748','confirmed','confirmed',0,0,0.00,'4567894321','2023-12-18 11:30:12','2023-12-18 11:30:12',75.00,25.00,1,'2023-12-11 11:30:12','2023-12-11 11:30:12',NULL),('AVIK-64629-55381','{\"city\": \"patna\", \"state\": \"Bihar\", \"address\": \"parsa\", \"pincode\": 804450, \"user_id\": 1, \"landmark\": \"01\", \"createdAt\": \"2023-11-21T11:05:01.000Z\", \"updatedAt\": \"2023-11-21T11:05:01.000Z\", \"mobile_num\": 9110189252, \"address_type\": \"Home\", \"addresses_id\": 22, \"contact_name\": \"Raj\", \"house_flat_office_no\": \"01\"}','upi','ph12356748','confirmed','confirmed',0,0,0.00,'4567894321','2023-12-18 11:38:44','2023-12-18 11:38:44',75.00,25.00,1,'2023-12-11 11:38:44','2023-12-11 11:38:44',NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_links`
--

DROP TABLE IF EXISTS `product_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_links` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `main_category` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `link` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_links`
--

LOCK TABLES `product_links` WRITE;
/*!40000 ALTER TABLE `product_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_offer`
--

DROP TABLE IF EXISTS `product_offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_offer` (
  `id` int NOT NULL AUTO_INCREMENT,
  `productId` int NOT NULL,
  `offerId` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_offer`
--

LOCK TABLES `product_offer` WRITE;
/*!40000 ALTER TABLE `product_offer` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productoffer`
--

DROP TABLE IF EXISTS `productoffer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productoffer` (
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `offerId` int NOT NULL,
  `productId` int NOT NULL,
  PRIMARY KEY (`offerId`,`productId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productoffer`
--

LOCK TABLES `productoffer` WRITE;
/*!40000 ALTER TABLE `productoffer` DISABLE KEYS */;
INSERT INTO `productoffer` VALUES ('2023-12-18 06:43:06','2023-12-18 06:43:06',1,11),('2023-12-18 06:43:06','2023-12-18 06:43:06',1,12),('2023-12-18 07:09:09','2023-12-18 07:09:09',2,14),('2023-12-18 07:09:09','2023-12-18 07:09:09',2,15),('2023-12-19 04:07:30','2023-12-19 04:07:30',3,15),('2023-12-19 04:07:30','2023-12-19 04:07:30',3,16),('2023-12-19 04:07:30','2023-12-19 04:07:30',3,17),('2023-12-19 04:09:28','2023-12-19 04:09:28',4,18),('2023-12-19 04:09:28','2023-12-19 04:09:28',4,19),('2023-12-19 04:09:28','2023-12-19 04:09:28',4,20);
/*!40000 ALTER TABLE `productoffer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int NOT NULL,
  `product_categories` varchar(255) DEFAULT NULL,
  `brand_name` varchar(255) DEFAULT NULL,
  `brand_id` int DEFAULT NULL,
  `place` varchar(255) DEFAULT NULL,
  `product_title` varchar(255) DEFAULT NULL,
  `product_description` text,
  `product_price` int DEFAULT NULL,
  `product_thumnail_img` varchar(255) DEFAULT NULL,
  `product_ad` tinyint(1) DEFAULT NULL,
  `count_in_stock` int DEFAULT '0',
  `offer` varchar(255) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `discount` float DEFAULT NULL,
  `ideal_for` json DEFAULT NULL,
  `product_work_for` json DEFAULT NULL,
  `highlights` varchar(255) DEFAULT NULL,
  `product_expiry_date` varchar(255) DEFAULT NULL,
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `product_all_img` json DEFAULT NULL,
  `frem_type` varchar(45) DEFAULT NULL,
  `frame_shape` varchar(45) DEFAULT NULL,
  `gender` varchar(45) DEFAULT NULL,
  `color` varchar(45) DEFAULT NULL,
  `frameColor` varchar(250) DEFAULT NULL,
  `lenshColor` varchar(250) DEFAULT NULL,
  `frameDescription` varchar(250) DEFAULT NULL,
  `lensInformation` varchar(250) DEFAULT NULL,
  `frameMaterial` varchar(45) DEFAULT NULL,
  `templeColor` varchar(45) DEFAULT NULL,
  `video_url` varchar(250) DEFAULT NULL,
  `video_thumbnail` varchar(250) DEFAULT NULL,
  `is_primium` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `Flipkart` varchar(1000) DEFAULT NULL,
  `Amazon` varchar(1000) DEFAULT NULL,
  `Flipkart_btn_name` varchar(45) DEFAULT NULL,
  `Amazon_btn_name` varchar(45) DEFAULT NULL,
  `power` tinyint DEFAULT '0',
  PRIMARY KEY (`product_id`),
  KEY `fk_admin_product` (`admin_id`),
  CONSTRAINT `fk_admin_product` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`admin_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (41,1,'','',NULL,'','Vincent Chase Polarized','',595,'uploads/1730134631349-RJP_0422.JPG',0,5,'',NULL,20,NULL,NULL,'amazing screen glases',NULL,'2024-10-28 16:57:11','2024-10-28 16:57:11','[\"uploads/1730134631235-RJP_0418.JPG\", \"uploads/1730134631249-RJP_0420.JPG\", \"uploads/1730134631265-RJP_0422.JPG\", \"uploads/1730134631281-RJP_0423.JPG\", \"uploads/1730134631301-RJP_0424.JPG\"]','fullrim','Aviator','men','[{\"DarkRed\":\"#8B0000\"},{\"Black\":\"#000\"}]','Blue','Black',NULL,NULL,'fiber',NULL,'uploads/1748601710102-sunglasses.mp4','uploads/1748624066537-thumbnail.png',NULL,'https://www.flipkart.com/eyevy-full-rim-square-frame/p/itmddb173ab085aa?pid=FRAG9E5CB78ZGGJU&lid=LSTFRAG9E5CB78ZGGJUATDFYI&marketplace=FLIPKART&q=chasma&store=u73&srno=s_1_3&otracker=search&otracker1=search&fm=Search&iid=fee179dd-7bf5-45cd-a668-f79234242512.FRAG9E5CB78ZGGJU.SEARCH&ppt=sp&ppn=sp&ssid=84woxb0gqo0000001786372682539&qH=38333f5e93669b44&ov_redirect=true','https://www.amazon.in/gp/aw/d/B0787Z4TCT/?_encoding=UTF8&pd_rd_plhdr=t&aaxitk=36555d4dd1eb36ae47b9ad1fb19a28b4&hsa_cr_id=0&qid=1786373541&sr=1-1-e0fa1fdd-d857-4087-adda-5bd576b25987&i=aps&aref=49K9zMvQUb&ref_=sbx__sbtcd_asin_0_img&pd_rd_w=HEeX8&content-id=amzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244%3Aamzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_p=c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_r=SPBVMEHRRJES6RBK4KYY&pd_rd_wg=yvWbz&pd_rd_r=18503506-7f90-4e9e-878e-d6edff51eb97&th=1',NULL,NULL,0),(42,1,'','',NULL,'','Vincent Chase Polarized','',1300,'uploads/1730135080465-RJP_0597.JPG',0,4,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2024-10-28 17:04:40','2024-10-28 17:04:40','[\"uploads/1730135080358-RJP_0595.JPG\", \"uploads/1730135080370-RJP_0596.JPG\", \"uploads/1730135080383-RJP_0597.JPG\", \"uploads/1730135080398-RJP_0598.JPG\", \"uploads/1730135080445-RJP_0599.JPG\"]','halfrim','cats eye','kids','[{\"DarkRed\":\"#8B0000\"}]','Black','Brown',NULL,NULL,'fiber',NULL,'uploads/1748601710102-sunglasses.mp4','uploads/1748601710119-thumbnail.png',NULL,NULL,NULL,NULL,NULL,0),(43,1,'','',NULL,'','Vincent Chase Polarized','',2100,'uploads/1730135341347-RJP_0503.JPG',0,0,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2024-10-28 17:09:01','2024-10-28 17:09:01','[\"uploads/1730135341232-RJP_0498.JPG\", \"uploads/1730135341250-RJP_0499.JPG\", \"uploads/1730135341272-RJP_0501.JPG\", \"uploads/1730135341287-RJP_0502.JPG\", \"uploads/1730135341309-RJP_0503.JPG\"]','rim less','square','men','[{\"DarkRed\":\"#8B0000\"}]','Brown','Green',NULL,NULL,'fiber',NULL,'uploads/1748601710102-sunglasses.mp4','uploads/1748601710119-thumbnail.png',NULL,NULL,'https://www.amazon.in/gp/aw/d/B0787Z4TCT/?_encoding=UTF8&pd_rd_plhdr=t&aaxitk=36555d4dd1eb36ae47b9ad1fb19a28b4&hsa_cr_id=0&qid=1786373541&sr=1-1-e0fa1fdd-d857-4087-adda-5bd576b25987&i=aps&aref=49K9zMvQUb&ref_=sbx__sbtcd_asin_0_img&pd_rd_w=HEeX8&content-id=amzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244%3Aamzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_p=c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_r=SPBVMEHRRJES6RBK4KYY&pd_rd_wg=yvWbz&pd_rd_r=18503506-7f90-4e9e-878e-d6edff51eb97&th=1',NULL,NULL,0),(44,1,'','',NULL,'','John Jacobs','',999,'uploads/1730135526441-RJP_0503.JPG',0,2,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2024-10-28 17:12:06','2024-10-28 17:12:06','[\"uploads/1730135526336-RJP_0405.JPG\", \"uploads/1730135526349-RJP_0406.JPG\", \"uploads/1730135526363-RJP_0408.JPG\", \"uploads/1730135526379-RJP_0410.JPG\", \"uploads/1730135526401-RJP_0413.JPG\"]','half rim','Rectangle','men','[{\"DarkRed\":\"#8B0000\"}]','Green','Gray',NULL,NULL,'fiber',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),(45,1,'','',NULL,'','John Jacobs','',10,'uploads/1730135627843-RJP_0640.JPG',0,6,'',NULL,90,NULL,NULL,'amazing eye glases',NULL,'2024-10-28 17:13:47','2024-10-28 17:13:47','[\"uploads/1730135627737-RJP_0638.JPG\", \"uploads/1730135627750-RJP_0639.JPG\", \"uploads/1730135627785-RJP_0640.JPG\", \"uploads/1730135627802-RJP_0641.JPG\", \"uploads/1730135627822-RJP_0642.JPG\"]','full rim','wayfarer','kids','[{\"DarkRed\":\"#8B0000\"}]','Gray','Orange',NULL,NULL,'still',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),(59,1,'','',NULL,'','John Jacobs','',110,'uploads/1738236979026-RJP_0652.JPG',0,3,'',NULL,10,NULL,NULL,'amazing eye glases',NULL,'2025-01-30 11:36:19','2025-01-30 11:36:19','[\"uploads/1738236978906-RJP_0649.JPG\", \"uploads/1738236978946-RJP_0650.JPG\", \"uploads/1738236978973-RJP_0653.JPG\", \"uploads/1738236979001-RJP_0651.JPG\"]','Square','Helius Eyewear','unisex','[{\"DarkRed\":\"#8B0000\"}]','Red','Gold',NULL,NULL,'still',NULL,'uploads/1748601710102-sunglasses.mp4','uploads/1748601710119-thumbnail.png',NULL,'https://www.flipkart.com/eyevy-full-rim-square-frame/p/itmddb173ab085aa?pid=FRAG9E5CB78ZGGJU&lid=LSTFRAG9E5CB78ZGGJUATDFYI&marketplace=FLIPKART&q=chasma&store=u73&srno=s_1_3&otracker=search&otracker1=search&fm=Search&iid=fee179dd-7bf5-45cd-a668-f79234242512.FRAG9E5CB78ZGGJU.SEARCH&ppt=sp&ppn=sp&ssid=84woxb0gqo0000001786372682539&qH=38333f5e93669b44&ov_redirect=true',NULL,NULL,NULL,0),(62,1,'','',NULL,'','Eye Zones Studio','',1500,'uploads/1739203083520-RJP_0652.JPG',0,3,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2025-02-10 15:58:03','2025-02-10 15:58:03','[\"uploads/1739203083441-RJP_0649.JPG\", \"uploads/1739203083462-RJP_0650.JPG\", \"uploads/1739203083479-RJP_0653.JPG\", \"uploads/1739203083497-RJP_0651.JPG\"]','Square','Helius Eyewear','men','[{\"DarkRed\":\"#8B0000\"}]','Orange','Violet','amazing eye glases','amazing eye glases','still','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),(68,1,'','',NULL,'','Eye Zones Studio','',1500,'uploads/1739378238101-RJP_0652.JPG',0,7,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2025-02-12 16:37:18','2025-02-12 16:37:18','[\"uploads/1739378238034-RJP_0649.JPG\", \"uploads/1739378238051-RJP_0650.JPG\", \"uploads/1739378238066-RJP_0653.JPG\", \"uploads/1739378238081-RJP_0651.JPG\"]','Square','Helius Eyewear','men','[{\"DarkRed\":\"#8B0000\"}]','Purple','Gold','amazing eye glases','amazing eye glases','still','','uploads/1748601710102-sunglasses.mp4','uploads/1748601710119-thumbnail.png',NULL,NULL,'https://www.amazon.in/gp/aw/d/B0787Z4TCT/?_encoding=UTF8&pd_rd_plhdr=t&aaxitk=36555d4dd1eb36ae47b9ad1fb19a28b4&hsa_cr_id=0&qid=1786373541&sr=1-1-e0fa1fdd-d857-4087-adda-5bd576b25987&i=aps&aref=49K9zMvQUb&ref_=sbx__sbtcd_asin_0_img&pd_rd_w=HEeX8&content-id=amzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244%3Aamzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_p=c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_r=SPBVMEHRRJES6RBK4KYY&pd_rd_wg=yvWbz&pd_rd_r=18503506-7f90-4e9e-878e-d6edff51eb97&th=1',NULL,NULL,0),(69,1,'','',NULL,'','Eye Zones Studio','',1500,'uploads/1739534245201-RJP_0652.JPG',0,8,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2025-02-14 11:57:25','2025-02-14 11:57:25','[\"uploads/1739534245090-RJP_0649.JPG\", \"uploads/1739534245116-RJP_0650.JPG\", \"uploads/1739534245147-RJP_0653.JPG\", \"uploads/1739534245181-RJP_0651.JPG\"]','Square','Helius Eyewear','women','[{\"DarkRed\":\"#8B0000\"}]','Gold','Yellow','amazing eye glases','amazing eye glases','still','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),(78,1,'','',NULL,'','Eye Zones Studio','',2300,'uploads/1748601710076-RJP_0652.JPG',0,3,'',NULL,20,NULL,NULL,'amazing eye glases',NULL,'2025-05-30 10:41:50','2025-05-30 10:41:50','[\"uploads/1748601709996-RJP_0649.JPG\", \"uploads/1748601710019-RJP_0650.JPG\", \"uploads/1748601710037-RJP_0653.JPG\", \"uploads/1748601710053-RJP_0651.JPG\"]','Square','Helius Eyewear','For Men','[{\"DarkRed\":\"#8B0000\"}]','Yellow','Blue','amazing eye glases','amazing eye glases','amazing eye glases','','uploads/1748601710102-sunglasses.mp4','uploads/1748601710119-thumbnail.png',NULL,NULL,NULL,NULL,NULL,0),(84,1,'','',NULL,'','Eye Zones Studio','',200,'uploads/1756558756223-RJP_0652.JPG',0,3,'',NULL,10,NULL,NULL,'amazing eye glases',NULL,'2025-08-30 12:59:16','2025-08-30 12:59:16','[\"uploads/1756558756081-RJP_0649.JPG\", \"uploads/1756558756110-RJP_0650.JPG\", \"uploads/1756558756134-RJP_0653.JPG\", \"uploads/1756558756152-RJP_0651.JPG\"]','Square','Helius Eyewear','For Men',NULL,'Yellow','Blue','amazing eye glases','amazing eye glases','amazing eye glases','','uploads/1756558756358-sunglasses.mp4','uploads/1756558756370-thumbnail.png',NULL,NULL,NULL,NULL,NULL,0),(85,1,'','',NULL,'','Eye Zones Studio','',210,'uploads/1756559027372-RJP_0652.JPG',0,3,'',NULL,10,NULL,NULL,'amazing eye glases',NULL,'2025-08-30 13:03:47','2025-08-30 13:03:47','[\"uploads/1756559027290-RJP_0649.JPG\", \"uploads/1756559027310-RJP_0650.JPG\", \"uploads/1756559027340-RJP_0653.JPG\", \"uploads/1756559027358-RJP_0651.JPG\"]','Square','Helius Eyewear','For Men',NULL,'Yellow','Blue','amazing eye glases','amazing eye glases','amazing eye glases','','uploads/1756559027405-sunglasses.mp4','uploads/1756559027423-thumbnail.png',NULL,NULL,NULL,NULL,NULL,0),(88,1,'','',NULL,'','Rectangle Anti Glare Reading Glass','',10,'uploads/1756583716871-4.png',0,7,'',NULL,20,NULL,NULL,'Rectangle Anti Glare Reading Glass',NULL,'2025-08-30 19:55:16','2025-08-30 19:55:16','[\"uploads/1756583716459-1 (1).png\", \"uploads/1756583716468-2.png\", \"uploads/1756583716478-3.png\", \"uploads/1756583716514-5.png\", \"uploads/1756583716847-Matteo Bianchi 1 (1).png\", \"uploads/1756583716863-Matteo Bianchi 1 (2).png\"]','Aviator','Full Rim Rectangle','For Men',NULL,'Black','Black','asklalkalk','sxnslkmlk','fiber','','uploads/1756583716893-sunglasses.mp4','uploads/1756583716909-thumbnail.png',NULL,'https://www.flipkart.com/eyevy-full-rim-square-frame/p/itmddb173ab085aa?pid=FRAG9E5CB78ZGGJU&lid=LSTFRAG9E5CB78ZGGJUATDFYI&marketplace=FLIPKART&q=chasma&store=u73&srno=s_1_3&otracker=search&otracker1=search&fm=Search&iid=fee179dd-7bf5-45cd-a668-f79234242512.FRAG9E5CB78ZGGJU.SEARCH&ppt=sp&ppn=sp&ssid=84woxb0gqo0000001786372682539&qH=38333f5e93669b44&ov_redirect=true','https://www.amazon.in/gp/aw/d/B0787Z4TCT/?_encoding=UTF8&pd_rd_plhdr=t&aaxitk=36555d4dd1eb36ae47b9ad1fb19a28b4&hsa_cr_id=0&qid=1786373541&sr=1-1-e0fa1fdd-d857-4087-adda-5bd576b25987&i=aps&aref=49K9zMvQUb&ref_=sbx__sbtcd_asin_0_img&pd_rd_w=HEeX8&content-id=amzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244%3Aamzn1.sym.c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_p=c0c4f4ed-4ecc-4626-b0b0-d428311a6244&pf_rd_r=SPBVMEHRRJES6RBK4KYY&pd_rd_wg=yvWbz&pd_rd_r=18503506-7f90-4e9e-878e-d6edff51eb97&th=1',NULL,NULL,0),(90,4,'','',NULL,'','testing','',497,'uploads/1777559804442-ChatGPT Image Jan 12, 2026, 12_33_30 PM (1).png',0,8,'',NULL,8,NULL,NULL,'testing',NULL,'2026-04-30 14:36:44','2026-04-30 14:36:44','[\"uploads/1777559804410-any.png\", \"uploads/1777559804415-ChatGPT Image Jan 12, 2026, 12_33_30 PM (1).png\", \"uploads/1777559804426-Sports White & Black 2 (1).png\", \"uploads/1777559804433-Sports White & Black 2 (3).png\", \"uploads/1777559804436-Sports White & Black 2 (4).png\"]','Gradient','Lykos Eyewear','For Men',NULL,'Blue','Green','testing','testing','testing','','uploads/1777559804458-1748599129367-sunglasses.mp4','uploads/1777559804471-1748601710119-thumbnail.png',NULL,NULL,NULL,NULL,NULL,1),(91,4,'','',NULL,'','testing','',700,'uploads/1777642192381-Golden.png',0,6,'',NULL,5,NULL,NULL,'testing',NULL,'2026-05-01 13:29:52','2026-05-01 13:29:52','[\"uploads/1777642192334-Google Gemini (1).png\", \"uploads/1777642192348-Google Gemini.png\", \"uploads/1777642192364-Model 3.png\", \"uploads/1777642192367-Sports White & Black 2 (1).png\", \"uploads/1777642192374-Sports White & Black 2 (3).png\", \"uploads/1777642192376-Sports White & Black 2 (4).png\"]','Night Vision','Lykos Eyewear','For Women',NULL,'Brown','Transparent','testing','testing','testing','','uploads/1777642192389-1748599129367-sunglasses.mp4','uploads/1777642192403-1748601710119-thumbnail.png',NULL,'https://www.flipkart.com/eyevy-full-rim-square-frame/p/itmddb173ab085aa?pid=FRAG9E5CB78ZGGJU&lid=LSTFRAG9E5CB78ZGGJUATDFYI&marketplace=FLIPKART&q=chasma&store=u73&srno=s_1_3&otracker=search&otracker1=search&fm=Search&iid=fee179dd-7bf5-45cd-a668-f79234242512.FRAG9E5CB78ZGGJU.SEARCH&ppt=sp&ppn=sp&ssid=84woxb0gqo0000001786372682539&qH=38333f5e93669b44&ov_redirect=true','https://www.amazon/eyes','Flipkart','Amazon',1),(92,1,'','',NULL,'','amazing eye glases Stylish Sunglasses','',333,'uploads/1786615855216-banner.jpg',0,2,'',NULL,12,NULL,NULL,'fvfdf',NULL,'2026-08-13 10:10:55','2026-08-13 10:10:55','[\"uploads/1786615855183-Screenshot 2026-07-18 at 2.53.54 PM.png\", \"uploads/1786615855191-Screenshot 2026-07-22 at 4.29.51 PM.png\", \"uploads/1786615855195-Screenshot 2026-07-22 at 10.55.08 PM.png\", \"uploads/1786615855199-Screenshot 2026-08-02 at 12.07.17 AM.png\"]','Mirrored','Full Rim Rectangle','For Men',NULL,'Black','Blue','dsf','cvv','fiber','',NULL,NULL,NULL,'https://www.flipkart','https://www.amazon','Flipkart','Amazone',0);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registrations`
--

DROP TABLE IF EXISTS `registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registrations` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT 'GUEST',
  `mobile_num` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `dob` datetime DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `mobile_num` (`mobile_num`),
  UNIQUE KEY `mobile_num_2` (`mobile_num`),
  UNIQUE KEY `mobile_num_3` (`mobile_num`),
  UNIQUE KEY `mobile_num_4` (`mobile_num`),
  UNIQUE KEY `mobile_num_5` (`mobile_num`),
  UNIQUE KEY `mobile_num_6` (`mobile_num`),
  UNIQUE KEY `mobile_num_7` (`mobile_num`),
  UNIQUE KEY `mobile_num_8` (`mobile_num`),
  UNIQUE KEY `mobile_num_9` (`mobile_num`),
  UNIQUE KEY `mobile_num_10` (`mobile_num`),
  UNIQUE KEY `mobile_num_11` (`mobile_num`),
  UNIQUE KEY `mobile_num_12` (`mobile_num`),
  UNIQUE KEY `mobile_num_13` (`mobile_num`),
  UNIQUE KEY `mobile_num_14` (`mobile_num`),
  UNIQUE KEY `mobile_num_15` (`mobile_num`),
  UNIQUE KEY `mobile_num_16` (`mobile_num`),
  UNIQUE KEY `mobile_num_17` (`mobile_num`),
  UNIQUE KEY `mobile_num_18` (`mobile_num`),
  UNIQUE KEY `mobile_num_19` (`mobile_num`),
  UNIQUE KEY `mobile_num_20` (`mobile_num`),
  UNIQUE KEY `mobile_num_21` (`mobile_num`),
  UNIQUE KEY `mobile_num_22` (`mobile_num`),
  UNIQUE KEY `mobile_num_23` (`mobile_num`),
  UNIQUE KEY `mobile_num_24` (`mobile_num`),
  UNIQUE KEY `mobile_num_25` (`mobile_num`),
  UNIQUE KEY `mobile_num_26` (`mobile_num`),
  UNIQUE KEY `mobile_num_27` (`mobile_num`),
  UNIQUE KEY `mobile_num_28` (`mobile_num`),
  UNIQUE KEY `mobile_num_29` (`mobile_num`),
  UNIQUE KEY `mobile_num_30` (`mobile_num`),
  UNIQUE KEY `mobile_num_31` (`mobile_num`),
  UNIQUE KEY `mobile_num_32` (`mobile_num`),
  UNIQUE KEY `mobile_num_33` (`mobile_num`),
  UNIQUE KEY `mobile_num_34` (`mobile_num`),
  UNIQUE KEY `mobile_num_35` (`mobile_num`),
  UNIQUE KEY `mobile_num_36` (`mobile_num`),
  UNIQUE KEY `mobile_num_37` (`mobile_num`),
  UNIQUE KEY `mobile_num_38` (`mobile_num`),
  UNIQUE KEY `mobile_num_39` (`mobile_num`),
  UNIQUE KEY `mobile_num_40` (`mobile_num`),
  UNIQUE KEY `mobile_num_41` (`mobile_num`),
  UNIQUE KEY `mobile_num_42` (`mobile_num`),
  UNIQUE KEY `mobile_num_43` (`mobile_num`),
  UNIQUE KEY `mobile_num_44` (`mobile_num`),
  UNIQUE KEY `mobile_num_45` (`mobile_num`),
  UNIQUE KEY `mobile_num_46` (`mobile_num`),
  UNIQUE KEY `mobile_num_47` (`mobile_num`),
  UNIQUE KEY `mobile_num_48` (`mobile_num`),
  UNIQUE KEY `mobile_num_49` (`mobile_num`),
  UNIQUE KEY `mobile_num_50` (`mobile_num`),
  UNIQUE KEY `mobile_num_51` (`mobile_num`),
  UNIQUE KEY `mobile_num_52` (`mobile_num`),
  UNIQUE KEY `mobile_num_53` (`mobile_num`),
  UNIQUE KEY `mobile_num_54` (`mobile_num`),
  UNIQUE KEY `mobile_num_55` (`mobile_num`),
  UNIQUE KEY `mobile_num_56` (`mobile_num`),
  UNIQUE KEY `mobile_num_57` (`mobile_num`),
  UNIQUE KEY `mobile_num_58` (`mobile_num`),
  UNIQUE KEY `mobile_num_59` (`mobile_num`),
  UNIQUE KEY `mobile_num_60` (`mobile_num`),
  UNIQUE KEY `mobile_num_61` (`mobile_num`),
  UNIQUE KEY `mobile_num_62` (`mobile_num`),
  UNIQUE KEY `mobile_num_63` (`mobile_num`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registrations`
--

LOCK TABLES `registrations` WRITE;
/*!40000 ALTER TABLE `registrations` DISABLE KEYS */;
INSERT INTO `registrations` VALUES (1,'Neha','9341358128',NULL,'female',NULL,'2023-09-14 09:29:46','2026-11-17 11:01:57'),(2,'GUEST','9110189245',NULL,NULL,NULL,'2023-09-14 09:34:30','2023-09-14 09:34:30'),(3,'GUEST','9110189280',NULL,NULL,NULL,'2024-10-30 17:51:21','2024-10-30 17:51:21'),(4,'GUEST','9110189246',NULL,NULL,NULL,'2025-04-09 12:51:35','2025-04-09 12:51:35'),(6,'GUEST','9110123465',NULL,NULL,NULL,'2026-07-25 14:37:08','2026-07-25 14:37:08'),(7,'GUEST','8271123123',NULL,NULL,NULL,'2026-07-30 14:27:02','2026-07-30 14:27:02'),(8,'GUEST','8271123459',NULL,NULL,NULL,'2026-07-30 14:33:53','2026-07-30 14:33:53'),(9,'GUEST','9341348128',NULL,NULL,NULL,'2026-10-31 10:26:10','2026-11-13 15:47:46');
/*!40000 ALTER TABLE `registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` float NOT NULL,
  `review_title` varchar(255) NOT NULL,
  `review_comment` varchar(255) NOT NULL,
  `review_img` varchar(255) DEFAULT NULL,
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `product_id` (`product_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `review_ibfk_100` FOREIGN KEY (`user_id`) REFERENCES `registrations` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `review_ibfk_99` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seller`
--

DROP TABLE IF EXISTS `seller`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seller` (
  `seller_id` int NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) DEFAULT NULL,
  `brand_name` varchar(255) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `brand_usp` varchar(255) DEFAULT NULL,
  `marketplaces` varchar(255) DEFAULT NULL,
  `contact_name` varchar(255) DEFAULT NULL,
  `contact_number` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`seller_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seller`
--

LOCK TABLES `seller` WRITE;
/*!40000 ALTER TABLE `seller` DISABLE KEYS */;
/*!40000 ALTER TABLE `seller` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sliders`
--

DROP TABLE IF EXISTS `sliders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sliders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slider_link` varchar(255) NOT NULL,
  `slider_name` varchar(255) NOT NULL,
  `slider_url` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `description_slider` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sliders`
--

LOCK TABLES `sliders` WRITE;
/*!40000 ALTER TABLE `sliders` DISABLE KEYS */;
INSERT INTO `sliders` VALUES (1,'Sunglasses','banner','1772707509812-slider1.png','2025-04-24 13:51:13','2026-03-07 14:32:40',NULL),(2,'footwear','banner','1772880376642-80c5ee3fc7029be740205fae3909994d.jpg','2025-04-24 14:14:47','2026-03-07 14:32:06',NULL),(3,'jewellery','banner','1772880342120-Category-Banner-Jewellery-18-09-23.jpg','2025-04-24 14:15:09','2026-03-07 14:30:06',NULL),(4,'purse-nd-bags','banner','1772882383522-aa8772dc-95c5-40df-8fd0-79de5d94987a.__CR0,0,970,600_PT0_SX970_V1___.jpg','2025-04-24 14:16:27','2026-03-07 14:31:10',NULL),(5,'Sunglasses','banner','1772711401133-slider1.jpg','2025-04-24 14:17:47','2026-03-05 11:50:01',NULL),(6,'footwear','banner','1772880199212-84ad1c67da7c18049aaa3f71bb3e474b.jpg','2025-04-24 14:18:46','2026-03-07 14:31:56',NULL),(7,'purse-nd-bags','banner','1772882032093-Accessories_collection_banner_5000_x_1500_px.webp','2025-04-24 14:18:58','2026-03-07 14:28:17',NULL),(8,'clothings','product_image','1770994173681-clothing.jpeg','2025-04-24 16:59:18','2026-02-16 16:43:25',NULL),(9,'jewellery','product_image','1770994315327-jewellery.jpeg','2025-04-24 16:59:45','2026-02-13 14:51:55',NULL),(10,'Purse-Nd-Bags','product_image','1770994362158-purse.jpeg','2025-04-24 17:00:14','2026-02-16 18:14:03',NULL),(11,'Eyewear','product_image','1745514070274-Screen Shot 2025-04-24 at 6.25.22 PM.png','2025-04-24 17:01:10','2026-02-13 15:09:35',NULL),(12,'footwear','product_image','1770994426544-footwear.jpg.webp','2025-04-24 17:01:57','2026-02-13 14:53:46',NULL),(13,'Jewellery','product_image','1770994455840-jewellery.webp','2025-04-24 17:02:12','2026-02-13 14:54:15',NULL),(14,'Jewellery','top_mini_image','1761389779811-360_F_755448613_6EfbBonaIOncdfdqrjgJ6WGIpAUWacXn.jpg','2025-05-23 15:05:19','2025-10-25 10:56:19',NULL),(15,'Clothings','top_mini_image','1761389848006-hangers-1850082_1280.jpg','2025-05-23 15:06:31','2025-10-25 10:57:28',NULL),(16,'Purse-nd-bags','top_mini_image','1761392339729-handbag-1478814_1280.jpg','2025-05-23 15:07:20','2025-12-04 10:36:25',NULL),(17,'Eyewear','top_mini_image','1748012888265-sunglasses2.jpg','2025-05-23 15:08:08','2025-12-04 10:31:16',NULL),(18,'Footwear','top_mini_image','1761395320145-360_F_197422899_N0mELNNZaFzosecqaD2bQA50egRcjMMw.jpg','2025-05-23 15:09:32','2025-12-04 10:37:48',NULL);
/*!40000 ALTER TABLE `sliders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Specifications`
--

DROP TABLE IF EXISTS `Specifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Specifications` (
  `Specification_id` int NOT NULL AUTO_INCREMENT,
  `skin_type` varchar(255) DEFAULT NULL,
  `hair_type` varchar(255) DEFAULT NULL,
  `benefits` varchar(255) NOT NULL,
  `primary_concerns` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`Specification_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `specifications_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Specifications`
--

LOCK TABLES `Specifications` WRITE;
/*!40000 ALTER TABLE `Specifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `Specifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcetegories`
--

DROP TABLE IF EXISTS `subcetegories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcetegories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `categories_name` varchar(255) NOT NULL,
  `subCetegories_name` varchar(255) NOT NULL,
  `subCetegories_id` int NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subCetegories_id_UNIQUE` (`subCetegories_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcetegories`
--

LOCK TABLES `subcetegories` WRITE;
/*!40000 ALTER TABLE `subcetegories` DISABLE KEYS */;
INSERT INTO `subcetegories` VALUES (1,'Makeup','Face Makeup',201,'2023-09-26 04:47:44','2023-09-26 04:47:44'),(2,'Makeup','Eyes Makeup',202,'2023-09-26 04:49:10','2023-09-26 04:49:10'),(3,'Makeup','Lip Makeup',204,'2023-09-26 04:49:28','2023-09-26 04:49:28'),(6,'Makeup','Brushes And Tools',208,'2023-09-26 05:08:42','2023-09-26 05:08:42'),(8,'Makeup','By Skin Tone',210,'2023-09-26 05:19:21','2023-09-26 05:19:21'),(9,'Skin Care','Clensers',310,'2023-09-27 08:57:03','2023-09-27 08:57:03'),(11,'Skin Care','Marks',311,'2023-09-27 08:57:28','2023-09-27 08:57:28'),(13,'Skin Care','Toner',312,'2023-09-27 08:57:49','2023-09-27 08:57:49');
/*!40000 ALTER TABLE `subcetegories` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-24 16:23:32
