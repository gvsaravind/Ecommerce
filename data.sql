-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_password` varbinary(255) NOT NULL,
  `admin_address` tinytext NOT NULL,
  `admin_phoneno` varchar(10) NOT NULL,
  `admin_agree` enum('on','off') DEFAULT NULL,
  `admin_filename` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`),
  UNIQUE KEY `admin_filename` (`admin_filename`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'µ™ÜC^LÒæ§º\È/æ¶°','aravind mamidi','gvsaravind@gmail.com',_binary '$2b$12$JeqceCquiACJ3g1Nfx.FM.ZoPc2LdKYFCpTYw3myetj4klZhMhcSu','ABC colony 143','1431431430','on','E7lN7y.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cartid` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  PRIMARY KEY (`cartid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` longtext,
  `item_description` longtext,
  `item_about` longtext,
  `price` decimal(20,4) NOT NULL,
  `quantity` bigint DEFAULT NULL,
  `category` enum('home_appliences','Grocery','Fashion','Electronics','Sports','toys') DEFAULT NULL,
  `item_filename` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `added_by` binary(16) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_filename` (`item_filename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\È\Í\rh\»\Ò¢º\È/æ¶°','WaterPurifier','wp_desc','wp_about',25000.0000,125,'home_appliences','M0hZ3x.jpg','2026-06-15 20:09:27',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '˙X|h\’\Ò¢º\È/æ¶°','Football','football_desc','football_about',1200.0000,57,'Sports','V0zE6r.jpg','2026-06-15 21:42:36',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '	\ZSîhø\Ò¢º\È/æ¶°','Grinder','grinder_desc','grinder_about',5000.0000,98,'home_appliences','D5xW9s.jpg','2026-06-15 19:05:12',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '˙7≤h\◊\Ò¢º\È/æ¶°','Mickey Soft Toy','mickeydesc','mickey_about',499.0000,50,'toys','Y7zE1n.jpg','2026-06-15 21:57:07',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\€8,h\—\Ò¢º\È/æ¶°','Sunglasses','sunglasses_desc','sunglasses_about',12000.0000,15,'Fashion','F8uS6m.webp','2026-06-15 21:14:36',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\"07h\’\Ò¢º\È/æ¶°','HockeySet','hockey_desc','hockey_about',7500.0000,39,'Sports','L7gW5f.webp','2026-06-15 21:43:23',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '#\”\\õh\“\Ò¢º\È/æ¶°','Airpods','airpods_desc','airpods_about',13000.0000,60,'Electronics','L0yP5x.jpg','2026-06-15 21:21:57',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '/\ﬂ&Fh\◊\Ò¢º\È/æ¶°','Train Set','Train_desc','train_about',799.0000,80,'toys','P0wF9z.jpg','2026-06-15 21:58:05',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '0ö±\Ïh\Ã\Ò¢º\È/æ¶°','Maggi','maggi_desc','maggi_about',150.0000,25,'Grocery','P8qH9k.jpg','2026-06-15 20:39:22',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'Ay¯1h\“\Ò¢º\È/æ¶°','Speaker','speaker_desc','speaker_about',22000.0000,50,'Electronics','Z3mW0f.webp','2026-06-15 21:22:47',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'bJ\Œ˘h\“\Ò¢º\È/æ¶°','Laptop','laptop_desc','laptop_about',41999.0000,120,'Electronics','I3uC8c.webp','2026-06-15 21:23:42',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'c7µh\◊\Ò¢º\È/æ¶°','Building Blocks','buildblock_desc','buildblock_about',899.0000,45,'toys','B9qJ2p.jpg','2026-06-15 21:59:31',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'hLHéh\”\Ò¢º\È/æ¶°','CricketBat','bat_desc','bat_about',2000.0000,200,'Sports','U9uF7n.jpg','2026-06-15 21:31:02',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'wosØh\–\Ò¢º\È/æ¶°','Watch','watch_desc','watch_about',4500.0000,160,'Fashion','V1vA3g.webp','2026-06-15 21:09:59',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '+§˛h\◊\Ò¢º\È/æ¶°','Doctor Set','doctorset_desc','doctorset_about',1299.0000,90,'toys','V9eH1r.jpg','2026-06-15 22:00:18',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'Ç\√}\Ëh\“\Ò¢º\È/æ¶°','WashingMachine','washingmachine_desc','washingmashine_about',20000.0000,160,'Electronics','R6nS5j.jpg','2026-06-15 21:24:37',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'Ç\Ù8\÷h\Ã\Ò¢º\È/æ¶°','Oats','oats_desc','oats_about',75.0000,200,'Grocery','D6bE6n.jpg','2026-06-15 20:41:40',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'â\”˙çh¿\Ò¢º\È/æ¶°','Induction Stove','Induction_desc','Induction_about',2000.0000,49,'home_appliences','Z2eQ7z.webp','2026-06-15 19:15:58',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary 'í\'\÷Ah\–\Ò¢º\È/æ¶°','Caps','Cap_desc','Cap_about',999.0000,150,'Fashion','W5rQ4g.jpg','2026-06-15 21:10:43',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '§\‡\Ÿ;h\œ\Ò¢º\È/æ¶°','Shirt','Shirts_desc','Shirts_about',4500.0000,20,'Fashion','X4dJ4z.webp','2026-06-15 21:04:05',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '´[W\‰h¡\Ò¢º\È/æ¶°','Cookware','cookware_desc','cookware_about',2500.0000,150,'home_appliences','C2iO1x.jpg','2026-06-15 19:24:03',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\»è≥h\À\Ò¢º\È/æ¶°','oil','oil_desc','oil_about',400.0000,50,'Grocery','W7nC3c.webp','2026-06-15 20:36:26',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\…\Â#_h\œ\Ò¢º\È/æ¶°','Joggers','joggers_desc','joggerss_about',1200.0000,140,'Fashion','X8kX0o.webp','2026-06-15 21:05:07',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\ \ﬁ\˜h\…\Ò¢º\È/æ¶°','Wheat','wheat_desc','wheat_about',250.0000,120,'Grocery','H6bO0r.jpg','2026-06-15 20:22:12',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\—D\Ó˙h\‘\Ò¢º\È/æ¶°','Gloves','gloves_desc','gloves_about',700.0000,250,'Sports','B6gH9k.webp','2026-06-15 21:41:07',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\›3]îh¡\Ò¢º\È/æ¶°','Jucier','jucier_desc','jucier_about',1250.0000,75,'home_appliences','V9sK0q.jpg','2026-06-15 19:25:27',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\Ë@¡\Âh\‘\Ò¢º\È/æ¶°','Shoes','shoes_desc','shoes_about',7000.0000,700,'Sports','T8cW2u.jpg','2026-06-15 21:41:46',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\Î\˜th\÷\Ò¢º\È/æ¶°','RemoteCar','Car_desc','car_about',750.0000,40,'toys','T3sP3k.webp','2026-06-15 21:56:11',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '\Û–æh\À\Ò¢º\È/æ¶°','Sugar','sugar_desc','sugar_about',100.0000,250,'Grocery','T6iV0g.webp','2026-06-15 20:37:40',_binary 'µ™ÜC^LÒæ§º\È/æ¶°'),(_binary '˛}Àâh\—\Ò¢º\È/æ¶°','Mobile','Mobile_desc','Mobile_about',40000.0000,40,'Electronics','P2hO4d.webp','2026-06-15 21:20:55',_binary 'µ™ÜC^LÒæ§º\È/æ¶°');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_detailsid` int unsigned NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(10,2) DEFAULT NULL,
  `item_quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(20,4) DEFAULT NULL,
  `item_category` enum('home_appliences','Grocery','Fashion','Electronics','sports','toys') DEFAULT NULL,
  `item_filename` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_detailsid`),
  KEY `orderid` (`orderid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,4,_binary '\‚`\\of\Ù\Ò¢º\È/æ¶°','car',10000.00,2,20000.0000,'toys','Z8tC6i.jpg'),(2,5,_binary '\‚`\\of\Ù\Ò¢º\È/æ¶°','car',10000.00,1,10000.0000,'toys','Z8tC6i.jpg'),(3,6,_binary '	\ZSîhø\Ò¢º\È/æ¶°','Grinder',5000.00,1,5000.0000,'home_appliences','D5xW9s.jpg'),(4,7,_binary 'â\”˙çh¿\Ò¢º\È/æ¶°','Induction Stove',2000.00,1,2000.0000,'home_appliences','Z2eQ7z.webp'),(5,8,_binary '˙X|h\’\Ò¢º\È/æ¶°','Football',1200.00,1,1200.0000,'sports','V0zE6r.jpg'),(6,8,_binary '	\ZSîhø\Ò¢º\È/æ¶°','Grinder',5000.00,1,5000.0000,'home_appliences','D5xW9s.jpg'),(7,9,_binary '\"07h\’\Ò¢º\È/æ¶°','HockeySet',7500.00,1,7500.0000,'sports','L7gW5f.webp'),(8,10,_binary '˙X|h\’\Ò¢º\È/æ¶°','Football',1200.00,2,2400.0000,'sports','V0zE6r.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(100) DEFAULT NULL,
  `razorpay_payment` varchar(100) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `delivery` int unsigned DEFAULT '40',
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (4,'order_T12kDyM9v64DNH','pay_T12kmnJInnosRJ',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',20000.0000,40,1000.00,21040.0000,'paid','2026-06-13 13:36:10'),(5,'order_T1oIfZVsIApNKH','pay_T1oKmbks8yJzgq',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',10000.0000,40,500.00,10540.0000,'paid','2026-06-15 12:08:52'),(6,'order_T1yU0wONnjWA6l','pay_T1yUKM3Lx7wDGx',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',5000.0000,40,250.00,5290.0000,'paid','2026-06-15 22:04:49'),(7,'order_T2DjVoyyIcZ7fn','pay_T2DkM7M8qnQUY3',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',2000.0000,40,100.00,2140.0000,'paid','2026-06-16 13:00:28'),(8,'order_T2cR1lG23as8I5','pay_T2cSDwBiPtUvFJ',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',6200.0000,40,310.00,6550.0000,'paid','2026-06-17 13:10:37'),(9,'order_T37W1KktOwRem7','pay_T37Wg8fhpXvqdf',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',7500.0000,40,375.00,7915.0000,'paid','2026-06-18 19:34:18'),(10,'order_T3WC71LgMWeXhE','pay_T3WCi0vOAfd1Ok',_binary '•π\’^f\Û\Ò¢º\È/æ¶°',2400.0000,40,120.00,2560.0000,'paid','2026-06-19 19:42:42');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `r_id` binary(16) NOT NULL,
  `r_text` longtext,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  PRIMARY KEY (`r_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (_binary '\ﬁ\"\Òj\È\Ò¢º\È/æ¶°','good','3',_binary '\È\Í\rh\»\Ò¢º\È/æ¶°',_binary '•π\’^f\Û\Ò¢º\È/æ¶°');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `useremail` varchar(50) NOT NULL,
  `userpassword` varbinary(255) DEFAULT NULL,
  `useraddress` text,
  `usergender` enum('male','female','others') DEFAULT NULL,
  `userphone` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'æòék¥\Ò¢º\È/æ¶°','hemanth','pailahemanth98@gmail.com',_binary '$2b$12$h/I5a8Adkh8IytHQNusO.OioCCXC02KagN0BtHCfQjm.FxmA1.Gry','145-85','male','1234567890'),(_binary '•π\’^f\Û\Ò¢º\È/æ¶°','Aravind','mgvsaravind@gmail.com',_binary '$2b$12$wl4c2VkVcaQkJyQGwLoTP.8G3cC/3ht9jdIMesNXNtF4sJtGFlr92','11-42-73','male','6303363822'),(_binary '´˙≈Øb˝Òæ§º\È/æ¶°','ARAVIND','aravindmamidi7755@gmail.com',_binary '$2b$12$7lMhcGLCWv5dx5ev2BhGLeUtFFcDdbKyVgrDAUytirft3F6QZLFxS','Vijayawada','male','6303363822');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-22 12:11:18
