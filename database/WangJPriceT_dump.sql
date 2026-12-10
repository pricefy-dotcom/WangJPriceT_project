-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: ecommerce_site
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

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
-- Current Database: `ecommerce_site`
--

/*!40000 DROP DATABASE IF EXISTS `ecommerce_site`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `ecommerce_site` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `ecommerce_site`;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(255) NOT NULL,
  `recipient_name` varchar(100) NOT NULL,
  `street_address` varchar(200) NOT NULL,
  `zip_code` char(5) NOT NULL,
  PRIMARY KEY (`address_id`),
  KEY `fk_address_user` (`user_email`),
  KEY `fk_address_zip` (`zip_code`),
  CONSTRAINT `fk_address_user` FOREIGN KEY (`user_email`) REFERENCES `app_user` (`email`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_address_zip` FOREIGN KEY (`zip_code`) REFERENCES `zip_code` (`zip_code`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'noah.martin401@example.com','Noah Martin','113 Beacon St','73301'),(2,'noah.martin401@example.com','Noah Martin','226 Maple Dr','03301'),(3,'ryan.garcia518@example.com','Ryan Garcia','633 Oak Ave','19103'),(4,'ryan.garcia518@example.com','Ryan Garcia','946 Oak Ave','19103'),(5,'emma.kim831@example.com','Emma Kim','566 Park Rd','98101'),(6,'emma.kim831@example.com','Emma Kim','22 Oak Ave','02139'),(7,'emma.kim831@example.com','Emma Kim','693 Beacon St','80202'),(8,'ava.young665@example.com','Ava Young','529 Oak Ave','30303'),(9,'ava.young665@example.com','Ava Young','717 Beacon St','01701'),(10,'zoe.adams851@example.com','Zoe Adams','11 Park Rd','94105'),(11,'zoe.adams851@example.com','Zoe Adams','368 Oak Ave','97201'),(12,'zoe.adams851@example.com','Zoe Adams','333 Pine St','02453'),(13,'emma.wilson657@example.com','Emma Wilson','762 Huntington Ave','19103'),(14,'emma.wilson657@example.com','Emma Wilson','854 Maple Dr','80202'),(15,'emma.wilson657@example.com','Emma Wilson','865 Washington St','98101'),(16,'mason.lee821@example.com','Mason Lee','293 Maple Dr','03101'),(17,'caleb.baker513@example.com','Caleb Baker','280 Beacon St','48226'),(18,'liam.davis636@example.com','Liam Davis','590 Oak Ave','94105'),(19,'liam.davis636@example.com','Liam Davis','773 Washington St','11201'),(20,'liam.davis636@example.com','Liam Davis','90 Park Rd','28202'),(21,'mason.nguyen46@example.com','Mason Nguyen','692 Pine St','30303'),(22,'mason.nguyen46@example.com','Mason Nguyen','341 Washington St','02116'),(23,'grace.lopez141@example.com','Grace Lopez','462 Huntington Ave','80202'),(24,'chloe.martin73@example.com','Chloe Martin','668 Washington St','94105'),(25,'chloe.martin73@example.com','Chloe Martin','552 Pine St','02116'),(26,'lucas.wilson805@example.com','Lucas Wilson','688 Elm St','55401'),(27,'ava.martin260@example.com','Ava Martin','728 Main St','10001'),(28,'ava.martin260@example.com','Ava Martin','306 Maple Dr','02116'),(29,'aria.lopez968@example.com','Aria Lopez','36 Elm St','02144'),(30,'aria.lopez968@example.com','Aria Lopez','838 Main St','04101'),(31,'emma.rivera602@example.com','Emma Rivera','187 Maple Dr','20001'),(32,'emma.rivera602@example.com','Emma Rivera','113 Maple Dr','03301'),(33,'emma.baker969@example.com','Emma Baker','569 Pine St','33101'),(34,'emma.baker969@example.com','Emma Baker','604 Huntington Ave','02139'),(35,'ethan.walker479@example.com','Ethan Walker','420 Beacon St','85004'),(36,'ethan.walker479@example.com','Ethan Walker','792 Huntington Ave','97201'),(37,'aria.chen872@example.com','Aria Chen','781 Boylston St','37203'),(38,'aria.chen872@example.com','Aria Chen','557 Oak Ave','60601'),(39,'leo.martin679@example.com','Leo Martin','517 Huntington Ave','80202'),(40,'leo.martin679@example.com','Leo Martin','321 Park Rd','11201'),(41,'olivia.scott623@example.com','Olivia Scott','246 Elm St','43215'),(42,'wei.martin553@example.com','Wei Martin','30 Park Rd','03301'),(43,'mason.smith892@example.com','Mason Smith','539 Oak Ave','28202'),(44,'mason.smith892@example.com','Mason Smith','677 Main St','02139'),(45,'emma.lee535@example.com','Emma Lee','183 Main St','06103'),(46,'emma.lee535@example.com','Emma Lee','968 Main St','02453'),(47,'ava.baker145@example.com','Ava Baker','388 Park Rd','48226'),(48,'mia.adams528@example.com','Mia Adams','415 Elm St','02144'),(49,'mia.adams528@example.com','Mia Adams','711 Boylston St','80202'),(50,'lucas.patel375@example.com','Lucas Patel','256 Washington St','80202'),(51,'lucas.patel375@example.com','Lucas Patel','262 Huntington Ave','11201'),(52,'olivia.nguyen192@example.com','Olivia Nguyen','122 Park Rd','90012'),(53,'olivia.nguyen192@example.com','Olivia Nguyen','189 Oak Ave','43215'),(54,'diego.clark350@example.com','Diego Clark','351 Beacon St','01701'),(55,'diego.clark350@example.com','Diego Clark','324 Huntington Ave','30303'),(56,'emma.wilson369@example.com','Emma Wilson','198 Maple Dr','01701'),(57,'zoe.scott373@example.com','Zoe Scott','746 Boylston St','04101'),(58,'zoe.scott373@example.com','Zoe Scott','818 Pine St','02453'),(59,'chloe.kim573@example.com','Chloe Kim','661 Maple Dr','94105'),(60,'mia.hall83@example.com','Mia Hall','930 Pine St','11201'),(61,'mia.hall83@example.com','Mia Hall','874 Oak Ave','03301'),(62,'nora.brown818@example.com','Nora Brown','798 Pine St','73301'),(63,'olivia.scott939@example.com','Olivia Scott','372 Huntington Ave','55401'),(64,'liam.baker480@example.com','Liam Baker','885 Main St','98101'),(65,'liam.baker480@example.com','Liam Baker','726 Park Rd','30303'),(66,'liam.patel310@example.com','Liam Patel','310 Main St','55401'),(67,'liam.patel310@example.com','Liam Patel','386 Beacon St','19103'),(68,'aria.nguyen897@example.com','Aria Nguyen','47 Main St','90012'),(69,'chloe.young837@example.com','Chloe Young','891 Main St','33101'),(70,'chloe.young837@example.com','Chloe Young','45 Park Rd','19103'),(71,'kenji.martin911@example.com','Kenji Martin','486 Pine St','02116'),(72,'kenji.martin911@example.com','Kenji Martin','611 Park Rd','80202'),(73,'kenji.martin911@example.com','Kenji Martin','458 Beacon St','98101'),(74,'zoe.young552@example.com','Zoe Young','310 Huntington Ave','60601'),(75,'chloe.smith644@example.com','Chloe Smith','971 Park Rd','85004'),(76,'chloe.smith644@example.com','Chloe Smith','227 Main St','19103'),(77,'lucas.scott368@example.com','Lucas Scott','129 Park Rd','37203'),(78,'nora.wilson302@example.com','Nora Wilson','238 Park Rd','02144'),(79,'jack.martin722@example.com','Jack Martin','182 Beacon St','11201'),(80,'jack.martin722@example.com','Jack Martin','382 Maple Dr','02903'),(81,'noah.chen373@example.com','Noah Chen','94 Huntington Ave','60601'),(82,'owen.nguyen839@example.com','Owen Nguyen','387 Maple Dr','80202'),(83,'owen.nguyen839@example.com','Owen Nguyen','928 Main St','03301'),(84,'owen.nguyen839@example.com','Owen Nguyen','894 Elm St','19103'),(85,'mason.young244@example.com','Mason Young','813 Huntington Ave','37203'),(86,'ethan.martin312@example.com','Ethan Martin','130 Elm St','43215'),(87,'ethan.martin312@example.com','Ethan Martin','740 Elm St','02144'),(88,'priya.davis585@example.com','Priya Davis','194 Beacon St','90012'),(89,'mason.kim513@example.com','Mason Kim','722 Pine St','02115'),(90,'mason.kim513@example.com','Mason Kim','458 Maple Dr','33101'),(91,'leo.kim129@example.com','Leo Kim','211 Huntington Ave','04101'),(92,'leo.kim129@example.com','Leo Kim','155 Beacon St','94105'),(93,'chloe.davis522@example.com','Chloe Davis','839 Park Rd','11201'),(94,'chloe.davis522@example.com','Chloe Davis','769 Boylston St','02453'),(95,'aria.rivera787@example.com','Aria Rivera','919 Boylston St','06103'),(96,'aria.rivera787@example.com','Aria Rivera','646 Beacon St','90012'),(97,'ethan.scott378@example.com','Ethan Scott','801 Huntington Ave','01701'),(98,'ethan.scott378@example.com','Ethan Scott','414 Boylston St','80202'),(99,'ethan.scott378@example.com','Ethan Scott','360 Washington St','37203'),(100,'aria.brown132@example.com','Aria Brown','403 Elm St','02903'),(101,'aria.brown132@example.com','Aria Brown','42 Park Rd','85004'),(102,'emma.lee95@example.com','Emma Lee','733 Elm St','03301'),(103,'emma.lee95@example.com','Emma Lee','846 Pine St','37203'),(104,'mason.martin804@example.com','Mason Martin','656 Oak Ave','02903'),(105,'leo.patel920@example.com','Leo Patel','552 Maple Dr','02453'),(106,'zoe.lee776@example.com','Zoe Lee','903 Park Rd','33101'),(107,'zoe.lee776@example.com','Zoe Lee','201 Oak Ave','97201'),(108,'ethan.rivera382@example.com','Ethan Rivera','135 Huntington Ave','90012'),(109,'ethan.rivera382@example.com','Ethan Rivera','302 Main St','33101'),(110,'ethan.nguyen432@example.com','Ethan Nguyen','34 Main St','20001'),(111,'ethan.nguyen432@example.com','Ethan Nguyen','334 Main St','19103'),(112,'grace.kim36@example.com','Grace Kim','966 Elm St','48226'),(113,'grace.kim36@example.com','Grace Kim','542 Washington St','73301'),(114,'wei.lopez808@example.com','Wei Lopez','523 Boylston St','03301'),(115,'chloe.chen599@example.com','Chloe Chen','759 Boylston St','02144'),(116,'liam.smith979@example.com','Liam Smith','771 Maple Dr','06103'),(117,'liam.smith979@example.com','Liam Smith','211 Maple Dr','73301'),(118,'kenji.hall302@example.com','Kenji Hall','791 Park Rd','06103'),(119,'ethan.smith224@example.com','Ethan Smith','520 Huntington Ave','02144'),(120,'ethan.smith224@example.com','Ethan Smith','713 Washington St','20001'),(121,'ethan.smith224@example.com','Ethan Smith','851 Elm St','19103'),(122,'lucas.adams87@example.com','Lucas Adams','711 Huntington Ave','85004'),(123,'lucas.adams87@example.com','Lucas Adams','263 Beacon St','19103'),(124,'lucas.adams87@example.com','Lucas Adams','146 Elm St','02144'),(125,'jack.brown44@example.com','Jack Brown','543 Huntington Ave','19103'),(126,'jack.brown44@example.com','Jack Brown','897 Beacon St','04101'),(127,'wei.garcia358@example.com','Wei Garcia','914 Beacon St','90012'),(128,'wei.garcia358@example.com','Wei Garcia','24 Main St','02115'),(129,'wei.garcia358@example.com','Wei Garcia','176 Boylston St','02115'),(130,'mason.walker622@example.com','Mason Walker','590 Boylston St','97201'),(131,'mason.walker622@example.com','Mason Walker','411 Huntington Ave','02903'),(132,'leo.smith943@example.com','Leo Smith','280 Maple Dr','60601'),(133,'leo.smith943@example.com','Leo Smith','805 Park Rd','02116'),(134,'olivia.brown249@example.com','Olivia Brown','258 Maple Dr','01701'),(135,'olivia.brown249@example.com','Olivia Brown','908 Maple Dr','02139'),(136,'olivia.brown249@example.com','Olivia Brown','968 Boylston St','10001'),(137,'olivia.brown546@example.com','Olivia Brown','804 Washington St','94105'),(138,'ryan.young348@example.com','Ryan Young','254 Park Rd','28202'),(139,'ryan.young348@example.com','Ryan Young','660 Beacon St','90012'),(140,'zoe.patel640@example.com','Zoe Patel','465 Oak Ave','33101'),(141,'zoe.patel640@example.com','Zoe Patel','228 Washington St','11201'),(142,'mia.scott959@example.com','Mia Scott','299 Main St','20001'),(143,'chloe.walker525@example.com','Chloe Walker','329 Elm St','90012'),(144,'chloe.walker525@example.com','Chloe Walker','53 Beacon St','02144'),(145,'sofia.smith369@example.com','Sofia Smith','594 Washington St','10001'),(146,'kenji.patel640@example.com','Kenji Patel','533 Boylston St','19103'),(147,'ryan.walker400@example.com','Ryan Walker','35 Washington St','19103'),(148,'mia.wilson757@example.com','Mia Wilson','664 Washington St','37203'),(149,'mia.wilson757@example.com','Mia Wilson','8 Maple Dr','55401'),(150,'emma.baker941@example.com','Emma Baker','378 Beacon St','60601'),(151,'emma.baker941@example.com','Emma Baker','604 Beacon St','60601'),(152,'emma.baker941@example.com','Emma Baker','981 Pine St','55401'),(153,'owen.chen394@example.com','Owen Chen','349 Washington St','10001'),(154,'sofia.baker849@example.com','Sofia Baker','394 Park Rd','43215'),(155,'ethan.wilson194@example.com','Ethan Wilson','742 Elm St','37203'),(156,'grace.rivera3@example.com','Grace Rivera','245 Boylston St','43215'),(157,'grace.rivera3@example.com','Grace Rivera','107 Maple Dr','02116'),(158,'mia.kim514@example.com','Mia Kim','470 Main St','02115'),(159,'liam.brown981@example.com','Liam Brown','578 Washington St','55401'),(160,'liam.brown981@example.com','Liam Brown','825 Maple Dr','02453'),(161,'emma.rivera740@example.com','Emma Rivera','55 Beacon St','20001'),(162,'emma.rivera740@example.com','Emma Rivera','796 Boylston St','60601'),(163,'grace.davis899@example.com','Grace Davis','620 Pine St','03101'),(164,'grace.davis899@example.com','Grace Davis','703 Beacon St','28202'),(165,'mason.martin53@example.com','Mason Martin','439 Pine St','20001'),(166,'mason.martin53@example.com','Mason Martin','571 Maple Dr','80202'),(167,'mason.martin53@example.com','Mason Martin','363 Boylston St','03301'),(168,'olivia.rivera94@example.com','Olivia Rivera','43 Maple Dr','01701'),(169,'owen.walker80@example.com','Owen Walker','869 Huntington Ave','37203'),(170,'owen.walker80@example.com','Owen Walker','536 Huntington Ave','03301'),(171,'aria.baker833@example.com','Aria Baker','897 Maple Dr','55401'),(172,'aria.baker833@example.com','Aria Baker','937 Pine St','94105'),(173,'amara.young823@example.com','Amara Young','545 Oak Ave','01701'),(174,'amara.young823@example.com','Amara Young','81 Huntington Ave','02903'),(175,'priya.chen330@example.com','Priya Chen','568 Huntington Ave','43215'),(176,'priya.chen330@example.com','Priya Chen','659 Huntington Ave','20001'),(177,'lucas.martin529@example.com','Lucas Martin','540 Elm St','90012'),(178,'nora.patel697@example.com','Nora Patel','806 Main St','19103'),(179,'nora.patel697@example.com','Nora Patel','493 Elm St','48226');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `position` varchar(50) NOT NULL DEFAULT 'Administrator',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES ('admin','scrypt:32768:8:1$u5Kta25JvvIDTVhG$5b805b323f6db313b1affbc6f8e48b5dae41a47266c44103b4e9c500f6bbcbed0a38e9d47551b9345883dc3c756e3e9a64d40bd84f192a22b95c7088c5367ee7','Demo Administrator','Administrator','2026-11-30 15:58:37'),('jwang','scrypt:32768:8:1$fnS4ha6gAVEaUWW1$c9471cd4773d30364eea3c754413dffe4c7e354185d1a069f6acb989e74ee8793fd7e5b7cca324388114f6aa01f9a5afb125f1778a2501bcb28b4f7729a4bfa7','Jingcheng Wang','Operations Manager','2026-11-30 15:58:37'),('tprice','scrypt:32768:8:1$aVoI7vbmdeOvKPhn$ac2ba8dd28fba1429b81e8a286dd742289aaec29fa11c4dec38d8874d9bac726d0404ddfb8dc831841c9ac4bf9174924d9ac36050f8cf17d523d42e6dd04442f','Tyler Price','Catalog Manager','2026-11-30 15:58:37');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `email` varchar(255) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`email`),
  UNIQUE KEY `username` (`username`),
  CONSTRAINT `chk_user_email` CHECK ((`email` like _latin1'%_@_%._%'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES ('amara.young823@example.com','amarayoung22','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-06-06 12:34:38'),('aria.baker833@example.com','ariabaker55','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-02-01 05:44:32'),('aria.brown132@example.com','ariabrown66','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-01-01 01:46:28'),('aria.chen872@example.com','ariachen49','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-07 04:12:58'),('aria.lopez968@example.com','arialopez87','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-01-31 15:46:31'),('aria.nguyen897@example.com','arianguyen32','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-29 02:42:23'),('aria.rivera787@example.com','ariarivera58','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-03-21 14:32:17'),('ava.baker145@example.com','avabaker22','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-15 03:17:36'),('ava.martin260@example.com','avamartin2','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-24 20:24:15'),('ava.young665@example.com','avayoung70','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-28 05:08:51'),('caleb.baker513@example.com','calebbaker85','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-26 20:39:07'),('chloe.chen599@example.com','chloechen2','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-03-08 17:06:34'),('chloe.davis522@example.com','chloedavis36','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-12-23 08:45:43'),('chloe.kim573@example.com','chloekim90','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-02 11:45:14'),('chloe.martin73@example.com','chloemartin73','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-09 17:16:57'),('chloe.smith644@example.com','chloesmith28','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-09-20 17:23:33'),('chloe.walker525@example.com','chloewalker7','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-01 22:54:01'),('chloe.young837@example.com','chloeyoung14','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-16 00:41:25'),('diego.clark350@example.com','diegoclark21','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-10-12 16:27:34'),('emma.baker941@example.com','emmabaker86','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-08-30 13:55:29'),('emma.baker969@example.com','emmabaker63','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-01-31 01:40:53'),('emma.kim831@example.com','emmakim93','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-21 01:42:10'),('emma.lee535@example.com','emmalee35','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-12-30 04:40:07'),('emma.lee95@example.com','emmalee55','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-09-19 03:13:39'),('emma.rivera602@example.com','emmarivera41','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-06-25 18:06:26'),('emma.rivera740@example.com','emmarivera31','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-02-27 12:31:26'),('emma.wilson369@example.com','emmawilson64','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-06-22 14:50:54'),('emma.wilson657@example.com','emmawilson75','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-08-25 02:50:54'),('ethan.martin312@example.com','ethanmartin79','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-09 03:07:54'),('ethan.nguyen432@example.com','ethannguyen78','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-12-11 00:05:02'),('ethan.rivera382@example.com','ethanrivera35','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-26 08:48:21'),('ethan.scott378@example.com','ethanscott43','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-11 00:52:43'),('ethan.smith224@example.com','ethansmith5','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-02-15 06:54:13'),('ethan.walker479@example.com','ethanwalker62','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-01-30 12:54:36'),('ethan.wilson194@example.com','ethanwilson57','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-18 15:24:13'),('grace.davis899@example.com','gracedavis62','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-14 01:37:16'),('grace.kim36@example.com','gracekim6','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-08-15 08:05:10'),('grace.lopez141@example.com','gracelopez83','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-31 21:55:00'),('grace.rivera3@example.com','gracerivera14','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-16 15:41:45'),('jack.brown44@example.com','jackbrown79','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-06 09:13:19'),('jack.martin722@example.com','jackmartin18','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-24 01:33:54'),('kenji.hall302@example.com','kenjihall2','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-13 22:54:27'),('kenji.martin911@example.com','kenjimartin28','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-23 23:33:01'),('kenji.patel640@example.com','kenjipatel28','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-14 00:14:48'),('leo.kim129@example.com','leokim86','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-25 18:18:21'),('leo.martin679@example.com','leomartin82','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-07 12:54:46'),('leo.patel920@example.com','leopatel32','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-17 21:58:49'),('leo.smith943@example.com','leosmith2','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-09-19 16:25:56'),('liam.baker480@example.com','liambaker10','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-07 22:55:31'),('liam.brown981@example.com','liambrown3','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-24 14:24:19'),('liam.davis636@example.com','liamdavis71','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-02 05:51:25'),('liam.patel310@example.com','liampatel89','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-02 16:34:50'),('liam.smith979@example.com','liamsmith94','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-23 07:46:17'),('lucas.adams87@example.com','lucasadams64','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-15 17:39:30'),('lucas.martin529@example.com','lucasmartin41','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-09-27 11:48:05'),('lucas.patel375@example.com','lucaspatel53','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-28 05:38:59'),('lucas.scott368@example.com','lucasscott28','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-01-08 22:48:36'),('lucas.wilson805@example.com','lucaswilson44','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-16 06:57:36'),('mason.kim513@example.com','masonkim47','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-12-07 06:42:48'),('mason.lee821@example.com','masonlee63','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-13 09:14:32'),('mason.martin53@example.com','masonmartin74','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-09-19 10:12:47'),('mason.martin804@example.com','masonmartin85','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-06-22 17:22:00'),('mason.nguyen46@example.com','masonnguyen76','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-26 09:33:19'),('mason.smith892@example.com','masonsmith30','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-29 01:00:43'),('mason.walker622@example.com','masonwalker30','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-08 04:31:49'),('mason.young244@example.com','masonyoung54','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-05 07:11:38'),('mia.adams528@example.com','miaadams52','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-11 12:00:37'),('mia.hall83@example.com','miahall7','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-24 01:31:55'),('mia.kim514@example.com','miakim81','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-17 15:59:23'),('mia.scott959@example.com','miascott96','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-09-03 12:52:08'),('mia.wilson757@example.com','miawilson35','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-08-08 11:15:00'),('noah.chen373@example.com','noahchen62','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-16 11:15:43'),('noah.martin401@example.com','noahmartin91','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-08 14:30:57'),('nora.brown818@example.com','norabrown41','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-22 08:37:32'),('nora.patel697@example.com','norapatel76','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-28 17:19:18'),('nora.wilson302@example.com','norawilson96','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-10-18 05:19:25'),('olivia.brown249@example.com','oliviabrown78','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-18 15:43:27'),('olivia.brown546@example.com','oliviabrown48','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-10-02 17:12:44'),('olivia.nguyen192@example.com','olivianguyen9','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-05 12:32:45'),('olivia.rivera94@example.com','oliviarivera78','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-01 08:25:48'),('olivia.scott623@example.com','oliviascott49','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-08-21 08:28:04'),('olivia.scott939@example.com','oliviascott12','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-05-14 16:04:09'),('owen.chen394@example.com','owenchen82','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-17 21:40:46'),('owen.nguyen839@example.com','owennguyen64','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-19 02:58:00'),('owen.walker80@example.com','owenwalker45','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-16 21:34:42'),('priya.chen330@example.com','priyachen15','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-07-25 23:25:32'),('priya.davis585@example.com','priyadavis79','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-11-22 20:49:55'),('ryan.garcia518@example.com','ryangarcia55','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-19 14:20:43'),('ryan.walker400@example.com','ryanwalker24','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-01-28 20:36:21'),('ryan.young348@example.com','ryanyoung5','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-14 02:28:36'),('sofia.baker849@example.com','sofiabaker87','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-21 15:13:44'),('sofia.smith369@example.com','sofiasmith42','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-06-30 12:28:17'),('wei.garcia358@example.com','weigarcia13','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-30 09:09:26'),('wei.lopez808@example.com','weilopez86','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-02-21 23:38:18'),('wei.martin553@example.com','weimartin31','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-08-22 17:11:40'),('zoe.adams851@example.com','zoeadams51','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-08-19 06:20:09'),('zoe.lee776@example.com','zoelee33','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-04-20 11:41:09'),('zoe.patel640@example.com','zoepatel80','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-03-29 16:42:39'),('zoe.scott373@example.com','zoescott75','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2024-12-18 21:17:42'),('zoe.young552@example.com','zoeyoung81','scrypt:32768:8:1$I45WbzWmepkDyoz0$56fa7f8b2bdc1164f71367fa5879ba51a714d882c468019e812bdb74e01b4484c3ec86b594283d3c4dd10846c6447913598955dad9df331775fa4613fe1451df','2025-07-23 16:18:38');
/*!40000 ALTER TABLE `app_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_item`
--

DROP TABLE IF EXISTS `cart_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_item` (
  `cart_id` int NOT NULL,
  `listing_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`cart_id`,`listing_id`),
  KEY `fk_cartitem_listing` (`listing_id`),
  CONSTRAINT `fk_cartitem_cart` FOREIGN KEY (`cart_id`) REFERENCES `checkout_cart` (`cart_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cartitem_listing` FOREIGN KEY (`listing_id`) REFERENCES `store_inventory` (`listing_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_cart_qty` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_item`
--

LOCK TABLES `cart_item` WRITE;
/*!40000 ALTER TABLE `cart_item` DISABLE KEYS */;
INSERT INTO `cart_item` VALUES (1,8,3),(1,39,2),(1,52,1),(1,109,3),(2,38,3),(2,76,2),(2,116,2),(2,157,1),(3,25,2),(4,32,2),(4,162,3),(5,41,2),(5,68,3),(5,72,2),(5,117,1),(6,104,2),(7,116,2),(7,145,2),(7,149,1),(8,40,1),(8,79,1),(8,141,1),(8,147,3),(9,60,2),(9,71,1),(9,118,1),(10,1,3),(10,81,2),(10,127,3),(10,157,1),(11,123,2),(11,124,3),(12,85,3),(13,41,2),(14,46,2),(14,49,1),(14,124,3),(14,132,3),(15,113,1),(16,27,3),(16,31,3),(16,79,2),(16,111,1),(17,67,2),(18,20,3),(18,60,3),(18,110,2),(18,158,3),(19,15,2),(19,27,2),(19,33,2),(20,33,2),(20,81,2),(20,109,1),(21,24,3),(21,28,3),(21,70,2),(21,154,3),(22,77,1),(22,126,3),(22,157,2),(23,54,2),(23,77,1),(23,90,3),(24,71,1),(25,101,2),(25,144,3),(26,47,3),(26,48,3),(26,104,1),(26,133,1),(27,30,1),(27,41,2),(27,121,3),(28,10,2),(28,106,1),(28,143,1),(29,62,2),(29,147,3),(29,160,1),(30,7,3),(30,97,2),(30,140,1),(31,62,3),(31,108,3),(31,152,2),(32,140,1),(33,90,1),(34,13,3),(34,78,3),(34,95,3),(34,157,3),(35,6,1),(35,36,2),(35,153,2),(36,30,2),(36,81,1),(36,154,3),(37,1,1),(37,43,1),(37,80,1),(37,148,3),(38,47,2),(38,60,2),(38,154,1),(39,48,3),(39,55,2),(39,129,2),(40,43,2),(40,52,3),(40,95,3),(41,30,2),(41,45,3),(41,96,2),(41,97,1),(42,41,1),(42,127,1),(42,134,2),(42,144,1),(43,3,1),(43,77,3),(43,101,3),(44,65,3),(45,144,3),(45,154,2),(46,26,1),(46,77,3),(47,2,2),(47,52,3),(47,150,2),(48,38,1),(48,43,1),(48,69,3),(49,31,3),(49,90,2),(50,71,3),(50,101,1),(51,7,2),(51,34,3),(51,52,2),(51,110,3),(52,130,3),(53,36,3),(53,150,3),(54,5,2),(54,7,1),(54,13,1),(54,158,1),(55,140,3);
/*!40000 ALTER TABLE `cart_item` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_cart_item_after_insert` AFTER INSERT ON `cart_item` FOR EACH ROW BEGIN
    UPDATE checkout_cart SET updated_at = NOW() WHERE cart_id = NEW.cart_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_cart_item_after_update` AFTER UPDATE ON `cart_item` FOR EACH ROW BEGIN
    UPDATE checkout_cart SET updated_at = NOW() WHERE cart_id = NEW.cart_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `checkout_cart`
--

DROP TABLE IF EXISTS `checkout_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checkout_cart` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`),
  UNIQUE KEY `user_email` (`user_email`),
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_email`) REFERENCES `app_user` (`email`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checkout_cart`
--

LOCK TABLES `checkout_cart` WRITE;
/*!40000 ALTER TABLE `checkout_cart` DISABLE KEYS */;
INSERT INTO `checkout_cart` VALUES (1,'owen.nguyen839@example.com','2026-09-14 20:10:23','2026-11-30 15:58:37'),(2,'emma.rivera602@example.com','2026-10-09 20:13:53','2026-11-30 15:58:37'),(3,'lucas.scott368@example.com','2026-09-26 00:04:16','2026-11-30 15:58:37'),(4,'priya.chen330@example.com','2026-10-24 22:16:03','2026-11-30 15:58:37'),(5,'mason.walker622@example.com','2026-10-11 16:27:31','2026-11-30 15:58:37'),(6,'liam.baker480@example.com','2026-10-20 10:26:27','2026-11-30 15:58:37'),(7,'mia.scott959@example.com','2026-11-21 06:22:10','2026-11-30 15:58:37'),(8,'aria.baker833@example.com','2026-11-04 10:52:23','2026-11-30 15:58:37'),(9,'emma.wilson657@example.com','2026-10-14 20:39:38','2026-11-30 15:58:37'),(10,'chloe.walker525@example.com','2026-09-13 04:22:43','2026-11-30 15:58:37'),(11,'ethan.smith224@example.com','2026-11-10 16:28:55','2026-11-30 15:58:37'),(12,'mason.martin53@example.com','2026-11-05 12:28:13','2026-11-30 15:58:37'),(13,'ethan.rivera382@example.com','2026-10-26 22:59:48','2026-11-30 15:58:37'),(14,'priya.davis585@example.com','2026-09-12 10:31:04','2026-11-30 15:58:37'),(15,'wei.garcia358@example.com','2026-09-28 23:09:12','2026-11-30 15:58:37'),(16,'ethan.walker479@example.com','2026-09-25 06:35:10','2026-11-30 15:58:37'),(17,'leo.smith943@example.com','2026-10-06 13:11:04','2026-11-30 15:58:37'),(18,'lucas.wilson805@example.com','2026-10-02 17:37:58','2026-11-30 15:58:37'),(19,'grace.davis899@example.com','2026-10-09 23:57:16','2026-11-30 15:58:37'),(20,'ryan.walker400@example.com','2026-10-22 19:16:04','2026-11-30 15:58:37'),(21,'mia.adams528@example.com','2026-11-03 19:33:51','2026-11-30 15:58:37'),(22,'ava.martin260@example.com','2026-09-04 06:37:10','2026-11-30 15:58:37'),(23,'emma.baker969@example.com','2026-09-22 15:06:20','2026-11-30 15:58:37'),(24,'mason.nguyen46@example.com','2026-10-27 12:53:05','2026-11-30 15:58:37'),(25,'owen.walker80@example.com','2026-09-10 15:35:24','2026-11-30 15:58:37'),(26,'ryan.garcia518@example.com','2026-09-16 02:49:23','2026-11-30 15:58:37'),(27,'zoe.adams851@example.com','2026-11-15 18:12:14','2026-11-30 15:58:37'),(28,'chloe.chen599@example.com','2026-09-24 00:00:19','2026-11-30 15:58:37'),(29,'ethan.martin312@example.com','2026-10-26 23:47:52','2026-11-30 15:58:37'),(30,'leo.martin679@example.com','2026-11-25 23:07:50','2026-11-30 15:58:37'),(31,'emma.rivera740@example.com','2026-10-12 18:54:57','2026-11-30 15:58:37'),(32,'lucas.adams87@example.com','2026-10-06 18:32:43','2026-11-30 15:58:37'),(33,'liam.davis636@example.com','2026-10-16 14:20:33','2026-11-30 15:58:37'),(34,'noah.chen373@example.com','2026-09-27 14:22:38','2026-11-30 15:58:37'),(35,'chloe.young837@example.com','2026-09-03 00:48:24','2026-11-30 15:58:37'),(36,'grace.rivera3@example.com','2026-09-06 03:08:45','2026-11-30 15:58:37'),(37,'ethan.scott378@example.com','2026-10-25 10:32:59','2026-11-30 15:58:37'),(38,'mason.kim513@example.com','2026-11-23 19:36:13','2026-11-30 15:58:37'),(39,'lucas.martin529@example.com','2026-10-08 23:03:18','2026-11-30 15:58:37'),(40,'wei.lopez808@example.com','2026-10-20 23:16:41','2026-11-30 15:58:37'),(41,'aria.nguyen897@example.com','2026-11-28 14:59:30','2026-11-30 15:58:37'),(42,'emma.lee535@example.com','2026-11-29 04:26:56','2026-11-30 15:58:37'),(43,'grace.kim36@example.com','2026-11-22 01:18:55','2026-11-30 15:58:37'),(44,'aria.brown132@example.com','2026-09-16 17:14:55','2026-11-30 15:58:37'),(45,'grace.lopez141@example.com','2026-10-04 07:18:08','2026-11-30 15:58:37'),(46,'wei.martin553@example.com','2026-10-05 01:49:56','2026-11-30 15:58:37'),(47,'chloe.davis522@example.com','2026-10-13 23:09:21','2026-11-30 15:58:37'),(48,'zoe.young552@example.com','2026-09-20 07:29:35','2026-11-30 15:58:37'),(49,'olivia.nguyen192@example.com','2026-11-18 07:52:21','2026-11-30 15:58:37'),(50,'leo.patel920@example.com','2026-09-14 02:52:28','2026-11-30 15:58:37'),(51,'mason.lee821@example.com','2026-11-14 08:49:28','2026-11-30 15:58:37'),(52,'mia.kim514@example.com','2026-11-18 19:45:45','2026-11-30 15:58:37'),(53,'olivia.scott939@example.com','2026-11-11 06:52:15','2026-11-30 15:58:37'),(54,'kenji.hall302@example.com','2026-10-18 02:06:08','2026-11-30 15:58:37'),(55,'emma.baker941@example.com','2026-10-16 03:39:18','2026-11-30 15:58:37');
/*!40000 ALTER TABLE `checkout_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery`
--

DROP TABLE IF EXISTS `delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery` (
  `delivery_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int NOT NULL,
  `carrier` varchar(50) NOT NULL,
  `tracking_number` varchar(50) DEFAULT NULL,
  `delivery_status` enum('pending','shipped','delivered') NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`delivery_id`),
  UNIQUE KEY `sale_id` (`sale_id`),
  UNIQUE KEY `tracking_number` (`tracking_number`),
  CONSTRAINT `fk_delivery_sale` FOREIGN KEY (`sale_id`) REFERENCES `sale` (`sale_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_delivery_tracking` CHECK (((`delivery_status` = _latin1'pending') or (`tracking_number` is not null)))
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery`
--

LOCK TABLES `delivery` WRITE;
/*!40000 ALTER TABLE `delivery` DISABLE KEYS */;
INSERT INTO `delivery` VALUES (1,1,'DHL','TRK100001','delivered'),(2,2,'FedEx','TRK100002','delivered'),(3,3,'UPS','TRK100003','delivered'),(4,4,'UPS','TRK100004','delivered'),(5,5,'UPS','TRK100005','delivered'),(6,6,'USPS','TRK100006','delivered'),(7,7,'DHL','TRK100007','delivered'),(8,9,'USPS','TRK100008','delivered'),(9,10,'DHL',NULL,'pending'),(10,12,'FedEx','TRK100009','delivered'),(11,13,'FedEx','TRK100010','delivered'),(12,14,'UPS','TRK100011','delivered'),(13,16,'DHL','TRK100012','delivered'),(14,17,'UPS','TRK100013','delivered'),(15,19,'UPS','TRK100014','delivered'),(16,21,'USPS','TRK100015','shipped'),(17,22,'FedEx','TRK100016','delivered'),(18,23,'DHL','TRK100017','delivered'),(19,24,'DHL','TRK100018','delivered'),(20,25,'DHL','TRK100019','delivered'),(21,26,'FedEx','TRK100020','delivered'),(22,27,'USPS','TRK100021','delivered'),(23,28,'UPS','TRK100022','delivered'),(24,31,'USPS','TRK100023','delivered'),(25,32,'UPS','TRK100024','delivered'),(26,33,'FedEx','TRK100025','shipped'),(27,34,'USPS','TRK100026','delivered'),(28,35,'DHL',NULL,'pending'),(29,36,'FedEx','TRK100027','delivered'),(30,38,'USPS','TRK100028','delivered'),(31,39,'FedEx',NULL,'pending'),(32,40,'UPS','TRK100029','delivered'),(33,41,'DHL','TRK100030','delivered'),(34,42,'UPS','TRK100031','delivered'),(35,44,'UPS','TRK100032','delivered'),(36,45,'UPS','TRK100033','delivered'),(37,46,'DHL','TRK100034','delivered'),(38,47,'FedEx','TRK100035','delivered'),(39,48,'UPS','TRK100036','delivered'),(40,49,'DHL','TRK100037','delivered'),(41,51,'USPS','TRK100038','delivered'),(42,52,'UPS','TRK100039','delivered'),(43,54,'FedEx','TRK100040','delivered'),(44,55,'FedEx','TRK100041','delivered'),(45,56,'UPS','TRK100042','delivered'),(46,57,'UPS','TRK100043','delivered'),(47,58,'DHL','TRK100044','delivered'),(48,59,'UPS','TRK100045','delivered'),(49,60,'DHL','TRK100046','delivered'),(50,61,'USPS','TRK100047','delivered'),(51,62,'USPS','TRK100048','delivered'),(52,63,'DHL','TRK100049','delivered'),(53,64,'FedEx','TRK100050','delivered'),(54,65,'UPS','TRK100051','delivered'),(55,67,'FedEx','TRK100052','delivered'),(56,68,'USPS','TRK100053','delivered'),(57,69,'UPS','TRK100054','delivered'),(58,70,'UPS','TRK100055','delivered'),(59,71,'DHL','TRK100056','delivered'),(60,72,'FedEx','TRK100057','delivered'),(61,73,'FedEx','TRK100058','delivered'),(62,74,'USPS','TRK100059','delivered'),(63,75,'FedEx',NULL,'pending'),(64,77,'UPS','TRK100060','delivered'),(65,78,'USPS','TRK100061','delivered'),(66,79,'FedEx','TRK100062','delivered'),(67,80,'USPS','TRK100063','delivered'),(68,81,'UPS','TRK100064','shipped'),(69,83,'USPS','TRK100065','delivered'),(70,84,'UPS','TRK100066','delivered'),(71,85,'UPS','TRK100067','shipped'),(72,86,'DHL','TRK100068','delivered'),(73,88,'UPS','TRK100069','delivered'),(74,89,'FedEx','TRK100070','delivered'),(75,90,'FedEx','TRK100071','delivered'),(76,91,'UPS','TRK100072','delivered'),(77,92,'UPS','TRK100073','delivered'),(78,93,'DHL','TRK100074','delivered'),(79,94,'UPS','TRK100075','delivered'),(80,95,'DHL','TRK100076','delivered'),(81,96,'USPS','TRK100077','delivered'),(82,97,'FedEx','TRK100078','delivered'),(83,98,'FedEx','TRK100079','delivered'),(84,99,'FedEx','TRK100080','delivered'),(85,100,'USPS','TRK100081','delivered'),(86,101,'UPS','TRK100082','delivered'),(87,102,'UPS','TRK100083','delivered'),(88,103,'UPS','TRK100084','delivered'),(89,104,'USPS','TRK100085','delivered'),(90,105,'FedEx','TRK100086','delivered'),(91,106,'DHL','TRK100087','delivered'),(92,107,'USPS','TRK100088','delivered'),(93,108,'DHL','TRK100089','delivered'),(94,109,'UPS','TRK100090','delivered'),(95,110,'USPS','TRK100091','delivered'),(96,112,'DHL','TRK100092','shipped'),(97,114,'DHL','TRK100093','delivered'),(98,115,'DHL','TRK100094','shipped'),(99,116,'UPS','TRK100095','delivered'),(100,117,'FedEx','TRK100096','delivered'),(101,119,'UPS','TRK100097','delivered'),(102,120,'USPS',NULL,'pending'),(103,121,'USPS','TRK100098','delivered'),(104,122,'UPS',NULL,'pending'),(105,123,'FedEx','TRK100099','delivered'),(106,125,'UPS','TRK100100','delivered'),(107,126,'UPS','TRK100101','delivered'),(108,128,'FedEx','TRK100102','delivered'),(109,130,'USPS','TRK100103','delivered'),(110,131,'UPS','TRK100104','delivered'),(111,132,'DHL',NULL,'pending'),(112,134,'FedEx','TRK100105','delivered'),(113,135,'UPS','TRK100106','delivered'),(114,136,'DHL','TRK100107','delivered'),(115,138,'UPS','TRK100108','delivered'),(116,139,'UPS','TRK100109','delivered'),(117,140,'USPS','TRK100110','delivered'),(118,141,'UPS','TRK100111','delivered'),(119,142,'USPS','TRK100112','delivered'),(120,143,'USPS','TRK100113','delivered'),(121,144,'USPS','TRK100114','delivered'),(122,145,'DHL','TRK100115','shipped'),(123,146,'DHL','TRK100116','delivered'),(124,150,'USPS','TRK100117','delivered');
/*!40000 ALTER TABLE `delivery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_status` enum('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
  `paid_at` datetime DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `sale_id` (`sale_id`),
  CONSTRAINT `fk_payment_sale` FOREIGN KEY (`sale_id`) REFERENCES `sale` (`sale_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_payment_amount` CHECK ((`amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,54.06,'completed','2026-11-10 05:43:35'),(2,2,217.35,'completed','2026-01-13 23:37:17'),(3,3,239.46,'completed','2026-06-18 10:34:53'),(4,4,717.96,'completed','2026-01-23 00:20:00'),(5,5,867.59,'completed','2026-02-20 02:10:45'),(6,6,248.23,'completed','2026-07-06 09:03:44'),(7,7,205.65,'completed','2026-05-20 06:49:14'),(8,8,463.45,'failed','2026-05-22 18:29:59'),(9,9,136.96,'completed','2026-02-05 11:20:57'),(10,10,46.30,'pending',NULL),(11,11,420.26,'refunded','2026-06-26 06:24:27'),(12,12,142.58,'completed','2025-12-07 01:51:24'),(13,13,672.16,'completed','2026-01-03 23:25:20'),(14,14,119.70,'completed','2026-08-07 14:44:02'),(15,15,234.15,'failed','2026-01-10 22:30:57'),(16,16,225.84,'completed','2026-03-10 12:39:25'),(17,17,631.31,'completed','2025-12-15 20:46:53'),(18,18,195.72,'refunded','2026-06-06 00:39:39'),(19,19,172.96,'completed','2026-07-09 05:41:23'),(20,20,493.55,'refunded','2026-01-03 00:20:09'),(21,21,426.11,'completed','2026-11-24 01:53:23'),(22,22,313.25,'completed','2026-06-15 01:41:50'),(23,23,940.00,'completed','2026-08-26 18:23:41'),(24,24,530.83,'completed','2026-11-15 08:04:59'),(25,25,453.58,'completed','2026-03-18 11:51:11'),(26,26,410.40,'completed','2026-01-29 17:26:12'),(27,27,109.28,'completed','2026-04-04 20:11:35'),(28,28,573.26,'completed','2025-12-13 20:07:03'),(29,29,247.71,'refunded','2026-06-28 01:32:43'),(30,30,441.48,'refunded','2026-06-01 16:20:37'),(31,31,74.54,'completed','2026-10-26 23:22:41'),(32,32,460.43,'completed','2026-06-04 01:19:48'),(33,33,220.75,'completed','2026-11-24 15:04:29'),(34,34,332.59,'completed','2026-02-14 17:06:45'),(35,35,187.38,'pending',NULL),(36,36,591.25,'completed','2026-06-04 11:00:50'),(37,37,102.07,'pending',NULL),(38,38,104.46,'completed','2026-03-06 16:34:55'),(39,39,303.18,'pending',NULL),(40,40,554.63,'completed','2026-11-14 13:53:34'),(41,41,625.52,'completed','2026-03-03 16:34:13'),(42,42,474.35,'completed','2026-04-26 07:05:47'),(43,43,160.62,'refunded','2026-08-19 13:02:28'),(44,44,833.08,'completed','2026-08-17 08:55:00'),(45,45,515.94,'completed','2026-11-06 02:19:51'),(46,46,502.49,'completed','2026-07-27 09:41:48'),(47,47,471.72,'completed','2026-03-06 17:37:20'),(48,48,485.15,'completed','2026-03-22 18:15:15'),(49,49,440.22,'completed','2026-10-13 17:32:27'),(50,50,281.57,'refunded','2026-08-02 11:20:03'),(51,51,36.24,'completed','2026-11-17 23:54:26'),(52,52,376.16,'completed','2026-07-11 04:30:43'),(53,53,171.38,'refunded','2026-07-23 04:19:21'),(54,54,242.47,'completed','2026-01-25 19:46:01'),(55,55,334.69,'completed','2026-10-05 22:55:31'),(56,56,285.37,'completed','2026-11-03 04:41:00'),(57,57,288.34,'completed','2026-02-16 07:32:15'),(58,58,187.59,'completed','2025-12-23 18:52:38'),(59,59,85.80,'completed','2026-08-11 11:44:58'),(60,60,146.67,'completed','2026-07-06 21:34:47'),(61,61,216.75,'completed','2026-10-17 18:45:34'),(62,62,730.18,'completed','2026-01-20 13:34:39'),(63,63,224.54,'completed','2026-05-12 07:44:08'),(64,64,149.40,'completed','2026-05-02 03:22:18'),(65,65,410.40,'completed','2026-04-27 16:45:52'),(66,66,429.72,'refunded','2026-03-05 12:28:37'),(67,67,33.65,'completed','2026-01-16 03:10:34'),(68,68,202.05,'completed','2026-08-22 08:34:19'),(69,69,88.29,'completed','2026-02-21 18:51:28'),(70,70,450.15,'completed','2026-01-03 23:17:23'),(71,71,298.73,'completed','2026-01-01 04:30:35'),(72,72,281.28,'completed','2025-12-08 02:53:59'),(73,73,118.42,'completed','2026-01-22 14:04:04'),(74,74,891.28,'completed','2026-05-18 05:42:20'),(75,75,503.72,'pending',NULL),(76,76,322.42,'failed','2025-12-19 06:59:58'),(77,77,362.00,'completed','2026-09-09 02:39:35'),(78,78,341.26,'completed','2026-06-07 12:38:18'),(79,79,112.39,'completed','2026-04-05 17:39:06'),(80,80,256.80,'completed','2026-08-15 23:38:07'),(81,81,113.86,'completed','2026-11-28 20:00:36'),(82,82,109.28,'refunded','2026-04-04 17:16:18'),(83,83,344.89,'completed','2026-08-28 18:23:29'),(84,84,338.38,'completed','2026-01-02 12:00:13'),(85,85,113.58,'completed','2026-11-21 09:38:41'),(86,86,441.29,'completed','2026-02-06 10:01:43'),(87,87,230.08,'pending',NULL),(88,88,310.17,'completed','2026-08-05 12:49:04'),(89,89,47.20,'completed','2026-08-11 05:04:04'),(90,90,12.13,'completed','2025-12-18 01:34:21'),(91,91,757.06,'completed','2026-08-01 13:10:16'),(92,92,310.40,'completed','2026-04-11 11:18:20'),(93,93,174.89,'completed','2026-01-24 07:15:26'),(94,94,451.97,'completed','2026-01-23 12:27:21'),(95,95,85.68,'completed','2026-06-18 12:58:24'),(96,96,838.69,'completed','2026-04-08 09:16:49'),(97,97,356.49,'completed','2026-09-01 17:37:27'),(98,98,187.18,'completed','2026-10-30 12:08:58'),(99,99,858.01,'completed','2026-01-11 10:45:17'),(100,100,110.77,'completed','2026-01-01 04:36:55'),(101,101,117.05,'completed','2025-12-01 02:16:31'),(102,102,344.31,'completed','2026-05-16 23:24:32'),(103,103,339.84,'completed','2026-09-25 13:41:15'),(104,104,241.48,'completed','2026-04-30 14:11:54'),(105,105,297.19,'completed','2025-12-01 19:43:18'),(106,106,189.16,'completed','2026-04-13 15:45:28'),(107,107,631.60,'completed','2026-05-04 18:36:45'),(108,108,450.17,'completed','2026-06-10 06:43:16'),(109,109,116.90,'completed','2026-03-29 10:12:40'),(110,110,1076.83,'completed','2026-03-30 13:00:27'),(111,111,731.42,'refunded','2026-05-04 17:18:53'),(112,112,170.99,'completed','2026-11-28 17:24:31'),(113,113,270.74,'pending',NULL),(114,114,87.65,'completed','2026-05-20 07:09:36'),(115,115,63.90,'completed','2026-11-27 08:00:35'),(116,116,441.69,'completed','2026-09-28 15:22:56'),(117,117,382.93,'completed','2026-10-13 17:47:23'),(118,118,151.88,'pending',NULL),(119,119,44.62,'completed','2026-02-19 00:41:21'),(120,120,1068.69,'pending',NULL),(121,121,287.94,'completed','2026-11-16 22:10:23'),(122,122,875.78,'completed','2026-11-26 03:32:07'),(123,123,273.97,'completed','2026-09-18 04:22:42'),(124,124,92.30,'refunded','2026-01-16 15:57:40'),(125,125,238.35,'completed','2026-09-28 05:52:08'),(126,126,218.40,'completed','2026-09-04 19:12:07'),(127,127,762.28,'pending',NULL),(128,128,214.80,'completed','2026-09-04 15:04:30'),(129,129,618.93,'completed','2026-11-22 12:38:33'),(130,130,268.43,'completed','2025-12-10 18:57:52'),(131,131,188.20,'completed','2026-07-21 11:09:51'),(132,132,561.51,'pending',NULL),(133,133,191.76,'refunded','2026-03-14 13:27:34'),(134,134,707.16,'completed','2026-10-26 12:40:40'),(135,135,149.37,'completed','2026-05-13 20:56:21'),(136,136,114.57,'completed','2026-09-23 15:13:08'),(137,137,21.18,'refunded','2026-10-17 20:21:59'),(138,138,472.69,'completed','2026-08-22 01:19:07'),(139,139,483.37,'completed','2026-03-25 08:07:35'),(140,140,300.10,'completed','2026-02-12 20:21:56'),(141,141,760.71,'completed','2026-01-31 23:43:52'),(142,142,122.10,'completed','2026-05-06 06:07:44'),(143,143,191.82,'completed','2026-09-30 17:55:55'),(144,144,369.93,'completed','2026-10-19 17:37:52'),(145,145,162.18,'completed','2026-11-24 09:47:27'),(146,146,274.95,'completed','2026-05-25 06:03:17'),(147,147,246.82,'failed','2026-09-07 01:12:17'),(148,148,166.02,'failed','2026-09-17 16:51:54'),(149,149,421.53,'failed','2025-12-09 11:39:49'),(150,150,369.93,'completed','2026-07-31 14:20:20');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(150) NOT NULL,
  `category` varchar(50) NOT NULL,
  `brand` varchar(80) NOT NULL,
  `description` text,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `uq_product_name_brand` (`product_name`,`brand`),
  KEY `idx_product_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Wireless Earbuds','Electronics','Voltra','Voltra wireless earbuds for everyday use.'),(2,'Wireless Earbuds','Electronics','Nexon','Nexon wireless earbuds for everyday use.'),(3,'Wireless Earbuds','Electronics','Auralink','Auralink wireless earbuds for everyday use.'),(4,'Bluetooth Speaker','Electronics','Voltra','Voltra bluetooth speaker for everyday use.'),(5,'Bluetooth Speaker','Electronics','Nexon','Nexon bluetooth speaker for everyday use.'),(6,'Bluetooth Speaker','Electronics','Auralink','Auralink bluetooth speaker for everyday use.'),(7,'USB-C Charger','Electronics','Voltra','Voltra usb-c charger for everyday use.'),(8,'USB-C Charger','Electronics','Nexon','Nexon usb-c charger for everyday use.'),(9,'USB-C Charger','Electronics','Auralink','Auralink usb-c charger for everyday use.'),(10,'Smart Watch','Electronics','Voltra','Voltra smart watch for everyday use.'),(11,'Smart Watch','Electronics','Nexon','Nexon smart watch for everyday use.'),(12,'Smart Watch','Electronics','Auralink','Auralink smart watch for everyday use.'),(13,'Noise Cancelling Headphones','Electronics','Voltra','Voltra noise cancelling headphones for everyday use.'),(14,'Noise Cancelling Headphones','Electronics','Nexon','Nexon noise cancelling headphones for everyday use.'),(15,'Noise Cancelling Headphones','Electronics','Auralink','Auralink noise cancelling headphones for everyday use.'),(16,'Portable Power Bank','Electronics','Voltra','Voltra portable power bank for everyday use.'),(17,'Portable Power Bank','Electronics','Nexon','Nexon portable power bank for everyday use.'),(18,'Portable Power Bank','Electronics','Auralink','Auralink portable power bank for everyday use.'),(19,'Nonstick Frying Pan','Home & Kitchen','Hearthly','Hearthly nonstick frying pan for everyday use.'),(20,'Nonstick Frying Pan','Home & Kitchen','CasaPrime','CasaPrime nonstick frying pan for everyday use.'),(21,'Chef Knife','Home & Kitchen','Hearthly','Hearthly chef knife for everyday use.'),(22,'Chef Knife','Home & Kitchen','CasaPrime','CasaPrime chef knife for everyday use.'),(23,'French Press','Home & Kitchen','Hearthly','Hearthly french press for everyday use.'),(24,'French Press','Home & Kitchen','CasaPrime','CasaPrime french press for everyday use.'),(25,'Cutting Board Set','Home & Kitchen','Hearthly','Hearthly cutting board set for everyday use.'),(26,'Cutting Board Set','Home & Kitchen','CasaPrime','CasaPrime cutting board set for everyday use.'),(27,'Air Fryer','Home & Kitchen','Hearthly','Hearthly air fryer for everyday use.'),(28,'Air Fryer','Home & Kitchen','CasaPrime','CasaPrime air fryer for everyday use.'),(29,'Throw Blanket','Home & Kitchen','Hearthly','Hearthly throw blanket for everyday use.'),(30,'Throw Blanket','Home & Kitchen','CasaPrime','CasaPrime throw blanket for everyday use.'),(31,'Yoga Mat','Sports & Outdoors','TrailPeak','TrailPeak yoga mat for everyday use.'),(32,'Yoga Mat','Sports & Outdoors','Stridewell','Stridewell yoga mat for everyday use.'),(33,'Hiking Backpack','Sports & Outdoors','TrailPeak','TrailPeak hiking backpack for everyday use.'),(34,'Hiking Backpack','Sports & Outdoors','Stridewell','Stridewell hiking backpack for everyday use.'),(35,'Insulated Water Bottle','Sports & Outdoors','TrailPeak','TrailPeak insulated water bottle for everyday use.'),(36,'Insulated Water Bottle','Sports & Outdoors','Stridewell','Stridewell insulated water bottle for everyday use.'),(37,'Resistance Bands','Sports & Outdoors','TrailPeak','TrailPeak resistance bands for everyday use.'),(38,'Resistance Bands','Sports & Outdoors','Stridewell','Stridewell resistance bands for everyday use.'),(39,'Camping Lantern','Sports & Outdoors','TrailPeak','TrailPeak camping lantern for everyday use.'),(40,'Camping Lantern','Sports & Outdoors','Stridewell','Stridewell camping lantern for everyday use.'),(41,'Running Belt','Sports & Outdoors','TrailPeak','TrailPeak running belt for everyday use.'),(42,'Running Belt','Sports & Outdoors','Stridewell','Stridewell running belt for everyday use.'),(43,'Intro to Databases','Books','Lantern Press','Lantern Press intro to databases for everyday use.'),(44,'Intro to Databases','Books','Quillworks','Quillworks intro to databases for everyday use.'),(45,'Python Crash Notes','Books','Lantern Press','Lantern Press python crash notes for everyday use.'),(46,'Python Crash Notes','Books','Quillworks','Quillworks python crash notes for everyday use.'),(47,'Mystery at Pier 9','Books','Lantern Press','Lantern Press mystery at pier 9 for everyday use.'),(48,'Mystery at Pier 9','Books','Quillworks','Quillworks mystery at pier 9 for everyday use.'),(49,'The Mountain Cookbook','Books','Lantern Press','Lantern Press the mountain cookbook for everyday use.'),(50,'The Mountain Cookbook','Books','Quillworks','Quillworks the mountain cookbook for everyday use.'),(51,'Data Science Field Guide','Books','Lantern Press','Lantern Press data science field guide for everyday use.'),(52,'Data Science Field Guide','Books','Quillworks','Quillworks data science field guide for everyday use.'),(53,'Moisturizing Cream','Beauty','Glowen','Glowen moisturizing cream for everyday use.'),(54,'Moisturizing Cream','Beauty','PureLeaf','PureLeaf moisturizing cream for everyday use.'),(55,'Vitamin C Serum','Beauty','Glowen','Glowen vitamin c serum for everyday use.'),(56,'Vitamin C Serum','Beauty','PureLeaf','PureLeaf vitamin c serum for everyday use.'),(57,'Sunscreen SPF 50','Beauty','Glowen','Glowen sunscreen spf 50 for everyday use.'),(58,'Sunscreen SPF 50','Beauty','PureLeaf','PureLeaf sunscreen spf 50 for everyday use.'),(59,'Lip Balm Set','Beauty','Glowen','Glowen lip balm set for everyday use.'),(60,'Lip Balm Set','Beauty','PureLeaf','PureLeaf lip balm set for everyday use.'),(61,'Building Block Set','Toys','Brickly','Brickly building block set for everyday use.'),(62,'Building Block Set','Toys','FunForge','FunForge building block set for everyday use.'),(63,'Puzzle 1000 Pieces','Toys','Brickly','Brickly puzzle 1000 pieces for everyday use.'),(64,'Puzzle 1000 Pieces','Toys','FunForge','FunForge puzzle 1000 pieces for everyday use.'),(65,'Remote Control Car','Toys','Brickly','Brickly remote control car for everyday use.'),(66,'Remote Control Car','Toys','FunForge','FunForge remote control car for everyday use.'),(67,'Plush Bear','Toys','Brickly','Brickly plush bear for everyday use.'),(68,'Plush Bear','Toys','FunForge','FunForge plush bear for everyday use.'),(69,'Dog Leash','Pet Supplies','Pawsome','Pawsome dog leash for everyday use.'),(70,'Cat Scratching Post','Pet Supplies','Pawsome','Pawsome cat scratching post for everyday use.'),(71,'Pet Bed','Pet Supplies','Pawsome','Pawsome pet bed for everyday use.'),(72,'Chew Toy Pack','Pet Supplies','Pawsome','Pawsome chew toy pack for everyday use.'),(73,'Cordless Drill','Tools','Ironclad','Ironclad cordless drill for everyday use.'),(74,'Screwdriver Set','Tools','Ironclad','Ironclad screwdriver set for everyday use.'),(75,'Tape Measure','Tools','Ironclad','Ironclad tape measure for everyday use.'),(76,'Work Gloves','Tools','Ironclad','Ironclad work gloves for everyday use.');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `retailer`
--

DROP TABLE IF EXISTS `retailer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retailer` (
  `contact_email` varchar(255) NOT NULL,
  `retailer_name` varchar(100) NOT NULL,
  `website_url` varchar(255) NOT NULL,
  PRIMARY KEY (`contact_email`),
  UNIQUE KEY `retailer_name` (`retailer_name`),
  KEY `fk_retailer_store` (`website_url`),
  CONSTRAINT `fk_retailer_store` FOREIGN KEY (`website_url`) REFERENCES `store` (`website_url`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_retailer_email` CHECK ((`contact_email` like _latin1'%_@_%._%'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `retailer`
--

LOCK TABLES `retailer` WRITE;
/*!40000 ALTER TABLE `retailer` DISABLE KEYS */;
INSERT INTO `retailer` VALUES ('bluefinelectronics@sellers.shopsphere.com','Bluefin Electronics','https://www.shopsphere.com'),('brightsidebeauty@sellers.shopsphere.com','Brightside Beauty','https://www.shopsphere.com'),('copperkettlekitchen@sellers.shopsphere.com','Copper Kettle Kitchen','https://www.shopsphere.com'),('gearboxtools@sellers.shopsphere.com','Gearbox Tools','https://www.shopsphere.com'),('harborgoods@sellers.shopsphere.com','Harbor Goods','https://www.shopsphere.com'),('littlesproutkids@sellers.shopsphere.com','Little Sprout Kids','https://www.shopsphere.com'),('mapleoakhome@sellers.shopsphere.com','Maple & Oak Home','https://www.shopsphere.com'),('northwindsports@sellers.shopsphere.com','Northwind Sports','https://www.shopsphere.com'),('paperleafbooks@sellers.shopsphere.com','Paperleaf Books','https://www.shopsphere.com'),('petalpaw@sellers.shopsphere.com','Petal & Paw','https://www.shopsphere.com'),('pixelparade@sellers.shopsphere.com','Pixel Parade','https://www.shopsphere.com'),('summitsupplyco@sellers.shopsphere.com','Summit Supply Co','https://www.shopsphere.com'),('trailheadoutfitters@sellers.shopsphere.com','Trailhead Outfitters','https://outlet.shopsphere.com'),('urbanthread@sellers.shopsphere.com','Urban Thread','https://outlet.shopsphere.com'),('velocityfitness@sellers.shopsphere.com','Velocity Fitness','https://outlet.shopsphere.com');
/*!40000 ALTER TABLE `retailer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `rating` tinyint NOT NULL,
  `comment` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `uq_review` (`user_email`,`product_id`),
  KEY `fk_review_product` (`product_id`),
  CONSTRAINT `fk_review_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_review_user` FOREIGN KEY (`user_email`) REFERENCES `app_user` (`email`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_review_rating` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,'lucas.adams87@example.com',17,5,'Excellent quality, would buy again.','2026-11-17 20:16:17'),(2,'liam.brown981@example.com',62,5,'Love it!','2026-04-01 15:39:01'),(3,'noah.chen373@example.com',29,4,'Very good, minor issues.','2026-03-07 11:23:46'),(4,'emma.rivera740@example.com',36,2,'Not great, broke after a month.','2026-03-13 01:06:03'),(5,'emma.baker969@example.com',29,5,'Excellent quality, would buy again.','2026-09-08 12:03:22'),(6,'aria.rivera787@example.com',24,1,'Arrived damaged.','2026-05-02 05:21:28'),(7,'lucas.scott368@example.com',37,4,'Works well.','2026-01-28 21:30:54'),(8,'mason.walker622@example.com',55,1,'Did not work at all.','2025-12-29 18:10:38'),(9,'ava.young665@example.com',22,4,'Solid product for the price.','2026-08-16 13:04:49'),(10,'leo.martin679@example.com',42,5,'Love it!','2026-08-12 03:06:45'),(11,'zoe.patel640@example.com',40,2,'Not great, broke after a month.','2026-11-19 04:32:54'),(12,'ethan.scott378@example.com',72,5,'Exactly what I needed.','2026-11-03 22:00:14'),(13,'olivia.rivera94@example.com',4,2,'Not great, broke after a month.','2026-01-30 18:59:31'),(14,'ava.martin260@example.com',37,2,'Lower quality than expected.','2025-12-09 19:22:42'),(15,'mason.walker622@example.com',67,3,'Mixed feelings.','2026-09-11 03:22:51'),(16,'ryan.garcia518@example.com',41,4,'Very good, minor issues.','2026-04-15 22:29:27'),(17,'lucas.scott368@example.com',49,1,'Arrived damaged.','2026-01-31 16:55:31'),(18,'emma.rivera740@example.com',39,2,'Lower quality than expected.','2026-03-01 04:20:45'),(19,'jack.martin722@example.com',72,5,'Love it!','2025-12-03 12:42:33'),(20,'liam.patel310@example.com',41,4,'Very good, minor issues.','2026-10-06 23:58:43'),(21,'ethan.scott378@example.com',23,4,'Solid product for the price.','2026-04-26 09:53:58'),(22,'emma.kim831@example.com',27,2,'Not great, broke after a month.','2026-05-14 21:44:50'),(23,'mia.scott959@example.com',2,3,'Average, does the job.','2026-07-19 13:04:05'),(24,'mason.young244@example.com',6,3,'Average, does the job.','2026-05-01 07:43:54'),(25,'olivia.scott939@example.com',11,3,'Average, does the job.','2026-06-27 03:44:04'),(26,'chloe.martin73@example.com',55,3,'Average, does the job.','2026-07-28 19:35:00'),(27,'emma.baker941@example.com',11,1,'Would not recommend.','2026-01-21 00:22:41'),(28,'nora.patel697@example.com',48,3,'It\'s okay.','2026-07-27 13:00:47'),(29,'kenji.patel640@example.com',45,2,'Not great, broke after a month.','2026-07-31 02:17:11'),(30,'ethan.rivera382@example.com',22,5,'Love it!','2026-10-24 21:56:16'),(31,'diego.clark350@example.com',76,4,'Solid product for the price.','2026-06-19 00:23:09'),(32,'grace.kim36@example.com',11,3,'Average, does the job.','2026-02-22 13:54:53'),(33,'mason.young244@example.com',40,5,'Excellent quality, would buy again.','2026-09-22 15:58:52'),(34,'lucas.scott368@example.com',40,1,'Would not recommend.','2026-07-22 05:51:28'),(35,'emma.baker941@example.com',35,3,'It\'s okay.','2026-07-06 10:28:08'),(36,'chloe.martin73@example.com',36,3,'Average, does the job.','2026-03-02 20:45:25'),(37,'wei.lopez808@example.com',1,5,'Love it!','2026-01-07 03:48:49'),(38,'caleb.baker513@example.com',23,5,'Love it!','2026-05-28 22:04:53'),(39,'aria.chen872@example.com',72,5,'Exactly what I needed.','2026-09-27 17:47:11'),(40,'owen.nguyen839@example.com',37,5,'Excellent quality, would buy again.','2026-06-28 03:47:40'),(41,'aria.lopez968@example.com',42,5,'Exactly what I needed.','2026-02-28 18:47:02'),(42,'amara.young823@example.com',4,3,'Average, does the job.','2026-02-04 08:52:30'),(43,'emma.rivera602@example.com',54,4,'Works well.','2026-02-27 11:45:05'),(44,'ava.martin260@example.com',56,4,'Very good, minor issues.','2026-09-25 22:17:18'),(45,'jack.brown44@example.com',40,5,'Exactly what I needed.','2026-04-19 18:26:48'),(46,'chloe.martin73@example.com',72,4,'Works well.','2026-10-05 15:32:23'),(47,'ethan.walker479@example.com',4,5,'Love it!','2026-10-19 15:47:36'),(48,'zoe.young552@example.com',74,5,'Love it!','2025-12-27 16:49:54'),(49,'lucas.martin529@example.com',58,4,'Very good, minor issues.','2026-02-27 03:18:47'),(50,'emma.rivera740@example.com',12,5,'Exactly what I needed.','2026-07-12 08:30:25'),(51,'aria.rivera787@example.com',75,4,'Very good, minor issues.','2026-06-05 18:31:07'),(52,'zoe.scott373@example.com',15,1,'Arrived damaged.','2026-04-23 15:37:53'),(53,'owen.nguyen839@example.com',28,5,'Love it!','2026-06-21 07:33:54'),(54,'mason.kim513@example.com',67,3,'Mixed feelings.','2026-03-27 07:22:12'),(55,'ava.martin260@example.com',60,5,'Excellent quality, would buy again.','2026-10-08 23:05:00'),(56,'priya.chen330@example.com',76,4,'Solid product for the price.','2026-08-11 07:32:49'),(57,'leo.smith943@example.com',73,4,'Works well.','2026-09-16 08:55:08'),(58,'chloe.martin73@example.com',63,3,'It\'s okay.','2026-08-08 03:11:54'),(59,'chloe.kim573@example.com',67,3,'It\'s okay.','2026-11-06 22:36:40'),(60,'ethan.rivera382@example.com',47,5,'Love it!','2026-04-09 14:04:40'),(61,'olivia.scott623@example.com',9,4,'Solid product for the price.','2026-06-25 19:24:52'),(62,'olivia.scott939@example.com',17,4,'Solid product for the price.','2026-06-27 12:55:07'),(63,'zoe.lee776@example.com',76,2,'Lower quality than expected.','2026-05-21 08:44:01'),(64,'mia.hall83@example.com',52,4,'Very good, minor issues.','2026-08-08 04:43:42'),(65,'chloe.young837@example.com',41,5,'Love it!','2025-12-05 08:44:56'),(66,'emma.wilson657@example.com',49,3,'It\'s okay.','2026-07-28 07:48:06'),(67,'mason.smith892@example.com',6,5,'Excellent quality, would buy again.','2026-03-28 07:30:59'),(68,'emma.lee535@example.com',71,2,'Not great, broke after a month.','2026-07-21 03:52:01'),(69,'mia.adams528@example.com',23,4,'Solid product for the price.','2026-01-02 01:31:00'),(70,'grace.lopez141@example.com',57,5,'Exactly what I needed.','2026-10-09 06:55:11'),(71,'emma.baker969@example.com',59,4,'Very good, minor issues.','2025-12-26 03:00:33'),(72,'ethan.rivera382@example.com',70,2,'Lower quality than expected.','2026-08-18 11:50:25'),(73,'ava.baker145@example.com',42,2,'Lower quality than expected.','2026-06-17 09:06:51'),(74,'ethan.rivera382@example.com',13,5,'Excellent quality, would buy again.','2026-02-28 23:56:21'),(75,'emma.baker969@example.com',53,4,'Very good, minor issues.','2026-02-27 08:28:48'),(76,'aria.nguyen897@example.com',65,5,'Excellent quality, would buy again.','2026-05-06 09:48:53'),(77,'amara.young823@example.com',11,5,'Love it!','2026-11-06 22:12:34'),(78,'grace.rivera3@example.com',24,4,'Solid product for the price.','2026-06-16 13:53:49'),(79,'kenji.patel640@example.com',36,5,'Exactly what I needed.','2026-01-11 16:36:31'),(80,'lucas.wilson805@example.com',55,2,'Not great, broke after a month.','2026-04-02 18:25:07'),(81,'mia.kim514@example.com',76,5,'Exactly what I needed.','2026-04-01 08:32:07'),(82,'mia.hall83@example.com',30,5,'Exactly what I needed.','2026-07-13 02:59:42'),(83,'amara.young823@example.com',45,4,'Works well.','2026-02-03 05:30:46'),(84,'priya.davis585@example.com',70,3,'Mixed feelings.','2026-02-24 14:08:45'),(85,'liam.smith979@example.com',47,1,'Would not recommend.','2026-07-09 06:30:46'),(86,'mason.martin53@example.com',43,4,'Very good, minor issues.','2026-08-29 01:09:43'),(87,'zoe.patel640@example.com',66,2,'Not great, broke after a month.','2026-09-20 22:11:09'),(88,'noah.chen373@example.com',69,3,'It\'s okay.','2025-12-28 15:16:48'),(89,'chloe.martin73@example.com',75,2,'Lower quality than expected.','2026-08-12 10:59:00'),(90,'leo.smith943@example.com',38,4,'Solid product for the price.','2026-03-06 19:24:20'),(91,'ryan.young348@example.com',63,5,'Love it!','2026-02-20 05:03:11'),(92,'zoe.lee776@example.com',31,5,'Excellent quality, would buy again.','2026-08-25 13:06:42'),(93,'nora.patel697@example.com',16,5,'Excellent quality, would buy again.','2026-06-20 18:15:46'),(94,'mia.kim514@example.com',44,2,'Lower quality than expected.','2026-08-03 17:10:35'),(95,'lucas.martin529@example.com',13,2,'Not great, broke after a month.','2026-11-01 15:52:30'),(96,'emma.rivera740@example.com',67,4,'Very good, minor issues.','2026-11-05 17:13:23'),(97,'mason.walker622@example.com',69,4,'Works well.','2026-10-19 17:22:36'),(98,'lucas.scott368@example.com',18,5,'Exactly what I needed.','2026-04-14 13:51:26'),(99,'kenji.patel640@example.com',13,2,'Not great, broke after a month.','2026-08-09 21:33:19'),(100,'emma.wilson657@example.com',2,4,'Very good, minor issues.','2026-01-30 10:46:51'),(101,'chloe.martin73@example.com',32,5,'Exactly what I needed.','2026-09-12 07:33:49'),(102,'lucas.scott368@example.com',65,2,'Not great, broke after a month.','2026-06-24 08:17:33'),(103,'zoe.lee776@example.com',3,1,'Would not recommend.','2026-07-29 19:51:59'),(104,'sofia.baker849@example.com',66,4,'Works well.','2026-01-30 13:12:35'),(105,'kenji.martin911@example.com',63,3,'It\'s okay.','2025-12-08 08:59:36'),(106,'sofia.smith369@example.com',7,2,'Not great, broke after a month.','2026-10-08 11:08:37'),(107,'aria.lopez968@example.com',34,1,'Would not recommend.','2025-12-09 04:26:57'),(108,'chloe.davis522@example.com',42,3,'Average, does the job.','2026-05-27 04:03:53'),(109,'emma.lee95@example.com',43,5,'Exactly what I needed.','2026-11-25 23:48:23'),(110,'ethan.smith224@example.com',57,3,'Mixed feelings.','2026-07-12 06:40:33'),(111,'chloe.walker525@example.com',39,2,'Lower quality than expected.','2026-09-27 00:30:19'),(112,'olivia.brown546@example.com',65,3,'Average, does the job.','2026-07-07 10:32:20'),(113,'sofia.baker849@example.com',32,2,'Not great, broke after a month.','2026-03-06 22:39:25'),(114,'ethan.scott378@example.com',46,2,'Lower quality than expected.','2026-02-07 07:24:58'),(115,'grace.kim36@example.com',59,4,'Very good, minor issues.','2026-06-22 23:31:13'),(116,'chloe.kim573@example.com',55,5,'Exactly what I needed.','2026-06-29 06:10:27'),(117,'olivia.brown546@example.com',67,4,'Works well.','2026-10-30 09:49:53'),(118,'ava.young665@example.com',25,3,'It\'s okay.','2026-09-06 16:19:20'),(119,'wei.garcia358@example.com',51,2,'Not great, broke after a month.','2026-02-05 16:15:54'),(120,'emma.baker969@example.com',42,5,'Love it!','2026-09-16 09:08:28'),(121,'grace.kim36@example.com',8,2,'Lower quality than expected.','2026-01-08 02:44:20'),(122,'owen.nguyen839@example.com',3,5,'Exactly what I needed.','2026-06-08 00:49:31'),(123,'zoe.patel640@example.com',35,1,'Arrived damaged.','2026-03-30 10:26:57'),(124,'sofia.smith369@example.com',15,3,'Average, does the job.','2026-04-07 14:15:39'),(125,'sofia.baker849@example.com',42,5,'Exactly what I needed.','2026-11-20 02:25:18'),(126,'olivia.scott939@example.com',59,5,'Excellent quality, would buy again.','2026-10-22 20:15:15'),(127,'liam.brown981@example.com',76,4,'Very good, minor issues.','2026-06-02 03:35:07'),(128,'mia.scott959@example.com',69,4,'Solid product for the price.','2026-07-20 16:53:18'),(129,'mia.kim514@example.com',57,5,'Love it!','2026-11-17 02:35:37'),(130,'ava.young665@example.com',70,4,'Very good, minor issues.','2026-05-11 09:52:17'),(131,'chloe.martin73@example.com',44,4,'Works well.','2026-04-19 17:08:33'),(132,'ethan.nguyen432@example.com',13,4,'Very good, minor issues.','2026-03-20 12:53:03'),(133,'emma.rivera602@example.com',34,5,'Exactly what I needed.','2026-02-25 12:50:27'),(134,'kenji.patel640@example.com',64,4,'Works well.','2026-02-18 18:19:36'),(135,'ethan.rivera382@example.com',66,4,'Very good, minor issues.','2026-07-06 18:10:23'),(136,'liam.brown981@example.com',52,2,'Lower quality than expected.','2026-08-01 08:37:30'),(137,'kenji.martin911@example.com',62,5,'Exactly what I needed.','2026-10-10 10:29:59'),(138,'ava.young665@example.com',65,4,'Very good, minor issues.','2026-09-24 14:27:39'),(139,'diego.clark350@example.com',72,4,'Solid product for the price.','2025-12-19 14:55:57'),(140,'mason.young244@example.com',75,4,'Works well.','2026-03-16 21:46:20'),(141,'emma.rivera602@example.com',35,2,'Lower quality than expected.','2026-03-23 14:15:26'),(142,'chloe.walker525@example.com',11,3,'It\'s okay.','2026-02-09 20:46:57'),(143,'leo.kim129@example.com',72,4,'Very good, minor issues.','2026-07-29 20:06:50'),(144,'aria.chen872@example.com',27,1,'Did not work at all.','2025-12-06 10:45:48'),(145,'mia.hall83@example.com',69,4,'Solid product for the price.','2026-07-29 03:57:03'),(146,'noah.chen373@example.com',56,5,'Love it!','2026-11-08 11:13:21'),(147,'liam.davis636@example.com',75,4,'Solid product for the price.','2026-08-28 02:17:33'),(148,'chloe.davis522@example.com',70,5,'Excellent quality, would buy again.','2026-06-05 00:45:05'),(149,'wei.martin553@example.com',9,4,'Solid product for the price.','2026-09-19 15:28:44'),(150,'noah.chen373@example.com',52,3,'Average, does the job.','2025-12-12 08:23:34');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale`
--

DROP TABLE IF EXISTS `sale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(255) NOT NULL,
  `address_id` int NOT NULL,
  `order_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_status` enum('pending','completed','cancelled') NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`sale_id`),
  KEY `fk_sale_user` (`user_email`),
  KEY `fk_sale_address` (`address_id`),
  KEY `idx_sale_status` (`order_status`),
  KEY `idx_sale_date` (`order_date`),
  CONSTRAINT `fk_sale_address` FOREIGN KEY (`address_id`) REFERENCES `address` (`address_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_sale_user` FOREIGN KEY (`user_email`) REFERENCES `app_user` (`email`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale`
--

LOCK TABLES `sale` WRITE;
/*!40000 ALTER TABLE `sale` DISABLE KEYS */;
INSERT INTO `sale` VALUES (1,'mason.walker622@example.com',130,'2026-11-10 05:38:35','completed'),(2,'zoe.adams851@example.com',12,'2026-01-13 23:32:17','completed'),(3,'emma.baker969@example.com',34,'2026-06-18 10:29:53','completed'),(4,'ethan.wilson194@example.com',155,'2026-01-23 00:15:00','completed'),(5,'ryan.young348@example.com',138,'2026-02-20 02:05:45','completed'),(6,'ava.martin260@example.com',28,'2026-07-06 08:58:44','completed'),(7,'owen.nguyen839@example.com',83,'2026-05-20 06:44:14','completed'),(8,'ryan.young348@example.com',138,'2026-05-22 18:24:59','cancelled'),(9,'zoe.scott373@example.com',58,'2026-02-05 11:15:57','completed'),(10,'liam.brown981@example.com',159,'2026-11-28 22:47:03','pending'),(11,'nora.patel697@example.com',179,'2026-06-26 06:19:27','cancelled'),(12,'zoe.young552@example.com',74,'2025-12-07 01:46:24','completed'),(13,'ethan.smith224@example.com',121,'2026-01-03 23:20:20','completed'),(14,'leo.martin679@example.com',40,'2026-08-07 14:39:02','completed'),(15,'grace.lopez141@example.com',23,'2026-01-10 22:25:57','cancelled'),(16,'zoe.adams851@example.com',11,'2026-03-10 12:34:25','completed'),(17,'emma.wilson369@example.com',56,'2025-12-15 20:41:53','completed'),(18,'noah.chen373@example.com',81,'2026-06-06 00:34:39','cancelled'),(19,'ryan.walker400@example.com',147,'2026-07-09 05:36:23','completed'),(20,'lucas.martin529@example.com',177,'2026-01-03 00:15:09','cancelled'),(21,'wei.lopez808@example.com',114,'2026-11-24 01:48:23','pending'),(22,'grace.davis899@example.com',163,'2026-06-15 01:36:50','completed'),(23,'emma.baker941@example.com',152,'2026-08-26 18:18:41','completed'),(24,'wei.garcia358@example.com',128,'2026-11-15 07:59:59','completed'),(25,'chloe.kim573@example.com',59,'2026-03-18 11:46:11','completed'),(26,'zoe.adams851@example.com',10,'2026-01-29 17:21:12','completed'),(27,'aria.baker833@example.com',172,'2026-04-04 20:06:35','completed'),(28,'ethan.rivera382@example.com',108,'2025-12-13 20:02:03','completed'),(29,'owen.walker80@example.com',169,'2026-06-28 01:27:43','cancelled'),(30,'wei.martin553@example.com',42,'2026-06-01 16:15:37','cancelled'),(31,'emma.baker969@example.com',34,'2026-10-26 23:17:41','completed'),(32,'jack.brown44@example.com',126,'2026-06-04 01:14:48','completed'),(33,'zoe.scott373@example.com',57,'2026-11-24 14:59:29','pending'),(34,'jack.brown44@example.com',126,'2026-02-14 17:01:45','completed'),(35,'emma.lee95@example.com',102,'2026-11-25 18:50:45','pending'),(36,'mason.nguyen46@example.com',22,'2026-06-04 10:55:50','completed'),(37,'priya.chen330@example.com',175,'2026-11-29 16:33:33','pending'),(38,'leo.martin679@example.com',39,'2026-03-06 16:29:55','completed'),(39,'kenji.patel640@example.com',146,'2026-11-21 16:53:13','pending'),(40,'sofia.smith369@example.com',145,'2026-11-14 13:48:34','completed'),(41,'sofia.baker849@example.com',154,'2026-03-03 16:29:13','completed'),(42,'mia.hall83@example.com',60,'2026-04-26 07:00:47','completed'),(43,'ryan.young348@example.com',139,'2026-08-19 12:57:28','cancelled'),(44,'mason.martin53@example.com',165,'2026-08-17 08:50:00','completed'),(45,'mason.martin804@example.com',104,'2026-11-06 02:14:51','completed'),(46,'mia.scott959@example.com',142,'2026-07-27 09:36:48','completed'),(47,'ethan.martin312@example.com',86,'2026-03-06 17:32:20','completed'),(48,'mia.scott959@example.com',142,'2026-03-22 18:10:15','completed'),(49,'kenji.hall302@example.com',118,'2026-10-13 17:27:27','completed'),(50,'liam.brown981@example.com',160,'2026-08-02 11:15:03','cancelled'),(51,'nora.patel697@example.com',178,'2026-11-17 23:49:26','completed'),(52,'aria.brown132@example.com',100,'2026-07-11 04:25:43','completed'),(53,'mason.martin53@example.com',165,'2026-07-23 04:14:21','cancelled'),(54,'emma.wilson369@example.com',56,'2026-01-25 19:41:01','completed'),(55,'zoe.lee776@example.com',107,'2026-10-05 22:50:31','completed'),(56,'kenji.martin911@example.com',71,'2026-11-03 04:36:00','completed'),(57,'wei.lopez808@example.com',114,'2026-02-16 07:27:15','completed'),(58,'chloe.young837@example.com',69,'2025-12-23 18:47:38','completed'),(59,'mason.walker622@example.com',131,'2026-08-11 11:39:58','completed'),(60,'zoe.patel640@example.com',140,'2026-07-06 21:29:47','completed'),(61,'aria.nguyen897@example.com',68,'2026-10-17 18:40:34','completed'),(62,'chloe.chen599@example.com',115,'2026-01-20 13:29:39','completed'),(63,'mia.adams528@example.com',49,'2026-05-12 07:39:08','completed'),(64,'lucas.martin529@example.com',177,'2026-05-02 03:17:18','completed'),(65,'emma.lee535@example.com',45,'2026-04-27 16:40:52','completed'),(66,'zoe.adams851@example.com',11,'2026-03-05 12:23:37','cancelled'),(67,'wei.lopez808@example.com',114,'2026-01-16 03:05:34','completed'),(68,'kenji.martin911@example.com',73,'2026-08-22 08:29:19','completed'),(69,'emma.rivera602@example.com',32,'2026-02-21 18:46:28','completed'),(70,'olivia.brown249@example.com',135,'2026-01-03 23:12:23','completed'),(71,'kenji.patel640@example.com',146,'2026-01-01 04:25:35','completed'),(72,'emma.rivera740@example.com',161,'2025-12-08 02:48:59','completed'),(73,'mason.kim513@example.com',89,'2026-01-22 13:59:04','completed'),(74,'diego.clark350@example.com',54,'2026-05-18 05:37:20','completed'),(75,'ava.baker145@example.com',47,'2026-11-28 06:32:04','pending'),(76,'grace.kim36@example.com',112,'2025-12-19 06:54:58','cancelled'),(77,'zoe.adams851@example.com',10,'2026-09-09 02:34:35','completed'),(78,'jack.martin722@example.com',80,'2026-06-07 12:33:18','completed'),(79,'wei.garcia358@example.com',129,'2026-04-05 17:34:06','completed'),(80,'mason.walker622@example.com',130,'2026-08-15 23:33:07','completed'),(81,'emma.lee95@example.com',102,'2026-11-28 19:55:36','pending'),(82,'grace.rivera3@example.com',157,'2026-04-04 17:11:18','cancelled'),(83,'owen.chen394@example.com',153,'2026-08-28 18:18:29','completed'),(84,'zoe.young552@example.com',74,'2026-01-02 11:55:13','completed'),(85,'kenji.patel640@example.com',146,'2026-11-21 09:33:41','pending'),(86,'mason.young244@example.com',85,'2026-02-06 09:56:43','completed'),(87,'mason.smith892@example.com',44,'2026-11-26 02:50:19','pending'),(88,'mia.kim514@example.com',158,'2026-08-05 12:44:04','completed'),(89,'chloe.young837@example.com',70,'2026-08-11 04:59:04','completed'),(90,'mia.kim514@example.com',158,'2025-12-18 01:29:21','completed'),(91,'nora.wilson302@example.com',78,'2026-08-01 13:05:16','completed'),(92,'leo.martin679@example.com',39,'2026-04-11 11:13:20','completed'),(93,'mason.martin53@example.com',166,'2026-01-24 07:10:26','completed'),(94,'ethan.rivera382@example.com',108,'2026-01-23 12:22:21','completed'),(95,'emma.rivera602@example.com',32,'2026-06-18 12:53:24','completed'),(96,'aria.lopez968@example.com',30,'2026-04-08 09:11:49','completed'),(97,'zoe.adams851@example.com',11,'2026-09-01 17:32:27','completed'),(98,'sofia.smith369@example.com',145,'2026-10-30 12:03:58','completed'),(99,'grace.rivera3@example.com',157,'2026-01-11 10:40:17','completed'),(100,'leo.martin679@example.com',40,'2026-01-01 04:31:55','completed'),(101,'olivia.scott623@example.com',41,'2025-12-01 02:11:31','completed'),(102,'ethan.walker479@example.com',35,'2026-05-16 23:19:32','completed'),(103,'liam.brown981@example.com',160,'2026-09-25 13:36:15','completed'),(104,'jack.martin722@example.com',80,'2026-04-30 14:06:54','completed'),(105,'leo.smith943@example.com',133,'2025-12-01 19:38:18','completed'),(106,'liam.smith979@example.com',116,'2026-04-13 15:40:28','completed'),(107,'grace.rivera3@example.com',157,'2026-05-04 18:31:45','completed'),(108,'mason.martin804@example.com',104,'2026-06-10 06:38:16','completed'),(109,'ethan.scott378@example.com',99,'2026-03-29 10:07:40','completed'),(110,'leo.smith943@example.com',132,'2026-03-30 12:55:27','completed'),(111,'grace.rivera3@example.com',156,'2026-05-04 17:13:53','cancelled'),(112,'ryan.young348@example.com',139,'2026-11-28 17:19:31','pending'),(113,'zoe.young552@example.com',74,'2026-11-23 16:36:20','pending'),(114,'jack.brown44@example.com',125,'2026-05-20 07:04:36','completed'),(115,'grace.lopez141@example.com',23,'2026-11-27 07:55:35','pending'),(116,'olivia.scott939@example.com',63,'2026-09-28 15:17:56','completed'),(117,'olivia.rivera94@example.com',168,'2026-10-13 17:42:23','completed'),(118,'zoe.young552@example.com',74,'2026-11-24 18:01:47','pending'),(119,'mason.lee821@example.com',16,'2026-02-19 00:36:21','completed'),(120,'priya.chen330@example.com',175,'2026-11-28 01:10:33','pending'),(121,'emma.baker941@example.com',150,'2026-11-16 22:05:23','completed'),(122,'ryan.young348@example.com',138,'2026-11-26 03:27:07','pending'),(123,'mia.adams528@example.com',49,'2026-09-18 04:17:42','completed'),(124,'mia.kim514@example.com',158,'2026-01-16 15:52:40','cancelled'),(125,'nora.patel697@example.com',179,'2026-09-28 05:47:08','completed'),(126,'liam.baker480@example.com',65,'2026-09-04 19:07:07','completed'),(127,'sofia.baker849@example.com',154,'2026-11-21 17:37:19','pending'),(128,'grace.rivera3@example.com',156,'2026-09-04 14:59:30','completed'),(129,'aria.chen872@example.com',37,'2026-11-22 12:33:33','pending'),(130,'grace.davis899@example.com',163,'2025-12-10 18:52:52','completed'),(131,'ethan.scott378@example.com',98,'2026-07-21 11:04:51','completed'),(132,'ethan.walker479@example.com',35,'2026-11-29 06:32:13','pending'),(133,'emma.baker941@example.com',150,'2026-03-14 13:22:34','cancelled'),(134,'diego.clark350@example.com',55,'2026-10-26 12:35:40','completed'),(135,'liam.baker480@example.com',64,'2026-05-13 20:51:21','completed'),(136,'priya.chen330@example.com',176,'2026-09-23 15:08:08','completed'),(137,'ryan.young348@example.com',139,'2026-10-17 20:16:59','cancelled'),(138,'grace.davis899@example.com',163,'2026-08-22 01:14:07','completed'),(139,'olivia.nguyen192@example.com',52,'2026-03-25 08:02:35','completed'),(140,'diego.clark350@example.com',54,'2026-02-12 20:16:56','completed'),(141,'liam.brown981@example.com',160,'2026-01-31 23:38:52','completed'),(142,'emma.wilson657@example.com',14,'2026-05-06 06:02:44','completed'),(143,'kenji.patel640@example.com',146,'2026-09-30 17:50:55','completed'),(144,'emma.baker941@example.com',150,'2026-10-19 17:32:52','completed'),(145,'kenji.martin911@example.com',72,'2026-11-24 09:42:27','pending'),(146,'ethan.wilson194@example.com',155,'2026-05-25 05:58:17','completed'),(147,'noah.chen373@example.com',81,'2026-09-07 01:07:17','cancelled'),(148,'lucas.adams87@example.com',122,'2026-09-17 16:46:54','cancelled'),(149,'leo.patel920@example.com',105,'2025-12-09 11:34:49','cancelled'),(150,'nora.patel697@example.com',179,'2026-07-31 14:15:20','completed');
/*!40000 ALTER TABLE `sale` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_sale_before_update` BEFORE UPDATE ON `sale` FOR EACH ROW BEGIN
    IF OLD.order_status IN ('completed','cancelled') AND NEW.order_status <> OLD.order_status THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Completed or cancelled orders cannot change status.';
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
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_sale_after_update` AFTER UPDATE ON `sale` FOR EACH ROW BEGIN
    IF NEW.order_status = 'cancelled' AND OLD.order_status <> 'cancelled' THEN
        UPDATE store_inventory si
          JOIN sale_item it ON it.listing_id = si.listing_id
           SET si.stock_qty = si.stock_qty + it.quantity
         WHERE it.sale_id = NEW.sale_id;
        UPDATE payment SET payment_status = 'refunded'
         WHERE sale_id = NEW.sale_id AND payment_status = 'completed';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sale_item`
--

DROP TABLE IF EXISTS `sale_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_item` (
  `sale_id` int NOT NULL,
  `listing_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`sale_id`,`listing_id`),
  KEY `fk_saleitem_listing` (`listing_id`),
  CONSTRAINT `fk_saleitem_listing` FOREIGN KEY (`listing_id`) REFERENCES `store_inventory` (`listing_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_saleitem_sale` FOREIGN KEY (`sale_id`) REFERENCES `sale` (`sale_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_saleitem_price` CHECK ((`unit_price` > 0)),
  CONSTRAINT `chk_saleitem_qty` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_item`
--

LOCK TABLES `sale_item` WRITE;
/*!40000 ALTER TABLE `sale_item` DISABLE KEYS */;
INSERT INTO `sale_item` VALUES (1,106,1,54.06),(2,131,3,40.38),(2,138,1,96.21),(3,22,3,79.82),(4,37,2,138.90),(4,92,3,50.51),(4,138,3,96.21),(5,23,3,238.20),(5,76,1,100.64),(5,162,1,52.35),(6,43,1,65.38),(6,85,1,73.41),(6,94,2,54.72),(7,51,1,151.59),(7,106,1,54.06),(8,4,2,150.05),(8,161,3,54.45),(9,156,1,136.96),(10,148,2,23.15),(11,14,2,135.37),(11,157,3,49.84),(12,9,2,71.29),(13,22,2,79.82),(13,71,2,113.58),(13,81,3,95.12),(14,136,2,59.85),(15,94,3,54.72),(15,154,1,69.99),(16,86,3,75.28),(17,24,2,239.89),(17,92,3,50.51),(18,153,3,65.24),(19,52,1,133.92),(19,104,2,19.52),(20,32,3,136.53),(20,101,2,21.72),(20,109,2,20.26),(21,34,2,83.06),(21,46,3,80.77),(21,134,1,17.68),(22,27,1,166.43),(22,85,2,73.41),(23,4,3,150.05),(23,62,3,157.05),(23,103,1,18.70),(24,46,2,80.77),(24,80,1,95.37),(24,156,2,136.96),(25,52,2,133.92),(25,57,1,116.29),(25,148,3,23.15),(26,61,3,136.80),(27,78,2,54.64),(28,41,3,147.16),(28,126,3,28.56),(28,130,1,46.10),(29,140,3,82.57),(30,41,3,147.16),(31,89,2,37.27),(32,17,3,117.05),(32,78,2,54.64),(33,46,1,80.77),(33,154,2,69.99),(34,11,3,65.74),(34,14,1,135.37),(35,90,1,97.84),(35,101,2,21.72),(35,130,1,46.10),(36,43,1,65.38),(36,62,3,157.05),(36,94,1,54.72),(37,140,1,82.57),(37,151,1,19.50),(38,128,2,32.83),(38,149,2,19.40),(39,51,2,151.59),(40,70,3,113.24),(40,134,2,17.68),(40,136,3,59.85),(41,80,3,95.37),(41,141,3,21.83),(41,156,2,136.96),(42,5,2,143.47),(42,34,2,83.06),(42,118,1,21.29),(43,79,2,58.78),(43,122,2,21.53),(44,25,2,234.07),(44,69,3,106.28),(44,130,1,46.10),(45,51,3,151.59),(45,55,1,16.45),(45,143,2,22.36),(46,66,3,125.81),(46,135,2,62.53),(47,86,3,75.28),(47,144,3,81.96),(48,2,1,227.40),(48,9,1,71.29),(48,77,2,93.23),(49,76,3,100.64),(49,130,3,46.10),(50,65,2,94.51),(50,107,1,49.49),(50,122,2,21.53),(51,117,3,12.08),(52,66,2,125.81),(52,118,2,21.29),(52,144,1,81.96),(53,130,2,46.10),(53,132,2,39.59),(54,59,3,33.65),(54,78,1,54.64),(54,116,3,28.96),(55,34,2,83.06),(55,118,3,21.29),(55,162,2,52.35),(56,138,1,96.21),(56,139,2,94.58),(57,43,3,65.38),(57,130,2,46.10),(58,135,3,62.53),(59,42,1,63.92),(59,96,1,21.88),(60,120,1,19.74),(60,136,1,59.85),(60,143,3,22.36),(61,51,1,151.59),(61,101,3,21.72),(62,57,2,116.29),(62,76,3,100.64),(62,90,2,97.84),(63,11,2,65.74),(63,54,2,16.11),(63,142,3,20.28),(64,12,3,22.48),(64,44,1,60.67),(64,118,1,21.29),(65,61,3,136.80),(66,40,1,251.86),(66,72,2,88.93),(67,59,1,33.65),(68,10,2,82.83),(68,124,3,12.13),(69,129,3,29.43),(70,4,3,150.05),(71,15,2,124.62),(71,107,1,49.49),(72,50,2,113.28),(72,94,1,54.72),(73,34,1,83.06),(73,134,2,17.68),(74,68,3,115.04),(74,156,1,136.96),(74,160,3,136.40),(75,40,2,251.86),(76,20,2,66.63),(76,139,2,94.58),(77,39,1,218.40),(77,116,2,28.96),(77,126,3,28.56),(78,22,3,79.82),(78,45,2,50.90),(79,56,1,112.39),(80,16,1,144.41),(80,56,1,112.39),(81,110,2,21.53),(81,150,3,23.60),(82,78,2,54.64),(83,62,1,157.05),(83,115,2,39.47),(83,161,2,54.45),(84,44,3,60.67),(84,98,2,18.98),(84,115,3,39.47),(85,71,1,113.58),(86,56,2,112.39),(86,94,3,54.72),(86,162,1,52.35),(87,68,2,115.04),(88,43,3,65.38),(88,65,1,94.51),(88,104,1,19.52),(89,150,2,23.60),(90,124,1,12.13),(91,24,2,239.89),(91,68,2,115.04),(91,150,2,23.60),(92,26,2,155.20),(93,111,2,55.15),(93,122,3,21.53),(94,66,3,125.81),(94,89,2,37.27),(95,126,3,28.56),(96,24,2,239.89),(96,41,2,147.16),(96,110,3,21.53),(97,108,3,51.67),(97,147,3,67.16),(98,150,2,23.60),(98,154,2,69.99),(99,23,3,238.20),(99,35,1,72.40),(99,64,1,71.01),(100,12,1,22.48),(100,129,3,29.43),(101,17,1,117.05),(102,80,3,95.37),(102,149,3,19.40),(103,50,3,113.28),(104,57,1,116.29),(104,96,3,21.88),(104,133,3,19.85),(105,57,1,116.29),(105,123,2,21.30),(105,130,3,46.10),(106,139,2,94.58),(107,27,2,166.43),(107,60,2,149.37),(108,23,1,238.20),(108,46,2,80.77),(108,113,1,50.43),(109,93,2,58.45),(110,25,2,234.07),(110,57,2,116.29),(110,155,3,125.37),(111,4,3,150.05),(111,25,1,234.07),(111,150,2,23.60),(112,57,1,116.29),(112,117,1,12.08),(112,121,2,21.31),(113,14,2,135.37),(114,125,1,21.09),(114,152,1,66.56),(115,123,3,21.30),(116,38,3,147.23),(117,4,2,150.05),(117,10,1,82.83),(118,48,2,75.94),(119,97,2,22.31),(120,34,3,83.06),(120,40,3,251.86),(120,121,3,21.31),(121,35,3,72.40),(121,125,2,21.09),(121,126,1,28.56),(122,23,3,238.20),(122,137,2,80.59),(123,26,1,155.20),(123,132,3,39.59),(124,97,1,22.31),(124,154,1,69.99),(125,28,1,140.51),(125,90,1,97.84),(126,39,1,218.40),(127,27,2,166.43),(127,41,2,147.16),(127,159,1,135.10),(128,145,3,71.60),(129,11,3,65.74),(129,74,3,104.27),(129,161,2,54.45),(130,63,3,74.89),(130,96,2,21.88),(131,22,2,79.82),(131,126,1,28.56),(132,1,2,234.14),(132,77,1,93.23),(133,42,3,63.92),(134,8,3,216.57),(134,98,1,18.98),(134,114,1,38.47),(135,60,1,149.37),(136,94,1,54.72),(136,136,1,59.85),(137,100,1,21.18),(138,12,2,22.48),(138,66,1,125.81),(138,76,3,100.64),(139,29,3,143.28),(139,91,1,53.53),(140,4,2,150.05),(141,25,3,234.07),(141,151,3,19.50),(142,90,1,97.84),(142,124,2,12.13),(143,36,1,159.60),(143,54,2,16.11),(144,31,3,123.31),(145,106,3,54.06),(146,85,3,73.41),(146,94,1,54.72),(147,50,2,113.28),(147,109,1,20.26),(148,101,3,21.72),(148,113,2,50.43),(149,28,3,140.51),(150,31,3,123.31);
/*!40000 ALTER TABLE `sale_item` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_sale_item_before_insert` BEFORE INSERT ON `sale_item` FOR EACH ROW BEGIN
    DECLARE v_stock  INT;
    DECLARE v_status VARCHAR(20);
    DECLARE v_price  DECIMAL(10,2);
    SELECT stock_qty, listing_status, price INTO v_stock, v_status, v_price
      FROM store_inventory WHERE listing_id = NEW.listing_id;
    IF v_status <> 'active' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Listing is not active and cannot be sold.';
    END IF;
    IF v_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough stock for this listing.';
    END IF;
    IF NEW.unit_price IS NULL OR NEW.unit_price = 0 THEN
        SET NEW.unit_price = v_price;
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
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_sale_item_after_insert` AFTER INSERT ON `sale_item` FOR EACH ROW BEGIN
    UPDATE store_inventory
       SET stock_qty = stock_qty - NEW.quantity
     WHERE listing_id = NEW.listing_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `store`
--

DROP TABLE IF EXISTS `store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `store` (
  `website_url` varchar(255) NOT NULL,
  `store_name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`website_url`),
  UNIQUE KEY `store_name` (`store_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store`
--

LOCK TABLES `store` WRITE;
/*!40000 ALTER TABLE `store` DISABLE KEYS */;
INSERT INTO `store` VALUES ('https://outlet.shopsphere.com','ShopSphere Outlet','Discounted and clearance merchandise.'),('https://www.shopsphere.com','ShopSphere','General marketplace for everyday goods.');
/*!40000 ALTER TABLE `store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store_inventory`
--

DROP TABLE IF EXISTS `store_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `store_inventory` (
  `listing_id` int NOT NULL AUTO_INCREMENT,
  `retailer_email` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_qty` int NOT NULL DEFAULT '0',
  `listing_status` enum('active','inactive','out_of_stock') NOT NULL DEFAULT 'active',
  PRIMARY KEY (`listing_id`),
  UNIQUE KEY `uq_listing` (`retailer_email`,`product_id`),
  KEY `fk_listing_product` (`product_id`),
  CONSTRAINT `fk_listing_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_listing_retailer` FOREIGN KEY (`retailer_email`) REFERENCES `retailer` (`contact_email`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_listing_price` CHECK ((`price` > 0)),
  CONSTRAINT `chk_listing_stock` CHECK ((`stock_qty` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=163 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_inventory`
--

LOCK TABLES `store_inventory` WRITE;
/*!40000 ALTER TABLE `store_inventory` DISABLE KEYS */;
INSERT INTO `store_inventory` VALUES (1,'trailheadoutfitters@sellers.shopsphere.com',1,234.14,97,'active'),(2,'urbanthread@sellers.shopsphere.com',1,227.40,220,'active'),(3,'velocityfitness@sellers.shopsphere.com',2,172.72,156,'active'),(4,'littlesproutkids@sellers.shopsphere.com',2,150.05,268,'active'),(5,'northwindsports@sellers.shopsphere.com',3,143.47,179,'active'),(6,'gearboxtools@sellers.shopsphere.com',3,124.80,170,'active'),(7,'trailheadoutfitters@sellers.shopsphere.com',3,113.43,41,'active'),(8,'pixelparade@sellers.shopsphere.com',4,216.57,149,'active'),(9,'northwindsports@sellers.shopsphere.com',5,71.29,87,'active'),(10,'brightsidebeauty@sellers.shopsphere.com',5,82.83,179,'active'),(11,'copperkettlekitchen@sellers.shopsphere.com',5,65.74,162,'active'),(12,'trailheadoutfitters@sellers.shopsphere.com',6,22.48,40,'active'),(13,'harborgoods@sellers.shopsphere.com',6,20.01,247,'active'),(14,'littlesproutkids@sellers.shopsphere.com',7,135.37,96,'active'),(15,'urbanthread@sellers.shopsphere.com',7,124.62,132,'active'),(16,'pixelparade@sellers.shopsphere.com',7,144.41,54,'active'),(17,'summitsupplyco@sellers.shopsphere.com',8,117.05,263,'active'),(18,'copperkettlekitchen@sellers.shopsphere.com',8,104.11,59,'inactive'),(19,'paperleafbooks@sellers.shopsphere.com',8,118.75,211,'active'),(20,'brightsidebeauty@sellers.shopsphere.com',9,66.63,120,'active'),(21,'summitsupplyco@sellers.shopsphere.com',9,68.92,227,'inactive'),(22,'petalpaw@sellers.shopsphere.com',9,79.82,51,'active'),(23,'harborgoods@sellers.shopsphere.com',10,238.20,268,'active'),(24,'mapleoakhome@sellers.shopsphere.com',10,239.89,193,'active'),(25,'gearboxtools@sellers.shopsphere.com',10,234.07,244,'active'),(26,'paperleafbooks@sellers.shopsphere.com',11,155.20,290,'active'),(27,'summitsupplyco@sellers.shopsphere.com',11,166.43,201,'active'),(28,'petalpaw@sellers.shopsphere.com',11,140.51,150,'active'),(29,'littlesproutkids@sellers.shopsphere.com',12,143.28,95,'active'),(30,'brightsidebeauty@sellers.shopsphere.com',12,143.36,251,'active'),(31,'pixelparade@sellers.shopsphere.com',13,123.31,131,'active'),(32,'gearboxtools@sellers.shopsphere.com',13,136.53,84,'active'),(33,'harborgoods@sellers.shopsphere.com',13,133.08,281,'active'),(34,'bluefinelectronics@sellers.shopsphere.com',14,83.06,287,'active'),(35,'littlesproutkids@sellers.shopsphere.com',14,72.40,247,'active'),(36,'trailheadoutfitters@sellers.shopsphere.com',15,159.60,108,'active'),(37,'pixelparade@sellers.shopsphere.com',15,138.90,194,'active'),(38,'urbanthread@sellers.shopsphere.com',15,147.23,160,'active'),(39,'brightsidebeauty@sellers.shopsphere.com',16,218.40,168,'active'),(40,'gearboxtools@sellers.shopsphere.com',16,251.86,193,'active'),(41,'mapleoakhome@sellers.shopsphere.com',17,147.16,205,'active'),(42,'brightsidebeauty@sellers.shopsphere.com',18,63.92,88,'active'),(43,'urbanthread@sellers.shopsphere.com',18,65.38,227,'active'),(44,'copperkettlekitchen@sellers.shopsphere.com',18,60.67,54,'active'),(45,'urbanthread@sellers.shopsphere.com',19,50.90,86,'active'),(46,'mapleoakhome@sellers.shopsphere.com',20,80.77,194,'active'),(47,'bluefinelectronics@sellers.shopsphere.com',21,74.12,230,'active'),(48,'mapleoakhome@sellers.shopsphere.com',21,75.94,42,'active'),(49,'harborgoods@sellers.shopsphere.com',22,108.69,266,'active'),(50,'mapleoakhome@sellers.shopsphere.com',22,113.28,252,'active'),(51,'summitsupplyco@sellers.shopsphere.com',23,151.59,239,'active'),(52,'bluefinelectronics@sellers.shopsphere.com',23,133.92,158,'active'),(53,'littlesproutkids@sellers.shopsphere.com',23,128.54,109,'inactive'),(54,'pixelparade@sellers.shopsphere.com',24,16.11,167,'active'),(55,'petalpaw@sellers.shopsphere.com',24,16.45,42,'active'),(56,'summitsupplyco@sellers.shopsphere.com',25,112.39,154,'active'),(57,'bluefinelectronics@sellers.shopsphere.com',25,116.29,214,'active'),(58,'pixelparade@sellers.shopsphere.com',25,95.79,252,'inactive'),(59,'littlesproutkids@sellers.shopsphere.com',26,33.65,174,'active'),(60,'paperleafbooks@sellers.shopsphere.com',27,149.37,143,'active'),(61,'mapleoakhome@sellers.shopsphere.com',27,136.80,267,'active'),(62,'copperkettlekitchen@sellers.shopsphere.com',27,157.05,264,'active'),(63,'pixelparade@sellers.shopsphere.com',28,74.89,165,'active'),(64,'velocityfitness@sellers.shopsphere.com',28,71.01,247,'active'),(65,'urbanthread@sellers.shopsphere.com',29,94.51,88,'active'),(66,'urbanthread@sellers.shopsphere.com',30,125.81,133,'active'),(67,'harborgoods@sellers.shopsphere.com',31,94.68,79,'active'),(68,'petalpaw@sellers.shopsphere.com',31,115.04,107,'active'),(69,'urbanthread@sellers.shopsphere.com',31,106.28,286,'active'),(70,'bluefinelectronics@sellers.shopsphere.com',32,113.24,37,'active'),(71,'gearboxtools@sellers.shopsphere.com',32,113.58,283,'active'),(72,'littlesproutkids@sellers.shopsphere.com',33,88.93,93,'active'),(73,'urbanthread@sellers.shopsphere.com',33,88.20,99,'active'),(74,'northwindsports@sellers.shopsphere.com',33,104.27,66,'active'),(75,'petalpaw@sellers.shopsphere.com',34,88.03,181,'inactive'),(76,'petalpaw@sellers.shopsphere.com',35,100.64,130,'active'),(77,'mapleoakhome@sellers.shopsphere.com',35,93.23,105,'active'),(78,'mapleoakhome@sellers.shopsphere.com',36,54.64,152,'active'),(79,'copperkettlekitchen@sellers.shopsphere.com',36,58.78,60,'active'),(80,'gearboxtools@sellers.shopsphere.com',37,95.37,278,'active'),(81,'pixelparade@sellers.shopsphere.com',37,95.12,248,'active'),(82,'copperkettlekitchen@sellers.shopsphere.com',37,99.06,53,'active'),(83,'velocityfitness@sellers.shopsphere.com',38,42.53,148,'active'),(84,'paperleafbooks@sellers.shopsphere.com',39,71.58,164,'inactive'),(85,'northwindsports@sellers.shopsphere.com',39,73.41,241,'active'),(86,'harborgoods@sellers.shopsphere.com',40,75.28,109,'active'),(87,'gearboxtools@sellers.shopsphere.com',40,83.87,204,'active'),(88,'littlesproutkids@sellers.shopsphere.com',40,67.56,43,'active'),(89,'petalpaw@sellers.shopsphere.com',41,37.27,215,'active'),(90,'gearboxtools@sellers.shopsphere.com',42,97.84,156,'active'),(91,'harborgoods@sellers.shopsphere.com',43,53.53,90,'active'),(92,'velocityfitness@sellers.shopsphere.com',43,50.51,233,'active'),(93,'northwindsports@sellers.shopsphere.com',43,58.45,232,'active'),(94,'brightsidebeauty@sellers.shopsphere.com',44,54.72,290,'active'),(95,'summitsupplyco@sellers.shopsphere.com',44,59.73,204,'active'),(96,'urbanthread@sellers.shopsphere.com',45,21.88,282,'active'),(97,'paperleafbooks@sellers.shopsphere.com',45,22.31,167,'active'),(98,'pixelparade@sellers.shopsphere.com',45,18.98,97,'active'),(99,'summitsupplyco@sellers.shopsphere.com',46,21.19,100,'active'),(100,'mapleoakhome@sellers.shopsphere.com',46,21.18,293,'active'),(101,'trailheadoutfitters@sellers.shopsphere.com',46,21.72,113,'active'),(102,'summitsupplyco@sellers.shopsphere.com',47,54.59,103,'active'),(103,'bluefinelectronics@sellers.shopsphere.com',48,18.70,262,'active'),(104,'petalpaw@sellers.shopsphere.com',48,19.52,202,'active'),(105,'velocityfitness@sellers.shopsphere.com',48,22.67,233,'active'),(106,'summitsupplyco@sellers.shopsphere.com',49,54.06,269,'active'),(107,'harborgoods@sellers.shopsphere.com',49,49.49,140,'active'),(108,'velocityfitness@sellers.shopsphere.com',49,51.67,142,'active'),(109,'petalpaw@sellers.shopsphere.com',50,20.26,195,'active'),(110,'velocityfitness@sellers.shopsphere.com',50,21.53,82,'active'),(111,'velocityfitness@sellers.shopsphere.com',51,55.15,288,'active'),(112,'harborgoods@sellers.shopsphere.com',51,46.82,292,'active'),(113,'copperkettlekitchen@sellers.shopsphere.com',51,50.43,51,'active'),(114,'bluefinelectronics@sellers.shopsphere.com',52,38.47,51,'active'),(115,'northwindsports@sellers.shopsphere.com',52,39.47,164,'active'),(116,'littlesproutkids@sellers.shopsphere.com',53,28.96,156,'active'),(117,'littlesproutkids@sellers.shopsphere.com',54,12.08,73,'active'),(118,'summitsupplyco@sellers.shopsphere.com',55,21.29,171,'active'),(119,'petalpaw@sellers.shopsphere.com',55,19.86,144,'inactive'),(120,'pixelparade@sellers.shopsphere.com',55,19.74,225,'active'),(121,'paperleafbooks@sellers.shopsphere.com',56,21.31,75,'active'),(122,'harborgoods@sellers.shopsphere.com',56,21.53,144,'active'),(123,'littlesproutkids@sellers.shopsphere.com',56,21.30,194,'active'),(124,'petalpaw@sellers.shopsphere.com',57,12.13,271,'active'),(125,'petalpaw@sellers.shopsphere.com',58,21.09,153,'active'),(126,'northwindsports@sellers.shopsphere.com',59,28.56,121,'active'),(127,'pixelparade@sellers.shopsphere.com',59,29.49,84,'active'),(128,'northwindsports@sellers.shopsphere.com',60,32.83,277,'active'),(129,'mapleoakhome@sellers.shopsphere.com',60,29.43,173,'active'),(130,'northwindsports@sellers.shopsphere.com',61,46.10,114,'active'),(131,'pixelparade@sellers.shopsphere.com',61,40.38,117,'active'),(132,'velocityfitness@sellers.shopsphere.com',61,39.59,267,'active'),(133,'mapleoakhome@sellers.shopsphere.com',62,19.85,65,'active'),(134,'paperleafbooks@sellers.shopsphere.com',62,17.68,213,'active'),(135,'mapleoakhome@sellers.shopsphere.com',63,62.53,177,'active'),(136,'littlesproutkids@sellers.shopsphere.com',63,59.85,102,'active'),(137,'pixelparade@sellers.shopsphere.com',64,80.59,75,'active'),(138,'gearboxtools@sellers.shopsphere.com',65,96.21,114,'active'),(139,'brightsidebeauty@sellers.shopsphere.com',65,94.58,105,'active'),(140,'littlesproutkids@sellers.shopsphere.com',65,82.57,163,'active'),(141,'paperleafbooks@sellers.shopsphere.com',66,21.83,288,'active'),(142,'bluefinelectronics@sellers.shopsphere.com',66,20.28,64,'active'),(143,'gearboxtools@sellers.shopsphere.com',66,22.36,63,'active'),(144,'pixelparade@sellers.shopsphere.com',67,81.96,208,'active'),(145,'trailheadoutfitters@sellers.shopsphere.com',68,71.60,126,'active'),(146,'harborgoods@sellers.shopsphere.com',68,73.95,100,'active'),(147,'pixelparade@sellers.shopsphere.com',68,67.16,158,'active'),(148,'urbanthread@sellers.shopsphere.com',69,23.15,179,'active'),(149,'summitsupplyco@sellers.shopsphere.com',69,19.40,157,'active'),(150,'trailheadoutfitters@sellers.shopsphere.com',69,23.60,250,'active'),(151,'littlesproutkids@sellers.shopsphere.com',70,19.50,294,'active'),(152,'gearboxtools@sellers.shopsphere.com',71,66.56,215,'active'),(153,'urbanthread@sellers.shopsphere.com',71,65.24,168,'active'),(154,'petalpaw@sellers.shopsphere.com',72,69.99,177,'active'),(155,'urbanthread@sellers.shopsphere.com',73,125.37,294,'active'),(156,'gearboxtools@sellers.shopsphere.com',73,136.96,112,'active'),(157,'brightsidebeauty@sellers.shopsphere.com',74,49.84,148,'active'),(158,'gearboxtools@sellers.shopsphere.com',75,119.73,210,'active'),(159,'copperkettlekitchen@sellers.shopsphere.com',75,135.10,165,'active'),(160,'velocityfitness@sellers.shopsphere.com',75,136.40,123,'active'),(161,'bluefinelectronics@sellers.shopsphere.com',76,54.45,115,'active'),(162,'mapleoakhome@sellers.shopsphere.com',76,52.35,70,'active');
/*!40000 ALTER TABLE `store_inventory` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_inventory_before_update` BEFORE UPDATE ON `store_inventory` FOR EACH ROW BEGIN
    IF NEW.stock_qty = 0 AND NEW.listing_status = 'active' THEN
        SET NEW.listing_status = 'out_of_stock';
    ELSEIF NEW.stock_qty > 0 AND NEW.listing_status = 'out_of_stock' THEN
        SET NEW.listing_status = 'active';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `zip_code`
--

DROP TABLE IF EXISTS `zip_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zip_code` (
  `zip_code` char(5) NOT NULL,
  `city` varchar(80) NOT NULL,
  `state` char(2) NOT NULL,
  PRIMARY KEY (`zip_code`),
  CONSTRAINT `chk_state_format` CHECK (regexp_like(`state`,_latin1'^[A-Z]{2}$')),
  CONSTRAINT `chk_zip_format` CHECK (regexp_like(`zip_code`,_latin1'^[0-9]{5}$'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zip_code`
--

LOCK TABLES `zip_code` WRITE;
/*!40000 ALTER TABLE `zip_code` DISABLE KEYS */;
INSERT INTO `zip_code` VALUES ('01701','Framingham','MA'),('02115','Boston','MA'),('02116','Boston','MA'),('02139','Cambridge','MA'),('02144','Somerville','MA'),('02453','Waltham','MA'),('02903','Providence','RI'),('03101','Manchester','NH'),('03301','Concord','NH'),('04101','Portland','ME'),('06103','Hartford','CT'),('10001','New York','NY'),('11201','Brooklyn','NY'),('19103','Philadelphia','PA'),('20001','Washington','DC'),('28202','Charlotte','NC'),('30303','Atlanta','GA'),('33101','Miami','FL'),('37203','Nashville','TN'),('43215','Columbus','OH'),('48226','Detroit','MI'),('55401','Minneapolis','MN'),('60601','Chicago','IL'),('73301','Austin','TX'),('80202','Denver','CO'),('85004','Phoenix','AZ'),('90012','Los Angeles','CA'),('94105','San Francisco','CA'),('97201','Portland','OR'),('98101','Seattle','WA');
/*!40000 ALTER TABLE `zip_code` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'ecommerce_site'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `ev_cancel_unpaid_orders` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = latin1 */ ;;
/*!50003 SET character_set_results = latin1 */ ;;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `ev_cancel_unpaid_orders` ON SCHEDULE EVERY 1 DAY STARTS '2026-12-01 03:00:00' ON COMPLETION NOT PRESERVE ENABLE DO CALL sp_cancel_unpaid_orders() */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
/*!50106 DROP EVENT IF EXISTS `ev_purge_stale_carts` */;;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = latin1 */ ;;
/*!50003 SET character_set_results = latin1 */ ;;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `ev_purge_stale_carts` ON SCHEDULE EVERY 1 DAY STARTS '2026-12-01 02:00:00' ON COMPLETION NOT PRESERVE ENABLE DO DELETE FROM checkout_cart WHERE updated_at < NOW() - INTERVAL 30 DAY */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'ecommerce_site'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_listing_units_sold` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_listing_units_sold`(p_listing_id INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_units INT;
    SELECT COALESCE(SUM(quantity), 0) INTO v_units FROM sale_item WHERE listing_id = p_listing_id;
    RETURN v_units;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_order_total` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_order_total`(p_sale_id INT) RETURNS decimal(10,2)
    READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2);
    SELECT COALESCE(SUM(quantity * unit_price), 0) INTO v_total
      FROM sale_item WHERE sale_id = p_sale_id;
    RETURN v_total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_product_avg_rating` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_product_avg_rating`(p_product_id INT) RETURNS decimal(3,2)
    READS SQL DATA
BEGIN
    DECLARE v_avg DECIMAL(3,2);
    SELECT ROUND(AVG(rating), 2) INTO v_avg FROM review WHERE product_id = p_product_id;
    RETURN v_avg;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_listing` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_listing`(IN p_retailer VARCHAR(255), IN p_product INT,
                                IN p_price DECIMAL(10,2), IN p_stock INT, IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This retailer already lists that product. Edit the existing listing instead.';
    DECLARE EXIT HANDLER FOR 1452
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer or product does not exist.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Price must be greater than 0 and stock cannot be negative.';
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid listing status.';
    INSERT INTO store_inventory (retailer_email, product_id, price, stock_qty, listing_status)
    VALUES (p_retailer, p_product, p_price, p_stock,
            IF(p_stock = 0 AND p_status = 'active', 'out_of_stock', p_status));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_product`(IN p_name VARCHAR(150), IN p_category VARCHAR(50),
                                IN p_brand VARCHAR(80), IN p_description TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'That product already exists for this brand.';
    IF TRIM(p_name) = '' OR TRIM(p_category) = '' OR TRIM(p_brand) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Name, category and brand are required.';
    END IF;
    INSERT INTO product (product_name, category, brand, description)
    VALUES (TRIM(p_name), TRIM(p_category), TRIM(p_brand), NULLIF(TRIM(p_description), ''));
    SELECT LAST_INSERT_ID() AS product_id;                 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_retailer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_retailer`(IN p_email VARCHAR(255), IN p_name VARCHAR(100),
                                 IN p_website VARCHAR(255))
BEGIN
    
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A retailer with that e-mail or name already exists.';
    DECLARE EXIT HANDLER FOR 1452
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Selected store does not exist.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Please enter a valid e-mail address.';
    IF TRIM(p_name) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer name is required.';
    END IF;
    INSERT INTO retailer (contact_email, retailer_name, website_url)
    VALUES (LOWER(TRIM(p_email)), TRIM(p_name), p_website);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cancel_unpaid_orders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cancel_unpaid_orders`()
BEGIN
    DROP TEMPORARY TABLE IF EXISTS tmp_stale_orders;
    CREATE TEMPORARY TABLE tmp_stale_orders AS
        SELECT s.sale_id
          FROM sale s LEFT JOIN payment p ON p.sale_id = s.sale_id
         WHERE s.order_status = 'pending'
           AND s.order_date < NOW() - INTERVAL 14 DAY
           AND (p.payment_id IS NULL OR p.payment_status IN ('pending','failed'));
    UPDATE sale SET order_status = 'cancelled'
     WHERE sale_id IN (SELECT sale_id FROM tmp_stale_orders);   
    DROP TEMPORARY TABLE tmp_stale_orders;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_dashboard_counts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_dashboard_counts`()
BEGIN
    SELECT (SELECT COUNT(*) FROM product)                                AS products,
           (SELECT COUNT(*) FROM retailer)                               AS retailers,
           (SELECT COUNT(*) FROM store_inventory)                        AS listings,
           (SELECT COUNT(*) FROM app_user)                               AS customers,
           (SELECT COUNT(*) FROM sale WHERE order_status = 'pending')    AS pending_orders,
           (SELECT COUNT(*) FROM review)                                 AS reviews,
           (SELECT COUNT(*) FROM store_inventory
             WHERE listing_status = 'out_of_stock')                      AS out_of_stock;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_customer`(IN p_email VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this customer has order history that must be kept.';
    DELETE FROM app_user WHERE email = p_email;            
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Customer not found.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_listing` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_listing`(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this listing appears in past orders. Set it to inactive instead.';
    DELETE FROM store_inventory WHERE listing_id = p_id;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Listing not found.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_product`(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this product has been sold. Set its listings to inactive instead.';
    DELETE FROM product WHERE product_id = p_id;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_retailer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_retailer`(IN p_email VARCHAR(255))
BEGIN
    
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this retailer has listings that appear in past orders. Set those listings to inactive instead.';
    DELETE FROM retailer WHERE contact_email = p_email;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer not found.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_review` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_review`(IN p_id INT)
BEGIN
    DELETE FROM review WHERE review_id = p_id;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Review not found.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_admin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_admin`(IN p_username VARCHAR(50))
BEGIN
    SELECT username, password_hash, full_name, position FROM admin WHERE username = p_username;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_customer`(IN p_email VARCHAR(255))
BEGIN
    SELECT email, username, created_at FROM app_user WHERE email = p_email;

    SELECT a.address_id, a.recipient_name, a.street_address, z.city, z.state, a.zip_code
      FROM address a JOIN zip_code z ON z.zip_code = a.zip_code
     WHERE a.user_email = p_email;

    SELECT p.product_name, r.retailer_name, ci.quantity, si.price,
           ci.quantity * si.price AS line_total
      FROM checkout_cart c
      JOIN cart_item ci       ON ci.cart_id     = c.cart_id
      JOIN store_inventory si ON si.listing_id  = ci.listing_id
      JOIN product p          ON p.product_id   = si.product_id
      JOIN retailer r         ON r.contact_email = si.retailer_email
     WHERE c.user_email = p_email;

    SELECT s.sale_id, s.order_date, s.order_status, fn_order_total(s.sale_id) AS total,
           COALESCE(pay.payment_status, 'none') AS payment_status
      FROM sale s LEFT JOIN payment pay ON pay.sale_id = s.sale_id
     WHERE s.user_email = p_email
     ORDER BY s.order_date DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_listing` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_listing`(IN p_id INT)
BEGIN
    SELECT listing_id, retailer_email, product_id, price, stock_qty, listing_status
      FROM store_inventory WHERE listing_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_product`(IN p_id INT)
BEGIN
    SELECT product_id, product_name, category, brand, description FROM product WHERE product_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_retailer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_retailer`(IN p_email VARCHAR(255))
BEGIN
    SELECT contact_email, retailer_name, website_url FROM retailer WHERE contact_email = p_email;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_sale` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_sale`(IN p_id INT)
BEGIN
    SELECT s.sale_id, s.order_date, s.order_status, u.username, u.email,
           a.recipient_name, a.street_address, z.city, z.state, a.zip_code,
           fn_order_total(s.sale_id) AS total,
           p.amount, p.payment_status, p.paid_at,
           d.carrier, d.tracking_number, d.delivery_status
      FROM sale s
      JOIN app_user u      ON u.email      = s.user_email
      JOIN address a       ON a.address_id = s.address_id
      JOIN zip_code z      ON z.zip_code   = a.zip_code
      LEFT JOIN payment p  ON p.sale_id    = s.sale_id
      LEFT JOIN delivery d ON d.sale_id    = s.sale_id
     WHERE s.sale_id = p_id;

    SELECT pr.product_name, r.retailer_name, it.quantity, it.unit_price,
           it.quantity * it.unit_price AS line_total
      FROM sale_item it
      JOIN store_inventory si ON si.listing_id   = it.listing_id
      JOIN product pr         ON pr.product_id   = si.product_id
      JOIN retailer r         ON r.contact_email = si.retailer_email
     WHERE it.sale_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_customers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_customers`(IN p_search VARCHAR(100))
BEGIN
    SELECT u.email, u.username, u.created_at,
           (SELECT COUNT(*) FROM sale s WHERE s.user_email = u.email) AS orders
      FROM app_user u
     WHERE p_search IS NULL OR p_search = ''
        OR u.email    LIKE CONCAT('%', p_search, '%')
        OR u.username LIKE CONCAT('%', p_search, '%')
     ORDER BY u.username;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_listings` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_listings`(IN p_search VARCHAR(100))
BEGIN
    SELECT si.listing_id, p.product_name, p.brand, r.retailer_name,
           si.price, si.stock_qty, si.listing_status,
           fn_listing_units_sold(si.listing_id) AS units_sold
      FROM store_inventory si
      JOIN product  p ON p.product_id     = si.product_id
      JOIN retailer r ON r.contact_email  = si.retailer_email
     WHERE p_search IS NULL OR p_search = ''
        OR p.product_name  LIKE CONCAT('%', p_search, '%')
        OR r.retailer_name LIKE CONCAT('%', p_search, '%')
     ORDER BY p.product_name, r.retailer_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_products` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_products`(IN p_search VARCHAR(100))
BEGIN
    SELECT p.product_id, p.product_name, p.category, p.brand,
           fn_product_avg_rating(p.product_id) AS avg_rating,
           COUNT(si.listing_id)                AS listings
      FROM product p
      LEFT JOIN store_inventory si ON si.product_id = p.product_id
     WHERE p_search IS NULL OR p_search = ''
        OR p.product_name LIKE CONCAT('%', p_search, '%')
        OR p.brand        LIKE CONCAT('%', p_search, '%')
        OR p.category     LIKE CONCAT('%', p_search, '%')
     GROUP BY p.product_id
     ORDER BY p.product_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_retailers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_retailers`()
BEGIN
    SELECT r.contact_email, r.retailer_name, s.store_name,
           COUNT(si.listing_id) AS listings
      FROM retailer r
      JOIN store s ON s.website_url = r.website_url
      LEFT JOIN store_inventory si ON si.retailer_email = r.contact_email
     GROUP BY r.contact_email, r.retailer_name, s.store_name
     ORDER BY r.retailer_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_reviews` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_reviews`(IN p_max_rating INT)
BEGIN
    SELECT rv.review_id, p.product_name, u.username, rv.rating, rv.comment, rv.created_at
      FROM review rv
      JOIN product p  ON p.product_id = rv.product_id
      JOIN app_user u ON u.email      = rv.user_email
     WHERE p_max_rating IS NULL OR rv.rating <= p_max_rating
     ORDER BY rv.created_at DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_sales` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_sales`(IN p_status VARCHAR(20))
BEGIN
    SELECT s.sale_id, s.order_date, u.username, s.order_status,
           fn_order_total(s.sale_id)              AS total,
           COALESCE(p.payment_status, 'none')     AS payment_status,
           COALESCE(d.delivery_status, 'none')    AS delivery_status
      FROM sale s
      JOIN app_user u      ON u.email   = s.user_email
      LEFT JOIN payment p  ON p.sale_id = s.sale_id
      LEFT JOIN delivery d ON d.sale_id = s.sale_id
     WHERE p_status IS NULL OR p_status = '' OR s.order_status = p_status
     ORDER BY s.order_date DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_list_stores` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_list_stores`()
BEGIN
    SELECT website_url, store_name FROM store ORDER BY store_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_product_options` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_product_options`()
BEGIN
    SELECT product_id, CONCAT(product_name, ' (', brand, ')') AS label FROM product ORDER BY product_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_report_category_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_report_category_summary`()
BEGIN
    SELECT p.category,
           COUNT(DISTINCT p.product_id)                                   AS products,
           ROUND(AVG(rv.rating), 2)                                       AS avg_rating,
           (SELECT COALESCE(SUM(it.quantity), 0)
              FROM sale_item it
              JOIN store_inventory si ON si.listing_id = it.listing_id
              JOIN product p2 ON p2.product_id = si.product_id
              JOIN sale s ON s.sale_id = it.sale_id
             WHERE p2.category = p.category AND s.order_status <> 'cancelled') AS units_sold
      FROM product p
      LEFT JOIN review rv ON rv.product_id = p.product_id
     GROUP BY p.category
     ORDER BY units_sold DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_report_monthly_sales` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_report_monthly_sales`()
BEGIN
    SELECT DATE_FORMAT(s.order_date, '%Y-%m')  AS month,
           COUNT(DISTINCT s.sale_id)            AS orders,
           SUM(it.quantity * it.unit_price)     AS revenue
      FROM sale s JOIN sale_item it ON it.sale_id = s.sale_id
     WHERE s.order_status = 'completed'
     GROUP BY month
     ORDER BY month;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_report_restock_alerts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_report_restock_alerts`(IN p_threshold INT)
BEGIN
    SELECT p.product_name, r.retailer_name, si.stock_qty,
           fn_listing_units_sold(si.listing_id) AS units_sold
      FROM store_inventory si
      JOIN product p  ON p.product_id     = si.product_id
      JOIN retailer r ON r.contact_email  = si.retailer_email
     WHERE si.stock_qty <= p_threshold AND si.listing_status <> 'inactive'
     ORDER BY units_sold DESC, si.stock_qty
     LIMIT 25;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_report_revenue_by_retailer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_report_revenue_by_retailer`()
BEGIN
    SELECT r.retailer_name,
           COUNT(DISTINCT s.sale_id)          AS orders,
           SUM(it.quantity)                   AS units,
           SUM(it.quantity * it.unit_price)   AS revenue
      FROM sale s
      JOIN sale_item it       ON it.sale_id      = s.sale_id
      JOIN store_inventory si ON si.listing_id   = it.listing_id
      JOIN retailer r         ON r.contact_email = si.retailer_email
     WHERE s.order_status = 'completed'
     GROUP BY r.retailer_name
     ORDER BY revenue DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_retailer_options` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_retailer_options`()
BEGIN
    SELECT contact_email, retailer_name FROM retailer ORDER BY retailer_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_customer`(IN p_old_email VARCHAR(255), IN p_new_email VARCHAR(255),
                                    IN p_username VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'That e-mail or username is already taken.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Please enter a valid e-mail address.';
    IF NOT EXISTS (SELECT 1 FROM app_user WHERE email = p_old_email) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Customer not found.';
    END IF;
    IF TRIM(p_username) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Username is required.';
    END IF;
    
    UPDATE app_user SET email = LOWER(TRIM(p_new_email)), username = TRIM(p_username)
     WHERE email = p_old_email;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_delivery` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_delivery`(IN p_id INT, IN p_status VARCHAR(20),
                                    IN p_carrier VARCHAR(50), IN p_tracking VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A tracking number is required once a package is shipped.';
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'That tracking number is already used by another delivery.';
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid delivery status.';
    IF NOT EXISTS (SELECT 1 FROM sale WHERE sale_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order not found.';
    END IF;
    IF (SELECT order_status FROM sale WHERE sale_id = p_id) = 'cancelled' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cancelled orders cannot be shipped.';
    END IF;
    IF TRIM(p_carrier) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Carrier is required.';
    END IF;
    INSERT INTO delivery (sale_id, carrier, tracking_number, delivery_status)
    VALUES (p_id, TRIM(p_carrier), NULLIF(TRIM(p_tracking), ''), p_status)
    ON DUPLICATE KEY UPDATE
        carrier         = VALUES(carrier),
        tracking_number = VALUES(tracking_number),
        delivery_status = VALUES(delivery_status);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_listing` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_listing`(IN p_id INT, IN p_price DECIMAL(10,2), IN p_stock INT,
                                   IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Price must be greater than 0 and stock cannot be negative.';
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid listing status.';
    IF NOT EXISTS (SELECT 1 FROM store_inventory WHERE listing_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Listing not found.';
    END IF;
    UPDATE store_inventory
       SET price = p_price, stock_qty = p_stock, listing_status = p_status
     WHERE listing_id = p_id;                              
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_order_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_order_status`(IN p_id INT, IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid order status.';
    IF NOT EXISTS (SELECT 1 FROM sale WHERE sale_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order not found.';
    END IF;
    
    IF p_status = 'completed' AND NOT EXISTS (
         SELECT 1 FROM payment pay JOIN delivery d ON d.sale_id = pay.sale_id
          WHERE pay.sale_id = p_id AND pay.payment_status = 'completed'
            AND d.delivery_status = 'delivered') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'An order can only be completed after payment is completed and the package is delivered.';
    END IF;
    UPDATE sale SET order_status = p_status WHERE sale_id = p_id;   
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_payment_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_payment_status`(IN p_id INT, IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid payment status.';
    IF NOT EXISTS (SELECT 1 FROM payment WHERE sale_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This order has no payment record.';
    END IF;
    UPDATE payment
       SET payment_status = p_status,
           paid_at = IF(p_status = 'completed', COALESCE(paid_at, NOW()), paid_at)
     WHERE sale_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_product`(IN p_id INT, IN p_name VARCHAR(150), IN p_category VARCHAR(50),
                                   IN p_brand VARCHAR(80), IN p_description TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another product already has that name and brand.';
    IF NOT EXISTS (SELECT 1 FROM product WHERE product_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found.';
    END IF;
    IF TRIM(p_name) = '' OR TRIM(p_category) = '' OR TRIM(p_brand) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Name, category and brand are required.';
    END IF;
    UPDATE product
       SET product_name = TRIM(p_name), category = TRIM(p_category),
           brand = TRIM(p_brand), description = NULLIF(TRIM(p_description), '')
     WHERE product_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_retailer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_retailer`(IN p_old_email VARCHAR(255), IN p_new_email VARCHAR(255),
                                    IN p_name VARCHAR(100), IN p_website VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another retailer already uses that e-mail or name.';
    DECLARE EXIT HANDLER FOR 1452
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Selected store does not exist.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Please enter a valid e-mail address.';
    IF NOT EXISTS (SELECT 1 FROM retailer WHERE contact_email = p_old_email) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer not found.';
    END IF;
    UPDATE retailer
       SET contact_email = LOWER(TRIM(p_new_email)),
           retailer_name = TRIM(p_name),
           website_url   = p_website
     WHERE contact_email = p_old_email;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 10:58:37
