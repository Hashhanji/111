-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pp11_v30
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `app_role`
--

DROP TABLE IF EXISTS `app_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `app_role` (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_role`
--

LOCK TABLES `app_role` WRITE;
/*!40000 ALTER TABLE `app_role` DISABLE KEYS */;
INSERT INTO `app_role` VALUES (1,'Клиент'),(4,'╨Р╨┤╨╝╨╕╨╜╨╕╤Б╤В╤А╨░╤В╨╛╤А'),(2,'╨Ъ╨╗╨╕╨╡╨╜╤В'),(3,'╨Ь╨╡╨╜╨╡╨┤╨╢╨╡╤А');
/*!40000 ALTER TABLE `app_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `catalog`
--

DROP TABLE IF EXISTS `catalog`;
/*!50001 DROP VIEW IF EXISTS `catalog`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `catalog` AS SELECT
 1 AS `item_id`,
  1 AS `name`,
  1 AS `category`,
  1 AS `subcategory`,
  1 AS `manufacturer`,
  1 AS `size`,
  1 AS `available`,
  1 AS `price`,
  1 AS `image_path` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `category` (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL CHECK (trim(`name`) <> ''),
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Бандажи'),(2,'Наколенники');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customer` (
  `customer_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `login` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `patronymic` varchar(80) NOT NULL DEFAULT '',
  `role_id` bigint(20) NOT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `login` (`login`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `app_role` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'buyer','Петрова','Анна','Сергеевна',1),(2,'client','Иванов','Иван','Иванович',1),(4,'pp_client','╨г╤З╨╡╨▒╨╜╤Л╨╣','╨Ъ╨╗╨╕╨╡╨╜╤В','',2),(5,'pp_manager','╨г╤З╨╡╨▒╨╜╤Л╨╣','╨Ь╨╡╨╜╨╡╨┤╨╢╨╡╤А','',3),(6,'pp_admin','╨г╤З╨╡╨▒╨╜╤Л╨╣','╨Р╨┤╨╝╨╕╨╜╨╕╤Б╤В╤А╨░╤В╨╛╤А','',4);
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturer`
--

DROP TABLE IF EXISTS `manufacturer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manufacturer` (
  `manufacturer_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  PRIMARY KEY (`manufacturer_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturer`
--

LOCK TABLES `manufacturer` WRITE;
/*!40000 ALTER TABLE `manufacturer` DISABLE KEYS */;
INSERT INTO `manufacturer` VALUES (1,'Учебная фабрика');
/*!40000 ALTER TABLE `manufacturer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_line`
--

DROP TABLE IF EXISTS `order_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_line` (
  `order_id` bigint(20) NOT NULL,
  `item_id` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL CHECK (`quantity` > 0),
  `unit_price` decimal(12,2) NOT NULL CHECK (`unit_price` > 0),
  PRIMARY KEY (`order_id`,`item_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `order_line_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `sales_order` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `order_line_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `stock_item` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_line`
--

LOCK TABLES `order_line` WRITE;
/*!40000 ALTER TABLE `order_line` DISABLE KEYS */;
INSERT INTO `order_line` VALUES (1,2,1,130.00);
/*!40000 ALTER TABLE `order_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `order_totals`
--

DROP TABLE IF EXISTS `order_totals`;
/*!50001 DROP VIEW IF EXISTS `order_totals`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `order_totals` AS SELECT
 1 AS `order_id`,
  1 AS `ordered_at`,
  1 AS `customer`,
  1 AS `total` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product` (
  `product_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `subcategory_id` bigint(20) NOT NULL,
  `manufacturer_id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `image_path` varchar(255) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `composition` text NOT NULL,
  `price` decimal(12,2) NOT NULL CHECK (`price` > 0),
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `name` (`name`,`manufacturer_id`),
  KEY `subcategory_id` (`subcategory_id`),
  KEY `manufacturer_id` (`manufacturer_id`),
  CONSTRAINT `product_ibfk_1` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategory` (`subcategory_id`),
  CONSTRAINT `product_ibfk_2` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturer` (`manufacturer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,2,1,'Наколенники волейбольные','','Водостойкий материал, модель для ежедневного использования.','Текстиль и полимер',130.00),(2,2,1,'Наколенники волейбольные — облегчённая модель','','Водостойкий материал, модель для ежедневного использования.','Текстиль и полимер',39.00),(3,2,1,'Наколенники волейбольные — резервная модель','','Базовая модель для регулярного использования.','Текстиль и полимер',80.00),(4,1,1,'Бандаж тренировочный','','Базовая модель для регулярного использования.','Текстиль и полимер',50.00),(5,1,1,'Бандаж тренировочный — усиленная модель','','Базовая модель для регулярного использования.','Текстиль и полимер',250.00);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_order`
--

DROP TABLE IF EXISTS `sales_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sales_order` (
  `order_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) NOT NULL,
  `ordered_at` datetime NOT NULL DEFAULT current_timestamp(),
  `request_key` char(36) DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `ux_order_request` (`request_key`),
  KEY `ix_order_customer_date` (`customer_id`,`ordered_at`),
  CONSTRAINT `sales_order_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_order`
--

LOCK TABLES `sales_order` WRITE;
/*!40000 ALTER TABLE `sales_order` DISABLE KEYS */;
INSERT INTO `sales_order` VALUES (1,2,'2026-09-01 10:00:00',NULL,NULL);
/*!40000 ALTER TABLE `sales_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `size`
--

DROP TABLE IF EXISTS `size`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `size` (
  `size_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `label` varchar(30) NOT NULL,
  PRIMARY KEY (`size_id`),
  UNIQUE KEY `label` (`label`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `size`
--

LOCK TABLES `size` WRITE;
/*!40000 ALTER TABLE `size` DISABLE KEYS */;
INSERT INTO `size` VALUES (1,'L'),(2,'S');
/*!40000 ALTER TABLE `size` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_orders`
--

DROP TABLE IF EXISTS `stg_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stg_orders` (
  `order_id` text DEFAULT NULL,
  `ordered_at` text DEFAULT NULL,
  `full_name` text DEFAULT NULL,
  `category` text DEFAULT NULL,
  `name` text DEFAULT NULL,
  `manufacturer` text DEFAULT NULL,
  `size` text DEFAULT NULL,
  `quantity` text DEFAULT NULL,
  `unit_price` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_orders`
--

LOCK TABLES `stg_orders` WRITE;
/*!40000 ALTER TABLE `stg_orders` DISABLE KEYS */;
INSERT INTO `stg_orders` VALUES ('1','2026-09-01 10:00:00','Иванов Иван Иванович','Наколенники','Наколенники волейбольные','Учебная фабрика','S','1','130');
/*!40000 ALTER TABLE `stg_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_products`
--

DROP TABLE IF EXISTS `stg_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stg_products` (
  `category` text DEFAULT NULL,
  `subcategory` text DEFAULT NULL,
  `image_path` text DEFAULT NULL,
  `name` text DEFAULT NULL,
  `manufacturer` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `composition` text DEFAULT NULL,
  `price` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_products`
--

LOCK TABLES `stg_products` WRITE;
/*!40000 ALTER TABLE `stg_products` DISABLE KEYS */;
INSERT INTO `stg_products` VALUES ('Наколенники','Основной ассортимент','','Наколенники волейбольные','Учебная фабрика','Водостойкий материал, модель для ежедневного использования.','Текстиль и полимер','130'),('Наколенники','Основной ассортимент','','Наколенники тренировочные','Учебная фабрика','Базовая модель для регулярного использования.','Текстиль и полимер','50'),('Бандажи','Основной ассортимент','','Наколенники волейбольные — облегчённая модель','Учебная фабрика','Водостойкий материал, модель для ежедневного использования.','Текстиль и полимер','39'),('Бандажи','Основной ассортимент','','Наколенники тренировочные — усиленная модель','Учебная фабрика','Базовая модель для регулярного использования.','Текстиль и полимер','250'),('Наколенники','Основной ассортимент','','Наколенники волейбольные — резервная модель','Учебная фабрика','Базовая модель для регулярного использования.','Текстиль и полимер','80');
/*!40000 ALTER TABLE `stg_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_sizes`
--

DROP TABLE IF EXISTS `stg_sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stg_sizes` (
  `label` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_sizes`
--

LOCK TABLES `stg_sizes` WRITE;
/*!40000 ALTER TABLE `stg_sizes` DISABLE KEYS */;
INSERT INTO `stg_sizes` VALUES ('L'),('S');
/*!40000 ALTER TABLE `stg_sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_stock`
--

DROP TABLE IF EXISTS `stg_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stg_stock` (
  `name` text DEFAULT NULL,
  `manufacturer` text DEFAULT NULL,
  `size` text DEFAULT NULL,
  `available` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_stock`
--

LOCK TABLES `stg_stock` WRITE;
/*!40000 ALTER TABLE `stg_stock` DISABLE KEYS */;
INSERT INTO `stg_stock` VALUES ('Наколенники волейбольные','Учебная фабрика','S','5'),('Наколенники волейбольные','Учебная фабрика','L','3'),('Наколенники тренировочные','Учебная фабрика','S','2'),('Наколенники тренировочные','Учебная фабрика','L','1'),('Наколенники волейбольные — облегчённая модель','Учебная фабрика','S','2'),('Наколенники волейбольные — облегчённая модель','Учебная фабрика','L','1'),('Наколенники тренировочные — усиленная модель','Учебная фабрика','S','2'),('Наколенники тренировочные — усиленная модель','Учебная фабрика','L','1'),('Наколенники волейбольные — резервная модель','Учебная фабрика','S','2'),('Наколенники волейбольные — резервная модель','Учебная фабрика','L','0');
/*!40000 ALTER TABLE `stg_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_users`
--

DROP TABLE IF EXISTS `stg_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stg_users` (
  `last_name` text DEFAULT NULL,
  `first_name` text DEFAULT NULL,
  `patronymic` text DEFAULT NULL,
  `login` text DEFAULT NULL,
  `role` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_users`
--

LOCK TABLES `stg_users` WRITE;
/*!40000 ALTER TABLE `stg_users` DISABLE KEYS */;
INSERT INTO `stg_users` VALUES ('Иванов','Иван','Иванович','client','Клиент'),('Петрова','Анна','Сергеевна','buyer','Клиент');
/*!40000 ALTER TABLE `stg_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_item`
--

DROP TABLE IF EXISTS `stock_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stock_item` (
  `item_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) NOT NULL,
  `size_id` bigint(20) NOT NULL,
  `available` int(11) NOT NULL CHECK (`available` >= 0),
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `product_id` (`product_id`,`size_id`),
  KEY `size_id` (`size_id`),
  CONSTRAINT `stock_item_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `stock_item_ibfk_2` FOREIGN KEY (`size_id`) REFERENCES `size` (`size_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_item`
--

LOCK TABLES `stock_item` WRITE;
/*!40000 ALTER TABLE `stock_item` DISABLE KEYS */;
INSERT INTO `stock_item` VALUES (1,1,1,3),(2,1,2,5),(3,2,1,1),(4,2,2,2),(5,3,1,0),(6,3,2,2),(7,4,1,1),(8,4,2,2),(9,5,1,1),(10,5,2,2);
/*!40000 ALTER TABLE `stock_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategory`
--

DROP TABLE IF EXISTS `subcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcategory` (
  `subcategory_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `category_id` bigint(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  PRIMARY KEY (`subcategory_id`),
  UNIQUE KEY `category_id` (`category_id`,`name`),
  CONSTRAINT `subcategory_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategory`
--

LOCK TABLES `subcategory` WRITE;
/*!40000 ALTER TABLE `subcategory` DISABLE KEYS */;
INSERT INTO `subcategory` VALUES (1,1,'Основной ассортимент'),(2,2,'Основной ассортимент');
/*!40000 ALTER TABLE `subcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'pp11_v30'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `pp_price` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `pp_price`(p_product BIGINT,p_date DATE) RETURNS decimal(12,2)
    READS SQL DATA
BEGIN
 DECLARE v_start DATE;
 DECLARE v_price DECIMAL(12,2);
 SET v_start=DATE_SUB(p_date,INTERVAL DAYOFMONTH(p_date)-1 DAY);
 SELECT p.price * IF(EXISTS(
  SELECT 1 FROM order_line l JOIN stock_item s USING(item_id)
  JOIN sales_order o USING(order_id)
  WHERE s.product_id=p.product_id
   AND o.ordered_at>=DATE_SUB(v_start,INTERVAL 1 MONTH)
   AND o.ordered_at<v_start
 ),1,0.75) INTO v_price FROM product p WHERE p.product_id=p_product;
 RETURN ROUND(v_price,2);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `pp_role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `pp_role`(p_actor bigint) RETURNS varchar(20) CHARSET utf8mb4 COLLATE utf8mb4_bin
    READS SQL DATA
begin
  declare v_role varchar(20); declare v_account varchar(80);
  select case hex(r.name)
    when 'D090D0B4D0BCD0B8D0BDD0B8D181D182D180D0B0D182D0BED180' then 'admin'
    when 'D09CD0B5D0BDD0B5D0B4D0B6D0B5D180' then 'manager'
    else 'client'
  end into v_role from customer c join app_role r using(role_id) where c.customer_id=p_actor;
  set v_account=substring_index(user(),'@',1);
  if v_role is null or (v_account<>'root' and (v_account not like 'pp11\_%' or substring_index(v_account,'_',-1)<>v_role)) then
    signal sqlstate '45000' set message_text='ROLE_DENIED';
  end if;
  return v_role;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `place_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `place_order`(IN p_customer BIGINT,IN p_lines LONGTEXT)
BEGIN
 DECLARE v_order BIGINT;
 DECLARE v_item BIGINT;
 DECLARE v_quantity INT;
 DECLARE v_available INT;
 DECLARE v_price DECIMAL(12,2);
 DECLARE v_index INT DEFAULT 0;
 DECLARE v_count INT;
 DECLARE v_done INT DEFAULT 0;
 DECLARE v_id_text TEXT;
 DECLARE v_qty_text TEXT;
 DECLARE cur CURSOR FOR SELECT item_id,quantity FROM request_lines ORDER BY item_id;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done=1;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN
  ROLLBACK;
  DROP TEMPORARY TABLE IF EXISTS request_lines;
  RESIGNAL;
 END;
 
 IF p_lines IS NULL OR JSON_VALID(p_lines)=0 THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid JSON';
 END IF;
 IF JSON_TYPE(p_lines)<>'ARRAY' OR JSON_LENGTH(p_lines)=0 THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Nonempty array required';
 END IF;
 DROP TEMPORARY TABLE IF EXISTS request_lines;
 CREATE TEMPORARY TABLE request_lines (
  item_id BIGINT PRIMARY KEY,quantity INT NOT NULL
 ) ENGINE=InnoDB;
 SET v_count=JSON_LENGTH(p_lines);
 WHILE v_index<v_count DO
  SET v_id_text=JSON_UNQUOTE(JSON_EXTRACT(p_lines,CONCAT('$[',v_index,'].item_id')));
  SET v_qty_text=JSON_UNQUOTE(JSON_EXTRACT(p_lines,CONCAT('$[',v_index,'].quantity')));
  IF v_id_text IS NULL OR v_qty_text IS NULL
   OR v_id_text NOT REGEXP '^[1-9][0-9]*$'
   OR v_qty_text NOT REGEXP '^[1-9][0-9]*$' THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Positive integer item and quantity required';
  END IF;
  INSERT INTO request_lines VALUES(CAST(v_id_text AS UNSIGNED),CAST(v_qty_text AS UNSIGNED))
  ON DUPLICATE KEY UPDATE quantity=quantity+VALUES(quantity);
  SET v_index=v_index+1;
 END WHILE;
 
 START TRANSACTION;
 INSERT INTO sales_order(customer_id) VALUES(p_customer);
 SET v_order=LAST_INSERT_ID();
 OPEN cur;
 read_loop: LOOP
  FETCH cur INTO v_item,v_quantity;
  IF v_done=1 THEN LEAVE read_loop; END IF;
  SET v_available=NULL;
  SELECT s.available,p.price INTO v_available,v_price
  FROM stock_item s JOIN product p USING(product_id)
  WHERE s.item_id=v_item FOR UPDATE;
  IF v_available IS NULL THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Unknown item';
  END IF;
  IF v_available<v_quantity THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Not enough stock';
  END IF;
  
  INSERT INTO order_line(order_id,item_id,quantity,unit_price)
  VALUES(v_order,v_item,v_quantity,v_price);
  UPDATE stock_item SET available=available-v_quantity WHERE item_id=v_item;
 END LOOP;
 CLOSE cur;
 COMMIT;
 DROP TEMPORARY TABLE request_lines;
 SELECT v_order AS created_order;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_catalog` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_catalog`(IN p_date DATE)
BEGIN
 SELECT p.product_id,p.name,c.category_id,c.name AS category,
  m.name AS manufacturer,p.composition,p.description,p.image_path,
  p.price,pp_price(p.product_id,p_date) AS final_price,
  COALESCE(SUM(s.available),0) AS available
 FROM product p JOIN subcategory sc USING(subcategory_id)
 JOIN category c USING(category_id) JOIN manufacturer m USING(manufacturer_id)
 LEFT JOIN stock_item s USING(product_id)
 GROUP BY p.product_id,p.name,c.category_id,c.name,m.name,p.composition,
  p.description,p.image_path,p.price ORDER BY p.product_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_checkout` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_checkout`(in p_actor bigint, in p_customer bigint, in p_lines json, in p_key varchar(64))
begin
  declare v_role varchar(20); declare v_order bigint; declare v_i int default 0; declare v_n int;
  declare v_item bigint; declare v_qty int; declare v_avail int; declare v_prod bigint; declare v_price decimal(12,2);
  declare exit handler for sqlexception begin rollback; resignal; end;
  set v_role = pp_role(p_actor);
  if v_role = 'client' and p_customer <> p_actor then signal sqlstate '45000' set message_text = 'ROLE_DENIED'; end if;
  if p_key is null or trim(p_key) = '' then signal sqlstate '45000' set message_text = 'INVALID_KEY'; end if;
  select order_id into v_order from sales_order where request_key = p_key limit 1;
  if v_order is not null then select v_order as created_order;
  else
    set v_n = json_length(p_lines);
    if v_n is null or v_n = 0 then signal sqlstate '45000' set message_text = 'EMPTY_CART'; end if;
    start transaction;
    insert into sales_order(customer_id, created_by, ordered_at, request_key) values (p_customer, p_actor, now(), p_key);
    set v_order = last_insert_id();
    while v_i < v_n do
      set v_item = json_extract(p_lines, concat('$[', v_i, '].item_id'));
      set v_qty = json_extract(p_lines, concat('$[', v_i, '].quantity'));
      if v_qty is null or v_qty <= 0 then signal sqlstate '45000' set message_text = 'INVALID_QTY'; end if;
      set v_avail = null;
      select available, product_id into v_avail, v_prod from stock_item where item_id = v_item for update;
      if v_avail is null then signal sqlstate '45000' set message_text = 'UNKNOWN_ITEM'; end if;
      if v_avail < v_qty then signal sqlstate '45000' set message_text = 'INSUFFICIENT_STOCK'; end if;
      set v_price = pp_price(v_prod, current_date());
      update stock_item set available = available - v_qty where item_id = v_item;
      insert into order_line(order_id, item_id, quantity, unit_price) values (v_order, v_item, v_qty, v_price);
      set v_i = v_i + 1;
    end while;
    commit;
    select v_order as created_order;
  end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_customers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_customers`(in p_actor bigint)
    READS SQL DATA
begin
  if pp_role(p_actor) not in ('manager','admin') then signal sqlstate '45000' set message_text='ROLE_DENIED'; end if;
  select customer_id, concat_ws(' ', last_name, first_name, patronymic) as fio, login from customer order by last_name, first_name, patronymic, customer_id;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_lines` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_lines`(IN p_actor BIGINT,IN p_order BIGINT)
BEGIN
 IF pp_role(p_actor) NOT IN ('manager','admin') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='ROLE_DENIED';
 END IF;
 SELECT l.item_id,CONCAT(p.name,' / ',m.name,' / ',z.label) AS position,
  l.quantity,l.unit_price,l.quantity*l.unit_price AS total
 FROM order_line l JOIN stock_item s USING(item_id) JOIN product p USING(product_id)
 JOIN manufacturer m USING(manufacturer_id) JOIN size z USING(size_id)
 WHERE l.order_id=p_order ORDER BY l.item_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_login` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_login`(IN p_login VARCHAR(80))
BEGIN
 SELECT c.customer_id,CONCAT_WS(' ',c.last_name,c.first_name,
  NULLIF(c.patronymic,'')) AS fio,
  CASE r.name WHEN 'Администратор' THEN 'admin'
   WHEN 'Менеджер' THEN 'manager' ELSE 'client' END AS role_name
 FROM customer c JOIN app_role r USING(role_id) WHERE c.login=p_login;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_orders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_orders`(IN p_actor BIGINT)
BEGIN
 IF pp_role(p_actor) NOT IN ('manager','admin') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='ROLE_DENIED';
 END IF;
 SELECT o.order_id,o.ordered_at,
  CONCAT_WS(' ',c.last_name,c.first_name,NULLIF(c.patronymic,'')) AS fio,
  COALESCE(SUM(l.quantity*l.unit_price),0) AS total
 FROM sales_order o JOIN customer c USING(customer_id)
 LEFT JOIN order_line l USING(order_id)
 GROUP BY o.order_id,o.ordered_at,c.last_name,c.first_name,c.patronymic
 ORDER BY o.ordered_at DESC,o.order_id DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pp_sizes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `pp_sizes`(IN p_product BIGINT)
BEGIN
 SELECT s.item_id,z.label,s.available FROM stock_item s JOIN size z USING(size_id)
 WHERE s.product_id=p_product ORDER BY z.size_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `catalog`
--

/*!50001 DROP VIEW IF EXISTS `catalog`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `catalog` AS select `i`.`item_id` AS `item_id`,`p`.`name` AS `name`,`c`.`name` AS `category`,`sc`.`name` AS `subcategory`,`m`.`name` AS `manufacturer`,`z`.`label` AS `size`,`i`.`available` AS `available`,`p`.`price` AS `price`,`p`.`image_path` AS `image_path` from (((((`stock_item` `i` join `product` `p` on(`i`.`product_id` = `p`.`product_id`)) join `subcategory` `sc` on(`p`.`subcategory_id` = `sc`.`subcategory_id`)) join `category` `c` on(`sc`.`category_id` = `c`.`category_id`)) join `manufacturer` `m` on(`p`.`manufacturer_id` = `m`.`manufacturer_id`)) join `size` `z` on(`i`.`size_id` = `z`.`size_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `order_totals`
--

/*!50001 DROP VIEW IF EXISTS `order_totals`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `order_totals` AS select `o`.`order_id` AS `order_id`,`o`.`ordered_at` AS `ordered_at`,concat_ws(' ',`c`.`last_name`,`c`.`first_name`,nullif(`c`.`patronymic`,'')) AS `customer`,cast(sum(`l`.`quantity` * `l`.`unit_price`) as decimal(14,2)) AS `total` from ((`sales_order` `o` join `customer` `c` on(`o`.`customer_id` = `c`.`customer_id`)) join `order_line` `l` on(`o`.`order_id` = `l`.`order_id`)) group by `o`.`order_id`,`o`.`ordered_at`,`c`.`customer_id`,`c`.`last_name`,`c`.`first_name`,`c`.`patronymic` */;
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

-- Dump completed on 2026-12-30 13:53:14
