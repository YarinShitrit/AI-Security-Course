-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: espocrm
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `account`
--

DROP TABLE IF EXISTS `account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(249) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `industry` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sic_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_address_street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_address_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_address_state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_address_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_address_postal_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address_street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address_state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address_postal_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_locked` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CREATED_AT_ID` (`created_at`,`id`),
  KEY `IDX_CREATED_AT` (`created_at`,`deleted`),
  KEY `IDX_NAME` (`name`,`deleted`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account`
--

LOCK TABLES `account` WRITE;
/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` VALUES ('4a33455cdcf717c1b','Acme Corp',0,'http://acme.test',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,'2026-11-27 14:44:19','2026-11-27 14:44:19','2026-11-27 14:44:19',NULL,'111bcb136ba62fc34',NULL,NULL,1),('68a5f31a4d8523e5c','Globex',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,'2026-11-27 14:44:19','2026-11-27 14:44:19','2026-11-27 14:44:19',NULL,'111bcb136ba62fc34',NULL,NULL,1);
/*!40000 ALTER TABLE `account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_contact`
--

DROP TABLE IF EXISTS `account_contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_contact` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_inactive` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ACCOUNT_ID_CONTACT_ID` (`account_id`,`contact_id`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_contact`
--

LOCK TABLES `account_contact` WRITE;
/*!40000 ALTER TABLE `account_contact` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_document`
--

DROP TABLE IF EXISTS `account_document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_document` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ACCOUNT_ID_DOCUMENT_ID` (`account_id`,`document_id`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_DOCUMENT_ID` (`document_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_document`
--

LOCK TABLES `account_document` WRITE;
/*!40000 ALTER TABLE `account_document` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_document` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_portal_user`
--

DROP TABLE IF EXISTS `account_portal_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_portal_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ID_ACCOUNT_ID` (`user_id`,`account_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_ACCOUNT_ID` (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_portal_user`
--

LOCK TABLES `account_portal_user` WRITE;
/*!40000 ALTER TABLE `account_portal_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_portal_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_target_list`
--

DROP TABLE IF EXISTS `account_target_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_target_list` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opted_out` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ACCOUNT_ID_TARGET_LIST_ID` (`account_id`,`target_list_id`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_target_list`
--

LOCK TABLES `account_target_list` WRITE;
/*!40000 ALTER TABLE `account_target_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_target_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `action_history_record`
--

DROP TABLE IF EXISTS `action_history_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `action_history_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `ip_address` varchar(39) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_token_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_log_record_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_TARGET` (`target_type`,`target_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_AUTH_TOKEN_ID` (`auth_token_id`),
  KEY `IDX_AUTH_LOG_RECORD_ID` (`auth_log_record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `action_history_record`
--

LOCK TABLES `action_history_record` WRITE;
/*!40000 ALTER TABLE `action_history_record` DISABLE KEYS */;
INSERT INTO `action_history_record` VALUES ('0c8820a952abc0b13',0,7,'Note',NULL,'create','2026-11-27 14:46:20','172.23.0.1','7a10d06154f34b0db','111bcb136ba62fc34',NULL,'e655a35726df5b8bb'),('3571b0f70b56425f6',0,6,'Email',NULL,'create','2026-11-27 14:46:20','172.23.0.1','a3cf49b05df636a13','111bcb136ba62fc34',NULL,'fc53fe3e783a010dd'),('561ba46808dcfd97b',0,8,'KnowledgeBaseArticle',NULL,'read','2026-11-27 14:46:27','172.23.0.1','9c0393fc36d1b8b0d','111bcb136ba62fc34','655894b844d13fb18','c1c5aa1e7b2852d8e'),('a8b028e7ba30ea556',0,2,'Account',NULL,'create','2026-11-27 14:44:19','172.23.0.1','68a5f31a4d8523e5c','111bcb136ba62fc34',NULL,'008a44b849036f739'),('afc64bde7cb278a68',0,5,'KnowledgeBaseArticle',NULL,'create','2026-11-27 14:46:19','172.23.0.1','9c0393fc36d1b8b0d','111bcb136ba62fc34',NULL,'eedf82e4dceb0431b'),('b918697327305fbbe',0,3,'Contact',NULL,'create','2026-11-27 14:44:20','172.23.0.1','08da252ca756821b8','111bcb136ba62fc34',NULL,'5575f193cbd37cc54'),('ca1c0b43d9f07f3b0',0,4,'Lead',NULL,'create','2026-11-27 14:44:20','172.23.0.1','caaae0504e7bede98','111bcb136ba62fc34',NULL,'06b8927f7e58aae6e'),('cb570398d7f1121be',0,1,'Account',NULL,'create','2026-11-27 14:44:19','172.23.0.1','4a33455cdcf717c1b','111bcb136ba62fc34',NULL,'f8a500349a54be903');
/*!40000 ALTER TABLE `action_history_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `address_country`
--

DROP TABLE IF EXISTS `address_country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_country` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_preferred` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NAME` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address_country`
--

LOCK TABLES `address_country` WRITE;
/*!40000 ALTER TABLE `address_country` DISABLE KEYS */;
/*!40000 ALTER TABLE `address_country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_log_record`
--

DROP TABLE IF EXISTS `app_log_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_log_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `message` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `level` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` int DEFAULT NULL,
  `exception_class` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `line` int DEFAULT NULL,
  `request_method` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_resource_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_LEVEL` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_log_record`
--

LOCK TABLES `app_log_record` WRITE;
/*!40000 ALTER TABLE `app_log_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_log_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_secret`
--

DROP TABLE IF EXISTS `app_secret`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_secret` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `delete_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NAME_DELETE_ID` (`name`,`delete_id`),
  KEY `IDX_NAME` (`name`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_secret`
--

LOCK TABLES `app_secret` WRITE;
/*!40000 ALTER TABLE `app_secret` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_secret` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `array_value`
--

DROP TABLE IF EXISTS `array_value`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `array_value` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attribute` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ENTITY_TYPE_VALUE` (`entity_type`,`value`),
  KEY `IDX_ENTITY_VALUE` (`entity_type`,`entity_id`,`value`),
  KEY `IDX_ENTITY` (`entity_id`,`entity_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `array_value`
--

LOCK TABLES `array_value` WRITE;
/*!40000 ALTER TABLE `array_value` DISABLE KEYS */;
/*!40000 ALTER TABLE `array_value` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attachment`
--

DROP TABLE IF EXISTS `attachment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attachment` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint DEFAULT NULL,
  `field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_being_uploaded` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `role` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `storage` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `storage_file_path` varchar(260) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `global` tinyint NOT NULL DEFAULT '0',
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_PARENT` (`parent_type`,`parent_id`),
  KEY `IDX_RELATED` (`related_id`,`related_type`),
  KEY `IDX_SOURCE` (`source_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attachment`
--

LOCK TABLES `attachment` WRITE;
/*!40000 ALTER TABLE `attachment` DISABLE KEYS */;
/*!40000 ALTER TABLE `attachment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_log_record`
--

DROP TABLE IF EXISTS `auth_log_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_log_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `is_denied` tinyint NOT NULL DEFAULT '0',
  `denial_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_time` double DEFAULT NULL,
  `request_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_method` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `authentication_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_token_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_IP_ADDRESS` (`ip_address`),
  KEY `IDX_IP_ADDRESS_REQUEST_TIME` (`ip_address`,`request_time`),
  KEY `IDX_REQUEST_TIME` (`request_time`),
  KEY `IDX_USERNAME_IP_ADDRESS` (`username`,`ip_address`),
  KEY `IDX_PORTAL_ID` (`portal_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_AUTH_TOKEN_ID` (`auth_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_log_record`
--

LOCK TABLES `auth_log_record` WRITE;
/*!40000 ALTER TABLE `auth_log_record` DISABLE KEYS */;
INSERT INTO `auth_log_record` VALUES ('008a44b849036f739',0,'admin','172.23.0.1','2026-11-27 14:44:19',0,NULL,1795790659.3075,'http://localhost/api/v1/Account','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('06b8927f7e58aae6e',0,'admin','172.23.0.1','2026-11-27 14:44:20',0,NULL,1795790660.582,'http://localhost/api/v1/Lead','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('0c2ea1f74becb68de',0,'admin','172.23.0.1','2026-11-27 14:44:50',0,NULL,1795790690.0827,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('5575f193cbd37cc54',0,'admin','172.23.0.1','2026-11-27 14:44:20',0,NULL,1795790660.1468,'http://localhost/api/v1/Contact','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('56bac80a3af55c04b',0,'admin','172.23.0.1','2026-11-27 14:44:50',0,NULL,1795790690.5168,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('6e9362428a8c1df01',0,'admin','172.23.0.1','2026-11-27 14:42:00',0,NULL,1795790520.0648,'http://localhost/api/v1/App/user','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('8709d2e026bb61975',0,'admin','172.23.0.1','2026-11-27 14:44:37',0,NULL,1795790677.3814,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('983d69a4163b893e2',0,'admin','172.23.0.1','2026-11-27 14:44:49',0,NULL,1795790689.6655,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('9fadac02c1155a6a6',0,'admin','172.23.0.1','2026-11-27 14:44:05',0,NULL,1795790645.8,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('a4d05a63cccb41573',0,'admin','172.23.0.1','2026-11-27 14:44:38',0,NULL,1795790678.6223,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('c1c5aa1e7b2852d8e',0,'admin','172.23.0.1','2026-11-27 14:45:20',0,NULL,1795790720.1302,'http://localhost/api/v1/App/user','GET','Espo',NULL,'111bcb136ba62fc34','655894b844d13fb18'),('cb51bf9ef9a7f4b14',0,'admin','172.23.0.1','2026-11-27 14:44:21',0,NULL,1795790661.0189,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('cd778a32a0cc451e4',0,'admin','172.23.0.1','2026-11-27 14:44:06',0,NULL,1795790646.22,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('d5f5d7bf76e65efd9',0,'admin','172.23.0.1','2026-11-27 14:44:19',0,NULL,1795790659.7418,'http://localhost/api/v1/Account','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('e1a40708031e73445',0,'admin','172.23.0.1','2026-11-27 14:44:37',0,NULL,1795790677.812,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('e1b7b36dcc0c7aa40',0,'admin','172.23.0.1','2026-11-27 14:44:38',0,NULL,1795790678.217,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('e655a35726df5b8bb',0,'admin','172.23.0.1','2026-11-27 14:46:20',0,NULL,1795790780.5896,'http://localhost/api/v1/Note','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('e7a13972fb066f55a',0,'admin','172.23.0.1','2026-11-27 14:44:05',0,NULL,1795790645.3337,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('eadfb0119fcbb0507',0,'admin','172.23.0.1','2026-11-27 14:44:06',0,NULL,1795790646.6508,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('eb1d2c3d1f09eed9d',0,'admin','172.23.0.1','2026-11-27 14:44:07',0,NULL,1795790647.0691,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('ec08ea66a80814f0e',0,'admin','172.23.0.1','2026-11-27 14:42:00',0,NULL,1795790520.6381,'http://localhost/api/v1/App/user','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('eedf82e4dceb0431b',0,'admin','172.23.0.1','2026-11-27 14:46:19',0,NULL,1795790779.5497,'http://localhost/api/v1/KnowledgeBaseArticle','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('f1f5ad139a9f18694',0,'admin','172.23.0.1','2026-11-27 14:44:39',0,NULL,1795790679.0547,'http://localhost/api/v1/Account','GET','Espo',NULL,'111bcb136ba62fc34',NULL),('f8a500349a54be903',0,'admin','172.23.0.1','2026-11-27 14:44:18',0,NULL,1795790658.8284,'http://localhost/api/v1/Account','POST','Espo',NULL,'111bcb136ba62fc34',NULL),('fc53fe3e783a010dd',0,'admin','172.23.0.1','2026-11-27 14:46:20',0,NULL,1795790780.0626,'http://localhost/api/v1/Email','POST','Espo',NULL,'111bcb136ba62fc34',NULL);
/*!40000 ALTER TABLE `auth_log_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_token`
--

DROP TABLE IF EXISTS `auth_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_token` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `token` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hash` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `password_version` int NOT NULL DEFAULT '0',
  `last_access` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_TOKEN` (`token`,`deleted`),
  KEY `IDX_HASH` (`hash`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_PORTAL_ID` (`portal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_token`
--

LOCK TABLES `auth_token` WRITE;
/*!40000 ALTER TABLE `auth_token` DISABLE KEYS */;
INSERT INTO `auth_token` VALUES ('655894b844d13fb18',0,'83df54ff73ce7b0d81d8c33c2584c319',NULL,'86fcfc2e24547098414676608a29ea43','172.23.0.1',1,1,'2026-11-27 15:03:25','2026-11-27 14:45:20','2026-11-27 15:03:25','111bcb136ba62fc34',NULL);
/*!40000 ALTER TABLE `auth_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `authentication_provider`
--

DROP TABLE IF EXISTS `authentication_provider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authentication_provider` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_client_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_authorization_endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_user_info_endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_token_endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_jwks_endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_jwt_signature_algorithm_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `oidc_scopes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `oidc_create_user` tinyint NOT NULL DEFAULT '0',
  `oidc_username_claim` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'sub',
  `oidc_sync` tinyint NOT NULL DEFAULT '0',
  `oidc_logout_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_authorization_prompt` varchar(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oidc_authorization_pkce` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authentication_provider`
--

LOCK TABLES `authentication_provider` WRITE;
/*!40000 ALTER TABLE `authentication_provider` DISABLE KEYS */;
/*!40000 ALTER TABLE `authentication_provider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autofollow`
--

DROP TABLE IF EXISTS `autofollow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autofollow` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deleted` tinyint DEFAULT '0',
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ENTITY_TYPE` (`entity_type`),
  KEY `IDX_USER` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autofollow`
--

LOCK TABLES `autofollow` WRITE;
/*!40000 ALTER TABLE `autofollow` DISABLE KEYS */;
/*!40000 ALTER TABLE `autofollow` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `call`
--

DROP TABLE IF EXISTS `call`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `call` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Planned',
  `date_start` datetime DEFAULT NULL,
  `date_end` datetime DEFAULT NULL,
  `direction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Outbound',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `uid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_DATE_START_STATUS` (`date_start`,`status`),
  KEY `IDX_DATE_START` (`date_start`,`deleted`),
  KEY `IDX_STATUS` (`status`,`deleted`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_ASSIGNED_USER_STATUS` (`assigned_user_id`,`status`),
  KEY `IDX_UID` (`uid`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `call`
--

LOCK TABLES `call` WRITE;
/*!40000 ALTER TABLE `call` DISABLE KEYS */;
/*!40000 ALTER TABLE `call` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `call_contact`
--

DROP TABLE IF EXISTS `call_contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `call_contact` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `call_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'None',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CALL_ID_CONTACT_ID` (`call_id`,`contact_id`),
  KEY `IDX_CALL_ID` (`call_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `call_contact`
--

LOCK TABLES `call_contact` WRITE;
/*!40000 ALTER TABLE `call_contact` DISABLE KEYS */;
/*!40000 ALTER TABLE `call_contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `call_lead`
--

DROP TABLE IF EXISTS `call_lead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `call_lead` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `call_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lead_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'None',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CALL_ID_LEAD_ID` (`call_id`,`lead_id`),
  KEY `IDX_CALL_ID` (`call_id`),
  KEY `IDX_LEAD_ID` (`lead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `call_lead`
--

LOCK TABLES `call_lead` WRITE;
/*!40000 ALTER TABLE `call_lead` DISABLE KEYS */;
/*!40000 ALTER TABLE `call_lead` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `call_user`
--

DROP TABLE IF EXISTS `call_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `call_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `call_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'None',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ID_CALL_ID` (`user_id`,`call_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_CALL_ID` (`call_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `call_user`
--

LOCK TABLES `call_user` WRITE;
/*!40000 ALTER TABLE `call_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `call_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campaign`
--

DROP TABLE IF EXISTS `campaign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaign` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Planning',
  `type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Email',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `budget` double DEFAULT NULL,
  `mail_merge_only_with_address` tinyint NOT NULL DEFAULT '1',
  `budget_currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contacts_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `leads_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accounts_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `users_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_AT` (`created_at`,`deleted`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_CONTACTS_TEMPLATE_ID` (`contacts_template_id`),
  KEY `IDX_LEADS_TEMPLATE_ID` (`leads_template_id`),
  KEY `IDX_ACCOUNTS_TEMPLATE_ID` (`accounts_template_id`),
  KEY `IDX_USERS_TEMPLATE_ID` (`users_template_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campaign`
--

LOCK TABLES `campaign` WRITE;
/*!40000 ALTER TABLE `campaign` DISABLE KEYS */;
/*!40000 ALTER TABLE `campaign` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campaign_log_record`
--

DROP TABLE IF EXISTS `campaign_log_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaign_log_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_date` datetime DEFAULT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `string_data` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `string_additional_data` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `application` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Espo',
  `created_at` datetime DEFAULT NULL,
  `is_test` tinyint NOT NULL DEFAULT '0',
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `queue_item_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ACTION_DATE` (`action_date`,`deleted`),
  KEY `IDX_ACTION` (`action`,`deleted`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_OBJECT` (`object_id`,`object_type`),
  KEY `IDX_QUEUE_ITEM_ID` (`queue_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campaign_log_record`
--

LOCK TABLES `campaign_log_record` WRITE;
/*!40000 ALTER TABLE `campaign_log_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `campaign_log_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campaign_target_list`
--

DROP TABLE IF EXISTS `campaign_target_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaign_target_list` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CAMPAIGN_ID_TARGET_LIST_ID` (`campaign_id`,`target_list_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campaign_target_list`
--

LOCK TABLES `campaign_target_list` WRITE;
/*!40000 ALTER TABLE `campaign_target_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `campaign_target_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campaign_target_list_excluding`
--

DROP TABLE IF EXISTS `campaign_target_list_excluding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaign_target_list_excluding` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CAMPAIGN_ID_TARGET_LIST_ID` (`campaign_id`,`target_list_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campaign_target_list_excluding`
--

LOCK TABLES `campaign_target_list_excluding` WRITE;
/*!40000 ALTER TABLE `campaign_target_list_excluding` DISABLE KEYS */;
/*!40000 ALTER TABLE `campaign_target_list_excluding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campaign_tracking_url`
--

DROP TABLE IF EXISTS `campaign_tracking_url`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaign_tracking_url` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Redirect',
  `message` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `modified_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campaign_tracking_url`
--

LOCK TABLES `campaign_tracking_url` WRITE;
/*!40000 ALTER TABLE `campaign_tracking_url` DISABLE KEYS */;
/*!40000 ALTER TABLE `campaign_tracking_url` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `case`
--

DROP TABLE IF EXISTS `case`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `case` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` int unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'New',
  `priority` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Normal',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_internal` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lead_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inbound_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_STATUS` (`status`,`deleted`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_ASSIGNED_USER_STATUS` (`assigned_user_id`,`status`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_LEAD_ID` (`lead_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_INBOUND_EMAIL_ID` (`inbound_email_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  FULLTEXT KEY `IDX_SYSTEM_FULL_TEXT_SEARCH` (`name`,`description`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `case`
--

LOCK TABLES `case` WRITE;
/*!40000 ALTER TABLE `case` DISABLE KEYS */;
/*!40000 ALTER TABLE `case` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `case_contact`
--

DROP TABLE IF EXISTS `case_contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `case_contact` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `case_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CASE_ID_CONTACT_ID` (`case_id`,`contact_id`),
  KEY `IDX_CASE_ID` (`case_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `case_contact`
--

LOCK TABLES `case_contact` WRITE;
/*!40000 ALTER TABLE `case_contact` DISABLE KEYS */;
/*!40000 ALTER TABLE `case_contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `case_knowledge_base_article`
--

DROP TABLE IF EXISTS `case_knowledge_base_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `case_knowledge_base_article` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `case_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `knowledge_base_article_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CASE_ID_KNOWLEDGE_BASE_ARTICLE_ID` (`case_id`,`knowledge_base_article_id`),
  KEY `IDX_CASE_ID` (`case_id`),
  KEY `IDX_KNOWLEDGE_BASE_ARTICLE_ID` (`knowledge_base_article_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `case_knowledge_base_article`
--

LOCK TABLES `case_knowledge_base_article` WRITE;
/*!40000 ALTER TABLE `case_knowledge_base_article` DISABLE KEYS */;
/*!40000 ALTER TABLE `case_knowledge_base_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `salutation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `do_not_call` tinyint NOT NULL DEFAULT '0',
  `address_street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_postal_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `middle_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CREATED_AT_ID` (`created_at`,`id`),
  KEY `IDX_CREATED_AT` (`created_at`,`deleted`),
  KEY `IDX_FIRST_NAME` (`first_name`,`deleted`),
  KEY `IDX_NAME` (`first_name`,`last_name`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES ('08da252ca756821b8',0,NULL,'John','Doe',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:20','2026-11-27 14:44:20',NULL,'2026-11-27 14:44:20',NULL,NULL,'111bcb136ba62fc34',NULL,NULL);
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_document`
--

DROP TABLE IF EXISTS `contact_document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_document` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CONTACT_ID_DOCUMENT_ID` (`contact_id`,`document_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_DOCUMENT_ID` (`document_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_document`
--

LOCK TABLES `contact_document` WRITE;
/*!40000 ALTER TABLE `contact_document` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_document` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_meeting`
--

DROP TABLE IF EXISTS `contact_meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_meeting` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'None',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CONTACT_ID_MEETING_ID` (`contact_id`,`meeting_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_MEETING_ID` (`meeting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_meeting`
--

LOCK TABLES `contact_meeting` WRITE;
/*!40000 ALTER TABLE `contact_meeting` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_meeting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_opportunity`
--

DROP TABLE IF EXISTS `contact_opportunity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_opportunity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opportunity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CONTACT_ID_OPPORTUNITY_ID` (`contact_id`,`opportunity_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_OPPORTUNITY_ID` (`opportunity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_opportunity`
--

LOCK TABLES `contact_opportunity` WRITE;
/*!40000 ALTER TABLE `contact_opportunity` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_opportunity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_target_list`
--

DROP TABLE IF EXISTS `contact_target_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_target_list` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opted_out` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CONTACT_ID_TARGET_LIST_ID` (`contact_id`,`target_list_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_target_list`
--

LOCK TABLES `contact_target_list` WRITE;
/*!40000 ALTER TABLE `contact_target_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_target_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency`
--

DROP TABLE IF EXISTS `currency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency` (
  `id` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency`
--

LOCK TABLES `currency` WRITE;
/*!40000 ALTER TABLE `currency` DISABLE KEYS */;
INSERT INTO `currency` VALUES ('USD',1);
/*!40000 ALTER TABLE `currency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency_record`
--

DROP TABLE IF EXISTS `currency_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `delete_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CODE_DELETE_ID` (`code`,`delete_id`),
  KEY `IDX_CODE` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency_record`
--

LOCK TABLES `currency_record` WRITE;
/*!40000 ALTER TABLE `currency_record` DISABLE KEYS */;
INSERT INTO `currency_record` VALUES ('7500f3ae9ce8640b9',0,'USD','Active','0');
/*!40000 ALTER TABLE `currency_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency_record_rate`
--

DROP TABLE IF EXISTS `currency_record_rate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency_record_rate` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `base_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `delete_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `record_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rate` decimal(20,8) DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_RECORD_ID_BASE_CODE_DATE` (`record_id`,`base_code`,`date`,`delete_id`),
  KEY `IDX_RECORD_ID` (`record_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency_record_rate`
--

LOCK TABLES `currency_record_rate` WRITE;
/*!40000 ALTER TABLE `currency_record_rate` DISABLE KEYS */;
/*!40000 ALTER TABLE `currency_record_rate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_template`
--

DROP TABLE IF EXISTS `dashboard_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_template` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `layout` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `dashlets_options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_template`
--

LOCK TABLES `dashboard_template` WRITE;
/*!40000 ALTER TABLE `dashboard_template` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document`
--

DROP TABLE IF EXISTS `document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `file_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_FOLDER_ID` (`folder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document`
--

LOCK TABLES `document` WRITE;
/*!40000 ALTER TABLE `document` DISABLE KEYS */;
/*!40000 ALTER TABLE `document` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_folder`
--

DROP TABLE IF EXISTS `document_folder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_folder` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_PARENT_ID` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_folder`
--

LOCK TABLES `document_folder` WRITE;
/*!40000 ALTER TABLE `document_folder` DISABLE KEYS */;
/*!40000 ALTER TABLE `document_folder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_folder_path`
--

DROP TABLE IF EXISTS `document_folder_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_folder_path` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ascendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ASCENDOR_ID` (`ascendor_id`),
  KEY `IDX_DESCENDOR_ID` (`descendor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_folder_path`
--

LOCK TABLES `document_folder_path` WRITE;
/*!40000 ALTER TABLE `document_folder_path` DISABLE KEYS */;
/*!40000 ALTER TABLE `document_folder_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_lead`
--

DROP TABLE IF EXISTS `document_lead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_lead` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `document_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lead_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_DOCUMENT_ID_LEAD_ID` (`document_id`,`lead_id`),
  KEY `IDX_DOCUMENT_ID` (`document_id`),
  KEY `IDX_LEAD_ID` (`lead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_lead`
--

LOCK TABLES `document_lead` WRITE;
/*!40000 ALTER TABLE `document_lead` DISABLE KEYS */;
/*!40000 ALTER TABLE `document_lead` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_opportunity`
--

DROP TABLE IF EXISTS `document_opportunity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_opportunity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `document_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opportunity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_DOCUMENT_ID_OPPORTUNITY_ID` (`document_id`,`opportunity_id`),
  KEY `IDX_DOCUMENT_ID` (`document_id`),
  KEY `IDX_OPPORTUNITY_ID` (`opportunity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_opportunity`
--

LOCK TABLES `document_opportunity` WRITE;
/*!40000 ALTER TABLE `document_opportunity` DISABLE KEYS */;
/*!40000 ALTER TABLE `document_opportunity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email`
--

DROP TABLE IF EXISTS `email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `from_string` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to_string` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_name_map` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_replied` tinyint NOT NULL DEFAULT '0',
  `message_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message_id_internal` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body_plain` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_html` tinyint NOT NULL DEFAULT '1',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Archived',
  `has_attachment` tinyint NOT NULL DEFAULT '0',
  `date_sent` datetime DEFAULT NULL,
  `delivery_date` datetime DEFAULT NULL,
  `send_at` datetime DEFAULT NULL,
  `is_auto_reply` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `is_system` tinyint NOT NULL DEFAULT '0',
  `ics_contents` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ics_event_uid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_status_folder` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_email_address_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sent_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `replied_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_event_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_event_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_DATE_SENT` (`date_sent`,`deleted`),
  KEY `IDX_DATE_SENT_STATUS` (`date_sent`,`status`,`deleted`),
  KEY `IDX_MESSAGE_ID` (`message_id`),
  KEY `IDX_ICS_EVENT_UID` (`ics_event_uid`),
  KEY `IDX_GROUP_STATUS_FOLDER` (`group_status_folder`),
  KEY `IDX_FROM_EMAIL_ADDRESS_ID` (`from_email_address_id`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_SENT_BY_ID` (`sent_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_REPLIED_ID` (`replied_id`),
  KEY `IDX_CREATED_EVENT` (`created_event_id`,`created_event_type`),
  KEY `IDX_GROUP_FOLDER_ID` (`group_folder_id`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  FULLTEXT KEY `IDX_SYSTEM_FULL_TEXT_SEARCH` (`name`,`body_plain`,`body`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email`
--

LOCK TABLES `email` WRITE;
/*!40000 ALTER TABLE `email` DISABLE KEYS */;
INSERT INTO `email` VALUES ('a3cf49b05df636a13','XSS-PoC-Email',0,NULL,NULL,NULL,0,'dummy:24433acea4116b3c7',NULL,'hi','<p>hi</p><img src=x onerror=\"document.title=\'PWNED-EMAIL\'\">',1,'Draft',0,NULL,NULL,NULL,0,'2026-11-27 14:46:20','2026-11-27 14:46:20',0,NULL,NULL,NULL,'2a61b96050dd05770',NULL,NULL,'111bcb136ba62fc34',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `email` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_account`
--

DROP TABLE IF EXISTS `email_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_account` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `email_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `port` int DEFAULT '993',
  `security` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'SSL',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monitored_folders` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sent_folder` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folder_map` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `store_sent_emails` tinyint NOT NULL DEFAULT '0',
  `keep_fetched_emails_unread` tinyint NOT NULL DEFAULT '0',
  `fetch_validity_number` int DEFAULT '0',
  `fetch_since` date DEFAULT NULL,
  `fetch_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `connected_at` datetime DEFAULT NULL,
  `use_imap` tinyint NOT NULL DEFAULT '1',
  `use_smtp` tinyint NOT NULL DEFAULT '0',
  `smtp_host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_port` int DEFAULT '587',
  `smtp_auth` tinyint NOT NULL DEFAULT '1',
  `smtp_security` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'TLS',
  `smtp_username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_auth_mechanism` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'login',
  `imap_handler` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_handler` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_EMAIL_FOLDER_ID` (`email_folder_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_account`
--

LOCK TABLES `email_account` WRITE;
/*!40000 ALTER TABLE `email_account` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_address`
--

DROP TABLE IF EXISTS `email_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_address` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `lower` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invalid` tinyint NOT NULL DEFAULT '0',
  `opt_out` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `IDX_LOWER` (`lower`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_address`
--

LOCK TABLES `email_address` WRITE;
/*!40000 ALTER TABLE `email_address` DISABLE KEYS */;
INSERT INTO `email_address` VALUES ('2a61b96050dd05770','attacker@evil.test',0,'attacker@evil.test',0,0),('c4af01e62d6d968e8','admin@local.test',0,'admin@local.test',0,0);
/*!40000 ALTER TABLE `email_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_email_account`
--

DROP TABLE IF EXISTS `email_email_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_email_account` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_EMAIL_ID_EMAIL_ACCOUNT_ID` (`email_id`,`email_account_id`),
  KEY `IDX_EMAIL_ID` (`email_id`),
  KEY `IDX_EMAIL_ACCOUNT_ID` (`email_account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_email_account`
--

LOCK TABLES `email_email_account` WRITE;
/*!40000 ALTER TABLE `email_email_account` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_email_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_email_address`
--

DROP TABLE IF EXISTS `email_email_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_email_address` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_address_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_type` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_EMAIL_ID_EMAIL_ADDRESS_ID_ADDRESS_TYPE` (`email_id`,`email_address_id`,`address_type`),
  KEY `IDX_EMAIL_ID` (`email_id`),
  KEY `IDX_EMAIL_ADDRESS_ID` (`email_address_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_email_address`
--

LOCK TABLES `email_email_address` WRITE;
/*!40000 ALTER TABLE `email_email_address` DISABLE KEYS */;
INSERT INTO `email_email_address` VALUES (1,'a3cf49b05df636a13','c4af01e62d6d968e8','to',0);
/*!40000 ALTER TABLE `email_email_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_filter`
--

DROP TABLE IF EXISTS `email_filter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_filter` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `from` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body_contains` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body_contains_all` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_global` tinyint NOT NULL DEFAULT '0',
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Skip',
  `mark_as_read` tinyint NOT NULL DEFAULT '0',
  `skip_notification` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_email_folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_EMAIL_FOLDER_ID` (`email_folder_id`),
  KEY `IDX_GROUP_EMAIL_FOLDER_ID` (`group_email_folder_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_filter`
--

LOCK TABLES `email_filter` WRITE;
/*!40000 ALTER TABLE `email_filter` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_filter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_folder`
--

DROP TABLE IF EXISTS `email_folder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_folder` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` int DEFAULT NULL,
  `skip_notifications` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_folder`
--

LOCK TABLES `email_folder` WRITE;
/*!40000 ALTER TABLE `email_folder` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_folder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_inbound_email`
--

DROP TABLE IF EXISTS `email_inbound_email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_inbound_email` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inbound_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_EMAIL_ID_INBOUND_EMAIL_ID` (`email_id`,`inbound_email_id`),
  KEY `IDX_EMAIL_ID` (`email_id`),
  KEY `IDX_INBOUND_EMAIL_ID` (`inbound_email_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_inbound_email`
--

LOCK TABLES `email_inbound_email` WRITE;
/*!40000 ALTER TABLE `email_inbound_email` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_inbound_email` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_queue_item`
--

DROP TABLE IF EXISTS `email_queue_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_queue_item` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attempt_count` int DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `email_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_test` tinyint NOT NULL DEFAULT '0',
  `mass_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_SENT_AT` (`sent_at`),
  KEY `IDX_MASS_EMAIL_ID` (`mass_email_id`),
  KEY `IDX_TARGET` (`target_id`,`target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_queue_item`
--

LOCK TABLES `email_queue_item` WRITE;
/*!40000 ALTER TABLE `email_queue_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_queue_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_template`
--

DROP TABLE IF EXISTS `email_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_template` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_html` tinyint NOT NULL DEFAULT '1',
  `status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `one_off` tinyint NOT NULL DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `category_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `IDX_CATEGORY_ID` (`category_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_template`
--

LOCK TABLES `email_template` WRITE;
/*!40000 ALTER TABLE `email_template` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_template_category`
--

DROP TABLE IF EXISTS `email_template_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_template_category` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` int DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_PARENT_ID` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_template_category`
--

LOCK TABLES `email_template_category` WRITE;
/*!40000 ALTER TABLE `email_template_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_template_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_template_category_path`
--

DROP TABLE IF EXISTS `email_template_category_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_template_category_path` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ascendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ASCENDOR_ID` (`ascendor_id`),
  KEY `IDX_DESCENDOR_ID` (`descendor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_template_category_path`
--

LOCK TABLES `email_template_category_path` WRITE;
/*!40000 ALTER TABLE `email_template_category_path` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_template_category_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_user`
--

DROP TABLE IF EXISTS `email_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_read` tinyint DEFAULT '0',
  `is_important` tinyint DEFAULT '0',
  `in_trash` tinyint DEFAULT '0',
  `in_archive` tinyint DEFAULT '0',
  `folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_EMAIL_ID_USER_ID` (`email_id`,`user_id`),
  KEY `IDX_EMAIL_ID` (`email_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_user`
--

LOCK TABLES `email_user` WRITE;
/*!40000 ALTER TABLE `email_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entity_collaborator`
--

DROP TABLE IF EXISTS `entity_collaborator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_collaborator` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ENTITY_ID_USER_ID_ENTITY_TYPE` (`entity_id`,`user_id`,`entity_type`),
  KEY `IDX_ENTITY_ID` (`entity_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_collaborator`
--

LOCK TABLES `entity_collaborator` WRITE;
/*!40000 ALTER TABLE `entity_collaborator` DISABLE KEYS */;
/*!40000 ALTER TABLE `entity_collaborator` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entity_email_address`
--

DROP TABLE IF EXISTS `entity_email_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_email_address` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_address_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `primary` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ENTITY_ID_EMAIL_ADDRESS_ID_ENTITY_TYPE` (`entity_id`,`email_address_id`,`entity_type`),
  KEY `IDX_ENTITY_ID` (`entity_id`),
  KEY `IDX_EMAIL_ADDRESS_ID` (`email_address_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_email_address`
--

LOCK TABLES `entity_email_address` WRITE;
/*!40000 ALTER TABLE `entity_email_address` DISABLE KEYS */;
/*!40000 ALTER TABLE `entity_email_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entity_phone_number`
--

DROP TABLE IF EXISTS `entity_phone_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_phone_number` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `primary` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ENTITY_ID_PHONE_NUMBER_ID_ENTITY_TYPE` (`entity_id`,`phone_number_id`,`entity_type`),
  KEY `IDX_ENTITY_ID` (`entity_id`),
  KEY `IDX_PHONE_NUMBER_ID` (`phone_number_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_phone_number`
--

LOCK TABLES `entity_phone_number` WRITE;
/*!40000 ALTER TABLE `entity_phone_number` DISABLE KEYS */;
/*!40000 ALTER TABLE `entity_phone_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entity_team`
--

DROP TABLE IF EXISTS `entity_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_team` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ENTITY_ID_TEAM_ID_ENTITY_TYPE` (`entity_id`,`team_id`,`entity_type`),
  KEY `IDX_ENTITY_ID` (`entity_id`),
  KEY `IDX_TEAM_ID` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_team`
--

LOCK TABLES `entity_team` WRITE;
/*!40000 ALTER TABLE `entity_team` DISABLE KEYS */;
/*!40000 ALTER TABLE `entity_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entity_user`
--

DROP TABLE IF EXISTS `entity_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ENTITY_ID_USER_ID_ENTITY_TYPE` (`entity_id`,`user_id`,`entity_type`),
  KEY `IDX_ENTITY_ID` (`entity_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_user`
--

LOCK TABLES `entity_user` WRITE;
/*!40000 ALTER TABLE `entity_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `entity_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `export`
--

DROP TABLE IF EXISTS `export`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `export` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `params` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `notify_on_finish` tinyint NOT NULL DEFAULT '0',
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_ATTACHMENT` (`attachment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `export`
--

LOCK TABLES `export` WRITE;
/*!40000 ALTER TABLE `export` DISABLE KEYS */;
/*!40000 ALTER TABLE `export` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extension`
--

DROP TABLE IF EXISTS `extension`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extension` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `license_status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license_status_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_installed` tinyint NOT NULL DEFAULT '0',
  `check_version_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_LICENSE_STATUS` (`license_status`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extension`
--

LOCK TABLES `extension` WRITE;
/*!40000 ALTER TABLE `extension` DISABLE KEYS */;
/*!40000 ALTER TABLE `extension` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `external_account`
--

DROP TABLE IF EXISTS `external_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `external_account` (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `enabled` tinyint NOT NULL DEFAULT '0',
  `is_locked` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `external_account`
--

LOCK TABLES `external_account` WRITE;
/*!40000 ALTER TABLE `external_account` DISABLE KEYS */;
/*!40000 ALTER TABLE `external_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `group_email_folder`
--

DROP TABLE IF EXISTS `group_email_folder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `group_email_folder` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_email_folder`
--

LOCK TABLES `group_email_folder` WRITE;
/*!40000 ALTER TABLE `group_email_folder` DISABLE KEYS */;
/*!40000 ALTER TABLE `group_email_folder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `group_email_folder_team`
--

DROP TABLE IF EXISTS `group_email_folder_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `group_email_folder_team` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_email_folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_GROUP_EMAIL_FOLDER_ID_TEAM_ID` (`group_email_folder_id`,`team_id`),
  KEY `IDX_GROUP_EMAIL_FOLDER_ID` (`group_email_folder_id`),
  KEY `IDX_TEAM_ID` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_email_folder_team`
--

LOCK TABLES `group_email_folder_team` WRITE;
/*!40000 ALTER TABLE `group_email_folder_team` DISABLE KEYS */;
/*!40000 ALTER TABLE `group_email_folder_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `import`
--

DROP TABLE IF EXISTS `import`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `entity_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_index` int DEFAULT NULL,
  `params` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `attribute_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `file_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `import`
--

LOCK TABLES `import` WRITE;
/*!40000 ALTER TABLE `import` DISABLE KEYS */;
/*!40000 ALTER TABLE `import` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `import_entity`
--

DROP TABLE IF EXISTS `import_entity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import_entity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deleted` tinyint DEFAULT '0',
  `is_imported` tinyint NOT NULL DEFAULT '0',
  `is_updated` tinyint NOT NULL DEFAULT '0',
  `is_duplicate` tinyint NOT NULL DEFAULT '0',
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `import_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ENTITY_IMPORT` (`import_id`,`entity_type`),
  KEY `IDX_ENTITY` (`entity_id`,`entity_type`),
  KEY `IDX_IMPORT` (`import_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `import_entity`
--

LOCK TABLES `import_entity` WRITE;
/*!40000 ALTER TABLE `import_entity` DISABLE KEYS */;
/*!40000 ALTER TABLE `import_entity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `import_error`
--

DROP TABLE IF EXISTS `import_error`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import_error` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `row_index` int DEFAULT NULL,
  `export_row_index` int DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `validation_failures` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `row` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `import_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ROW_INDEX` (`row_index`),
  KEY `IDX_IMPORT_ROW_INDEX` (`import_id`,`row_index`),
  KEY `IDX_IMPORT_ID` (`import_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `import_error`
--

LOCK TABLES `import_error` WRITE;
/*!40000 ALTER TABLE `import_error` DISABLE KEYS */;
/*!40000 ALTER TABLE `import_error` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inbound_email`
--

DROP TABLE IF EXISTS `inbound_email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inbound_email` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `email_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `port` int DEFAULT '993',
  `security` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'SSL',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monitored_folders` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `fetch_validity_number` int DEFAULT '0',
  `fetch_since` date DEFAULT NULL,
  `fetch_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `add_all_team_users` tinyint NOT NULL DEFAULT '1',
  `sent_folder` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_sent_emails` tinyint NOT NULL DEFAULT '0',
  `keep_fetched_emails_unread` tinyint NOT NULL DEFAULT '0',
  `connected_at` datetime DEFAULT NULL,
  `exclude_from_reply` tinyint NOT NULL DEFAULT '0',
  `use_imap` tinyint NOT NULL DEFAULT '1',
  `use_smtp` tinyint NOT NULL DEFAULT '0',
  `smtp_is_shared` tinyint NOT NULL DEFAULT '0',
  `smtp_is_for_mass_email` tinyint NOT NULL DEFAULT '0',
  `smtp_host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_port` int DEFAULT '587',
  `smtp_auth` tinyint NOT NULL DEFAULT '1',
  `smtp_security` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'TLS',
  `smtp_username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_auth_mechanism` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'login',
  `create_case` tinyint NOT NULL DEFAULT '0',
  `case_distribution` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Direct-Assignment',
  `target_user_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply` tinyint NOT NULL DEFAULT '0',
  `reply_from_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_from_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imap_handler` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_handler` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `assign_to_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_email_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_email_folder_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ASSIGN_TO_USER_ID` (`assign_to_user_id`),
  KEY `IDX_TEAM_ID` (`team_id`),
  KEY `IDX_REPLY_EMAIL_TEMPLATE_ID` (`reply_email_template_id`),
  KEY `IDX_GROUP_EMAIL_FOLDER_ID` (`group_email_folder_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inbound_email`
--

LOCK TABLES `inbound_email` WRITE;
/*!40000 ALTER TABLE `inbound_email` DISABLE KEYS */;
/*!40000 ALTER TABLE `inbound_email` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inbound_email_team`
--

DROP TABLE IF EXISTS `inbound_email_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inbound_email_team` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inbound_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_INBOUND_EMAIL_ID_TEAM_ID` (`inbound_email_id`,`team_id`),
  KEY `IDX_INBOUND_EMAIL_ID` (`inbound_email_id`),
  KEY `IDX_TEAM_ID` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inbound_email_team`
--

LOCK TABLES `inbound_email_team` WRITE;
/*!40000 ALTER TABLE `inbound_email_team` DISABLE KEYS */;
/*!40000 ALTER TABLE `inbound_email_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `integration`
--

DROP TABLE IF EXISTS `integration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `integration` (
  `id` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `enabled` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `integration`
--

LOCK TABLES `integration` WRITE;
/*!40000 ALTER TABLE `integration` DISABLE KEYS */;
/*!40000 ALTER TABLE `integration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job`
--

DROP TABLE IF EXISTS `job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `execute_time` datetime DEFAULT NULL,
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `class_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `job` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `queue` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_group` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `executed_at` datetime DEFAULT NULL,
  `pid` int DEFAULT NULL,
  `attempts` int DEFAULT NULL,
  `target_id` varchar(48) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `failed_attempts` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `scheduled_job_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_EXECUTE_TIME` (`status`,`execute_time`),
  KEY `IDX_STATUS` (`status`,`deleted`),
  KEY `IDX_STATUS_SCHEDULED_JOB_ID_TARGET` (`status`,`scheduled_job_id`,`target_type`,`target_id`),
  KEY `IDX_SCHEDULED_JOB_ID` (`scheduled_job_id`)
) ENGINE=InnoDB AUTO_INCREMENT=468 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job`
--

LOCK TABLES `job` WRITE;
/*!40000 ALTER TABLE `job` DISABLE KEYS */;
INSERT INTO `job` VALUES ('009d526d239c1aa50','Check for New Versions of Installed Extensions',0,'Pending','2026-11-28 05:25:00',2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','2d7e9867b06acb35d'),('00a595c7433e5e8d5','Process Job Queue e0',0,'Success','2026-11-27 14:56:12',309,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:12','2026-11-27 14:56:12',393,1,NULL,NULL,NULL,'2026-11-27 14:56:12','2026-11-27 14:56:12','8bddc4d4b51cc5a08'),('0191edd30480c4c19','Process Job Queue e0',0,'Success','2026-11-27 14:45:52',90,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:52','2026-11-27 14:45:52',112,1,NULL,NULL,NULL,'2026-11-27 14:45:52','2026-11-27 14:45:52','8bddc4d4b51cc5a08'),('01ab73bd3a0adc429','Submit Popup Reminders',0,'Success','2026-11-27 14:59:52',383,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:52','2026-11-27 14:59:52',489,1,NULL,NULL,NULL,'2026-11-27 14:59:52','2026-11-27 14:59:52','f041d15c2dcdd5989'),('0289798f706264a71','Process Job Queue q0',0,'Success','2026-11-27 14:54:22',272,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:22','2026-11-27 14:54:22',345,1,NULL,NULL,NULL,'2026-11-27 14:54:22','2026-11-27 14:54:22','c713aa60ce439bc9a'),('03945bcd77b0b4885','Process Job Queue q0',0,'Success','2026-11-27 14:51:32',211,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:32','2026-11-27 14:51:32',267,1,NULL,NULL,NULL,'2026-11-27 14:51:32','2026-11-27 14:51:32','c713aa60ce439bc9a'),('03bba4a717397cd04','Submit Popup Reminders',0,'Success','2026-11-27 14:45:02',77,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02',94,1,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02','f041d15c2dcdd5989'),('04009fe450741819b','Process Job Queue q0',0,'Success','2026-11-27 14:45:52',91,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:52','2026-11-27 14:45:52',113,1,NULL,NULL,NULL,'2026-11-27 14:45:52','2026-11-27 14:45:52','c713aa60ce439bc9a'),('04bf326b58f00db8d','Process Job Queue q0',0,'Success','2026-11-27 14:43:42',47,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:42','2026-11-27 14:43:42',56,1,NULL,NULL,NULL,'2026-11-27 14:43:42','2026-11-27 14:43:42','c713aa60ce439bc9a'),('054c85d48acfb4a1d','Process Job Queue q0',0,'Success','2026-11-27 15:01:32',419,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:32','2026-11-27 15:01:32',535,1,NULL,NULL,NULL,'2026-11-27 15:01:32','2026-11-27 15:01:32','c713aa60ce439bc9a'),('074efd667ffcf5eb3','Process Job Queue q0',0,'Success','2026-11-27 14:47:22',123,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:22','2026-11-27 14:47:22',154,1,NULL,NULL,NULL,'2026-11-27 14:47:22','2026-11-27 14:47:22','c713aa60ce439bc9a'),('075a2482f78003bf3','Process Job Queue q0',0,'Success','2026-11-27 15:03:42',463,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:42','2026-11-27 15:03:42',592,1,NULL,NULL,NULL,'2026-11-27 15:03:42','2026-11-27 15:03:42','c713aa60ce439bc9a'),('07984995d258a9010','Submit Popup Reminders',0,'Success','2026-11-27 15:01:32',420,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:32','2026-11-27 15:01:32',536,1,NULL,NULL,NULL,'2026-11-27 15:01:32','2026-11-27 15:01:32','f041d15c2dcdd5989'),('07a0f71bddde44ed8','Process Job Queue q0',0,'Success','2026-11-27 14:47:52',132,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:52','2026-11-27 14:47:52',166,1,NULL,NULL,NULL,'2026-11-27 14:47:52','2026-11-27 14:47:52','c713aa60ce439bc9a'),('07f43cae36ddd0a75','Send Email Reminders',0,'Pending','2026-11-27 15:04:00',428,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02','6f166aa21c3a77268'),('08021cfafe31deb23','Submit Popup Reminders',0,'Success','2026-11-27 14:53:22',250,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:22','2026-11-27 14:53:22',317,1,NULL,NULL,NULL,'2026-11-27 14:53:22','2026-11-27 14:53:22','f041d15c2dcdd5989'),('089020cb3c6b6f725','Process Job Queue e0',0,'Success','2026-11-27 14:55:02',283,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02',361,1,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02','8bddc4d4b51cc5a08'),('08e2daddc1cc29aa9','Auth Token Control',0,'Success','2026-11-27 14:54:00',135,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',331,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:54:02','582eb22e3dbe1903c'),('0923eb8a797e5640c','Send Email Notifications',0,'Success','2026-11-27 14:56:00',263,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',387,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:56:02','8aca52b0146c0a7ef'),('095720874062d8594','Submit Popup Reminders',0,'Success','2026-11-27 14:53:02',244,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02',309,1,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02','f041d15c2dcdd5989'),('0a183cb11be3a3cbe','Submit Popup Reminders',0,'Success','2026-11-27 14:46:42',111,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:42','2026-11-27 14:46:42',138,1,NULL,NULL,NULL,'2026-11-27 14:46:42','2026-11-27 14:46:42','f041d15c2dcdd5989'),('0a3856bd7d1fdab82','Submit Popup Reminders',0,'Success','2026-11-27 14:44:22',64,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:22','2026-11-27 14:44:22',77,1,NULL,NULL,NULL,'2026-11-27 14:44:22','2026-11-27 14:44:22','f041d15c2dcdd5989'),('0b12159543de2bf83','Process Job Queue e0',0,'Success','2026-11-27 14:43:42',46,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:42','2026-11-27 14:43:42',55,1,NULL,NULL,NULL,'2026-11-27 14:43:42','2026-11-27 14:43:42','8bddc4d4b51cc5a08'),('0b1acab103aef818b','Submit Popup Reminders',0,'Success','2026-11-27 14:48:52',156,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:52','2026-11-27 14:48:52',196,1,NULL,NULL,NULL,'2026-11-27 14:48:52','2026-11-27 14:48:52','f041d15c2dcdd5989'),('0c275d79014f4b774','Process Job Queue e0',0,'Success','2026-11-27 14:45:02',74,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02',92,1,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02','8bddc4d4b51cc5a08'),('0cb76f8cabbb31219','Submit Popup Reminders',0,'Success','2026-11-27 14:57:02',327,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02',416,1,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02','f041d15c2dcdd5989'),('0d07d21080a6aebca','Submit Popup Reminders',0,'Success','2026-11-27 14:49:42',172,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:42','2026-11-27 14:49:42',217,1,NULL,NULL,NULL,'2026-11-27 14:49:42','2026-11-27 14:49:42','f041d15c2dcdd5989'),('0d58a11b6e3d6cfae','Send Email Notifications',0,'Success','2026-11-27 14:44:00',8,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',65,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:44:02','8aca52b0146c0a7ef'),('0d6cbe37e7845d54d','Process Job Queue e0',0,'Success','2026-11-27 15:03:42',462,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:42','2026-11-27 15:03:42',591,1,NULL,NULL,NULL,'2026-11-27 15:03:42','2026-11-27 15:03:42','8bddc4d4b51cc5a08'),('0df4489646dc5ee4a','Submit Popup Reminders',0,'Success','2026-11-27 14:50:42',196,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:42','2026-11-27 14:50:42',247,1,NULL,NULL,NULL,'2026-11-27 14:50:42','2026-11-27 14:50:42','f041d15c2dcdd5989'),('0e46506718d9524a8','Submit Popup Reminders',0,'Success','2026-11-27 14:52:32',234,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:32','2026-11-27 14:52:32',296,1,NULL,NULL,NULL,'2026-11-27 14:52:32','2026-11-27 14:52:32','f041d15c2dcdd5989'),('0f05c01d299343bb7','Submit Popup Reminders',0,'Success','2026-11-27 14:54:32',276,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:32','2026-11-27 14:54:32',350,1,NULL,NULL,NULL,'2026-11-27 14:54:32','2026-11-27 14:54:32','f041d15c2dcdd5989'),('10141f652239543d5','Process Job Queue q0',0,'Success','2026-11-27 14:47:42',129,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:42','2026-11-27 14:47:42',162,1,NULL,NULL,NULL,'2026-11-27 14:47:42','2026-11-27 14:47:42','c713aa60ce439bc9a'),('1131643799b4b5d4b','Process Job Queue q0',0,'Success','2026-11-27 15:02:52',447,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:52','2026-11-27 15:02:52',571,1,NULL,NULL,NULL,'2026-11-27 15:02:52','2026-11-27 15:02:52','c713aa60ce439bc9a'),('1153eb43de08c1086','Submit Popup Reminders',0,'Success','2026-11-27 14:51:32',212,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:32','2026-11-27 14:51:32',268,1,NULL,NULL,NULL,'2026-11-27 14:51:32','2026-11-27 14:51:32','f041d15c2dcdd5989'),('12050fd5b87af9b78','Submit Popup Reminders',0,'Success','2026-11-27 14:58:52',364,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:52','2026-11-27 14:58:52',464,1,NULL,NULL,NULL,'2026-11-27 14:58:52','2026-11-27 14:58:52','f041d15c2dcdd5989'),('12b72207606647f3d','Process Job Queue q0',0,'Success','2026-11-27 14:57:22',332,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:22','2026-11-27 14:57:22',423,1,NULL,NULL,NULL,'2026-11-27 14:57:22','2026-11-27 14:57:22','c713aa60ce439bc9a'),('1402bc828eb9ec0b9','Submit Popup Reminders',0,'Success','2026-11-27 14:43:52',51,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:52','2026-11-27 14:43:52',61,1,NULL,NULL,NULL,'2026-11-27 14:43:52','2026-11-27 14:43:52','f041d15c2dcdd5989'),('14d4b3e397baf644d','Process Job Queue e0',0,'Success','2026-11-27 14:50:12',185,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:12','2026-11-27 14:50:12',233,1,NULL,NULL,NULL,'2026-11-27 14:50:12','2026-11-27 14:50:12','8bddc4d4b51cc5a08'),('15a63aa66ff1a5a26','Process Job Queue e0',0,'Success','2026-11-27 15:01:12',412,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:12','2026-11-27 15:01:12',526,1,NULL,NULL,NULL,'2026-11-27 15:01:12','2026-11-27 15:01:12','8bddc4d4b51cc5a08'),('171b1b6762c2bd801','Send Email Notifications',0,'Success','2026-11-27 14:52:00',178,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',280,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:52:02','8aca52b0146c0a7ef'),('17618be9287638f61','Process Job Queue e0',0,'Success','2026-11-27 14:50:52',197,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:52','2026-11-27 14:50:52',249,1,NULL,NULL,NULL,'2026-11-27 14:50:52','2026-11-27 14:50:52','8bddc4d4b51cc5a08'),('18126fbf3fa21b210','Submit Popup Reminders',0,'Success','2026-11-27 14:43:22',42,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:22','2026-11-27 14:43:22',49,1,NULL,NULL,NULL,'2026-11-27 14:43:22','2026-11-27 14:43:22','f041d15c2dcdd5989'),('190f25d1310cae2d1','Submit Popup Reminders',0,'Success','2026-11-27 14:53:42',256,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:42','2026-11-27 14:53:42',325,1,NULL,NULL,NULL,'2026-11-27 14:53:42','2026-11-27 14:53:42','f041d15c2dcdd5989'),('19d18cd02b14d835e','Process Job Queue q0',0,'Success','2026-11-27 14:55:22',291,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:22','2026-11-27 14:55:22',370,1,NULL,NULL,NULL,'2026-11-27 14:55:22','2026-11-27 14:55:22','c713aa60ce439bc9a'),('19f0e11ec7296d329','Process Job Queue q0',0,'Success','2026-11-27 14:55:42',297,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:42','2026-11-27 14:55:42',378,1,NULL,NULL,NULL,'2026-11-27 14:55:42','2026-11-27 14:55:42','c713aa60ce439bc9a'),('1b3eaa83a6f91e089','Send Scheduled Emails',0,'Success','2026-11-27 14:50:00',12,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',223,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:50:02','c302763d9bc98ae0c'),('1c138d70ddd683815','Process Job Queue q0',0,'Success','2026-11-27 14:57:32',335,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:32','2026-11-27 14:57:32',427,1,NULL,NULL,NULL,'2026-11-27 14:57:32','2026-11-27 14:57:32','c713aa60ce439bc9a'),('1cc40532a7110da9f','Process Job Queue e0',0,'Success','2026-11-27 14:45:22',81,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:22','2026-11-27 14:45:22',100,1,NULL,NULL,NULL,'2026-11-27 14:45:22','2026-11-27 14:45:22','8bddc4d4b51cc5a08'),('1d12513b4834e6ff7','Process Job Queue q0',0,'Success','2026-11-27 14:43:12',38,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:12','2026-11-27 14:43:12',44,1,NULL,NULL,NULL,'2026-11-27 14:43:12','2026-11-27 14:43:12','c713aa60ce439bc9a'),('1dc6fdbf116ce7546','Process Webhook Queue',0,'Success','2026-11-27 14:58:00',302,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',438,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:58:02','0846aa47fb726a67c'),('1dcce5adbc2659a2c','Process Job Queue q0',0,'Success','2026-11-27 14:44:42',69,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:42','2026-11-27 14:44:42',84,1,NULL,NULL,NULL,'2026-11-27 14:44:42','2026-11-27 14:44:42','c713aa60ce439bc9a'),('1de2b2f882b08a6e3','Process Job Queue q0',0,'Success','2026-11-27 15:01:22',416,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:22','2026-11-27 15:01:22',531,1,NULL,NULL,NULL,'2026-11-27 15:01:22','2026-11-27 15:01:22','c713aa60ce439bc9a'),('1e23c51adb4795ae2','Process Job Queue e0',0,'Success','2026-11-27 14:55:12',287,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:12','2026-11-27 14:55:12',365,1,NULL,NULL,NULL,'2026-11-27 14:55:12','2026-11-27 14:55:12','8bddc4d4b51cc5a08'),('1e76b5ea1b8dc65b2','Process Webhook Queue',0,'Success','2026-11-27 14:48:00',93,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',170,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:48:02','0846aa47fb726a67c'),('1eac93b0580605e9a','Process Job Queue e0',0,'Success','2026-11-27 14:45:32',84,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:32','2026-11-27 14:45:32',104,1,NULL,NULL,NULL,'2026-11-27 14:45:32','2026-11-27 14:45:32','8bddc4d4b51cc5a08'),('1f06dd24d78e4680a','Submit Popup Reminders',0,'Success','2026-11-27 14:50:52',199,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:52','2026-11-27 14:50:52',251,1,NULL,NULL,NULL,'2026-11-27 14:50:52','2026-11-27 14:50:52','f041d15c2dcdd5989'),('1fad97e57646b122c','Process Job Queue e0',0,'Success','2026-11-27 14:51:12',204,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:12','2026-11-27 14:51:12',258,1,NULL,NULL,NULL,'2026-11-27 14:51:12','2026-11-27 14:51:12','8bddc4d4b51cc5a08'),('1fc6a06054ea1235f','Process Job Queue q0',0,'Success','2026-11-27 14:43:02',34,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02',40,1,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02','c713aa60ce439bc9a'),('205a31956e6f76657','Process Job Queue e0',0,'Success','2026-11-27 14:50:32',191,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:32','2026-11-27 14:50:32',241,1,NULL,NULL,NULL,'2026-11-27 14:50:32','2026-11-27 14:50:32','8bddc4d4b51cc5a08'),('2074ca7840f820d10','Process Job Queue e0',0,'Success','2026-11-27 14:57:22',331,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:22','2026-11-27 14:57:22',422,1,NULL,NULL,NULL,'2026-11-27 14:57:22','2026-11-27 14:57:22','8bddc4d4b51cc5a08'),('20adafe02114afe81','Submit Popup Reminders',0,'Success','2026-11-27 14:47:32',127,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:32','2026-11-27 14:47:32',159,1,NULL,NULL,NULL,'2026-11-27 14:47:32','2026-11-27 14:47:32','f041d15c2dcdd5989'),('20eda7168c038d22b','Process Job Queue q0',0,'Success','2026-11-27 14:50:22',189,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:22','2026-11-27 14:50:22',238,1,NULL,NULL,NULL,'2026-11-27 14:50:22','2026-11-27 14:50:22','c713aa60ce439bc9a'),('21221acf537faf687','Submit Popup Reminders',0,'Success','2026-11-27 14:52:02',225,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',284,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02','f041d15c2dcdd5989'),('228eb69f66c7ad10b','Process Job Queue e0',0,'Success','2026-11-27 14:42:02',9,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02',14,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','8bddc4d4b51cc5a08'),('22b348f2814f82b72','Process Job Queue q0',0,'Success','2026-11-27 14:47:02',116,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02',146,1,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02','c713aa60ce439bc9a'),('22d9a9c717a156e17','Send Scheduled Emails',0,'Success','2026-11-27 15:00:00',180,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',491,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 15:00:02','c302763d9bc98ae0c'),('2389038c51269ac36','Process Job Queue e0',0,'Success','2026-11-27 14:43:02',33,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02',39,1,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02','8bddc4d4b51cc5a08'),('23f128a7bb24548fd','Process Job Queue e0',0,'Success','2026-11-27 14:49:42',170,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:42','2026-11-27 14:49:42',215,1,NULL,NULL,NULL,'2026-11-27 14:49:42','2026-11-27 14:49:42','8bddc4d4b51cc5a08'),('241a00b48ab377de6','Submit Popup Reminders',0,'Success','2026-11-27 14:55:02',286,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02',363,1,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02','f041d15c2dcdd5989'),('242b0d702afb3f85d','Process Job Queue e0',0,'Success','2026-11-27 15:02:22',437,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:22','2026-11-27 15:02:22',558,1,NULL,NULL,NULL,'2026-11-27 15:02:22','2026-11-27 15:02:22','8bddc4d4b51cc5a08'),('2442af68b4b515434','Process Job Queue e0',0,'Success','2026-11-27 14:56:32',315,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:32','2026-11-27 14:56:32',401,1,NULL,NULL,NULL,'2026-11-27 14:56:32','2026-11-27 14:56:32','8bddc4d4b51cc5a08'),('25533967d4ef06586','Process Job Queue e0',0,'Success','2026-11-27 14:46:32',106,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:32','2026-11-27 14:46:32',132,1,NULL,NULL,NULL,'2026-11-27 14:46:32','2026-11-27 14:46:32','8bddc4d4b51cc5a08'),('26e8ee5a26e1437aa','Submit Popup Reminders',0,'Success','2026-11-27 14:59:32',377,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:32','2026-11-27 14:59:32',481,1,NULL,NULL,NULL,'2026-11-27 14:59:32','2026-11-27 14:59:32','f041d15c2dcdd5989'),('270abfde72bdb6cae','Process Webhook Queue',0,'Success','2026-11-27 14:54:00',219,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',332,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:54:02','0846aa47fb726a67c'),('27208641a552d8f56','Process Job Queue e0',0,'Success','2026-11-27 15:00:02',388,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',497,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02','8bddc4d4b51cc5a08'),('2797267495c366ce5','Send Email Notifications',0,'Success','2026-11-27 14:46:00',54,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',118,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:46:02','8aca52b0146c0a7ef'),('287c8e7fbb1f5f9fa','Submit Popup Reminders',0,'Success','2026-11-27 14:58:32',358,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:32','2026-11-27 14:58:32',456,1,NULL,NULL,NULL,'2026-11-27 14:58:32','2026-11-27 14:58:32','f041d15c2dcdd5989'),('28a86b5242bf755f2','Process Job Queue e0',0,'Success','2026-11-27 15:00:12',393,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:12','2026-11-27 15:00:12',501,1,NULL,NULL,NULL,'2026-11-27 15:00:12','2026-11-27 15:00:12','8bddc4d4b51cc5a08'),('28ed12dbc5a77240e','Process Job Queue q0',0,'Success','2026-11-27 14:45:32',85,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:32','2026-11-27 14:45:32',105,1,NULL,NULL,NULL,'2026-11-27 14:45:32','2026-11-27 14:45:32','c713aa60ce439bc9a'),('291e6d6d5ef660d7b','Process Job Queue q1',0,'Success','2026-11-27 14:58:00',326,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',441,1,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:58:02','edf0905f0c6934887'),('2957120b4c6ef7ce6','Process Job Queue q0',0,'Success','2026-11-27 15:00:42',403,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:42','2026-11-27 15:00:42',514,1,NULL,NULL,NULL,'2026-11-27 15:00:42','2026-11-27 15:00:42','c713aa60ce439bc9a'),('29c12f27bc1a40ed4','Process Job Queue q0',0,'Success','2026-11-27 14:57:52',341,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:52','2026-11-27 14:57:52',435,1,NULL,NULL,NULL,'2026-11-27 14:57:52','2026-11-27 14:57:52','c713aa60ce439bc9a'),('29f6f5e971dd961c6','Process Job Queue e0',0,'Success','2026-11-27 14:45:12',78,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:12','2026-11-27 14:45:12',96,1,NULL,NULL,NULL,'2026-11-27 14:45:12','2026-11-27 14:45:12','8bddc4d4b51cc5a08'),('2ac70ad96108a192e','Submit Popup Reminders',0,'Success','2026-11-27 14:54:22',273,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:22','2026-11-27 14:54:22',346,1,NULL,NULL,NULL,'2026-11-27 14:54:22','2026-11-27 14:54:22','f041d15c2dcdd5989'),('2ac7ab269b184b010','Submit Popup Reminders',0,'Success','2026-11-27 14:55:52',301,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:52','2026-11-27 14:55:52',383,1,NULL,NULL,NULL,'2026-11-27 14:55:52','2026-11-27 14:55:52','f041d15c2dcdd5989'),('2ae236d18a9536eb0','Process Job Queue q0',0,'Success','2026-11-27 14:51:42',214,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:42','2026-11-27 14:51:42',271,1,NULL,NULL,NULL,'2026-11-27 14:51:42','2026-11-27 14:51:42','c713aa60ce439bc9a'),('2c2d622179e891b5c','Process Job Queue e0',0,'Success','2026-11-27 14:50:02',179,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',229,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02','8bddc4d4b51cc5a08'),('2dd064b751dc2e4d7','Process Job Queue q0',0,'Success','2026-11-27 14:44:22',63,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:22','2026-11-27 14:44:22',76,1,NULL,NULL,NULL,'2026-11-27 14:44:22','2026-11-27 14:44:22','c713aa60ce439bc9a'),('2e7b17135d1f0ea09','Submit Popup Reminders',0,'Success','2026-11-27 15:00:12',395,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:12','2026-11-27 15:00:12',503,1,NULL,NULL,NULL,'2026-11-27 15:00:12','2026-11-27 15:00:12','f041d15c2dcdd5989'),('3207626bf9afbc9db','Process Job Queue e0',0,'Success','2026-11-27 14:45:42',87,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:42','2026-11-27 14:45:42',108,1,NULL,NULL,NULL,'2026-11-27 14:45:42','2026-11-27 14:45:42','8bddc4d4b51cc5a08'),('324d971e4611371f7','Submit Popup Reminders',0,'Success','2026-11-27 14:47:12',121,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:12','2026-11-27 14:47:12',151,1,NULL,NULL,NULL,'2026-11-27 14:47:12','2026-11-27 14:47:12','f041d15c2dcdd5989'),('32d25a393fbc869d8','Process Job Queue e0',0,'Success','2026-11-27 14:49:12',161,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:12','2026-11-27 14:49:12',203,1,NULL,NULL,NULL,'2026-11-27 14:49:12','2026-11-27 14:49:12','8bddc4d4b51cc5a08'),('331834be5bc4e67ec','Submit Popup Reminders',0,'Success','2026-11-27 14:54:42',279,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:42','2026-11-27 14:54:42',354,1,NULL,NULL,NULL,'2026-11-27 14:54:42','2026-11-27 14:54:42','f041d15c2dcdd5989'),('3396d7d81052a821c','Auth Token Control',0,'Success','2026-11-27 15:00:00',261,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',492,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 15:00:02','582eb22e3dbe1903c'),('359ab5aa4b42877c1','Submit Popup Reminders',0,'Success','2026-11-27 15:00:02',392,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',499,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02','f041d15c2dcdd5989'),('35ac045615a1a118a','Process Job Queue e0',0,'Success','2026-11-27 14:57:42',337,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:42','2026-11-27 14:57:42',430,1,NULL,NULL,NULL,'2026-11-27 14:57:42','2026-11-27 14:57:42','8bddc4d4b51cc5a08'),('3622677bdd5bae1ae','Process Job Queue q0',0,'Success','2026-11-27 14:43:22',41,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:22','2026-11-27 14:43:22',48,1,NULL,NULL,NULL,'2026-11-27 14:43:22','2026-11-27 14:43:22','c713aa60ce439bc9a'),('3675ea93b3e3f30fb','Process Job Queue e0',0,'Success','2026-11-27 14:58:42',359,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:42','2026-11-27 14:58:42',458,1,NULL,NULL,NULL,'2026-11-27 14:58:42','2026-11-27 14:58:42','8bddc4d4b51cc5a08'),('36c4d64f973c5cd25','Process Job Queue q0',0,'Success','2026-11-27 14:52:42',236,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:42','2026-11-27 14:52:42',299,1,NULL,NULL,NULL,'2026-11-27 14:52:42','2026-11-27 14:52:42','c713aa60ce439bc9a'),('37ff03ef038a0a6cd','Process Job Queue q0',0,'Success','2026-11-27 15:00:02',390,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',498,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02','c713aa60ce439bc9a'),('37ffef4488d6ba459','Process Job Queue e0',0,'Success','2026-11-27 14:54:12',268,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:12','2026-11-27 14:54:12',340,1,NULL,NULL,NULL,'2026-11-27 14:54:12','2026-11-27 14:54:12','8bddc4d4b51cc5a08'),('38bc884c4575a69c3','Process Job Queue q0',0,'Success','2026-11-27 14:54:42',278,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:42','2026-11-27 14:54:42',353,1,NULL,NULL,NULL,'2026-11-27 14:54:42','2026-11-27 14:54:42','c713aa60ce439bc9a'),('38ca8a73bf87cffa3','Process Job Queue e0',0,'Success','2026-11-27 14:56:52',321,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:52','2026-11-27 14:56:52',409,1,NULL,NULL,NULL,'2026-11-27 14:56:52','2026-11-27 14:56:52','8bddc4d4b51cc5a08'),('3929117f2ee7bc75a','Send Email Reminders',0,'Success','2026-11-27 14:46:00',53,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',117,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:46:02','6f166aa21c3a77268'),('39ed07eb5da509a9c','Process Job Queue e0',0,'Success','2026-11-27 15:03:32',459,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:32','2026-11-27 15:03:32',587,1,NULL,NULL,NULL,'2026-11-27 15:03:32','2026-11-27 15:03:32','8bddc4d4b51cc5a08'),('3a8306fb4b12eb0a5','Submit Popup Reminders',0,'Success','2026-11-27 14:54:02',267,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',338,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02','f041d15c2dcdd5989'),('3b6060e829f24441c','Process Job Queue e0',0,'Success','2026-11-27 14:58:52',362,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:52','2026-11-27 14:58:52',462,1,NULL,NULL,NULL,'2026-11-27 14:58:52','2026-11-27 14:58:52','8bddc4d4b51cc5a08'),('3c3e49b8d045a7dfa','Process Job Queue q0',0,'Success','2026-11-27 14:42:12',19,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:12','2026-11-27 14:42:12',19,1,NULL,NULL,NULL,'2026-11-27 14:42:12','2026-11-27 14:42:12','c713aa60ce439bc9a'),('3cc9c95db83e5cba5','Send Email Reminders',0,'Success','2026-11-27 14:48:00',94,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',171,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:48:02','6f166aa21c3a77268'),('3d2a697b194860f88','Check for New Version',0,'Pending','2026-11-28 05:15:00',6,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','639fe636aeb74d4ad'),('3d2bc34dfaf520bdd','Process Job Queue q0',0,'Success','2026-11-27 14:59:52',382,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:52','2026-11-27 14:59:52',488,1,NULL,NULL,NULL,'2026-11-27 14:59:52','2026-11-27 14:59:52','c713aa60ce439bc9a'),('3dc9eb22a95b9b02d','Process Job Queue e0',0,'Success','2026-11-27 14:46:12',100,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:12','2026-11-27 14:46:12',124,1,NULL,NULL,NULL,'2026-11-27 14:46:12','2026-11-27 14:46:12','8bddc4d4b51cc5a08'),('3dd50283718b83be5','Process Job Queue q0',0,'Success','2026-11-27 14:58:32',357,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:32','2026-11-27 14:58:32',455,1,NULL,NULL,NULL,'2026-11-27 14:58:32','2026-11-27 14:58:32','c713aa60ce439bc9a'),('3f0adb98bd229439b','Process Job Queue e0',0,'Success','2026-11-27 14:53:02',241,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02',307,1,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02','8bddc4d4b51cc5a08'),('3f5c93fef4df2b855','Process Job Queue e0',0,'Success','2026-11-27 14:49:22',164,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:22','2026-11-27 14:49:22',207,1,NULL,NULL,NULL,'2026-11-27 14:49:22','2026-11-27 14:49:22','8bddc4d4b51cc5a08'),('3ff2dbb3194ee1a7f','Process Job Queue q0',0,'Success','2026-11-27 14:58:12',351,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:12','2026-11-27 14:58:12',447,1,NULL,NULL,NULL,'2026-11-27 14:58:12','2026-11-27 14:58:12','c713aa60ce439bc9a'),('40069ba9a61cb3c35','Process Job Queue q1',0,'Success','2026-11-27 14:45:00',57,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02',91,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:45:02','edf0905f0c6934887'),('404cbb3d811abe921','Process Job Queue e0',0,'Success','2026-11-27 14:44:12',59,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:12','2026-11-27 14:44:12',71,1,NULL,NULL,NULL,'2026-11-27 14:44:12','2026-11-27 14:44:12','8bddc4d4b51cc5a08'),('40e21d831ddcd8745','Process Job Queue e0',0,'Success','2026-11-27 14:48:02',138,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',174,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02','8bddc4d4b51cc5a08'),('424b2346267e9d55b','Process Job Queue q0',0,'Success','2026-11-27 14:54:02',265,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',337,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02','c713aa60ce439bc9a'),('42a341f87cb01857a','Process Job Queue e0',0,'Success','2026-11-27 14:42:22',21,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:22','2026-11-27 14:42:22',22,1,NULL,NULL,NULL,'2026-11-27 14:42:22','2026-11-27 14:42:22','8bddc4d4b51cc5a08'),('437aeaa5fa0f5a12f','Auth Token Control',0,'Success','2026-11-27 14:48:00',5,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',169,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:48:02','582eb22e3dbe1903c'),('43a15fc6c36282a2e','Process Job Queue q0',0,'Success','2026-11-27 14:49:02',158,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02',200,1,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02','c713aa60ce439bc9a'),('43ed5681ebd7a0162','Submit Popup Reminders',0,'Success','2026-11-27 14:48:22',147,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:22','2026-11-27 14:48:22',184,1,NULL,NULL,NULL,'2026-11-27 14:48:22','2026-11-27 14:48:22','f041d15c2dcdd5989'),('448213cac759e048e','Submit Popup Reminders',0,'Success','2026-11-27 14:46:02',99,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',122,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02','f041d15c2dcdd5989'),('450dd0a8b224d303a','Submit Popup Reminders',0,'Success','2026-11-27 14:56:42',320,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:42','2026-11-27 14:56:42',407,1,NULL,NULL,NULL,'2026-11-27 14:56:42','2026-11-27 14:56:42','f041d15c2dcdd5989'),('455453527bec7ecae','Submit Popup Reminders',0,'Success','2026-11-27 14:42:22',23,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:22','2026-11-27 14:42:22',24,1,NULL,NULL,NULL,'2026-11-27 14:42:22','2026-11-27 14:42:22','f041d15c2dcdd5989'),('45c58a13bc41a0677','Process Job Queue e0',0,'Success','2026-11-27 14:48:22',145,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:22','2026-11-27 14:48:22',182,1,NULL,NULL,NULL,'2026-11-27 14:48:22','2026-11-27 14:48:22','8bddc4d4b51cc5a08'),('45c76711d9d0690d4','Process Job Queue q0',0,'Success','2026-11-27 14:46:42',110,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:42','2026-11-27 14:46:42',137,1,NULL,NULL,NULL,'2026-11-27 14:46:42','2026-11-27 14:46:42','c713aa60ce439bc9a'),('45ea01c81843f53b5','Submit Popup Reminders',0,'Success','2026-11-27 15:02:12',436,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:12','2026-11-27 15:02:12',556,1,NULL,NULL,NULL,'2026-11-27 15:02:12','2026-11-27 15:02:12','f041d15c2dcdd5989'),('45f3396bc35807e5d','Process Job Queue e0',0,'Success','2026-11-27 14:46:52',112,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:52','2026-11-27 14:46:52',140,1,NULL,NULL,NULL,'2026-11-27 14:46:52','2026-11-27 14:46:52','8bddc4d4b51cc5a08'),('45f856710dc875ece','Process Job Queue q0',0,'Success','2026-11-27 14:54:32',275,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:32','2026-11-27 14:54:32',349,1,NULL,NULL,NULL,'2026-11-27 14:54:32','2026-11-27 14:54:32','c713aa60ce439bc9a'),('45fc5f87f3f88dda3','Process Job Queue e0',0,'Success','2026-11-27 14:55:52',299,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:52','2026-11-27 14:55:52',381,1,NULL,NULL,NULL,'2026-11-27 14:55:52','2026-11-27 14:55:52','8bddc4d4b51cc5a08'),('4622ad29c7f95e9ae','Process Job Queue q1',0,'Success','2026-11-27 14:48:00',117,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',173,1,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:48:02','edf0905f0c6934887'),('4765f230904ac5a49','Process Job Queue q0',0,'Success','2026-11-27 15:02:22',438,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:22','2026-11-27 15:02:22',559,1,NULL,NULL,NULL,'2026-11-27 15:02:22','2026-11-27 15:02:22','c713aa60ce439bc9a'),('48b77646e7c3d929c','Submit Popup Reminders',0,'Success','2026-11-27 14:46:32',108,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:32','2026-11-27 14:46:32',134,1,NULL,NULL,NULL,'2026-11-27 14:46:32','2026-11-27 14:46:32','f041d15c2dcdd5989'),('48dcee149aa3f5018','Process Job Queue e0',0,'Success','2026-11-27 14:43:32',43,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:32','2026-11-27 14:43:32',51,1,NULL,NULL,NULL,'2026-11-27 14:43:32','2026-11-27 14:43:32','8bddc4d4b51cc5a08'),('497eee0c31c7dbe31','Submit Popup Reminders',0,'Success','2026-11-27 14:42:52',32,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:52','2026-11-27 14:42:52',36,1,NULL,NULL,NULL,'2026-11-27 14:42:52','2026-11-27 14:42:52','f041d15c2dcdd5989'),('49a7a473da58a3409','Process Job Queue e0',0,'Success','2026-11-27 14:54:02',264,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',336,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02','8bddc4d4b51cc5a08'),('49aa054b4e01d9010','Process Job Queue e0',0,'Success','2026-11-27 14:59:22',372,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:22','2026-11-27 14:59:22',475,1,NULL,NULL,NULL,'2026-11-27 14:59:22','2026-11-27 14:59:22','8bddc4d4b51cc5a08'),('4ab47f0240b30ba8e','Process Job Queue e0',0,'Success','2026-11-27 14:44:52',71,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:52','2026-11-27 14:44:52',87,1,NULL,NULL,NULL,'2026-11-27 14:44:52','2026-11-27 14:44:52','8bddc4d4b51cc5a08'),('4be0cec08b9d28ab6','Process Job Queue q1',0,'Success','2026-11-27 14:50:00',159,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',228,1,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:50:02','edf0905f0c6934887'),('4d1b1118835005cb5','Process Job Queue q0',0,'Success','2026-11-27 14:45:12',79,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:12','2026-11-27 14:45:12',97,1,NULL,NULL,NULL,'2026-11-27 14:45:12','2026-11-27 14:45:12','c713aa60ce439bc9a'),('4d2228372470f3e4f','Process Job Queue e0',0,'Success','2026-11-27 15:03:12',453,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:12','2026-11-27 15:03:12',579,1,NULL,NULL,NULL,'2026-11-27 15:03:12','2026-11-27 15:03:12','8bddc4d4b51cc5a08'),('4e7c9ceacee1a78fc','Submit Popup Reminders',0,'Success','2026-11-27 15:03:12',455,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:12','2026-11-27 15:03:12',581,1,NULL,NULL,NULL,'2026-11-27 15:03:12','2026-11-27 15:03:12','f041d15c2dcdd5989'),('4eecc473bbf36be58','Submit Popup Reminders',0,'Success','2026-11-27 14:42:12',20,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:12','2026-11-27 14:42:12',20,1,NULL,NULL,NULL,'2026-11-27 14:42:12','2026-11-27 14:42:12','f041d15c2dcdd5989'),('4f79ea145f3a18c4d','Submit Popup Reminders',0,'Success','2026-11-27 14:51:52',218,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:52','2026-11-27 14:51:52',276,1,NULL,NULL,NULL,'2026-11-27 14:51:52','2026-11-27 14:51:52','f041d15c2dcdd5989'),('4f9c9fc0a14085dfa','Process Job Queue q1',0,'Success','2026-11-27 14:51:00',182,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02',253,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:51:02','edf0905f0c6934887'),('4fcc55fa25bf2daf1','Process Job Queue q0',0,'Success','2026-11-27 14:54:12',269,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:12','2026-11-27 14:54:12',341,1,NULL,NULL,NULL,'2026-11-27 14:54:12','2026-11-27 14:54:12','c713aa60ce439bc9a'),('50d30965cfde4ed4a','Process Webhook Queue',0,'Success','2026-11-27 14:44:00',1,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',63,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:44:02','0846aa47fb726a67c'),('50e0e59fd6fc45700','Process Job Queue e0',0,'Success','2026-11-27 14:43:12',37,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:12','2026-11-27 14:43:12',43,1,NULL,NULL,NULL,'2026-11-27 14:43:12','2026-11-27 14:43:12','8bddc4d4b51cc5a08'),('50e9021b7185180c3','Process Job Queue q0',0,'Success','2026-11-27 14:43:32',44,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:32','2026-11-27 14:43:32',52,1,NULL,NULL,NULL,'2026-11-27 14:43:32','2026-11-27 14:43:32','c713aa60ce439bc9a'),('511c30caa8f8464a5','Process Job Queue q0',0,'Success','2026-11-27 14:46:22',104,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:22','2026-11-27 14:46:22',129,1,NULL,NULL,NULL,'2026-11-27 14:46:22','2026-11-27 14:46:22','c713aa60ce439bc9a'),('51f1a7c99441d8494','Process Job Queue e0',0,'Success','2026-11-27 14:57:52',340,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:52','2026-11-27 14:57:52',434,1,NULL,NULL,NULL,'2026-11-27 14:57:52','2026-11-27 14:57:52','8bddc4d4b51cc5a08'),('5202a6265c8b84f17','Process Job Queue q0',0,'Success','2026-11-27 14:52:12',227,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:12','2026-11-27 14:52:12',287,1,NULL,NULL,NULL,'2026-11-27 14:52:12','2026-11-27 14:52:12','c713aa60ce439bc9a'),('523e9045106463662','Process Job Queue q1',0,'Success','2026-11-27 14:56:00',285,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',388,1,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:56:02','edf0905f0c6934887'),('52411ab8c5f799b5a','Process Job Queue q0',0,'Success','2026-11-27 14:44:32',66,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:32','2026-11-27 14:44:32',80,1,NULL,NULL,NULL,'2026-11-27 14:44:32','2026-11-27 14:44:32','c713aa60ce439bc9a'),('52ac8782948f26e9b','Submit Popup Reminders',0,'Success','2026-11-27 14:44:32',67,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:32','2026-11-27 14:44:32',81,1,NULL,NULL,NULL,'2026-11-27 14:44:32','2026-11-27 14:44:32','f041d15c2dcdd5989'),('52ae20fc5159e1ed3','Process Job Queue q0',0,'Success','2026-11-27 14:51:52',217,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:52','2026-11-27 14:51:52',275,1,NULL,NULL,NULL,'2026-11-27 14:51:52','2026-11-27 14:51:52','c713aa60ce439bc9a'),('535052553990fa1a7','Process Job Queue e0',0,'Success','2026-11-27 14:50:22',188,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:22','2026-11-27 14:50:22',237,1,NULL,NULL,NULL,'2026-11-27 14:50:22','2026-11-27 14:50:22','8bddc4d4b51cc5a08'),('540117aa53038b450','Process Job Queue q0',0,'Success','2026-11-27 14:47:12',120,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:12','2026-11-27 14:47:12',150,1,NULL,NULL,NULL,'2026-11-27 14:47:12','2026-11-27 14:47:12','c713aa60ce439bc9a'),('54142e412a0e0b7b6','Process Job Queue q1',0,'Success','2026-11-27 15:03:00',432,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02',574,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:03:02','edf0905f0c6934887'),('546cdcff8bf03b277','Process Job Queue e0',0,'Success','2026-11-27 14:51:02',200,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02',254,1,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02','8bddc4d4b51cc5a08'),('55315a289b0674494','Process Job Queue e0',0,'Success','2026-11-27 14:56:02',305,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',389,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02','8bddc4d4b51cc5a08'),('556e979d4dafefb7b','Process Job Queue q0',0,'Success','2026-11-27 14:48:22',146,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:22','2026-11-27 14:48:22',183,1,NULL,NULL,NULL,'2026-11-27 14:48:22','2026-11-27 14:48:22','c713aa60ce439bc9a'),('568d40c8df008e8d3','Process Job Queue e0',0,'Success','2026-11-27 14:42:32',24,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:32','2026-11-27 14:42:32',26,1,NULL,NULL,NULL,'2026-11-27 14:42:32','2026-11-27 14:42:32','8bddc4d4b51cc5a08'),('56cfeb65dde326c0a','Submit Popup Reminders',0,'Success','2026-11-27 14:45:12',80,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:12','2026-11-27 14:45:12',98,1,NULL,NULL,NULL,'2026-11-27 14:45:12','2026-11-27 14:45:12','f041d15c2dcdd5989'),('57bd3eb445c6bba6b','Process Job Queue e0',0,'Success','2026-11-27 14:52:22',229,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:22','2026-11-27 14:52:22',290,1,NULL,NULL,NULL,'2026-11-27 14:52:22','2026-11-27 14:52:22','8bddc4d4b51cc5a08'),('5892ada33d4108a0b','Process Job Queue e0',0,'Success','2026-11-27 14:42:42',27,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:42','2026-11-27 14:42:42',30,1,NULL,NULL,NULL,'2026-11-27 14:42:42','2026-11-27 14:42:42','8bddc4d4b51cc5a08'),('58ae4bb4f5a840727','Process Job Queue q0',0,'Success','2026-11-27 14:56:12',310,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:12','2026-11-27 14:56:12',394,1,NULL,NULL,NULL,'2026-11-27 14:56:12','2026-11-27 14:56:12','c713aa60ce439bc9a'),('58e0497ef1b5e939e','Process Job Queue e0',0,'Success','2026-11-27 14:52:12',226,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:12','2026-11-27 14:52:12',286,1,NULL,NULL,NULL,'2026-11-27 14:52:12','2026-11-27 14:52:12','8bddc4d4b51cc5a08'),('59b70f8295e99d262','Process Job Queue q0',0,'Success','2026-11-27 15:03:12',454,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:12','2026-11-27 15:03:12',580,1,NULL,NULL,NULL,'2026-11-27 15:03:12','2026-11-27 15:03:12','c713aa60ce439bc9a'),('59ba39dbc7ca82e80','Process Job Queue q0',0,'Success','2026-11-27 14:51:02',201,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02',255,1,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02','c713aa60ce439bc9a'),('59d473ff62838c5b1','Process Job Queue e0',0,'Success','2026-11-27 14:43:52',49,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:52','2026-11-27 14:43:52',59,1,NULL,NULL,NULL,'2026-11-27 14:43:52','2026-11-27 14:43:52','8bddc4d4b51cc5a08'),('5a4aa204f2ef0a574','Process Job Queue e0',0,'Success','2026-11-27 14:50:42',194,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:42','2026-11-27 14:50:42',245,1,NULL,NULL,NULL,'2026-11-27 14:50:42','2026-11-27 14:50:42','8bddc4d4b51cc5a08'),('5cb14050af5f992e7','Process Job Queue e0',0,'Success','2026-11-27 14:59:02',365,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02',467,1,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02','8bddc4d4b51cc5a08'),('5cb7fb07860e436e2','Submit Popup Reminders',0,'Success','2026-11-27 14:48:32',150,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:32','2026-11-27 14:48:32',188,1,NULL,NULL,NULL,'2026-11-27 14:48:32','2026-11-27 14:48:32','f041d15c2dcdd5989'),('5dc799624df726f12','Process Job Queue e0',0,'Success','2026-11-27 14:49:32',167,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:32','2026-11-27 14:49:32',211,1,NULL,NULL,NULL,'2026-11-27 14:49:32','2026-11-27 14:49:32','8bddc4d4b51cc5a08'),('5f5dcde32931f73a6','Process Job Queue q0',0,'Success','2026-11-27 14:52:22',230,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:22','2026-11-27 14:52:22',291,1,NULL,NULL,NULL,'2026-11-27 14:52:22','2026-11-27 14:52:22','c713aa60ce439bc9a'),('5f94d69c7a7077793','Process Job Queue e0',0,'Success','2026-11-27 15:02:52',446,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:52','2026-11-27 15:02:52',570,1,NULL,NULL,NULL,'2026-11-27 15:02:52','2026-11-27 15:02:52','8bddc4d4b51cc5a08'),('6194beacec4788a33','Process Webhook Queue',0,'Success','2026-11-27 14:56:00',260,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',385,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:56:02','0846aa47fb726a67c'),('61d3839192b925c48','Submit Popup Reminders',0,'Success','2026-11-27 14:52:12',228,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:12','2026-11-27 14:52:12',288,1,NULL,NULL,NULL,'2026-11-27 14:52:12','2026-11-27 14:52:12','f041d15c2dcdd5989'),('62256b22094df0a45','Process Job Queue e0',0,'Success','2026-11-27 14:53:52',257,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:52','2026-11-27 14:53:52',327,1,NULL,NULL,NULL,'2026-11-27 14:53:52','2026-11-27 14:53:52','8bddc4d4b51cc5a08'),('62bdf3b0c2d8d411d','Submit Popup Reminders',0,'Success','2026-11-27 14:54:12',270,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:12','2026-11-27 14:54:12',342,1,NULL,NULL,NULL,'2026-11-27 14:54:12','2026-11-27 14:54:12','f041d15c2dcdd5989'),('62da0be6deeececd9','Process Job Queue e0',0,'Success','2026-11-27 14:57:32',334,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:32','2026-11-27 14:57:32',426,1,NULL,NULL,NULL,'2026-11-27 14:57:32','2026-11-27 14:57:32','8bddc4d4b51cc5a08'),('63062d5d37c75274e','Process Job Queue e0',0,'Success','2026-11-27 14:44:32',65,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:32','2026-11-27 14:44:32',79,1,NULL,NULL,NULL,'2026-11-27 14:44:32','2026-11-27 14:44:32','8bddc4d4b51cc5a08'),('63b9a447d2d619aff','Process Job Queue q0',0,'Success','2026-11-27 14:48:32',149,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:32','2026-11-27 14:48:32',187,1,NULL,NULL,NULL,'2026-11-27 14:48:32','2026-11-27 14:48:32','c713aa60ce439bc9a'),('64360b69380335d63','Process Job Queue e0',0,'Success','2026-11-27 15:00:52',405,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:52','2026-11-27 15:00:52',517,1,NULL,NULL,NULL,'2026-11-27 15:00:52','2026-11-27 15:00:52','8bddc4d4b51cc5a08'),('6505ad59e130bed6a','Process Job Queue q0',0,'Success','2026-11-27 14:50:12',186,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:12','2026-11-27 14:50:12',234,1,NULL,NULL,NULL,'2026-11-27 14:50:12','2026-11-27 14:50:12','c713aa60ce439bc9a'),('6551a5105d6b16df5','Submit Popup Reminders',0,'Success','2026-11-27 14:57:22',333,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:22','2026-11-27 14:57:22',424,1,NULL,NULL,NULL,'2026-11-27 14:57:22','2026-11-27 14:57:22','f041d15c2dcdd5989'),('657a40c58a0b4657c','Process Job Queue e0',0,'Success','2026-11-27 15:03:02',449,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02',575,1,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02','8bddc4d4b51cc5a08'),('67672e8185f5665ed','Send Mass Emails',0,'Success','2026-11-27 14:50:00',16,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',224,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:50:02','faf9805b5698e2490'),('686a9862f1ced8c81','Process Job Queue e0',0,'Success','2026-11-27 14:54:42',277,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:42','2026-11-27 14:54:42',352,1,NULL,NULL,NULL,'2026-11-27 14:54:42','2026-11-27 14:54:42','8bddc4d4b51cc5a08'),('6a84228050a8de329','Send Email Reminders',0,'Success','2026-11-27 14:58:00',303,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',439,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:58:02','6f166aa21c3a77268'),('6aac9b094740ed0ad','Process Job Queue q0',0,'Success','2026-11-27 14:53:12',246,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:12','2026-11-27 14:53:12',312,1,NULL,NULL,NULL,'2026-11-27 14:53:12','2026-11-27 14:53:12','c713aa60ce439bc9a'),('6acd55482f413b06b','Submit Popup Reminders',0,'Success','2026-11-27 14:57:12',330,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:12','2026-11-27 14:57:12',420,1,NULL,NULL,NULL,'2026-11-27 14:57:12','2026-11-27 14:57:12','f041d15c2dcdd5989'),('6bb87f8aff4096a85','Auth Token Control',0,'Pending','2026-11-27 15:06:00',385,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02','582eb22e3dbe1903c'),('6c51f1e41e3e92af2','Process Job Queue e0',0,'Success','2026-11-27 14:53:22',248,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:22','2026-11-27 14:53:22',315,1,NULL,NULL,NULL,'2026-11-27 14:53:22','2026-11-27 14:53:22','8bddc4d4b51cc5a08'),('6df0fac390d97b950','Submit Popup Reminders',0,'Success','2026-11-27 15:02:52',448,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:52','2026-11-27 15:02:52',572,1,NULL,NULL,NULL,'2026-11-27 15:02:52','2026-11-27 15:02:52','f041d15c2dcdd5989'),('6ea1bfa9d59135a56','Process Job Queue e0',0,'Success','2026-11-27 14:47:42',128,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:42','2026-11-27 14:47:42',161,1,NULL,NULL,NULL,'2026-11-27 14:47:42','2026-11-27 14:47:42','8bddc4d4b51cc5a08'),('6f3fcadc60bb34123','Process Job Queue q0',0,'Success','2026-11-27 14:53:52',258,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:52','2026-11-27 14:53:52',328,1,NULL,NULL,NULL,'2026-11-27 14:53:52','2026-11-27 14:53:52','c713aa60ce439bc9a'),('70bf50fc54f68cb83','Process Job Queue q0',0,'Success','2026-11-27 14:49:52',174,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:52','2026-11-27 14:49:52',220,1,NULL,NULL,NULL,'2026-11-27 14:49:52','2026-11-27 14:49:52','c713aa60ce439bc9a'),('71c895aa7cdbda89f','Process Job Queue q0',0,'Success','2026-11-27 14:56:32',316,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:32','2026-11-27 14:56:32',402,1,NULL,NULL,NULL,'2026-11-27 14:56:32','2026-11-27 14:56:32','c713aa60ce439bc9a'),('73e1998a300a2403a','Submit Popup Reminders',0,'Success','2026-11-27 15:01:52',426,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:52','2026-11-27 15:01:52',544,1,NULL,NULL,NULL,'2026-11-27 15:01:52','2026-11-27 15:01:52','f041d15c2dcdd5989'),('73e403c86d34f5a24','Process Job Queue e0',0,'Success','2026-11-27 15:03:52',465,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:52','2026-11-27 15:03:52',595,1,NULL,NULL,NULL,'2026-11-27 15:03:52','2026-11-27 15:03:52','8bddc4d4b51cc5a08'),('74caf230aab0a91f0','Process Job Queue e0',0,'Success','2026-11-27 14:54:32',274,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:32','2026-11-27 14:54:32',348,1,NULL,NULL,NULL,'2026-11-27 14:54:32','2026-11-27 14:54:32','8bddc4d4b51cc5a08'),('75bdedc78eaeca6e9','Process Job Queue e0',0,'Success','2026-11-27 14:55:22',290,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:22','2026-11-27 14:55:22',369,1,NULL,NULL,NULL,'2026-11-27 14:55:22','2026-11-27 14:55:22','8bddc4d4b51cc5a08'),('75fd0a71d1386588a','Dummy',0,'Pending','2026-11-28 00:01:00',11,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','be29fa2e35d9b331b'),('768616b5f66079ffa','Process Job Queue q0',0,'Success','2026-11-27 14:55:32',294,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:32','2026-11-27 14:55:32',374,1,NULL,NULL,NULL,'2026-11-27 14:55:32','2026-11-27 14:55:32','c713aa60ce439bc9a'),('76a752a21384ffb00','Process Job Queue e0',0,'Success','2026-11-27 14:48:32',148,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:32','2026-11-27 14:48:32',186,1,NULL,NULL,NULL,'2026-11-27 14:48:32','2026-11-27 14:48:32','8bddc4d4b51cc5a08'),('76c6c691724f7e34f','Process Job Queue q0',0,'Success','2026-11-27 14:46:32',107,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:32','2026-11-27 14:46:32',133,1,NULL,NULL,NULL,'2026-11-27 14:46:32','2026-11-27 14:46:32','c713aa60ce439bc9a'),('77728b6c018b40bdd','Process Job Queue q0',0,'Success','2026-11-27 14:42:22',22,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:22','2026-11-27 14:42:22',23,1,NULL,NULL,NULL,'2026-11-27 14:42:22','2026-11-27 14:42:22','c713aa60ce439bc9a'),('784d0bb74fcef9358','Submit Popup Reminders',0,'Success','2026-11-27 14:44:42',70,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:42','2026-11-27 14:44:42',85,1,NULL,NULL,NULL,'2026-11-27 14:44:42','2026-11-27 14:44:42','f041d15c2dcdd5989'),('794d79d10b4cbb160','Process Job Queue e0',0,'Success','2026-11-27 15:01:52',424,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:52','2026-11-27 15:01:52',542,1,NULL,NULL,NULL,'2026-11-27 15:01:52','2026-11-27 15:01:52','8bddc4d4b51cc5a08'),('796e3a6bfc4b6ed34','Process Job Queue e0',0,'Success','2026-11-27 14:53:42',254,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:42','2026-11-27 14:53:42',323,1,NULL,NULL,NULL,'2026-11-27 14:53:42','2026-11-27 14:53:42','8bddc4d4b51cc5a08'),('7a4bb0650a20a821d','Submit Popup Reminders',0,'Success','2026-11-27 15:03:02',452,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02',577,1,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02','f041d15c2dcdd5989'),('7a9ac0847b72314b9','Submit Popup Reminders',0,'Success','2026-11-27 14:58:42',361,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:42','2026-11-27 14:58:42',460,1,NULL,NULL,NULL,'2026-11-27 14:58:42','2026-11-27 14:58:42','f041d15c2dcdd5989'),('7b5b250c5aa7af8b1','Process Job Queue e0',0,'Success','2026-11-27 15:01:32',418,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:32','2026-11-27 15:01:32',534,1,NULL,NULL,NULL,'2026-11-27 15:01:32','2026-11-27 15:01:32','8bddc4d4b51cc5a08'),('7be96242acd116dd4','Submit Popup Reminders',0,'Success','2026-11-27 15:00:22',398,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:22','2026-11-27 15:00:22',507,1,NULL,NULL,NULL,'2026-11-27 15:00:22','2026-11-27 15:00:22','f041d15c2dcdd5989'),('7d257c3a258759d2d','Process Job Queue e0',0,'Success','2026-11-27 15:00:22',396,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:22','2026-11-27 15:00:22',505,1,NULL,NULL,NULL,'2026-11-27 15:00:22','2026-11-27 15:00:22','8bddc4d4b51cc5a08'),('7d2885af96958bbb8','Process Job Queue e0',0,'Success','2026-11-27 14:52:02',222,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',282,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02','8bddc4d4b51cc5a08'),('7d58318be270fcd5e','Process Job Queue q0',0,'Success','2026-11-27 14:53:42',255,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:42','2026-11-27 14:53:42',324,1,NULL,NULL,NULL,'2026-11-27 14:53:42','2026-11-27 14:53:42','c713aa60ce439bc9a'),('7e08b6957c34c58ac','Submit Popup Reminders',0,'Success','2026-11-27 14:55:32',295,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:32','2026-11-27 14:55:32',375,1,NULL,NULL,NULL,'2026-11-27 14:55:32','2026-11-27 14:55:32','f041d15c2dcdd5989'),('7ef1ca18721834fe7','Submit Popup Reminders',0,'Success','2026-11-27 14:58:22',355,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:22','2026-11-27 14:58:22',452,1,NULL,NULL,NULL,'2026-11-27 14:58:22','2026-11-27 14:58:22','f041d15c2dcdd5989'),('7f47432fc05c62f6b','Process Job Queue e0',0,'Success','2026-11-27 14:48:52',154,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:52','2026-11-27 14:48:52',194,1,NULL,NULL,NULL,'2026-11-27 14:48:52','2026-11-27 14:48:52','8bddc4d4b51cc5a08'),('7faa58be7fb0789ee','Submit Popup Reminders',0,'Success','2026-11-27 14:52:22',231,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:22','2026-11-27 14:52:22',292,1,NULL,NULL,NULL,'2026-11-27 14:52:22','2026-11-27 14:52:22','f041d15c2dcdd5989'),('7fcf43d7675624bd1','Submit Popup Reminders',0,'Success','2026-11-27 14:57:42',339,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:42','2026-11-27 14:57:42',432,1,NULL,NULL,NULL,'2026-11-27 14:57:42','2026-11-27 14:57:42','f041d15c2dcdd5989'),('81451dcbbcd93a43a','Process Job Queue e0',0,'Success','2026-11-27 14:55:42',296,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:42','2026-11-27 14:55:42',377,1,NULL,NULL,NULL,'2026-11-27 14:55:42','2026-11-27 14:55:42','8bddc4d4b51cc5a08'),('81abde4c3361f4efb','Send Email Notifications',0,'Success','2026-11-27 14:58:00',304,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',440,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:58:02','8aca52b0146c0a7ef'),('81cb73286e358c024','Process Job Queue q0',0,'Success','2026-11-27 14:46:12',101,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:12','2026-11-27 14:46:12',125,1,NULL,NULL,NULL,'2026-11-27 14:46:12','2026-11-27 14:46:12','c713aa60ce439bc9a'),('821f8c8a4a1149f8b','Process Job Queue q1',0,'Success','2026-11-27 14:57:00',307,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02',413,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:57:02','edf0905f0c6934887'),('823140f119f67e655','Process Job Queue e0',0,'Success','2026-11-27 14:58:02',346,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',442,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02','8bddc4d4b51cc5a08'),('825193a8b7e30a036','Submit Popup Reminders',0,'Success','2026-11-27 14:47:22',124,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:22','2026-11-27 14:47:22',155,1,NULL,NULL,NULL,'2026-11-27 14:47:22','2026-11-27 14:47:22','f041d15c2dcdd5989'),('8439efe0195cb31db','Submit Popup Reminders',0,'Success','2026-11-27 14:53:12',247,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:12','2026-11-27 14:53:12',313,1,NULL,NULL,NULL,'2026-11-27 14:53:12','2026-11-27 14:53:12','f041d15c2dcdd5989'),('84733bdaf7a34088e','Submit Popup Reminders',0,'Success','2026-11-27 14:49:12',163,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:12','2026-11-27 14:49:12',205,1,NULL,NULL,NULL,'2026-11-27 14:49:12','2026-11-27 14:49:12','f041d15c2dcdd5989'),('84c09f4d341f87e37','Process Webhook Queue',0,'Success','2026-11-27 14:50:00',134,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',225,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:50:02','0846aa47fb726a67c'),('857b88d331a1f62aa','Process Job Queue e0',0,'Success','2026-11-27 14:47:22',122,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:22','2026-11-27 14:47:22',153,1,NULL,NULL,NULL,'2026-11-27 14:47:22','2026-11-27 14:47:22','8bddc4d4b51cc5a08'),('85e7ed063acdc1862','Submit Popup Reminders',0,'Success','2026-11-27 14:47:42',130,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:42','2026-11-27 14:47:42',163,1,NULL,NULL,NULL,'2026-11-27 14:47:42','2026-11-27 14:47:42','f041d15c2dcdd5989'),('86ab169aaec28749a','Process Job Queue e0',0,'Success','2026-11-27 15:00:32',399,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:32','2026-11-27 15:00:32',509,1,NULL,NULL,NULL,'2026-11-27 15:00:32','2026-11-27 15:00:32','8bddc4d4b51cc5a08'),('873af0ca6ceddb570','Submit Popup Reminders',0,'Success','2026-11-27 15:03:22',458,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:22','2026-11-27 15:03:22',585,1,NULL,NULL,NULL,'2026-11-27 15:03:22','2026-11-27 15:03:22','f041d15c2dcdd5989'),('8833680415c76e07a','Send Email Notifications',0,'Success','2026-11-27 14:54:00',221,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',334,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:54:02','8aca52b0146c0a7ef'),('8873557d09d155ae1','Process Job Queue q0',0,'Success','2026-11-27 14:45:42',88,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:42','2026-11-27 14:45:42',109,1,NULL,NULL,NULL,'2026-11-27 14:45:42','2026-11-27 14:45:42','c713aa60ce439bc9a'),('889bebac93dce9fde','Process Job Queue q1',0,'Success','2026-11-27 15:02:00',410,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',549,1,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:02:02','edf0905f0c6934887'),('8aaf719f787e66fc0','Process Job Queue q0',0,'Success','2026-11-27 14:58:42',360,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:42','2026-11-27 14:58:42',459,1,NULL,NULL,NULL,'2026-11-27 14:58:42','2026-11-27 14:58:42','c713aa60ce439bc9a'),('8afd1b09ce0da3ffe','Process Job Queue q0',0,'Success','2026-11-27 14:42:02',13,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02',15,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','c713aa60ce439bc9a'),('8bc1b2f987c149f85','Submit Popup Reminders',0,'Success','2026-11-27 15:00:52',407,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:52','2026-11-27 15:00:52',519,1,NULL,NULL,NULL,'2026-11-27 15:00:52','2026-11-27 15:00:52','f041d15c2dcdd5989'),('8c6b415dac158e900','Process Job Queue e0',0,'Success','2026-11-27 14:47:52',131,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:52','2026-11-27 14:47:52',165,1,NULL,NULL,NULL,'2026-11-27 14:47:52','2026-11-27 14:47:52','8bddc4d4b51cc5a08'),('8cf5a52bd807f8812','Process Job Queue q0',0,'Success','2026-11-27 14:50:02',181,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',230,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02','c713aa60ce439bc9a'),('8df52378380255850','Process Job Queue q0',0,'Success','2026-11-27 14:52:02',223,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',283,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02','c713aa60ce439bc9a'),('8f1780509e85de3f3','Process Job Queue e0',0,'Success','2026-11-27 15:02:12',434,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:12','2026-11-27 15:02:12',554,1,NULL,NULL,NULL,'2026-11-27 15:02:12','2026-11-27 15:02:12','8bddc4d4b51cc5a08'),('8f18fb6e3fac43336','Submit Popup Reminders',0,'Success','2026-11-27 15:00:42',404,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:42','2026-11-27 15:00:42',515,1,NULL,NULL,NULL,'2026-11-27 15:00:42','2026-11-27 15:00:42','f041d15c2dcdd5989'),('8f6e3babb7c181b81','Submit Popup Reminders',0,'Success','2026-11-27 14:44:12',61,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:12','2026-11-27 14:44:12',73,1,NULL,NULL,NULL,'2026-11-27 14:44:12','2026-11-27 14:44:12','f041d15c2dcdd5989'),('904eb9ddcede69a05','Process Job Queue q0',0,'Success','2026-11-27 14:58:22',354,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:22','2026-11-27 14:58:22',451,1,NULL,NULL,NULL,'2026-11-27 14:58:22','2026-11-27 14:58:22','c713aa60ce439bc9a'),('9052c848c6526b3ee','Process Job Queue q1',0,'Pending','2026-11-27 15:04:00',451,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02','edf0905f0c6934887'),('906762bf8794e0bab','Submit Popup Reminders',0,'Success','2026-11-27 14:56:02',308,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',391,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02','f041d15c2dcdd5989'),('90b1d36520ec37f53','Process Job Queue q0',0,'Success','2026-11-27 14:44:12',60,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:12','2026-11-27 14:44:12',72,1,NULL,NULL,NULL,'2026-11-27 14:44:12','2026-11-27 14:44:12','c713aa60ce439bc9a'),('90d66154dad1c0324','Process Job Queue e0',0,'Success','2026-11-27 14:46:02',96,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',120,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02','8bddc4d4b51cc5a08'),('912922b13f6952274','Submit Popup Reminders',0,'Success','2026-11-27 14:56:32',317,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:32','2026-11-27 14:56:32',403,1,NULL,NULL,NULL,'2026-11-27 14:56:32','2026-11-27 14:56:32','f041d15c2dcdd5989'),('9254e55a6d0aaa234','Process Job Queue q0',0,'Success','2026-11-27 14:54:52',281,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:52','2026-11-27 14:54:52',357,1,NULL,NULL,NULL,'2026-11-27 14:54:52','2026-11-27 14:54:52','c713aa60ce439bc9a'),('92b740a35c87a950f','Process Job Queue e0',0,'Success','2026-11-27 14:57:02',324,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02',414,1,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02','8bddc4d4b51cc5a08'),('9459261faa4983481','Submit Popup Reminders',0,'Success','2026-11-27 14:49:32',169,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:32','2026-11-27 14:49:32',213,1,NULL,NULL,NULL,'2026-11-27 14:49:32','2026-11-27 14:49:32','f041d15c2dcdd5989'),('950b2f113b6032330','Process Job Queue q0',0,'Success','2026-11-27 14:59:12',370,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:12','2026-11-27 14:59:12',472,1,NULL,NULL,NULL,'2026-11-27 14:59:12','2026-11-27 14:59:12','c713aa60ce439bc9a'),('951cc560d9ec971be','Submit Popup Reminders',0,'Success','2026-11-27 14:50:32',193,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:32','2026-11-27 14:50:32',243,1,NULL,NULL,NULL,'2026-11-27 14:50:32','2026-11-27 14:50:32','f041d15c2dcdd5989'),('972cf0ea771a5f53f','Submit Popup Reminders',0,'Success','2026-11-27 14:56:12',311,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:12','2026-11-27 14:56:12',395,1,NULL,NULL,NULL,'2026-11-27 14:56:12','2026-11-27 14:56:12','f041d15c2dcdd5989'),('981eb4ff4df36ed66','Submit Popup Reminders',0,'Success','2026-11-27 14:56:52',323,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:52','2026-11-27 14:56:52',411,1,NULL,NULL,NULL,'2026-11-27 14:56:52','2026-11-27 14:56:52','f041d15c2dcdd5989'),('9894c0f757f080126','Submit Popup Reminders',0,'Success','2026-11-27 14:51:22',209,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:22','2026-11-27 14:51:22',264,1,NULL,NULL,NULL,'2026-11-27 14:51:22','2026-11-27 14:51:22','f041d15c2dcdd5989'),('98958525bee506823','Process Job Queue e0',0,'Success','2026-11-27 14:52:52',238,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:52','2026-11-27 14:52:52',302,1,NULL,NULL,NULL,'2026-11-27 14:52:52','2026-11-27 14:52:52','8bddc4d4b51cc5a08'),('9911f794749d085cb','Process Job Queue q0',0,'Success','2026-11-27 14:42:42',28,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:42','2026-11-27 14:42:42',31,1,NULL,NULL,NULL,'2026-11-27 14:42:42','2026-11-27 14:42:42','c713aa60ce439bc9a'),('993714b6c3dbb050a','Process Job Queue q1',0,'Success','2026-11-27 14:47:00',98,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02',144,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:47:02','edf0905f0c6934887'),('99976617e577c1b0d','Process Job Queue q0',0,'Success','2026-11-27 14:49:42',171,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:42','2026-11-27 14:49:42',216,1,NULL,NULL,NULL,'2026-11-27 14:49:42','2026-11-27 14:49:42','c713aa60ce439bc9a'),('99c300797332654e8','Process Job Queue e0',0,'Success','2026-11-27 15:02:32',440,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:32','2026-11-27 15:02:32',562,1,NULL,NULL,NULL,'2026-11-27 15:02:32','2026-11-27 15:02:32','8bddc4d4b51cc5a08'),('9a515991404f73438','Process Job Queue q0',0,'Success','2026-11-27 14:51:22',208,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:22','2026-11-27 14:51:22',263,1,NULL,NULL,NULL,'2026-11-27 14:51:22','2026-11-27 14:51:22','c713aa60ce439bc9a'),('9aafdacab4c97adea','Process Job Queue e0',0,'Success','2026-11-27 14:54:52',280,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:52','2026-11-27 14:54:52',356,1,NULL,NULL,NULL,'2026-11-27 14:54:52','2026-11-27 14:54:52','8bddc4d4b51cc5a08'),('9ab5da60dc2430f7a','Sync Currency Rates',0,'Pending','2026-11-28 00:02:00',4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','495b5424809cd5396'),('9b6a891ee942c8c2a','Submit Popup Reminders',0,'Success','2026-11-27 14:55:12',289,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:12','2026-11-27 14:55:12',367,1,NULL,NULL,NULL,'2026-11-27 14:55:12','2026-11-27 14:55:12','f041d15c2dcdd5989'),('9c697ef33c423d1ec','Process Job Queue q0',0,'Success','2026-11-27 15:02:02',431,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',551,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02','c713aa60ce439bc9a'),('9cab43cef8f01c33a','Process Job Queue e0',0,'Success','2026-11-27 14:42:12',18,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:12','2026-11-27 14:42:12',18,1,NULL,NULL,NULL,'2026-11-27 14:42:12','2026-11-27 14:42:12','8bddc4d4b51cc5a08'),('9d286915d30021d7d','Send Email Reminders',0,'Success','2026-11-27 15:02:00',386,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',547,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:02:02','6f166aa21c3a77268'),('9d80fe5a451141542','Process Job Queue q0',0,'Success','2026-11-27 14:56:02',306,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',390,1,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02','c713aa60ce439bc9a'),('9d83bd77add8d28e0','Process Job Queue e0',0,'Success','2026-11-27 15:01:42',421,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:42','2026-11-27 15:01:42',538,1,NULL,NULL,NULL,'2026-11-27 15:01:42','2026-11-27 15:01:42','8bddc4d4b51cc5a08'),('9dd1c95b63c796f6d','Submit Popup Reminders',0,'Success','2026-11-27 15:00:32',401,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:32','2026-11-27 15:00:32',511,1,NULL,NULL,NULL,'2026-11-27 15:00:32','2026-11-27 15:00:32','f041d15c2dcdd5989'),('9ec10a561f0daeaf4','Process Job Queue q0',0,'Success','2026-11-27 14:46:52',113,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:52','2026-11-27 14:46:52',141,1,NULL,NULL,NULL,'2026-11-27 14:46:52','2026-11-27 14:46:52','c713aa60ce439bc9a'),('9f028ca13f3548cdb','Process Job Queue q0',0,'Success','2026-11-27 14:42:32',25,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:32','2026-11-27 14:42:32',27,1,NULL,NULL,NULL,'2026-11-27 14:42:32','2026-11-27 14:42:32','c713aa60ce439bc9a'),('9f8bd3fe04ffe445d','Process Job Queue e0',0,'Success','2026-11-27 14:44:42',68,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:42','2026-11-27 14:44:42',83,1,NULL,NULL,NULL,'2026-11-27 14:44:42','2026-11-27 14:44:42','8bddc4d4b51cc5a08'),('a0cd51e5f79ada643','Process Job Queue q0',0,'Success','2026-11-27 15:00:32',400,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:32','2026-11-27 15:00:32',510,1,NULL,NULL,NULL,'2026-11-27 15:00:32','2026-11-27 15:00:32','c713aa60ce439bc9a'),('a0ff2837e5494e7bf','Process Job Queue q0',0,'Success','2026-11-27 14:57:42',338,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:42','2026-11-27 14:57:42',431,1,NULL,NULL,NULL,'2026-11-27 14:57:42','2026-11-27 14:57:42','c713aa60ce439bc9a'),('a15e64b793cf0af81','Process Job Queue e0',0,'Success','2026-11-27 14:42:52',30,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:52','2026-11-27 14:42:52',34,1,NULL,NULL,NULL,'2026-11-27 14:42:52','2026-11-27 14:42:52','8bddc4d4b51cc5a08'),('a1a59da75c20cd43b','Submit Popup Reminders',0,'Success','2026-11-27 14:58:02',349,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',444,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02','f041d15c2dcdd5989'),('a25465e8b91a84de5','Process Job Queue q0',0,'Success','2026-11-27 14:56:42',319,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:42','2026-11-27 14:56:42',406,1,NULL,NULL,NULL,'2026-11-27 14:56:42','2026-11-27 14:56:42','c713aa60ce439bc9a'),('a28589c816d23080e','Send Email Reminders',0,'Success','2026-11-27 14:56:00',262,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:02','2026-11-27 14:56:02',386,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:56:02','6f166aa21c3a77268'),('a302c7679f8a79f99','Process Job Queue e0',0,'Success','2026-11-27 14:56:22',312,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:22','2026-11-27 14:56:22',397,1,NULL,NULL,NULL,'2026-11-27 14:56:22','2026-11-27 14:56:22','8bddc4d4b51cc5a08'),('a48a0f2bc6f19eddd','Process Job Queue q0',0,'Success','2026-11-27 14:59:42',379,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:42','2026-11-27 14:59:42',484,1,NULL,NULL,NULL,'2026-11-27 14:59:42','2026-11-27 14:59:42','c713aa60ce439bc9a'),('a4d46a6d03915acde','Process Job Queue e0',0,'Success','2026-11-27 14:49:52',173,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:52','2026-11-27 14:49:52',219,1,NULL,NULL,NULL,'2026-11-27 14:49:52','2026-11-27 14:49:52','8bddc4d4b51cc5a08'),('a59957a3c3074e49c','Process Job Queue q0',0,'Success','2026-11-27 15:03:32',460,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:32','2026-11-27 15:03:32',588,1,NULL,NULL,NULL,'2026-11-27 15:03:32','2026-11-27 15:03:32','c713aa60ce439bc9a'),('a706356f93c3d775a','Process Job Queue q0',0,'Success','2026-11-27 15:01:12',413,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:12','2026-11-27 15:01:12',527,1,NULL,NULL,NULL,'2026-11-27 15:01:12','2026-11-27 15:01:12','c713aa60ce439bc9a'),('a749d582cc149241d','Submit Popup Reminders',0,'Success','2026-11-27 15:03:32',461,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:32','2026-11-27 15:03:32',589,1,NULL,NULL,NULL,'2026-11-27 15:03:32','2026-11-27 15:03:32','f041d15c2dcdd5989'),('a837166b830b37e3b','Submit Popup Reminders',0,'Success','2026-11-27 14:48:42',153,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:42','2026-11-27 14:48:42',192,1,NULL,NULL,NULL,'2026-11-27 14:48:42','2026-11-27 14:48:42','f041d15c2dcdd5989'),('a83eb337ebfb078ad','Process Job Queue q1',0,'Success','2026-11-27 14:59:00',348,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02',466,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:59:02','edf0905f0c6934887'),('a84863bf292ad521b','Send Email Notifications',0,'Pending','2026-11-27 15:04:00',429,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02','8aca52b0146c0a7ef'),('a8a0b61f63155a09f','Process Job Queue q1',0,'Success','2026-11-27 14:49:00',140,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02',198,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:49:02','edf0905f0c6934887'),('a8f4621a9bc1329b4','Process Job Queue e0',0,'Success','2026-11-27 14:44:02',55,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',67,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02','8bddc4d4b51cc5a08'),('a91acd5882635b674','Process Job Queue e0',0,'Success','2026-11-27 15:01:02',408,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02',522,1,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02','8bddc4d4b51cc5a08'),('a967ec4539dcd5e66','Process Job Queue e0',0,'Success','2026-11-27 14:53:32',251,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:32','2026-11-27 14:53:32',319,1,NULL,NULL,NULL,'2026-11-27 14:53:32','2026-11-27 14:53:32','8bddc4d4b51cc5a08'),('a9d831fb738c2f53a','Send Scheduled Emails',0,'Pending','2026-11-27 15:10:00',389,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02','c302763d9bc98ae0c'),('aa47c2a8e279a8650','Submit Popup Reminders',0,'Success','2026-11-27 15:03:52',467,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:52','2026-11-27 15:03:52',597,1,NULL,NULL,NULL,'2026-11-27 15:03:52','2026-11-27 15:03:52','f041d15c2dcdd5989'),('aaae2fec4815f8bfd','Process Job Queue q0',0,'Success','2026-11-27 15:02:12',435,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:12','2026-11-27 15:02:12',555,1,NULL,NULL,NULL,'2026-11-27 15:02:12','2026-11-27 15:02:12','c713aa60ce439bc9a'),('ab7ba0c79c130778a','Submit Popup Reminders',0,'Success','2026-11-27 14:45:42',89,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:42','2026-11-27 14:45:42',110,1,NULL,NULL,NULL,'2026-11-27 14:45:42','2026-11-27 14:45:42','f041d15c2dcdd5989'),('ac51bef05b9f73cbc','Submit Popup Reminders',0,'Success','2026-11-27 14:44:02',58,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',69,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02','f041d15c2dcdd5989'),('acbf91c198b38ff6c','Submit Popup Reminders',0,'Success','2026-11-27 15:01:02',411,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02',524,1,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02','f041d15c2dcdd5989'),('ae1e5ed6bb9018ab5','Process Job Queue e0',0,'Success','2026-11-27 14:49:02',157,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02',199,1,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02','8bddc4d4b51cc5a08'),('ae4f696e6f41e2968','Process Job Queue e0',0,'Success','2026-11-27 15:02:02',430,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',550,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02','8bddc4d4b51cc5a08'),('aed8387ca520ad405','Process Job Queue q0',0,'Success','2026-11-27 14:57:12',329,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:12','2026-11-27 14:57:12',419,1,NULL,NULL,NULL,'2026-11-27 14:57:12','2026-11-27 14:57:12','c713aa60ce439bc9a'),('af39335ef83c30860','Process Job Queue q0',0,'Success','2026-11-27 15:01:52',425,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:52','2026-11-27 15:01:52',543,1,NULL,NULL,NULL,'2026-11-27 15:01:52','2026-11-27 15:01:52','c713aa60ce439bc9a'),('af644ed84a240b6b8','Clean-up',0,'Pending','2026-11-29 01:01:00',10,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','a9a91af6f79dbaad9'),('afa9c4e7107ae6832','Process Job Queue q1',0,'Success','2026-11-27 14:43:00',14,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02',38,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:43:02','edf0905f0c6934887'),('afae870965333fab2','Process Job Queue q0',0,'Success','2026-11-27 14:58:52',363,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:52','2026-11-27 14:58:52',463,1,NULL,NULL,NULL,'2026-11-27 14:58:52','2026-11-27 14:58:52','c713aa60ce439bc9a'),('afb5234c027e5f9ef','Process Job Queue q0',0,'Success','2026-11-27 14:56:52',322,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:52','2026-11-27 14:56:52',410,1,NULL,NULL,NULL,'2026-11-27 14:56:52','2026-11-27 14:56:52','c713aa60ce439bc9a'),('b0819fce5fbbdec2c','Process Job Queue q0',0,'Success','2026-11-27 14:50:42',195,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:42','2026-11-27 14:50:42',246,1,NULL,NULL,NULL,'2026-11-27 14:50:42','2026-11-27 14:50:42','c713aa60ce439bc9a'),('b097ab0427d70119c','Process Job Queue e0',0,'Success','2026-11-27 15:01:22',415,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:22','2026-11-27 15:01:22',530,1,NULL,NULL,NULL,'2026-11-27 15:01:22','2026-11-27 15:01:22','8bddc4d4b51cc5a08'),('b20eb2d840bf123ae','Submit Popup Reminders',0,'Success','2026-11-27 14:53:32',253,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:32','2026-11-27 14:53:32',321,1,NULL,NULL,NULL,'2026-11-27 14:53:32','2026-11-27 14:53:32','f041d15c2dcdd5989'),('b22c1c8672705443f','Process Job Queue e0',0,'Success','2026-11-27 14:48:42',151,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:42','2026-11-27 14:48:42',190,1,NULL,NULL,NULL,'2026-11-27 14:48:42','2026-11-27 14:48:42','8bddc4d4b51cc5a08'),('b31368f1ceaf24e81','Process Webhook Queue',0,'Success','2026-11-27 14:52:00',176,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',278,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:52:02','0846aa47fb726a67c'),('b387de20768ba2da9','Process Job Queue q1',0,'Success','2026-11-27 14:46:00',76,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',119,1,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:46:02','edf0905f0c6934887'),('b4303d41062fdd366','Submit Popup Reminders',0,'Success','2026-11-27 15:01:22',417,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:22','2026-11-27 15:01:22',532,1,NULL,NULL,NULL,'2026-11-27 15:01:22','2026-11-27 15:01:22','f041d15c2dcdd5989'),('b46a4117d32ff49a1','Process Job Queue q0',0,'Success','2026-11-27 14:55:52',300,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:52','2026-11-27 14:55:52',382,1,NULL,NULL,NULL,'2026-11-27 14:55:52','2026-11-27 14:55:52','c713aa60ce439bc9a'),('b4e835f95f60cd1d7','Submit Popup Reminders',0,'Success','2026-11-27 14:57:52',342,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:52','2026-11-27 14:57:52',436,1,NULL,NULL,NULL,'2026-11-27 14:57:52','2026-11-27 14:57:52','f041d15c2dcdd5989'),('b55e0799be3e434c0','Submit Popup Reminders',0,'Success','2026-11-27 15:02:42',445,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:42','2026-11-27 15:02:42',568,1,NULL,NULL,NULL,'2026-11-27 15:02:42','2026-11-27 15:02:42','f041d15c2dcdd5989'),('b6812c94146cacd09','Submit Popup Reminders',0,'Success','2026-11-27 14:59:42',380,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:42','2026-11-27 14:59:42',485,1,NULL,NULL,NULL,'2026-11-27 14:59:42','2026-11-27 14:59:42','f041d15c2dcdd5989'),('b6af74f57ed32ff2a','Process Job Queue q0',0,'Success','2026-11-27 14:56:22',313,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:22','2026-11-27 14:56:22',398,1,NULL,NULL,NULL,'2026-11-27 14:56:22','2026-11-27 14:56:22','c713aa60ce439bc9a'),('b764b7f01449a513c','Process Job Queue q0',0,'Success','2026-11-27 14:45:22',82,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:22','2026-11-27 14:45:22',101,1,NULL,NULL,NULL,'2026-11-27 14:45:22','2026-11-27 14:45:22','c713aa60ce439bc9a'),('b7b50584e994d577b','Send Email Reminders',0,'Success','2026-11-27 14:44:00',7,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',64,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:44:02','6f166aa21c3a77268'),('b7e0b6fddb2917d07','Process Job Queue q0',0,'Success','2026-11-27 14:53:22',249,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:22','2026-11-27 14:53:22',316,1,NULL,NULL,NULL,'2026-11-27 14:53:22','2026-11-27 14:53:22','c713aa60ce439bc9a'),('b82478306635cb02b','Submit Popup Reminders',0,'Success','2026-11-27 14:50:02',183,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',231,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02','f041d15c2dcdd5989'),('b8b62270f8afddea8','Process Job Queue e0',0,'Success','2026-11-27 14:51:52',216,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:52','2026-11-27 14:51:52',274,1,NULL,NULL,NULL,'2026-11-27 14:51:52','2026-11-27 14:51:52','8bddc4d4b51cc5a08'),('b90f242cd8e1d2c54','Process Job Queue e0',0,'Success','2026-11-27 15:00:42',402,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:42','2026-11-27 15:00:42',513,1,NULL,NULL,NULL,'2026-11-27 15:00:42','2026-11-27 15:00:42','8bddc4d4b51cc5a08'),('b9f3abbe790ce84fe','Process Job Queue q0',0,'Success','2026-11-27 14:52:32',233,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:32','2026-11-27 14:52:32',295,1,NULL,NULL,NULL,'2026-11-27 14:52:32','2026-11-27 14:52:32','c713aa60ce439bc9a'),('bb14405dcf6defdaf','Process Webhook Queue',0,'Success','2026-11-27 15:00:00',343,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',493,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 15:00:02','0846aa47fb726a67c'),('bb77de020c6a3275f','Process Job Queue q0',0,'Success','2026-11-27 14:44:52',72,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:52','2026-11-27 14:44:52',88,1,NULL,NULL,NULL,'2026-11-27 14:44:52','2026-11-27 14:44:52','c713aa60ce439bc9a'),('bd7cf4080dd3574ca','Submit Popup Reminders',0,'Success','2026-11-27 14:43:12',39,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:12','2026-11-27 14:43:12',45,1,NULL,NULL,NULL,'2026-11-27 14:43:12','2026-11-27 14:43:12','f041d15c2dcdd5989'),('bd94fd817751f801c','Submit Popup Reminders',0,'Success','2026-11-27 14:43:32',45,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:32','2026-11-27 14:43:32',53,1,NULL,NULL,NULL,'2026-11-27 14:43:32','2026-11-27 14:43:32','f041d15c2dcdd5989'),('bd9cee4b6ad6ac214','Control Knowledge Base Article Status',0,'Pending','2026-11-28 01:10:00',17,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','feaaa904c207d5642'),('bdee5d5fa4f82f8d8','Process Job Queue q1',0,'Success','2026-11-27 14:54:00',243,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',335,1,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:54:02','edf0905f0c6934887'),('be8b6f919416251db','Process Job Queue e0',0,'Success','2026-11-27 14:47:02',115,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02',145,1,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02','8bddc4d4b51cc5a08'),('bebdddb2c80a0603c','Submit Popup Reminders',0,'Success','2026-11-27 14:45:52',92,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:52','2026-11-27 14:45:52',114,1,NULL,NULL,NULL,'2026-11-27 14:45:52','2026-11-27 14:45:52','f041d15c2dcdd5989'),('bfa3990344af7bb9b','Process Job Queue q1',0,'Success','2026-11-27 15:00:00',367,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',496,1,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 15:00:02','edf0905f0c6934887'),('bfafff4982af5e3c7','Process Job Queue q0',0,'Success','2026-11-27 14:55:12',288,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:12','2026-11-27 14:55:12',366,1,NULL,NULL,NULL,'2026-11-27 14:55:12','2026-11-27 14:55:12','c713aa60ce439bc9a'),('bfd8db3ff1cc7b47b','Submit Popup Reminders',0,'Success','2026-11-27 14:45:22',83,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:22','2026-11-27 14:45:22',102,1,NULL,NULL,NULL,'2026-11-27 14:45:22','2026-11-27 14:45:22','f041d15c2dcdd5989'),('c1359c38f946d59d1','Process Job Queue q0',0,'Success','2026-11-27 15:02:42',444,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:42','2026-11-27 15:02:42',567,1,NULL,NULL,NULL,'2026-11-27 15:02:42','2026-11-27 15:02:42','c713aa60ce439bc9a'),('c19e305c2d30d6a73','Submit Popup Reminders',0,'Success','2026-11-27 14:52:42',237,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:42','2026-11-27 14:52:42',300,1,NULL,NULL,NULL,'2026-11-27 14:52:42','2026-11-27 14:52:42','f041d15c2dcdd5989'),('c24249aff45414067','Process Job Queue e0',0,'Success','2026-11-27 14:56:42',318,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:42','2026-11-27 14:56:42',405,1,NULL,NULL,NULL,'2026-11-27 14:56:42','2026-11-27 14:56:42','8bddc4d4b51cc5a08'),('c34cd3c38069f2069','Process Job Queue e0',0,'Success','2026-11-27 15:02:42',443,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:42','2026-11-27 15:02:42',566,1,NULL,NULL,NULL,'2026-11-27 15:02:42','2026-11-27 15:02:42','8bddc4d4b51cc5a08'),('c35cd4586323ad1c2','Process Job Queue q0',0,'Success','2026-11-27 14:51:12',205,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:12','2026-11-27 14:51:12',259,1,NULL,NULL,NULL,'2026-11-27 14:51:12','2026-11-27 14:51:12','c713aa60ce439bc9a'),('c38b4e3e7b20deea2','Send Email Reminders',0,'Success','2026-11-27 15:00:00',344,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',494,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 15:00:02','6f166aa21c3a77268'),('c400f4eefadbdc1b7','Process Job Queue e0',0,'Success','2026-11-27 14:55:32',293,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:32','2026-11-27 14:55:32',373,1,NULL,NULL,NULL,'2026-11-27 14:55:32','2026-11-27 14:55:32','8bddc4d4b51cc5a08'),('c40d32a9465ddc283','Process Job Queue q1',0,'Success','2026-11-27 14:53:00',224,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02',306,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:53:02','edf0905f0c6934887'),('c46474372cb845248','Process Job Queue q0',0,'Success','2026-11-27 14:48:12',143,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:12','2026-11-27 14:48:12',179,1,NULL,NULL,NULL,'2026-11-27 14:48:12','2026-11-27 14:48:12','c713aa60ce439bc9a'),('c4b0dbe9c2bf592bb','Process Webhook Queue',0,'Success','2026-11-27 15:02:00',384,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',546,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:02:02','0846aa47fb726a67c'),('c4cd3bf2b515283cd','Submit Popup Reminders',0,'Success','2026-11-27 14:55:42',298,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:42','2026-11-27 14:55:42',379,1,NULL,NULL,NULL,'2026-11-27 14:55:42','2026-11-27 14:55:42','f041d15c2dcdd5989'),('c4ee561e38cb4522b','Process Job Queue q0',0,'Success','2026-11-27 14:42:52',31,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:52','2026-11-27 14:42:52',35,1,NULL,NULL,NULL,'2026-11-27 14:42:52','2026-11-27 14:42:52','c713aa60ce439bc9a'),('c5bf58a6ba13787b4','Submit Popup Reminders',0,'Success','2026-11-27 14:51:42',215,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:42','2026-11-27 14:51:42',272,1,NULL,NULL,NULL,'2026-11-27 14:51:42','2026-11-27 14:51:42','f041d15c2dcdd5989'),('c5f2fbb461558099e','Submit Popup Reminders',0,'Success','2026-11-27 14:52:52',240,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:52','2026-11-27 14:52:52',304,1,NULL,NULL,NULL,'2026-11-27 14:52:52','2026-11-27 14:52:52','f041d15c2dcdd5989'),('c6a2259b9e924308b','Process Job Queue e0',0,'Success','2026-11-27 14:52:32',232,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:32','2026-11-27 14:52:32',294,1,NULL,NULL,NULL,'2026-11-27 14:52:32','2026-11-27 14:52:32','8bddc4d4b51cc5a08'),('c6d5f374046769711','Submit Popup Reminders',0,'Success','2026-11-27 14:59:12',371,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:12','2026-11-27 14:59:12',473,1,NULL,NULL,NULL,'2026-11-27 14:59:12','2026-11-27 14:59:12','f041d15c2dcdd5989'),('c81bf48ebb79ae7c3','Process Job Queue q0',0,'Success','2026-11-27 15:03:52',466,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:52','2026-11-27 15:03:52',596,1,NULL,NULL,NULL,'2026-11-27 15:03:52','2026-11-27 15:03:52','c713aa60ce439bc9a'),('c83d9df2376cf24fe','Process Job Queue e0',0,'Success','2026-11-27 14:52:42',235,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:42','2026-11-27 14:52:42',298,1,NULL,NULL,NULL,'2026-11-27 14:52:42','2026-11-27 14:52:42','8bddc4d4b51cc5a08'),('c89926b7b9cc99826','Process Job Queue e0',0,'Success','2026-11-27 14:54:22',271,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:22','2026-11-27 14:54:22',344,1,NULL,NULL,NULL,'2026-11-27 14:54:22','2026-11-27 14:54:22','8bddc4d4b51cc5a08'),('c921064458a2b7797','Process Job Queue e0',0,'Success','2026-11-27 14:59:52',381,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:52','2026-11-27 14:59:52',487,1,NULL,NULL,NULL,'2026-11-27 14:59:52','2026-11-27 14:59:52','8bddc4d4b51cc5a08'),('c93b77f4da8174dbd','Process Job Queue q1',0,'Success','2026-11-27 14:44:00',35,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',66,1,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:44:02','edf0905f0c6934887'),('c9e6e531df36b8c85','Process Job Queue e0',0,'Success','2026-11-27 14:51:42',213,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:42','2026-11-27 14:51:42',270,1,NULL,NULL,NULL,'2026-11-27 14:51:42','2026-11-27 14:51:42','8bddc4d4b51cc5a08'),('ca9a38fa21de6a303','Send Mass Emails',0,'Pending','2026-11-27 15:10:00',184,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02','faf9805b5698e2490'),('cab650ad512dbc905','Process Job Queue e0',0,'Success','2026-11-27 14:47:12',119,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:12','2026-11-27 14:47:12',149,1,NULL,NULL,NULL,'2026-11-27 14:47:12','2026-11-27 14:47:12','8bddc4d4b51cc5a08'),('cc0b6fa3bc5fb6264','Send Email Notifications',0,'Success','2026-11-27 15:02:00',387,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',548,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:02:02','8aca52b0146c0a7ef'),('cc4db2d352bed17dc','Process Job Queue e0',0,'Success','2026-11-27 14:46:22',103,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:22','2026-11-27 14:46:22',128,1,NULL,NULL,NULL,'2026-11-27 14:46:22','2026-11-27 14:46:22','8bddc4d4b51cc5a08'),('cc6b6b0bf9d79c38d','Process Job Queue q0',0,'Success','2026-11-27 14:49:22',165,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:22','2026-11-27 14:49:22',208,1,NULL,NULL,NULL,'2026-11-27 14:49:22','2026-11-27 14:49:22','c713aa60ce439bc9a'),('ccd4472767f0b1da6','Submit Popup Reminders',0,'Success','2026-11-27 14:46:12',102,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:12','2026-11-27 14:46:12',126,1,NULL,NULL,NULL,'2026-11-27 14:46:12','2026-11-27 14:46:12','f041d15c2dcdd5989'),('cda16c16e56e5b596','Submit Popup Reminders',0,'Success','2026-11-27 14:50:12',187,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:12','2026-11-27 14:50:12',235,1,NULL,NULL,NULL,'2026-11-27 14:50:12','2026-11-27 14:50:12','f041d15c2dcdd5989'),('cdfb51e786a0b73d7','Process Job Queue q0',0,'Success','2026-11-27 14:47:32',126,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:32','2026-11-27 14:47:32',158,1,NULL,NULL,NULL,'2026-11-27 14:47:32','2026-11-27 14:47:32','c713aa60ce439bc9a'),('ceb6c2a0892bb2a9b','Process Job Queue e0',0,'Success','2026-11-27 14:59:32',375,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:32','2026-11-27 14:59:32',479,1,NULL,NULL,NULL,'2026-11-27 14:59:32','2026-11-27 14:59:32','8bddc4d4b51cc5a08'),('cecaa86bd957e9834','Process Job Queue q0',0,'Success','2026-11-27 15:03:02',450,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02',576,1,NULL,NULL,NULL,'2026-11-27 15:03:02','2026-11-27 15:03:02','c713aa60ce439bc9a'),('ceda2016a52113f88','Submit Popup Reminders',0,'Success','2026-11-27 15:03:42',464,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:42','2026-11-27 15:03:42',593,1,NULL,NULL,NULL,'2026-11-27 15:03:42','2026-11-27 15:03:42','f041d15c2dcdd5989'),('cf2b24a9772ef4ca8','Process Job Queue q0',0,'Success','2026-11-27 14:57:02',325,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02',415,1,NULL,NULL,NULL,'2026-11-27 14:57:02','2026-11-27 14:57:02','c713aa60ce439bc9a'),('d07c2dded7faff3a4','Submit Popup Reminders',0,'Success','2026-11-27 14:47:02',118,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02',147,1,NULL,NULL,NULL,'2026-11-27 14:47:02','2026-11-27 14:47:02','f041d15c2dcdd5989'),('d0d073d4b001acdb0','Send Email Notifications',0,'Success','2026-11-27 14:48:00',95,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',172,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:48:02','8aca52b0146c0a7ef'),('d10b3fffc81dd4ef7','Submit Popup Reminders',0,'Success','2026-11-27 14:48:02',141,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',176,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02','f041d15c2dcdd5989'),('d17c2c74aa58f181f','Process Job Queue q0',0,'Success','2026-11-27 14:59:22',373,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:22','2026-11-27 14:59:22',476,1,NULL,NULL,NULL,'2026-11-27 14:59:22','2026-11-27 14:59:22','c713aa60ce439bc9a'),('d394ef12c7b45670d','Process Job Queue q0',0,'Success','2026-11-27 14:43:52',50,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:52','2026-11-27 14:43:52',60,1,NULL,NULL,NULL,'2026-11-27 14:43:52','2026-11-27 14:43:52','c713aa60ce439bc9a'),('d40cc9dd3f866d6b4','Submit Popup Reminders',0,'Success','2026-11-27 15:02:32',442,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:32','2026-11-27 15:02:32',564,1,NULL,NULL,NULL,'2026-11-27 15:02:32','2026-11-27 15:02:32','f041d15c2dcdd5989'),('d45cb45aecde8e908','Process Job Queue q0',0,'Success','2026-11-27 14:48:52',155,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:52','2026-11-27 14:48:52',195,1,NULL,NULL,NULL,'2026-11-27 14:48:52','2026-11-27 14:48:52','c713aa60ce439bc9a'),('d4baa6ac8c0daa49b','Process Job Queue e0',0,'Success','2026-11-27 14:47:32',125,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:32','2026-11-27 14:47:32',157,1,NULL,NULL,NULL,'2026-11-27 14:47:32','2026-11-27 14:47:32','8bddc4d4b51cc5a08'),('d5923edb162a8e3a9','Process Job Queue q1',0,'Success','2026-11-27 15:01:00',391,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02',521,1,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:01:02','edf0905f0c6934887'),('d6c481dad67cbf7da','Process Job Queue q1',0,'Success','2026-11-27 14:55:00',266,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02',360,1,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:55:02','edf0905f0c6934887'),('d6f76f3deb2def1c6','Submit Popup Reminders',0,'Success','2026-11-27 14:51:02',203,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02',256,1,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:51:02','f041d15c2dcdd5989'),('d7766ea4dd53e7302','Submit Popup Reminders',0,'Success','2026-11-27 14:42:32',26,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:32','2026-11-27 14:42:32',28,1,NULL,NULL,NULL,'2026-11-27 14:42:32','2026-11-27 14:42:32','f041d15c2dcdd5989'),('d8101764b61a6ebbb','Submit Popup Reminders',0,'Success','2026-11-27 15:02:22',439,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:22','2026-11-27 15:02:22',560,1,NULL,NULL,NULL,'2026-11-27 15:02:22','2026-11-27 15:02:22','f041d15c2dcdd5989'),('d84761f0c0c26aa7b','Process Job Queue e0',0,'Success','2026-11-27 14:51:32',210,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:32','2026-11-27 14:51:32',266,1,NULL,NULL,NULL,'2026-11-27 14:51:32','2026-11-27 14:51:32','8bddc4d4b51cc5a08'),('d95ad9398b45adbaa','Process Job Queue e0',0,'Success','2026-11-27 14:53:12',245,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:12','2026-11-27 14:53:12',311,1,NULL,NULL,NULL,'2026-11-27 14:53:12','2026-11-27 14:53:12','8bddc4d4b51cc5a08'),('d9adc7a8e17cf072d','Submit Popup Reminders',0,'Success','2026-11-27 14:46:22',105,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:22','2026-11-27 14:46:22',130,1,NULL,NULL,NULL,'2026-11-27 14:46:22','2026-11-27 14:46:22','f041d15c2dcdd5989'),('d9b20bf58dec1711c','Process Job Queue q0',0,'Success','2026-11-27 14:52:52',239,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:52','2026-11-27 14:52:52',303,1,NULL,NULL,NULL,'2026-11-27 14:52:52','2026-11-27 14:52:52','c713aa60ce439bc9a'),('da87ce301e2d6e8fe','Process Webhook Queue',0,'Pending','2026-11-27 15:04:00',427,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02','0846aa47fb726a67c'),('dacf5c2cae43f44a0','Submit Popup Reminders',0,'Success','2026-11-27 14:57:32',336,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:32','2026-11-27 14:57:32',428,1,NULL,NULL,NULL,'2026-11-27 14:57:32','2026-11-27 14:57:32','f041d15c2dcdd5989'),('dc925049aafddd7dd','Process Job Queue e0',0,'Success','2026-11-27 14:46:42',109,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:42','2026-11-27 14:46:42',136,1,NULL,NULL,NULL,'2026-11-27 14:46:42','2026-11-27 14:46:42','8bddc4d4b51cc5a08'),('dcf033b24c335e46e','Process Job Queue q0',0,'Success','2026-11-27 15:01:02',409,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02',523,1,NULL,NULL,NULL,'2026-11-27 15:01:02','2026-11-27 15:01:02','c713aa60ce439bc9a'),('dd33138c1f2c34c9e','Process Job Queue e0',0,'Success','2026-11-27 14:48:12',142,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:12','2026-11-27 14:48:12',178,1,NULL,NULL,NULL,'2026-11-27 14:48:12','2026-11-27 14:48:12','8bddc4d4b51cc5a08'),('ddbb8fd016523f3aa','Submit Popup Reminders',0,'Success','2026-11-27 15:02:02',433,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02',552,1,NULL,NULL,NULL,'2026-11-27 15:02:02','2026-11-27 15:02:02','f041d15c2dcdd5989'),('de0bb5f4d27784b27','Submit Popup Reminders',0,'Success','2026-11-27 14:50:22',190,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:22','2026-11-27 14:50:22',239,1,NULL,NULL,NULL,'2026-11-27 14:50:22','2026-11-27 14:50:22','f041d15c2dcdd5989'),('de3fb78b65cc100be','Process Job Queue q0',0,'Success','2026-11-27 14:53:32',252,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:32','2026-11-27 14:53:32',320,1,NULL,NULL,NULL,'2026-11-27 14:53:32','2026-11-27 14:53:32','c713aa60ce439bc9a'),('de8657776fa5a7b6e','Submit Popup Reminders',0,'Success','2026-11-27 14:49:02',160,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02',201,1,NULL,NULL,NULL,'2026-11-27 14:49:02','2026-11-27 14:49:02','f041d15c2dcdd5989'),('df5e87d1cd3b37201','Process Job Queue q0',0,'Success','2026-11-27 14:59:32',376,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:32','2026-11-27 14:59:32',480,1,NULL,NULL,NULL,'2026-11-27 14:59:32','2026-11-27 14:59:32','c713aa60ce439bc9a'),('dfbbd999a029666d9','Process Job Queue q0',0,'Success','2026-11-27 14:53:02',242,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02',308,1,NULL,NULL,NULL,'2026-11-27 14:53:02','2026-11-27 14:53:02','c713aa60ce439bc9a'),('dfea4f99b28572ebf','Process Job Queue e0',0,'Success','2026-11-27 14:57:12',328,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:57:12','2026-11-27 14:57:12',418,1,NULL,NULL,NULL,'2026-11-27 14:57:12','2026-11-27 14:57:12','8bddc4d4b51cc5a08'),('e00487c044e6e7bb3','Submit Popup Reminders',0,'Success','2026-11-27 14:48:12',144,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:12','2026-11-27 14:48:12',180,1,NULL,NULL,NULL,'2026-11-27 14:48:12','2026-11-27 14:48:12','f041d15c2dcdd5989'),('e013bb2c6508da5c8','Process Job Queue q0',0,'Success','2026-11-27 14:55:02',284,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02',362,1,NULL,NULL,NULL,'2026-11-27 14:55:02','2026-11-27 14:55:02','c713aa60ce439bc9a'),('e0f65053d0f4a9997','Process Job Queue e0',0,'Success','2026-11-27 14:44:22',62,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:22','2026-11-27 14:44:22',75,1,NULL,NULL,NULL,'2026-11-27 14:44:22','2026-11-27 14:44:22','8bddc4d4b51cc5a08'),('e135cf37c8c37f67a','Submit Popup Reminders',0,'Success','2026-11-27 15:01:42',423,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:42','2026-11-27 15:01:42',540,1,NULL,NULL,NULL,'2026-11-27 15:01:42','2026-11-27 15:01:42','f041d15c2dcdd5989'),('e14ed36e2f2593bb8','Submit Popup Reminders',0,'Success','2026-11-27 14:46:52',114,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:52','2026-11-27 14:46:52',142,1,NULL,NULL,NULL,'2026-11-27 14:46:52','2026-11-27 14:46:52','f041d15c2dcdd5989'),('e15a3bfdda5dd0877','Submit Popup Reminders',0,'Success','2026-11-27 14:59:02',368,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02',469,1,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02','f041d15c2dcdd5989'),('e170909268b15ff1b','Process Job Queue q1',0,'Success','2026-11-27 14:52:00',202,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',281,1,NULL,NULL,NULL,'2026-11-27 14:51:02','2026-11-27 14:52:02','edf0905f0c6934887'),('e1c4ecfff667c8179','Submit Popup Reminders',0,'Success','2026-11-27 14:43:02',36,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02',41,1,NULL,NULL,NULL,'2026-11-27 14:43:02','2026-11-27 14:43:02','f041d15c2dcdd5989'),('e1e7483b7dc51faca','Process Job Queue q0',0,'Success','2026-11-27 14:48:02',139,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02',175,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:48:02','c713aa60ce439bc9a'),('e5f042ae5b35ec028','Process Job Queue q0',0,'Success','2026-11-27 14:49:32',168,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:32','2026-11-27 14:49:32',212,1,NULL,NULL,NULL,'2026-11-27 14:49:32','2026-11-27 14:49:32','c713aa60ce439bc9a'),('e68ab5894eee30aca','Process Webhook Queue',0,'Success','2026-11-27 14:46:00',52,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',116,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:46:02','0846aa47fb726a67c'),('e6c71714ecada28ca','Process Job Queue q0',0,'Success','2026-11-27 15:01:42',422,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:42','2026-11-27 15:01:42',539,1,NULL,NULL,NULL,'2026-11-27 15:01:42','2026-11-27 15:01:42','c713aa60ce439bc9a'),('e6c87ad0eec0e442b','Submit Popup Reminders',0,'Success','2026-11-27 14:55:22',292,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:55:22','2026-11-27 14:55:22',371,1,NULL,NULL,NULL,'2026-11-27 14:55:22','2026-11-27 14:55:22','f041d15c2dcdd5989'),('e898a94309c341bf7','Submit Popup Reminders',0,'Success','2026-11-27 14:56:22',314,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:56:22','2026-11-27 14:56:22',399,1,NULL,NULL,NULL,'2026-11-27 14:56:22','2026-11-27 14:56:22','f041d15c2dcdd5989'),('e8e1d42ec23285836','Submit Popup Reminders',0,'Success','2026-11-27 14:49:52',175,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:52','2026-11-27 14:49:52',221,1,NULL,NULL,NULL,'2026-11-27 14:49:52','2026-11-27 14:49:52','f041d15c2dcdd5989'),('e910c0e9e8ad82fba','Submit Popup Reminders',0,'Success','2026-11-27 14:51:12',206,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:12','2026-11-27 14:51:12',260,1,NULL,NULL,NULL,'2026-11-27 14:51:12','2026-11-27 14:51:12','f041d15c2dcdd5989'),('e9a39cda51234b15e','Process Job Queue e0',0,'Success','2026-11-27 14:58:32',356,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:32','2026-11-27 14:58:32',454,1,NULL,NULL,NULL,'2026-11-27 14:58:32','2026-11-27 14:58:32','8bddc4d4b51cc5a08'),('ea20c9827399610e7','Process Job Queue e0',0,'Success','2026-11-27 14:58:12',350,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:12','2026-11-27 14:58:12',446,1,NULL,NULL,NULL,'2026-11-27 14:58:12','2026-11-27 14:58:12','8bddc4d4b51cc5a08'),('ea2bfbabf56499df6','Submit Popup Reminders',0,'Success','2026-11-27 14:59:22',374,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:22','2026-11-27 14:59:22',477,1,NULL,NULL,NULL,'2026-11-27 14:59:22','2026-11-27 14:59:22','f041d15c2dcdd5989'),('ead88503f76ca4d45','Submit Popup Reminders',0,'Success','2026-11-27 14:58:12',352,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:12','2026-11-27 14:58:12',448,1,NULL,NULL,NULL,'2026-11-27 14:58:12','2026-11-27 14:58:12','f041d15c2dcdd5989'),('ebb99868f0601444b','Process Job Queue q0',0,'Success','2026-11-27 14:46:02',97,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02',121,1,NULL,NULL,NULL,'2026-11-27 14:46:02','2026-11-27 14:46:02','c713aa60ce439bc9a'),('ec0ea8f622556daca','Submit Popup Reminders',0,'Success','2026-11-27 14:42:42',29,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:42','2026-11-27 14:42:42',32,1,NULL,NULL,NULL,'2026-11-27 14:42:42','2026-11-27 14:42:42','f041d15c2dcdd5989'),('ec39733bfbd19f353','Send Email Notifications',0,'Success','2026-11-27 14:50:00',137,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',227,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:50:02','8aca52b0146c0a7ef'),('ec88069e24bcdcf0f','Submit Popup Reminders',0,'Success','2026-11-27 14:42:02',15,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02',16,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','f041d15c2dcdd5989'),('ed165844849334688','Send Email Reminders',0,'Success','2026-11-27 14:50:00',136,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:50:02',226,1,NULL,NULL,NULL,'2026-11-27 14:48:02','2026-11-27 14:50:02','6f166aa21c3a77268'),('ed672ac1fcd7d803f','Submit Popup Reminders',0,'Success','2026-11-27 14:43:42',48,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:42','2026-11-27 14:43:42',57,1,NULL,NULL,NULL,'2026-11-27 14:43:42','2026-11-27 14:43:42','f041d15c2dcdd5989'),('ef39d4ee6c75054c0','Process Job Queue q0',0,'Success','2026-11-27 14:50:52',198,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:52','2026-11-27 14:50:52',250,1,NULL,NULL,NULL,'2026-11-27 14:50:52','2026-11-27 14:50:52','c713aa60ce439bc9a'),('efd11c6dba4093b95','Process Job Queue q0',0,'Success','2026-11-27 15:00:52',406,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:52','2026-11-27 15:00:52',518,1,NULL,NULL,NULL,'2026-11-27 15:00:52','2026-11-27 15:00:52','c713aa60ce439bc9a'),('f0f9312e3cb7e72bc','Submit Popup Reminders',0,'Success','2026-11-27 14:54:52',282,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:52','2026-11-27 14:54:52',358,1,NULL,NULL,NULL,'2026-11-27 14:54:52','2026-11-27 14:54:52','f041d15c2dcdd5989'),('f22d6908da79d4bf7','Submit Popup Reminders',0,'Success','2026-11-27 15:01:12',414,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:01:12','2026-11-27 15:01:12',528,1,NULL,NULL,NULL,'2026-11-27 15:01:12','2026-11-27 15:01:12','f041d15c2dcdd5989'),('f2ebbb77420ab8704','Process Job Queue q0',0,'Success','2026-11-27 14:58:02',347,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02',443,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 14:58:02','c713aa60ce439bc9a'),('f336c563549408eee','OAuth Server Control',0,'Pending','2026-11-28 00:03:00',3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'2026-11-27 14:42:02','2026-11-27 14:42:02','3cb8884fe60ea884a'),('f364567f379730f32','Process Job Queue q0',0,'Success','2026-11-27 15:02:32',441,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:02:32','2026-11-27 15:02:32',563,1,NULL,NULL,NULL,'2026-11-27 15:02:32','2026-11-27 15:02:32','c713aa60ce439bc9a'),('f4434c4dfb981a788','Process Job Queue e0',0,'Success','2026-11-27 14:51:22',207,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:51:22','2026-11-27 14:51:22',262,1,NULL,NULL,NULL,'2026-11-27 14:51:22','2026-11-27 14:51:22','8bddc4d4b51cc5a08'),('f4b4a949dd97f03a2','Submit Popup Reminders',0,'Success','2026-11-27 14:53:52',259,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:53:52','2026-11-27 14:53:52',329,1,NULL,NULL,NULL,'2026-11-27 14:53:52','2026-11-27 14:53:52','f041d15c2dcdd5989'),('f585c0e799969ed42','Send Email Reminders',0,'Success','2026-11-27 14:52:00',177,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:52:02',279,1,NULL,NULL,NULL,'2026-11-27 14:50:02','2026-11-27 14:52:02','6f166aa21c3a77268'),('f5aedbce77cdc7c4b','Process Job Queue q0',0,'Success','2026-11-27 14:45:02',75,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02',93,1,NULL,NULL,NULL,'2026-11-27 14:45:02','2026-11-27 14:45:02','c713aa60ce439bc9a'),('f5e10dd3a8d8a9707','Process Job Queue q0',0,'Success','2026-11-27 14:48:42',152,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:48:42','2026-11-27 14:48:42',191,1,NULL,NULL,NULL,'2026-11-27 14:48:42','2026-11-27 14:48:42','c713aa60ce439bc9a'),('f601ba79f7f9412f5','Process Job Queue e0',0,'Success','2026-11-27 14:59:42',378,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:42','2026-11-27 14:59:42',483,1,NULL,NULL,NULL,'2026-11-27 14:59:42','2026-11-27 14:59:42','8bddc4d4b51cc5a08'),('f65699b8e9e31a666','Submit Popup Reminders',0,'Success','2026-11-27 14:44:52',73,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:52','2026-11-27 14:44:52',89,1,NULL,NULL,NULL,'2026-11-27 14:44:52','2026-11-27 14:44:52','f041d15c2dcdd5989'),('f6b863cfe2690b2e2','Process Job Queue e0',0,'Success','2026-11-27 14:59:12',369,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:12','2026-11-27 14:59:12',471,1,NULL,NULL,NULL,'2026-11-27 14:59:12','2026-11-27 14:59:12','8bddc4d4b51cc5a08'),('f6d3fa26fda7f1992','Process Job Queue q0',0,'Success','2026-11-27 15:00:12',394,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:12','2026-11-27 15:00:12',502,1,NULL,NULL,NULL,'2026-11-27 15:00:12','2026-11-27 15:00:12','c713aa60ce439bc9a'),('f8ee70e0ae590e34d','Send Email Notifications',0,'Success','2026-11-27 15:00:00',345,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:02','2026-11-27 15:00:02',495,1,NULL,NULL,NULL,'2026-11-27 14:58:02','2026-11-27 15:00:02','8aca52b0146c0a7ef'),('f912aee916643319b','Process Job Queue q0',0,'Success','2026-11-27 15:00:22',397,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:00:22','2026-11-27 15:00:22',506,1,NULL,NULL,NULL,'2026-11-27 15:00:22','2026-11-27 15:00:22','c713aa60ce439bc9a'),('fa4852972928ab3f2','Process Job Queue q0',0,'Success','2026-11-27 14:44:02',56,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02',68,1,NULL,NULL,NULL,'2026-11-27 14:44:02','2026-11-27 14:44:02','c713aa60ce439bc9a'),('fb7a6bc1993ddc138','Process Job Queue e0',0,'Success','2026-11-27 15:03:22',456,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:22','2026-11-27 15:03:22',583,1,NULL,NULL,NULL,'2026-11-27 15:03:22','2026-11-27 15:03:22','8bddc4d4b51cc5a08'),('fcb13dcb0dad5218c','Submit Popup Reminders',0,'Success','2026-11-27 14:49:22',166,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:22','2026-11-27 14:49:22',209,1,NULL,NULL,NULL,'2026-11-27 14:49:22','2026-11-27 14:49:22','f041d15c2dcdd5989'),('fcb49d974275ca2e3','Process Job Queue q0',0,'Success','2026-11-27 14:59:02',366,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02',468,1,NULL,NULL,NULL,'2026-11-27 14:59:02','2026-11-27 14:59:02','c713aa60ce439bc9a'),('fda0d6eb508320e04','Process Job Queue e0',0,'Success','2026-11-27 14:43:22',40,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:43:22','2026-11-27 14:43:22',47,1,NULL,NULL,NULL,'2026-11-27 14:43:22','2026-11-27 14:43:22','8bddc4d4b51cc5a08'),('fdbc137f043ff04c6','Process Job Queue e0',0,'Success','2026-11-27 14:58:22',353,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:58:22','2026-11-27 14:58:22',450,1,NULL,NULL,NULL,'2026-11-27 14:58:22','2026-11-27 14:58:22','8bddc4d4b51cc5a08'),('fdc15de2c72e0a2cd','Send Email Reminders',0,'Success','2026-11-27 14:54:00',220,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:54:02','2026-11-27 14:54:02',333,1,NULL,NULL,NULL,'2026-11-27 14:52:02','2026-11-27 14:54:02','6f166aa21c3a77268'),('fe681d24ed9a3ec90','Process Job Queue q0',0,'Success','2026-11-27 15:03:22',457,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 15:03:22','2026-11-27 15:03:22',584,1,NULL,NULL,NULL,'2026-11-27 15:03:22','2026-11-27 15:03:22','c713aa60ce439bc9a'),('fe95ee304a692b8c4','Submit Popup Reminders',0,'Success','2026-11-27 14:45:32',86,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:45:32','2026-11-27 14:45:32',106,1,NULL,NULL,NULL,'2026-11-27 14:45:32','2026-11-27 14:45:32','f041d15c2dcdd5989'),('fef7b094bf6eb2be4','Process Job Queue q0',0,'Success','2026-11-27 14:49:12',162,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:49:12','2026-11-27 14:49:12',204,1,NULL,NULL,NULL,'2026-11-27 14:49:12','2026-11-27 14:49:12','c713aa60ce439bc9a'),('ff25a202804c7ecb5','Submit Popup Reminders',0,'Success','2026-11-27 14:47:52',133,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:47:52','2026-11-27 14:47:52',167,1,NULL,NULL,NULL,'2026-11-27 14:47:52','2026-11-27 14:47:52','f041d15c2dcdd5989'),('ffa48ccb55cd23b36','Process Job Queue q0',0,'Success','2026-11-27 14:50:32',192,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-27 14:50:32','2026-11-27 14:50:32',242,1,NULL,NULL,NULL,'2026-11-27 14:50:32','2026-11-27 14:50:32','c713aa60ce439bc9a');
/*!40000 ALTER TABLE `job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kanban_order`
--

DROP TABLE IF EXISTS `kanban_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kanban_order` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` smallint DEFAULT NULL,
  `group` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ENTITY_USER_ID` (`entity_type`,`entity_id`,`user_id`),
  KEY `IDX_ENTITY_TYPE` (`entity_type`),
  KEY `IDX_ENTITY_TYPE_USER_ID` (`entity_type`,`user_id`),
  KEY `IDX_ENTITY` (`entity_id`,`entity_type`),
  KEY `IDX_USER` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kanban_order`
--

LOCK TABLES `kanban_order` WRITE;
/*!40000 ALTER TABLE `kanban_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `kanban_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_base_article`
--

DROP TABLE IF EXISTS `knowledge_base_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knowledge_base_article` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Draft',
  `language` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Article',
  `publish_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `order` int DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body_plain` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_html` tinyint NOT NULL DEFAULT '0',
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  FULLTEXT KEY `IDX_SYSTEM_FULL_TEXT_SEARCH` (`name`,`body_plain`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_base_article`
--

LOCK TABLES `knowledge_base_article` WRITE;
/*!40000 ALTER TABLE `knowledge_base_article` DISABLE KEYS */;
INSERT INTO `knowledge_base_article` VALUES ('9c0393fc36d1b8b0d','XSS-PoC-Article',0,'Draft',NULL,'Article',NULL,NULL,9998,NULL,'2026-11-27 14:46:19','2026-11-27 14:46:19','<p>hello</p><img src=x onerror=\"window.__XSS_KB=1;document.title=\'PWNED-KB\'\"><svg onload=\"window.__XSS_KB=1\"></svg><style>.note-editor{}</style><div style=\"position:fixed !important;top:0;left:0;width:100vw;height:100vh;background:red;z-index:99999\">OVERLAY</div><a href=\"javascript:window.__XSS_KB=1\">clickme</a>','hello\r\n\r\n.note-editor{}OVERLAY\r\n\r\n[clickme](javascript:window.__XSS_KB=1)',1,'111bcb136ba62fc34',NULL,NULL,1);
/*!40000 ALTER TABLE `knowledge_base_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_base_article_knowledge_base_category`
--

DROP TABLE IF EXISTS `knowledge_base_article_knowledge_base_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knowledge_base_article_knowledge_base_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `knowledge_base_article_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `knowledge_base_category_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_KNOWLEDGE_BASE_ARTICLE_ID_KNOWLEDGE_BASE_CATEGORY_ID` (`knowledge_base_article_id`,`knowledge_base_category_id`),
  KEY `IDX_KNOWLEDGE_BASE_ARTICLE_ID` (`knowledge_base_article_id`),
  KEY `IDX_KNOWLEDGE_BASE_CATEGORY_ID` (`knowledge_base_category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_base_article_knowledge_base_category`
--

LOCK TABLES `knowledge_base_article_knowledge_base_category` WRITE;
/*!40000 ALTER TABLE `knowledge_base_article_knowledge_base_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `knowledge_base_article_knowledge_base_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_base_article_portal`
--

DROP TABLE IF EXISTS `knowledge_base_article_portal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knowledge_base_article_portal` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `portal_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `knowledge_base_article_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_PORTAL_ID_KNOWLEDGE_BASE_ARTICLE_ID` (`portal_id`,`knowledge_base_article_id`),
  KEY `IDX_PORTAL_ID` (`portal_id`),
  KEY `IDX_KNOWLEDGE_BASE_ARTICLE_ID` (`knowledge_base_article_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_base_article_portal`
--

LOCK TABLES `knowledge_base_article_portal` WRITE;
/*!40000 ALTER TABLE `knowledge_base_article_portal` DISABLE KEYS */;
/*!40000 ALTER TABLE `knowledge_base_article_portal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_base_category`
--

DROP TABLE IF EXISTS `knowledge_base_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knowledge_base_category` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `order` int DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_PARENT_ID` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_base_category`
--

LOCK TABLES `knowledge_base_category` WRITE;
/*!40000 ALTER TABLE `knowledge_base_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `knowledge_base_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_base_category_path`
--

DROP TABLE IF EXISTS `knowledge_base_category_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knowledge_base_category_path` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ascendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ASCENDOR_ID` (`ascendor_id`),
  KEY `IDX_DESCENDOR_ID` (`descendor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_base_category_path`
--

LOCK TABLES `knowledge_base_category_path` WRITE;
/*!40000 ALTER TABLE `knowledge_base_category_path` DISABLE KEYS */;
/*!40000 ALTER TABLE `knowledge_base_category_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layout_record`
--

DROP TABLE IF EXISTS `layout_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layout_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `layout_set_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_NAME_LAYOUT_SET_ID` (`name`,`layout_set_id`),
  KEY `IDX_LAYOUT_SET_ID` (`layout_set_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layout_record`
--

LOCK TABLES `layout_record` WRITE;
/*!40000 ALTER TABLE `layout_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `layout_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layout_set`
--

DROP TABLE IF EXISTS `layout_set`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layout_set` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `layout_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layout_set`
--

LOCK TABLES `layout_set` WRITE;
/*!40000 ALTER TABLE `layout_set` DISABLE KEYS */;
/*!40000 ALTER TABLE `layout_set` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lead`
--

DROP TABLE IF EXISTS `lead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lead` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `salutation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'New',
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `industry` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opportunity_amount` double DEFAULT NULL,
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_postal_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `do_not_call` tinyint NOT NULL DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `converted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `account_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `middle_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opportunity_amount_currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_opportunity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CREATED_AT_ID` (`created_at`,`id`),
  KEY `IDX_FIRST_NAME` (`first_name`,`deleted`),
  KEY `IDX_NAME` (`first_name`,`last_name`),
  KEY `IDX_STATUS` (`status`,`deleted`),
  KEY `IDX_CREATED_AT` (`created_at`,`deleted`),
  KEY `IDX_CREATED_AT_STATUS` (`created_at`,`status`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_ASSIGNED_USER_STATUS` (`assigned_user_id`,`status`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_CREATED_ACCOUNT_ID` (`created_account_id`),
  KEY `IDX_CREATED_CONTACT_ID` (`created_contact_id`),
  KEY `IDX_CREATED_OPPORTUNITY_ID` (`created_opportunity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lead`
--

LOCK TABLES `lead` WRITE;
/*!40000 ALTER TABLE `lead` DISABLE KEYS */;
INSERT INTO `lead` VALUES ('caaae0504e7bede98',0,NULL,'Jane','Smith',NULL,'New',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2026-11-27 14:44:20','2026-11-27 14:44:20',NULL,NULL,NULL,'2026-11-27 14:44:20','111bcb136ba62fc34',NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `lead` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lead_capture`
--

DROP TABLE IF EXISTS `lead_capture`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lead_capture` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `is_active` tinyint NOT NULL DEFAULT '1',
  `subscribe_to_target_list` tinyint NOT NULL DEFAULT '1',
  `subscribe_contact_to_target_list` tinyint NOT NULL DEFAULT '1',
  `field_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `field_params` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `duplicate_check` tinyint NOT NULL DEFAULT '1',
  `opt_in_confirmation` tinyint NOT NULL DEFAULT '0',
  `opt_in_confirmation_lifetime` int DEFAULT '48',
  `opt_in_confirmation_success_message` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `create_lead_before_opt_in_confirmation` tinyint NOT NULL DEFAULT '0',
  `skip_opt_in_confirmation_if_subscribed` tinyint NOT NULL DEFAULT '0',
  `lead_source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Web Site',
  `api_key` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_enabled` tinyint NOT NULL DEFAULT '0',
  `form_title` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_theme` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_text` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `form_success_text` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `form_success_redirect_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_language` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_frame_ancestors` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `form_captcha` tinyint NOT NULL DEFAULT '0',
  `phone_number_country` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opt_in_confirmation_email_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pipeline_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inbound_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`),
  KEY `IDX_OPT_IN_CONFIRMATION_EMAIL_TEMPLATE_ID` (`opt_in_confirmation_email_template_id`),
  KEY `IDX_PIPELINE_ID` (`pipeline_id`),
  KEY `IDX_TARGET_TEAM_ID` (`target_team_id`),
  KEY `IDX_INBOUND_EMAIL_ID` (`inbound_email_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lead_capture`
--

LOCK TABLES `lead_capture` WRITE;
/*!40000 ALTER TABLE `lead_capture` DISABLE KEYS */;
/*!40000 ALTER TABLE `lead_capture` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lead_capture_log_record`
--

DROP TABLE IF EXISTS `lead_capture_log_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lead_capture_log_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` int unsigned NOT NULL AUTO_INCREMENT,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_created` tinyint NOT NULL DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `lead_capture_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_LEAD_CAPTURE_ID` (`lead_capture_id`),
  KEY `IDX_TARGET` (`target_id`,`target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lead_capture_log_record`
--

LOCK TABLES `lead_capture_log_record` WRITE;
/*!40000 ALTER TABLE `lead_capture_log_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `lead_capture_log_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lead_meeting`
--

DROP TABLE IF EXISTS `lead_meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lead_meeting` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `lead_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'None',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_LEAD_ID_MEETING_ID` (`lead_id`,`meeting_id`),
  KEY `IDX_LEAD_ID` (`lead_id`),
  KEY `IDX_MEETING_ID` (`meeting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lead_meeting`
--

LOCK TABLES `lead_meeting` WRITE;
/*!40000 ALTER TABLE `lead_meeting` DISABLE KEYS */;
/*!40000 ALTER TABLE `lead_meeting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lead_target_list`
--

DROP TABLE IF EXISTS `lead_target_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lead_target_list` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `lead_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opted_out` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_LEAD_ID_TARGET_LIST_ID` (`lead_id`,`target_list_id`),
  KEY `IDX_LEAD_ID` (`lead_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lead_target_list`
--

LOCK TABLES `lead_target_list` WRITE;
/*!40000 ALTER TABLE `lead_target_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `lead_target_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mass_action`
--

DROP TABLE IF EXISTS `mass_action`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mass_action` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `entity_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `params` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `processed_count` int DEFAULT NULL,
  `notify_on_finish` tinyint NOT NULL DEFAULT '0',
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mass_action`
--

LOCK TABLES `mass_action` WRITE;
/*!40000 ALTER TABLE `mass_action` DISABLE KEYS */;
/*!40000 ALTER TABLE `mass_action` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mass_email`
--

DROP TABLE IF EXISTS `mass_email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mass_email` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `store_sent_emails` tinyint NOT NULL DEFAULT '0',
  `opt_out_entirely` tinyint NOT NULL DEFAULT '0',
  `from_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `email_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inbound_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_EMAIL_TEMPLATE_ID` (`email_template_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_INBOUND_EMAIL_ID` (`inbound_email_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mass_email`
--

LOCK TABLES `mass_email` WRITE;
/*!40000 ALTER TABLE `mass_email` DISABLE KEYS */;
/*!40000 ALTER TABLE `mass_email` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mass_email_target_list`
--

DROP TABLE IF EXISTS `mass_email_target_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mass_email_target_list` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mass_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_MASS_EMAIL_ID_TARGET_LIST_ID` (`mass_email_id`,`target_list_id`),
  KEY `IDX_MASS_EMAIL_ID` (`mass_email_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mass_email_target_list`
--

LOCK TABLES `mass_email_target_list` WRITE;
/*!40000 ALTER TABLE `mass_email_target_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `mass_email_target_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mass_email_target_list_excluding`
--

DROP TABLE IF EXISTS `mass_email_target_list_excluding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mass_email_target_list_excluding` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mass_email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_MASS_EMAIL_ID_TARGET_LIST_ID` (`mass_email_id`,`target_list_id`),
  KEY `IDX_MASS_EMAIL_ID` (`mass_email_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mass_email_target_list_excluding`
--

LOCK TABLES `mass_email_target_list_excluding` WRITE;
/*!40000 ALTER TABLE `mass_email_target_list_excluding` DISABLE KEYS */;
/*!40000 ALTER TABLE `mass_email_target_list_excluding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting`
--

DROP TABLE IF EXISTS `meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Planned',
  `date_start` datetime DEFAULT NULL,
  `date_end` datetime DEFAULT NULL,
  `is_all_day` tinyint NOT NULL DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `uid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `join_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `external_service` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `date_start_date` date DEFAULT NULL,
  `date_end_date` date DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_DATE_START_STATUS` (`date_start`,`status`),
  KEY `IDX_DATE_START` (`date_start`,`deleted`),
  KEY `IDX_STATUS` (`status`,`deleted`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_ASSIGNED_USER_STATUS` (`assigned_user_id`,`status`),
  KEY `IDX_UID` (`uid`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting`
--

LOCK TABLES `meeting` WRITE;
/*!40000 ALTER TABLE `meeting` DISABLE KEYS */;
/*!40000 ALTER TABLE `meeting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_user`
--

DROP TABLE IF EXISTS `meeting_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'None',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ID_MEETING_ID` (`user_id`,`meeting_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_MEETING_ID` (`meeting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_user`
--

LOCK TABLES `meeting_user` WRITE;
/*!40000 ALTER TABLE `meeting_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `meeting_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `next_number`
--

DROP TABLE IF EXISTS `next_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `next_number` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `field_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` int DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `IDX_ENTITY_TYPE_FIELD_NAME` (`entity_type`,`field_name`),
  KEY `IDX_ENTITY_TYPE` (`entity_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `next_number`
--

LOCK TABLES `next_number` WRITE;
/*!40000 ALTER TABLE `next_number` DISABLE KEYS */;
/*!40000 ALTER TABLE `next_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `note`
--

DROP TABLE IF EXISTS `note`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `note` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `post` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `type` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Post',
  `target_type` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `is_global` tinyint NOT NULL DEFAULT '0',
  `is_internal` tinyint NOT NULL DEFAULT '0',
  `is_pinned` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `super_parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `super_parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_CREATED_AT` (`created_at`),
  KEY `IDX_CREATED_BY_NUMBER` (`created_by_id`,`number`),
  KEY `IDX_TYPE` (`type`),
  KEY `IDX_TARGET_TYPE` (`target_type`),
  KEY `IDX_PARENT_ID` (`parent_id`),
  KEY `IDX_PARENT_TYPE` (`parent_type`),
  KEY `IDX_RELATED_ID` (`related_id`),
  KEY `IDX_RELATED_TYPE` (`related_type`),
  KEY `IDX_SUPER_PARENT_TYPE` (`super_parent_type`),
  KEY `IDX_SUPER_PARENT_ID` (`super_parent_id`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_RELATED` (`related_id`,`related_type`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_SUPER_PARENT` (`super_parent_id`,`super_parent_type`),
  FULLTEXT KEY `IDX_SYSTEM_FULL_TEXT_SEARCH` (`post`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `note`
--

LOCK TABLES `note` WRITE;
/*!40000 ALTER TABLE `note` DISABLE KEYS */;
INSERT INTO `note` VALUES ('391aa6fc17a803f78',0,NULL,'{}','Create',NULL,3,0,0,0,'2026-11-27 14:44:20','2026-11-27 14:44:20','08da252ca756821b8','Contact',NULL,NULL,'111bcb136ba62fc34',NULL,NULL,NULL),('656dfb33b022e2196',0,NULL,'{\"statusValue\":\"New\",\"statusField\":\"status\"}','Create',NULL,4,0,0,0,'2026-11-27 14:44:20','2026-11-27 14:44:20','caaae0504e7bede98','Lead',NULL,NULL,'111bcb136ba62fc34',NULL,NULL,NULL),('6587d626f67471779',0,NULL,'{}','Create',NULL,1,0,0,0,'2026-11-27 14:44:19','2026-11-27 14:44:19','4a33455cdcf717c1b','Account',NULL,NULL,'111bcb136ba62fc34',NULL,NULL,NULL),('766816b464bd309f9',0,NULL,'{}','Create',NULL,2,0,0,0,'2026-11-27 14:44:19','2026-11-27 14:44:19','68a5f31a4d8523e5c','Account',NULL,NULL,'111bcb136ba62fc34',NULL,NULL,NULL),('7a10d06154f34b0db',0,'test <img src=x onerror=\"document.title=\'PWNED-NOTE\'\"> and [link](javascript:document.title=\'PWNED-NOTE2\') and **bold**','{}','Post',NULL,5,0,0,0,'2026-11-27 14:46:20','2026-11-27 14:46:20',NULL,NULL,NULL,NULL,'111bcb136ba62fc34',NULL,NULL,NULL);
/*!40000 ALTER TABLE `note` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `note_portal`
--

DROP TABLE IF EXISTS `note_portal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `note_portal` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `note_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NOTE_ID_PORTAL_ID` (`note_id`,`portal_id`),
  KEY `IDX_NOTE_ID` (`note_id`),
  KEY `IDX_PORTAL_ID` (`portal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `note_portal`
--

LOCK TABLES `note_portal` WRITE;
/*!40000 ALTER TABLE `note_portal` DISABLE KEYS */;
/*!40000 ALTER TABLE `note_portal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `note_team`
--

DROP TABLE IF EXISTS `note_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `note_team` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `note_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NOTE_ID_TEAM_ID` (`note_id`,`team_id`),
  KEY `IDX_NOTE_ID` (`note_id`),
  KEY `IDX_TEAM_ID` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `note_team`
--

LOCK TABLES `note_team` WRITE;
/*!40000 ALTER TABLE `note_team` DISABLE KEYS */;
/*!40000 ALTER TABLE `note_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `note_user`
--

DROP TABLE IF EXISTS `note_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `note_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `note_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NOTE_ID_USER_ID` (`note_id`,`user_id`),
  KEY `IDX_NOTE_ID` (`note_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `note_user`
--

LOCK TABLES `note_user` WRITE;
/*!40000 ALTER TABLE `note_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `note_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification`
--

DROP TABLE IF EXISTS `notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read` tinyint NOT NULL DEFAULT '0',
  `email_is_processed` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `message` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `action_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_CREATED_AT` (`created_at`),
  KEY `IDX_USER` (`user_id`,`number`),
  KEY `IDX_USER_ID_READ_RELATED_PARENT_TYPE` (`user_id`,`deleted`,`read`,`related_parent_type`),
  KEY `IDX_ACTION_ID` (`action_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_RELATED` (`related_id`,`related_type`),
  KEY `IDX_RELATED_PARENT` (`related_parent_id`,`related_parent_type`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification`
--

LOCK TABLES `notification` WRITE;
/*!40000 ALTER TABLE `notification` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_access_token`
--

DROP TABLE IF EXISTS `o_auth_access_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_access_token` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `expires_at` datetime DEFAULT NULL,
  `scopes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_HASH` (`hash`),
  KEY `IDX_CREATED_AT` (`created_at`),
  KEY `IDX_EXPIRES_AT_STATUS` (`expires_at`,`status`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_CLIENT_ID` (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_access_token`
--

LOCK TABLES `o_auth_access_token` WRITE;
/*!40000 ALTER TABLE `o_auth_access_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_access_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_account`
--

DROP TABLE IF EXISTS `o_auth_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_account` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `access_token` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `refresh_token` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `provider_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_PROVIDER_ID` (`provider_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_account`
--

LOCK TABLES `o_auth_account` WRITE;
/*!40000 ALTER TABLE `o_auth_account` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_authorization_code`
--

DROP TABLE IF EXISTS `o_auth_authorization_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_authorization_code` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `redirect_uri` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `expires_at` datetime DEFAULT NULL,
  `scopes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_HASH` (`hash`),
  KEY `IDX_CREATED_AT` (`created_at`),
  KEY `IDX_EXPIRES_AT_STATUS` (`expires_at`,`status`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_CLIENT_ID` (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_authorization_code`
--

LOCK TABLES `o_auth_authorization_code` WRITE;
/*!40000 ALTER TABLE `o_auth_authorization_code` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_authorization_code` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_client`
--

DROP TABLE IF EXISTS `o_auth_client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_client` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `client_type` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Confidential',
  `identifier` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect_uris` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `scopes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_IDENTIFIER` (`identifier`),
  KEY `IDX_NAME` (`name`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_client`
--

LOCK TABLES `o_auth_client` WRITE;
/*!40000 ALTER TABLE `o_auth_client` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_client_secret`
--

DROP TABLE IF EXISTS `o_auth_client_secret`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_client_secret` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `hash` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `expiration_date` date DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `client_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_STATUS_EXPIRATION_DATE` (`status`,`expiration_date`),
  KEY `IDX_CLIENT_ID_STATUS_CREATED_AT` (`client_id`,`status`,`created_at`),
  KEY `IDX_CLIENT_ID` (`client_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_client_secret`
--

LOCK TABLES `o_auth_client_secret` WRITE;
/*!40000 ALTER TABLE `o_auth_client_secret` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_client_secret` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_provider`
--

DROP TABLE IF EXISTS `o_auth_provider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_provider` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `is_active` tinyint NOT NULL DEFAULT '1',
  `client_id` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_secret` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `authorization_endpoint` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `token_endpoint` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `authorization_prompt` varchar(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'none',
  `authorization_pkce` tinyint NOT NULL DEFAULT '0',
  `scopes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `authorization_params` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `scope_separator` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_provider`
--

LOCK TABLES `o_auth_provider` WRITE;
/*!40000 ALTER TABLE `o_auth_provider` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_provider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `o_auth_refresh_token`
--

DROP TABLE IF EXISTS `o_auth_refresh_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `o_auth_refresh_token` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `access_token_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_HASH` (`hash`),
  KEY `IDX_CREATED_AT` (`created_at`),
  KEY `IDX_EXPIRES_AT_STATUS` (`expires_at`,`status`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_CLIENT_ID` (`client_id`),
  KEY `IDX_ACCESS_TOKEN_ID` (`access_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `o_auth_refresh_token`
--

LOCK TABLES `o_auth_refresh_token` WRITE;
/*!40000 ALTER TABLE `o_auth_refresh_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `o_auth_refresh_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opportunity`
--

DROP TABLE IF EXISTS `opportunity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opportunity` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `amount` double DEFAULT NULL,
  `stage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Prospecting',
  `last_stage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `probability` int DEFAULT NULL,
  `lead_source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `close_date` date DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `amount_currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campaign_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_CREATED_AT_ID` (`created_at`,`id`),
  KEY `IDX_STAGE` (`stage`,`deleted`),
  KEY `IDX_LAST_STAGE` (`last_stage`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_CREATED_AT` (`created_at`,`deleted`),
  KEY `IDX_STAGE_CREATED_AT` (`stage`,`created_at`),
  KEY `IDX_ASSIGNED_USER_STAGE` (`assigned_user_id`,`stage`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_CAMPAIGN_ID` (`campaign_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opportunity`
--

LOCK TABLES `opportunity` WRITE;
/*!40000 ALTER TABLE `opportunity` DISABLE KEYS */;
/*!40000 ALTER TABLE `opportunity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_change_request`
--

DROP TABLE IF EXISTS `password_change_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_change_request` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `request_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_REQUEST_ID` (`request_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_change_request`
--

LOCK TABLES `password_change_request` WRITE;
/*!40000 ALTER TABLE `password_change_request` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_change_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phone_number`
--

DROP TABLE IF EXISTS `phone_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phone_number` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numeric` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invalid` tinyint NOT NULL DEFAULT '0',
  `opt_out` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `IDX_NAME` (`name`),
  KEY `IDX_NUMERIC` (`numeric`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phone_number`
--

LOCK TABLES `phone_number` WRITE;
/*!40000 ALTER TABLE `phone_number` DISABLE KEYS */;
/*!40000 ALTER TABLE `phone_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pipeline`
--

DROP TABLE IF EXISTS `pipeline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pipeline` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` int DEFAULT NULL,
  `status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `field` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` int DEFAULT NULL,
  `is_available_for_all` tinyint NOT NULL DEFAULT '1',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ENTITY_TYPE_STATUS` (`entity_type`,`status`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipeline`
--

LOCK TABLES `pipeline` WRITE;
/*!40000 ALTER TABLE `pipeline` DISABLE KEYS */;
/*!40000 ALTER TABLE `pipeline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pipeline_stage`
--

DROP TABLE IF EXISTS `pipeline_stage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pipeline_stage` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` int DEFAULT NULL,
  `mapped_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `pipeline_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_PIPELINE_ID` (`pipeline_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipeline_stage`
--

LOCK TABLES `pipeline_stage` WRITE;
/*!40000 ALTER TABLE `pipeline_stage` DISABLE KEYS */;
/*!40000 ALTER TABLE `pipeline_stage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal`
--

DROP TABLE IF EXISTS `portal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `custom_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `tab_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `quick_create_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `application_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme_params` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `language` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_zone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_format` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_format` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `week_start` int DEFAULT '-1',
  `default_currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dashboard_layout` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `dashlets_options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `custom_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_token_lifetime` double DEFAULT NULL,
  `auth_token_max_idle_time` double DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `modified_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `logo_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_logo_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `layout_set_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `authentication_provider_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CUSTOM_ID` (`custom_id`),
  KEY `IDX_LAYOUT_SET_ID` (`layout_set_id`),
  KEY `IDX_AUTHENTICATION_PROVIDER_ID` (`authentication_provider_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal`
--

LOCK TABLES `portal` WRITE;
/*!40000 ALTER TABLE `portal` DISABLE KEYS */;
/*!40000 ALTER TABLE `portal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_portal_role`
--

DROP TABLE IF EXISTS `portal_portal_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_portal_role` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `portal_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_role_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_PORTAL_ID_PORTAL_ROLE_ID` (`portal_id`,`portal_role_id`),
  KEY `IDX_PORTAL_ID` (`portal_id`),
  KEY `IDX_PORTAL_ROLE_ID` (`portal_role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_portal_role`
--

LOCK TABLES `portal_portal_role` WRITE;
/*!40000 ALTER TABLE `portal_portal_role` DISABLE KEYS */;
/*!40000 ALTER TABLE `portal_portal_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_role`
--

DROP TABLE IF EXISTS `portal_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_role` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `field_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `export_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `mass_update_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_role`
--

LOCK TABLES `portal_role` WRITE;
/*!40000 ALTER TABLE `portal_role` DISABLE KEYS */;
/*!40000 ALTER TABLE `portal_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_role_user`
--

DROP TABLE IF EXISTS `portal_role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_role_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `portal_role_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_PORTAL_ROLE_ID_USER_ID` (`portal_role_id`,`user_id`),
  KEY `IDX_PORTAL_ROLE_ID` (`portal_role_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_role_user`
--

LOCK TABLES `portal_role_user` WRITE;
/*!40000 ALTER TABLE `portal_role_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `portal_role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_user`
--

DROP TABLE IF EXISTS `portal_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `portal_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_PORTAL_ID_USER_ID` (`portal_id`,`user_id`),
  KEY `IDX_PORTAL_ID` (`portal_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_user`
--

LOCK TABLES `portal_user` WRITE;
/*!40000 ALTER TABLE `portal_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `portal_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `preferences`
--

DROP TABLE IF EXISTS `preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preferences` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `preferences`
--

LOCK TABLES `preferences` WRITE;
/*!40000 ALTER TABLE `preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reminder`
--

DROP TABLE IF EXISTS `reminder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reminder` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `remind_at` datetime DEFAULT NULL,
  `start_at` datetime DEFAULT NULL,
  `type` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Popup',
  `seconds` int DEFAULT '0',
  `is_submitted` tinyint NOT NULL DEFAULT '0',
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_REMIND_AT` (`remind_at`),
  KEY `IDX_START_AT` (`start_at`),
  KEY `IDX_TYPE` (`type`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_ENTITY` (`entity_id`,`entity_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reminder`
--

LOCK TABLES `reminder` WRITE;
/*!40000 ALTER TABLE `reminder` DISABLE KEYS */;
/*!40000 ALTER TABLE `reminder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `assignment_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `user_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `message_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `portal_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `group_email_account_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `export_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `mass_update_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `data_privacy_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `follower_management_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `audit_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `mention_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `user_calendar_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `lock_permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'not-set',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `field_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_team`
--

DROP TABLE IF EXISTS `role_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_team` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ROLE_ID_TEAM_ID` (`role_id`,`team_id`),
  KEY `IDX_ROLE_ID` (`role_id`),
  KEY `IDX_TEAM_ID` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_team`
--

LOCK TABLES `role_team` WRITE;
/*!40000 ALTER TABLE `role_team` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_ROLE_ID_USER_ID` (`role_id`,`user_id`),
  KEY `IDX_ROLE_ID` (`role_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scheduled_job`
--

DROP TABLE IF EXISTS `scheduled_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scheduled_job` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `job` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `scheduling` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_run` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `is_internal` tinyint NOT NULL DEFAULT '0',
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scheduled_job`
--

LOCK TABLES `scheduled_job` WRITE;
/*!40000 ALTER TABLE `scheduled_job` DISABLE KEYS */;
INSERT INTO `scheduled_job` VALUES ('0846aa47fb726a67c','Process Webhook Queue',0,'ProcessWebhookQueue','Active','*/2 * * * *','2026-11-27 15:02:02','2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('2d7e9867b06acb35d','Check for New Versions of Installed Extensions',0,'CheckNewExtensionVersion','Active','25 5 * * *',NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('3cb8884fe60ea884a','OAuth Server Control',0,'OAuthServerControl','Active','3 0 * * *',NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('495b5424809cd5396','Sync Currency Rates',0,'SyncCurrencyRates','Active','2 0 * * *',NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('582eb22e3dbe1903c','Auth Token Control',0,'AuthTokenControl','Active','*/6 * * * *','2026-11-27 15:00:02','2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('639fe636aeb74d4ad','Check for New Version',0,'CheckNewVersion','Active','15 5 * * *',NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('6f166aa21c3a77268','Send Email Reminders',0,'SendEmailReminders','Active','*/2 * * * *','2026-11-27 15:02:02','2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('81a2b1e7a9adb7e47','Check Personal Email Accounts',0,'CheckEmailAccounts','Active','*/1 * * * *',NULL,'2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('8aca52b0146c0a7ef','Send Email Notifications',0,'SendEmailNotifications','Active','*/2 * * * *','2026-11-27 15:02:02','2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('8bddc4d4b51cc5a08','Process Job Queue e0',0,'ProcessJobQueueE0','Active','* * * * *','2026-11-27 15:03:52','2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('a9a91af6f79dbaad9','Clean-up',0,'Cleanup','Active','1 1 * * 0',NULL,'2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('bba0c646d90be78d5','Check Group Email Accounts',0,'CheckInboundEmails','Active','*/1 * * * *',NULL,'2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('be29fa2e35d9b331b','Dummy',0,'Dummy','Active','1 */12 * * *',NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('c302763d9bc98ae0c','Send Scheduled Emails',0,'SendScheduledEmails','Active','*/10 * * * *','2026-11-27 15:00:02','2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('c713aa60ce439bc9a','Process Job Queue q0',0,'ProcessJobQueueQ0','Active','* * * * *','2026-11-27 15:03:52','2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('edf0905f0c6934887','Process Job Queue q1',0,'ProcessJobQueueQ1','Active','*/1 * * * *','2026-11-27 15:03:02','2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('f041d15c2dcdd5989','Submit Popup Reminders',0,'SubmitPopupReminders','Active','* * * * *','2026-11-27 15:03:52','2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('f5a9d8af7b771f2f8','Process Job Group',0,'ProcessJobGroup','Active','* * * * *',NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',1,NULL,NULL),('faf9805b5698e2490','Send Mass Emails',0,'ProcessMassEmail','Active','10,30,50 * * * *','2026-11-27 14:50:02','2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL),('feaaa904c207d5642','Control Knowledge Base Article Status',0,'ControlKnowledgeBaseArticleStatus','Active','10 1 * * *',NULL,'2026-11-27 14:41:58','2026-11-27 14:41:58',0,'system',NULL);
/*!40000 ALTER TABLE `scheduled_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scheduled_job_log_record`
--

DROP TABLE IF EXISTS `scheduled_job_log_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scheduled_job_log_record` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `execution_time` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `scheduled_job_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_SCHEDULED_JOB_ID_EXECUTION_TIME` (`scheduled_job_id`,`execution_time`),
  KEY `IDX_SCHEDULED_JOB_ID` (`scheduled_job_id`),
  KEY `IDX_TARGET` (`target_id`,`target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scheduled_job_log_record`
--

LOCK TABLES `scheduled_job_log_record` WRITE;
/*!40000 ALTER TABLE `scheduled_job_log_record` DISABLE KEYS */;
INSERT INTO `scheduled_job_log_record` VALUES ('0014a8371bf647bc5','Submit Popup Reminders',0,'Success','2026-11-27 14:47:42','2026-11-27 14:47:42','f041d15c2dcdd5989',NULL,NULL),('002ab3d66b48ccc6a','Process Job Queue e0',0,'Success','2026-11-27 14:54:32','2026-11-27 14:54:32','8bddc4d4b51cc5a08',NULL,NULL),('0088470f84dbb1999','Submit Popup Reminders',0,'Success','2026-11-27 15:00:52','2026-11-27 15:00:52','f041d15c2dcdd5989',NULL,NULL),('019af872bb5bb0d34','Submit Popup Reminders',0,'Success','2026-11-27 14:53:22','2026-11-27 14:53:22','f041d15c2dcdd5989',NULL,NULL),('01e2ce2a30c0ee1e2','Process Webhook Queue',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','0846aa47fb726a67c',NULL,NULL),('0220f043e6cd5e874','Process Job Queue e0',0,'Success','2026-11-27 14:50:32','2026-11-27 14:50:32','8bddc4d4b51cc5a08',NULL,NULL),('0250f5a0a75cc2373','Process Job Queue e0',0,'Success','2026-11-27 14:49:32','2026-11-27 14:49:32','8bddc4d4b51cc5a08',NULL,NULL),('030772ae9b7bf291f','Process Job Queue q0',0,'Success','2026-11-27 14:45:12','2026-11-27 14:45:12','c713aa60ce439bc9a',NULL,NULL),('0429c05e9cf7b4f61','Submit Popup Reminders',0,'Success','2026-11-27 15:01:32','2026-11-27 15:01:32','f041d15c2dcdd5989',NULL,NULL),('04643c9f11b4c3a62','Process Job Queue e0',0,'Success','2026-11-27 14:44:42','2026-11-27 14:44:42','8bddc4d4b51cc5a08',NULL,NULL),('04c1404e27fd3ec1c','Submit Popup Reminders',0,'Success','2026-11-27 14:52:22','2026-11-27 14:52:22','f041d15c2dcdd5989',NULL,NULL),('0595a0b94dd83a2a9','Process Job Queue e0',0,'Success','2026-11-27 14:47:32','2026-11-27 14:47:32','8bddc4d4b51cc5a08',NULL,NULL),('05a737f8271832199','Submit Popup Reminders',0,'Success','2026-11-27 14:44:42','2026-11-27 14:44:42','f041d15c2dcdd5989',NULL,NULL),('05ba8093c25ed570f','Submit Popup Reminders',0,'Success','2026-11-27 14:54:42','2026-11-27 14:54:42','f041d15c2dcdd5989',NULL,NULL),('05e5fb51011d364ee','Process Job Queue q0',0,'Success','2026-11-27 15:00:42','2026-11-27 15:00:42','c713aa60ce439bc9a',NULL,NULL),('05fff2c90d0f6177e','Submit Popup Reminders',0,'Success','2026-11-27 14:48:12','2026-11-27 14:48:12','f041d15c2dcdd5989',NULL,NULL),('061689ad949481a5e','Process Job Queue q1',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','edf0905f0c6934887',NULL,NULL),('06bcb232c0df9aaac','Process Job Queue q0',0,'Success','2026-11-27 14:44:42','2026-11-27 14:44:42','c713aa60ce439bc9a',NULL,NULL),('072822767e7589872','Send Email Notifications',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','8aca52b0146c0a7ef',NULL,NULL),('077e648ea9adf2845','Process Job Queue q0',0,'Success','2026-11-27 14:47:02','2026-11-27 14:47:02','c713aa60ce439bc9a',NULL,NULL),('09134feab46b005f7','Submit Popup Reminders',0,'Success','2026-11-27 14:52:52','2026-11-27 14:52:52','f041d15c2dcdd5989',NULL,NULL),('09191a34d7492a094','Send Email Notifications',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','8aca52b0146c0a7ef',NULL,NULL),('0937c862377cd89ba','Process Job Queue q0',0,'Success','2026-11-27 14:55:12','2026-11-27 14:55:12','c713aa60ce439bc9a',NULL,NULL),('0a0fc22cca38b1641','Process Job Queue q0',0,'Success','2026-11-27 14:48:52','2026-11-27 14:48:52','c713aa60ce439bc9a',NULL,NULL),('0a20fe841cfb05ddb','Process Job Queue q1',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','edf0905f0c6934887',NULL,NULL),('0a4006797c2b6d06e','Process Job Queue q0',0,'Success','2026-11-27 14:53:12','2026-11-27 14:53:12','c713aa60ce439bc9a',NULL,NULL),('0b12ed7f1165da97c','Submit Popup Reminders',0,'Success','2026-11-27 14:50:42','2026-11-27 14:50:42','f041d15c2dcdd5989',NULL,NULL),('0b63d276d1b27e3f0','Submit Popup Reminders',0,'Success','2026-11-27 14:44:32','2026-11-27 14:44:32','f041d15c2dcdd5989',NULL,NULL),('0c0faaa34c94f71cc','Process Webhook Queue',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','0846aa47fb726a67c',NULL,NULL),('0d6d68f693cc68db7','Process Job Queue e0',0,'Success','2026-11-27 14:55:22','2026-11-27 14:55:22','8bddc4d4b51cc5a08',NULL,NULL),('0ee92465e2642cf97','Process Job Queue q0',0,'Success','2026-11-27 14:49:22','2026-11-27 14:49:22','c713aa60ce439bc9a',NULL,NULL),('0f4f87fefb8fe0c50','Process Job Queue e0',0,'Success','2026-11-27 14:42:52','2026-11-27 14:42:52','8bddc4d4b51cc5a08',NULL,NULL),('10ccebf683614e144','Process Job Queue q0',0,'Success','2026-11-27 14:55:52','2026-11-27 14:55:52','c713aa60ce439bc9a',NULL,NULL),('1112571be467e592f','Process Job Queue q0',0,'Success','2026-11-27 14:52:32','2026-11-27 14:52:32','c713aa60ce439bc9a',NULL,NULL),('112c4c75d88e67459','Process Job Queue q0',0,'Success','2026-11-27 14:51:42','2026-11-27 14:51:42','c713aa60ce439bc9a',NULL,NULL),('118f5d42a96424a40','Process Job Queue q0',0,'Success','2026-11-27 15:01:02','2026-11-27 15:01:02','c713aa60ce439bc9a',NULL,NULL),('129b7c2bf5dc4f1d1','Process Webhook Queue',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','0846aa47fb726a67c',NULL,NULL),('12fa1c6e29d0b9ac1','Process Job Queue q0',0,'Success','2026-11-27 14:54:42','2026-11-27 14:54:42','c713aa60ce439bc9a',NULL,NULL),('1449ce5fb78e4e872','Process Webhook Queue',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','0846aa47fb726a67c',NULL,NULL),('1514b7a8567cb1f29','Process Job Queue q1',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','edf0905f0c6934887',NULL,NULL),('152c8f7e515d532cc','Process Job Queue e0',0,'Success','2026-11-27 14:42:02','2026-11-27 14:42:02','8bddc4d4b51cc5a08',NULL,NULL),('1600f3ce74a4eef32','Process Job Queue e0',0,'Success','2026-11-27 14:47:52','2026-11-27 14:47:52','8bddc4d4b51cc5a08',NULL,NULL),('168dc05dca827f3a1','Process Job Queue e0',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','8bddc4d4b51cc5a08',NULL,NULL),('16d484dcc34d22ca6','Send Email Reminders',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','6f166aa21c3a77268',NULL,NULL),('16ec99bf9d7359eff','Submit Popup Reminders',0,'Success','2026-11-27 14:49:22','2026-11-27 14:49:22','f041d15c2dcdd5989',NULL,NULL),('17342ea9f4841296f','Process Job Queue q0',0,'Success','2026-11-27 14:54:32','2026-11-27 14:54:32','c713aa60ce439bc9a',NULL,NULL),('17799713f2144bdec','Submit Popup Reminders',0,'Success','2026-11-27 14:49:52','2026-11-27 14:49:52','f041d15c2dcdd5989',NULL,NULL),('17d34560794bce33b','Submit Popup Reminders',0,'Success','2026-11-27 14:43:42','2026-11-27 14:43:42','f041d15c2dcdd5989',NULL,NULL),('17f86209fc573805b','Submit Popup Reminders',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','f041d15c2dcdd5989',NULL,NULL),('1807e3d6daa8eac50','Process Job Queue e0',0,'Success','2026-11-27 14:49:22','2026-11-27 14:49:22','8bddc4d4b51cc5a08',NULL,NULL),('1948d39b14bb4c234','Send Email Reminders',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','6f166aa21c3a77268',NULL,NULL),('1a98b6bd4ef9ace1b','Submit Popup Reminders',0,'Success','2026-11-27 14:52:42','2026-11-27 14:52:42','f041d15c2dcdd5989',NULL,NULL),('1b08c891f32be81cd','Process Job Queue e0',0,'Success','2026-11-27 14:44:22','2026-11-27 14:44:22','8bddc4d4b51cc5a08',NULL,NULL),('1b482344327af1559','Process Job Queue e0',0,'Success','2026-11-27 14:57:42','2026-11-27 14:57:42','8bddc4d4b51cc5a08',NULL,NULL),('1bc05400493e6c314','Process Job Queue e0',0,'Success','2026-11-27 14:59:32','2026-11-27 14:59:32','8bddc4d4b51cc5a08',NULL,NULL),('1cb50d3cd0b9c72b3','Process Job Queue e0',0,'Success','2026-11-27 15:00:22','2026-11-27 15:00:22','8bddc4d4b51cc5a08',NULL,NULL),('1d60a0ff5df5c7ad9','Process Job Queue q0',0,'Success','2026-11-27 14:46:32','2026-11-27 14:46:32','c713aa60ce439bc9a',NULL,NULL),('1d90f8252aba6ba0c','Submit Popup Reminders',0,'Success','2026-11-27 14:57:52','2026-11-27 14:57:52','f041d15c2dcdd5989',NULL,NULL),('1e6aa70dd540a16cf','Process Job Queue q0',0,'Success','2026-11-27 14:47:32','2026-11-27 14:47:32','c713aa60ce439bc9a',NULL,NULL),('1f04a701f1c25dd2f','Submit Popup Reminders',0,'Success','2026-11-27 15:02:32','2026-11-27 15:02:32','f041d15c2dcdd5989',NULL,NULL),('20612e85c40ccf1aa','Process Job Queue q0',0,'Success','2026-11-27 14:53:52','2026-11-27 14:53:52','c713aa60ce439bc9a',NULL,NULL),('207dbb023b03de883','Process Webhook Queue',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','0846aa47fb726a67c',NULL,NULL),('20cef59de63a0ad7d','Submit Popup Reminders',0,'Success','2026-11-27 14:58:42','2026-11-27 14:58:42','f041d15c2dcdd5989',NULL,NULL),('20f63c53d93fdb582','Process Webhook Queue',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','0846aa47fb726a67c',NULL,NULL),('2134be609ca03f427','Process Job Queue q0',0,'Success','2026-11-27 14:45:02','2026-11-27 14:45:02','c713aa60ce439bc9a',NULL,NULL),('2180544164fe889eb','Submit Popup Reminders',0,'Success','2026-11-27 14:51:52','2026-11-27 14:51:52','f041d15c2dcdd5989',NULL,NULL),('21c6a226cd4e5f5b4','Send Email Reminders',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','6f166aa21c3a77268',NULL,NULL),('21dbdf71c93918e0c','Process Job Queue q0',0,'Success','2026-11-27 14:55:02','2026-11-27 14:55:02','c713aa60ce439bc9a',NULL,NULL),('22bb849b6a4166d2d','Process Job Queue q0',0,'Success','2026-11-27 14:55:22','2026-11-27 14:55:22','c713aa60ce439bc9a',NULL,NULL),('2322ae677aa421e32','Process Job Queue q0',0,'Success','2026-11-27 14:42:02','2026-11-27 14:42:02','c713aa60ce439bc9a',NULL,NULL),('239144139fcc0eb8e','Send Email Reminders',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','6f166aa21c3a77268',NULL,NULL),('2607bceb8521a197a','Submit Popup Reminders',0,'Success','2026-11-27 14:59:12','2026-11-27 14:59:12','f041d15c2dcdd5989',NULL,NULL),('26733b7d454c5f296','Submit Popup Reminders',0,'Success','2026-11-27 14:59:02','2026-11-27 14:59:02','f041d15c2dcdd5989',NULL,NULL),('277bba88f9249fe2a','Submit Popup Reminders',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','f041d15c2dcdd5989',NULL,NULL),('27ea08ed1e9b3965d','Process Job Queue e0',0,'Success','2026-11-27 14:46:32','2026-11-27 14:46:32','8bddc4d4b51cc5a08',NULL,NULL),('28c69c854c7905ecc','Process Job Queue q0',0,'Success','2026-11-27 15:01:12','2026-11-27 15:01:12','c713aa60ce439bc9a',NULL,NULL),('29834ee601d92962e','Process Job Queue e0',0,'Success','2026-11-27 15:02:52','2026-11-27 15:02:52','8bddc4d4b51cc5a08',NULL,NULL),('29e2908d4f5e2d409','Send Mass Emails',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','faf9805b5698e2490',NULL,NULL),('2a63691f6abbdd758','Process Job Queue q1',0,'Success','2026-11-27 15:01:02','2026-11-27 15:01:02','edf0905f0c6934887',NULL,NULL),('2b4abced07651eb9a','Process Job Queue e0',0,'Success','2026-11-27 14:52:32','2026-11-27 14:52:32','8bddc4d4b51cc5a08',NULL,NULL),('2be15c325aa42d10e','Process Job Queue e0',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','8bddc4d4b51cc5a08',NULL,NULL),('2c66b02de76a426a7','Submit Popup Reminders',0,'Success','2026-11-27 14:58:32','2026-11-27 14:58:32','f041d15c2dcdd5989',NULL,NULL),('2c6bcd110521abd50','Submit Popup Reminders',0,'Success','2026-11-27 14:45:02','2026-11-27 14:45:02','f041d15c2dcdd5989',NULL,NULL),('2caec9c389570d9d8','Process Job Queue q1',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','edf0905f0c6934887',NULL,NULL),('2d9b46f78b4b851b3','Process Job Queue e0',0,'Success','2026-11-27 14:53:52','2026-11-27 14:53:52','8bddc4d4b51cc5a08',NULL,NULL),('315b50dac40dd1aaa','Send Email Reminders',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','6f166aa21c3a77268',NULL,NULL),('316b04ae953fefbe3','Submit Popup Reminders',0,'Success','2026-11-27 15:02:42','2026-11-27 15:02:42','f041d15c2dcdd5989',NULL,NULL),('320df8af18b2f4a26','Process Job Queue q1',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','edf0905f0c6934887',NULL,NULL),('3240c04efb450b3fd','Submit Popup Reminders',0,'Success','2026-11-27 14:59:32','2026-11-27 14:59:32','f041d15c2dcdd5989',NULL,NULL),('330d5ab1922b09db3','Process Job Queue e0',0,'Success','2026-11-27 14:44:32','2026-11-27 14:44:32','8bddc4d4b51cc5a08',NULL,NULL),('332e811a098e1b0ac','Process Job Queue e0',0,'Success','2026-11-27 14:55:02','2026-11-27 14:55:02','8bddc4d4b51cc5a08',NULL,NULL),('34f99137395b3f47e','Process Job Queue q0',0,'Success','2026-11-27 14:43:12','2026-11-27 14:43:12','c713aa60ce439bc9a',NULL,NULL),('35ba581fd4680f84c','Submit Popup Reminders',0,'Success','2026-11-27 14:51:22','2026-11-27 14:51:22','f041d15c2dcdd5989',NULL,NULL),('3654d5601ab4c8f85','Submit Popup Reminders',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','f041d15c2dcdd5989',NULL,NULL),('366a1198cfe11c8a6','Process Job Queue q1',0,'Success','2026-11-27 14:53:02','2026-11-27 14:53:02','edf0905f0c6934887',NULL,NULL),('36b10bef157a9e40e','Submit Popup Reminders',0,'Success','2026-11-27 14:48:42','2026-11-27 14:48:42','f041d15c2dcdd5989',NULL,NULL),('36e58382e8cdc17e3','Process Job Queue e0',0,'Success','2026-11-27 15:01:22','2026-11-27 15:01:22','8bddc4d4b51cc5a08',NULL,NULL),('379fe4d55ba97fd0b','Process Job Queue q0',0,'Success','2026-11-27 14:48:12','2026-11-27 14:48:12','c713aa60ce439bc9a',NULL,NULL),('37d51a2803bb8513e','Process Job Queue q0',0,'Success','2026-11-27 14:51:52','2026-11-27 14:51:52','c713aa60ce439bc9a',NULL,NULL),('3864e99ff4d31ba1e','Process Job Queue q0',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','c713aa60ce439bc9a',NULL,NULL),('39558a135d89d4e61','Process Job Queue e0',0,'Success','2026-11-27 14:51:42','2026-11-27 14:51:42','8bddc4d4b51cc5a08',NULL,NULL),('395905b3c73a13f72','Process Job Queue q1',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','edf0905f0c6934887',NULL,NULL),('3a1d38c8a221c8d3d','Process Job Queue q1',0,'Success','2026-11-27 15:03:02','2026-11-27 15:03:02','edf0905f0c6934887',NULL,NULL),('3a2bd40c813d97447','Process Job Queue q0',0,'Success','2026-11-27 14:57:22','2026-11-27 14:57:22','c713aa60ce439bc9a',NULL,NULL),('3abc959dd5425fded','Submit Popup Reminders',0,'Success','2026-11-27 15:03:12','2026-11-27 15:03:12','f041d15c2dcdd5989',NULL,NULL),('3aec1482550ceb4fe','Process Job Queue e0',0,'Success','2026-11-27 14:42:32','2026-11-27 14:42:32','8bddc4d4b51cc5a08',NULL,NULL),('3be16a27b4b0343c7','Process Job Queue q0',0,'Success','2026-11-27 14:51:02','2026-11-27 14:51:02','c713aa60ce439bc9a',NULL,NULL),('3c4cab3a24e7bbfad','Process Job Queue q0',0,'Success','2026-11-27 14:57:02','2026-11-27 14:57:02','c713aa60ce439bc9a',NULL,NULL),('3db0123028b7c07bd','Process Job Queue q0',0,'Success','2026-11-27 14:50:42','2026-11-27 14:50:42','c713aa60ce439bc9a',NULL,NULL),('3e56ca81d82b2ec8b','Process Job Queue e0',0,'Success','2026-11-27 14:47:42','2026-11-27 14:47:42','8bddc4d4b51cc5a08',NULL,NULL),('41f51a77b0cf8b969','Process Job Queue e0',0,'Success','2026-11-27 14:43:32','2026-11-27 14:43:32','8bddc4d4b51cc5a08',NULL,NULL),('440821b493998c032','Process Job Queue q0',0,'Success','2026-11-27 14:47:42','2026-11-27 14:47:42','c713aa60ce439bc9a',NULL,NULL),('443089c7b90a3f921','Process Job Queue q0',0,'Success','2026-11-27 14:48:42','2026-11-27 14:48:42','c713aa60ce439bc9a',NULL,NULL),('445a60671f394fb60','Submit Popup Reminders',0,'Success','2026-11-27 14:54:12','2026-11-27 14:54:12','f041d15c2dcdd5989',NULL,NULL),('453d994f584cd14ba','Process Job Queue e0',0,'Success','2026-11-27 15:02:22','2026-11-27 15:02:22','8bddc4d4b51cc5a08',NULL,NULL),('491c106a16c10b2be','Process Job Queue e0',0,'Success','2026-11-27 15:03:52','2026-11-27 15:03:52','8bddc4d4b51cc5a08',NULL,NULL),('4926ba0b03ce16d54','Submit Popup Reminders',0,'Success','2026-11-27 15:02:12','2026-11-27 15:02:12','f041d15c2dcdd5989',NULL,NULL),('4954c0c5272b5a18e','Process Job Queue q0',0,'Success','2026-11-27 14:59:22','2026-11-27 14:59:22','c713aa60ce439bc9a',NULL,NULL),('496b31d46f1016c9a','Process Job Queue e0',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','8bddc4d4b51cc5a08',NULL,NULL),('497fb7b2ef043974c','Submit Popup Reminders',0,'Success','2026-11-27 14:54:32','2026-11-27 14:54:32','f041d15c2dcdd5989',NULL,NULL),('4af628f7303f86c54','Submit Popup Reminders',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','f041d15c2dcdd5989',NULL,NULL),('4be75fc57980be4f3','Submit Popup Reminders',0,'Success','2026-11-27 15:01:22','2026-11-27 15:01:22','f041d15c2dcdd5989',NULL,NULL),('4c4756be3270a1ae7','Submit Popup Reminders',0,'Success','2026-11-27 14:53:12','2026-11-27 14:53:12','f041d15c2dcdd5989',NULL,NULL),('4e56265bdedca76c3','Submit Popup Reminders',0,'Success','2026-11-27 14:45:12','2026-11-27 14:45:12','f041d15c2dcdd5989',NULL,NULL),('4fd1e908fcbdfdec2','Process Job Queue e0',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','8bddc4d4b51cc5a08',NULL,NULL),('501181f12248001d7','Process Job Queue e0',0,'Success','2026-11-27 14:51:22','2026-11-27 14:51:22','8bddc4d4b51cc5a08',NULL,NULL),('505a2d4a210c05aac','Process Job Queue e0',0,'Success','2026-11-27 14:56:52','2026-11-27 14:56:52','8bddc4d4b51cc5a08',NULL,NULL),('51bc36a978c52369e','Process Job Queue q0',0,'Success','2026-11-27 14:57:52','2026-11-27 14:57:52','c713aa60ce439bc9a',NULL,NULL),('5293ab0e22939b6b8','Send Email Reminders',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','6f166aa21c3a77268',NULL,NULL),('531cd6e49b637490a','Submit Popup Reminders',0,'Success','2026-11-27 14:42:42','2026-11-27 14:42:42','f041d15c2dcdd5989',NULL,NULL),('53a7737319640a1ea','Process Job Queue q0',0,'Success','2026-11-27 14:49:52','2026-11-27 14:49:52','c713aa60ce439bc9a',NULL,NULL),('53e216701099b74f1','Process Job Queue e0',0,'Success','2026-11-27 14:51:02','2026-11-27 14:51:02','8bddc4d4b51cc5a08',NULL,NULL),('556e5ae4b391940b0','Process Job Queue q0',0,'Success','2026-11-27 15:03:42','2026-11-27 15:03:42','c713aa60ce439bc9a',NULL,NULL),('55c7d336e2098d167','Process Job Queue q0',0,'Success','2026-11-27 14:45:42','2026-11-27 14:45:42','c713aa60ce439bc9a',NULL,NULL),('561cb092adc4ac535','Process Job Queue q0',0,'Success','2026-11-27 14:50:52','2026-11-27 14:50:52','c713aa60ce439bc9a',NULL,NULL),('562dc5ab4c2b3b89a','Submit Popup Reminders',0,'Success','2026-11-27 14:57:12','2026-11-27 14:57:12','f041d15c2dcdd5989',NULL,NULL),('5645851e867c739d4','Submit Popup Reminders',0,'Success','2026-11-27 14:42:12','2026-11-27 14:42:12','f041d15c2dcdd5989',NULL,NULL),('56a1411cc144b671b','Process Job Queue e0',0,'Success','2026-11-27 14:43:12','2026-11-27 14:43:12','8bddc4d4b51cc5a08',NULL,NULL),('57127a8016d685db3','Process Job Queue q0',0,'Success','2026-11-27 14:52:12','2026-11-27 14:52:12','c713aa60ce439bc9a',NULL,NULL),('5738ebae0d5772b4a','Process Job Queue q0',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','c713aa60ce439bc9a',NULL,NULL),('58121ab8ffaaf246f','Submit Popup Reminders',0,'Success','2026-11-27 14:48:22','2026-11-27 14:48:22','f041d15c2dcdd5989',NULL,NULL),('591de8fb48f441859','Process Job Queue e0',0,'Success','2026-11-27 15:01:42','2026-11-27 15:01:42','8bddc4d4b51cc5a08',NULL,NULL),('59ad3a22bc1114be0','Process Job Queue e0',0,'Success','2026-11-27 14:58:42','2026-11-27 14:58:42','8bddc4d4b51cc5a08',NULL,NULL),('5b909999ea5cc8d31','Process Job Queue e0',0,'Success','2026-11-27 15:02:42','2026-11-27 15:02:42','8bddc4d4b51cc5a08',NULL,NULL),('5c0be0ca27272c662','Submit Popup Reminders',0,'Success','2026-11-27 14:55:32','2026-11-27 14:55:32','f041d15c2dcdd5989',NULL,NULL),('5cbca9649f86ccf59','Submit Popup Reminders',0,'Success','2026-11-27 14:50:22','2026-11-27 14:50:22','f041d15c2dcdd5989',NULL,NULL),('5cc3eb72f2c8635c5','Process Job Queue q0',0,'Success','2026-11-27 14:55:42','2026-11-27 14:55:42','c713aa60ce439bc9a',NULL,NULL),('5dd86aed16304fff4','Process Job Queue q0',0,'Success','2026-11-27 14:53:32','2026-11-27 14:53:32','c713aa60ce439bc9a',NULL,NULL),('5ddc2213d2036ed62','Submit Popup Reminders',0,'Success','2026-11-27 15:01:12','2026-11-27 15:01:12','f041d15c2dcdd5989',NULL,NULL),('607356c922df95246','Process Webhook Queue',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','0846aa47fb726a67c',NULL,NULL),('607bdb063d46d0484','Process Job Queue q1',0,'Success','2026-11-27 14:49:02','2026-11-27 14:49:02','edf0905f0c6934887',NULL,NULL),('60e6fd3a21c1c196a','Submit Popup Reminders',0,'Success','2026-11-27 15:03:02','2026-11-27 15:03:02','f041d15c2dcdd5989',NULL,NULL),('61b7eea05ea7db251','Process Job Queue q0',0,'Success','2026-11-27 14:43:52','2026-11-27 14:43:52','c713aa60ce439bc9a',NULL,NULL),('61e51d2e2c6e9b760','Submit Popup Reminders',0,'Success','2026-11-27 14:56:12','2026-11-27 14:56:12','f041d15c2dcdd5989',NULL,NULL),('636517c28449c0b33','Process Job Queue e0',0,'Success','2026-11-27 14:54:52','2026-11-27 14:54:52','8bddc4d4b51cc5a08',NULL,NULL),('639b25132cc3e19dc','Submit Popup Reminders',0,'Success','2026-11-27 14:46:22','2026-11-27 14:46:22','f041d15c2dcdd5989',NULL,NULL),('63c4c31fbe63c0b2c','Process Job Queue e0',0,'Success','2026-11-27 14:48:22','2026-11-27 14:48:22','8bddc4d4b51cc5a08',NULL,NULL),('65a295cd8d291d66b','Process Job Queue q0',0,'Success','2026-11-27 14:44:22','2026-11-27 14:44:22','c713aa60ce439bc9a',NULL,NULL),('65af78f2e0a60b53a','Process Job Queue e0',0,'Success','2026-11-27 15:03:02','2026-11-27 15:03:02','8bddc4d4b51cc5a08',NULL,NULL),('67be40e3ec5ec5d72','Process Job Queue e0',0,'Success','2026-11-27 14:52:42','2026-11-27 14:52:42','8bddc4d4b51cc5a08',NULL,NULL),('697c1d16735cc6718','Send Scheduled Emails',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','c302763d9bc98ae0c',NULL,NULL),('6999ce262f73f3bd0','Process Job Queue e0',0,'Success','2026-11-27 14:42:22','2026-11-27 14:42:22','8bddc4d4b51cc5a08',NULL,NULL),('6a1d3f23c228cbf4e','Process Job Queue q0',0,'Success','2026-11-27 14:51:22','2026-11-27 14:51:22','c713aa60ce439bc9a',NULL,NULL),('6a2aa04fe8cbbdca7','Submit Popup Reminders',0,'Success','2026-11-27 14:53:32','2026-11-27 14:53:32','f041d15c2dcdd5989',NULL,NULL),('6a70ba8517db58f81','Process Job Queue e0',0,'Success','2026-11-27 14:59:02','2026-11-27 14:59:02','8bddc4d4b51cc5a08',NULL,NULL),('6b42f5f86345823b3','Process Job Queue q0',0,'Success','2026-11-27 15:03:32','2026-11-27 15:03:32','c713aa60ce439bc9a',NULL,NULL),('6b58d0fcf6f676b85','Process Job Queue e0',0,'Success','2026-11-27 14:50:12','2026-11-27 14:50:12','8bddc4d4b51cc5a08',NULL,NULL),('6c5ca234d45110c8d','Process Job Queue e0',0,'Success','2026-11-27 14:48:52','2026-11-27 14:48:52','8bddc4d4b51cc5a08',NULL,NULL),('6c6506b07d1fcaaa3','Send Email Reminders',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','6f166aa21c3a77268',NULL,NULL),('6cf6b357efa1e11d2','Send Email Reminders',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','6f166aa21c3a77268',NULL,NULL),('6e71967aef18902c3','Process Job Queue q0',0,'Success','2026-11-27 14:45:52','2026-11-27 14:45:52','c713aa60ce439bc9a',NULL,NULL),('6ffe82fb621ea66e0','Submit Popup Reminders',0,'Success','2026-11-27 14:47:52','2026-11-27 14:47:52','f041d15c2dcdd5989',NULL,NULL),('7068c1eaf66315e2b','Process Job Queue e0',0,'Success','2026-11-27 14:47:02','2026-11-27 14:47:02','8bddc4d4b51cc5a08',NULL,NULL),('706b9f874f464ed85','Submit Popup Reminders',0,'Success','2026-11-27 14:45:52','2026-11-27 14:45:52','f041d15c2dcdd5989',NULL,NULL),('70f1a274fbb2ba284','Process Job Queue e0',0,'Success','2026-11-27 15:00:12','2026-11-27 15:00:12','8bddc4d4b51cc5a08',NULL,NULL),('7127eb60a120dde03','Process Job Queue q0',0,'Success','2026-11-27 14:53:22','2026-11-27 14:53:22','c713aa60ce439bc9a',NULL,NULL),('71281a1601bcce81a','Submit Popup Reminders',0,'Success','2026-11-27 15:01:52','2026-11-27 15:01:52','f041d15c2dcdd5989',NULL,NULL),('71efb81d0892cab9e','Process Webhook Queue',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','0846aa47fb726a67c',NULL,NULL),('735d805ecba40ea8f','Process Job Queue q0',0,'Success','2026-11-27 14:42:52','2026-11-27 14:42:52','c713aa60ce439bc9a',NULL,NULL),('73ab2b4dee8ed2b24','Submit Popup Reminders',0,'Success','2026-11-27 15:03:52','2026-11-27 15:03:52','f041d15c2dcdd5989',NULL,NULL),('73bd402370b685ae3','Process Job Queue q0',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','c713aa60ce439bc9a',NULL,NULL),('74f9b667618e2d41e','Submit Popup Reminders',0,'Success','2026-11-27 14:54:52','2026-11-27 14:54:52','f041d15c2dcdd5989',NULL,NULL),('754643f3837351035','Process Job Queue e0',0,'Success','2026-11-27 14:46:22','2026-11-27 14:46:22','8bddc4d4b51cc5a08',NULL,NULL),('7550fef7d1a5d0aa6','Process Job Queue e0',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','8bddc4d4b51cc5a08',NULL,NULL),('766e3f0e39b600e83','Process Job Queue e0',0,'Success','2026-11-27 14:46:42','2026-11-27 14:46:42','8bddc4d4b51cc5a08',NULL,NULL),('778a2656924a676b7','Submit Popup Reminders',0,'Success','2026-11-27 15:03:32','2026-11-27 15:03:32','f041d15c2dcdd5989',NULL,NULL),('78255a6210d74aa15','Submit Popup Reminders',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','f041d15c2dcdd5989',NULL,NULL),('78e6f91c7d7d6ad66','Process Job Queue q0',0,'Success','2026-11-27 14:58:42','2026-11-27 14:58:42','c713aa60ce439bc9a',NULL,NULL),('79702ad6048a00778','Process Job Queue q0',0,'Success','2026-11-27 14:58:12','2026-11-27 14:58:12','c713aa60ce439bc9a',NULL,NULL),('79b3059a71d82956a','Submit Popup Reminders',0,'Success','2026-11-27 15:00:32','2026-11-27 15:00:32','f041d15c2dcdd5989',NULL,NULL),('7ac512fa67555d65d','Submit Popup Reminders',0,'Success','2026-11-27 14:58:52','2026-11-27 14:58:52','f041d15c2dcdd5989',NULL,NULL),('7aff765f5d3d8c03d','Process Job Queue e0',0,'Success','2026-11-27 14:59:42','2026-11-27 14:59:42','8bddc4d4b51cc5a08',NULL,NULL),('7bfe08769134aa623','Process Job Queue q0',0,'Success','2026-11-27 14:45:22','2026-11-27 14:45:22','c713aa60ce439bc9a',NULL,NULL),('7cbd0e5b42fcdd3ea','Submit Popup Reminders',0,'Success','2026-11-27 14:51:32','2026-11-27 14:51:32','f041d15c2dcdd5989',NULL,NULL),('7e2cb54500dd1d63e','Process Job Queue e0',0,'Success','2026-11-27 14:44:12','2026-11-27 14:44:12','8bddc4d4b51cc5a08',NULL,NULL),('7e37fb1ca5d96c122','Process Job Queue q0',0,'Success','2026-11-27 14:56:42','2026-11-27 14:56:42','c713aa60ce439bc9a',NULL,NULL),('7edc08a5202a9b8e6','Submit Popup Reminders',0,'Success','2026-11-27 14:49:32','2026-11-27 14:49:32','f041d15c2dcdd5989',NULL,NULL),('7f1c6244752d1dd25','Process Job Queue q0',0,'Success','2026-11-27 15:01:32','2026-11-27 15:01:32','c713aa60ce439bc9a',NULL,NULL),('7f5590412f96d28b6','Process Job Queue e0',0,'Success','2026-11-27 14:42:42','2026-11-27 14:42:42','8bddc4d4b51cc5a08',NULL,NULL),('7f9782d9eadc91eb0','Submit Popup Reminders',0,'Success','2026-11-27 14:45:42','2026-11-27 14:45:42','f041d15c2dcdd5989',NULL,NULL),('8106d69387d06a18c','Process Job Queue e0',0,'Success','2026-11-27 14:57:12','2026-11-27 14:57:12','8bddc4d4b51cc5a08',NULL,NULL),('81222dc9fd046b3b1','Submit Popup Reminders',0,'Success','2026-11-27 14:44:22','2026-11-27 14:44:22','f041d15c2dcdd5989',NULL,NULL),('812a2ae383f9e2a0c','Submit Popup Reminders',0,'Success','2026-11-27 15:02:22','2026-11-27 15:02:22','f041d15c2dcdd5989',NULL,NULL),('821b40d85e1889f15','Submit Popup Reminders',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','f041d15c2dcdd5989',NULL,NULL),('8262d8c690aa56d42','Process Job Queue e0',0,'Success','2026-11-27 14:59:22','2026-11-27 14:59:22','8bddc4d4b51cc5a08',NULL,NULL),('827d94ff77a7146af','Process Job Queue q0',0,'Success','2026-11-27 14:42:12','2026-11-27 14:42:12','c713aa60ce439bc9a',NULL,NULL),('82855a7335ab56b11','Process Job Queue e0',0,'Success','2026-11-27 15:01:02','2026-11-27 15:01:02','8bddc4d4b51cc5a08',NULL,NULL),('82d2dab366a144376','Process Job Queue q0',0,'Success','2026-11-27 15:03:12','2026-11-27 15:03:12','c713aa60ce439bc9a',NULL,NULL),('8382cbd6d2b5be754','Process Job Queue e0',0,'Success','2026-11-27 14:45:32','2026-11-27 14:45:32','8bddc4d4b51cc5a08',NULL,NULL),('8456594709f4112fa','Submit Popup Reminders',0,'Success','2026-11-27 15:01:42','2026-11-27 15:01:42','f041d15c2dcdd5989',NULL,NULL),('848d929e6c5c68457','Submit Popup Reminders',0,'Success','2026-11-27 14:43:32','2026-11-27 14:43:32','f041d15c2dcdd5989',NULL,NULL),('84f56cf3fc70a5a67','Process Job Queue e0',0,'Success','2026-11-27 15:00:32','2026-11-27 15:00:32','8bddc4d4b51cc5a08',NULL,NULL),('850f50cd08868d762','Process Job Queue q1',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','edf0905f0c6934887',NULL,NULL),('853b2f68b416c6dfe','Process Job Queue q0',0,'Success','2026-11-27 14:54:22','2026-11-27 14:54:22','c713aa60ce439bc9a',NULL,NULL),('85536e73b01664ce1','Process Job Queue e0',0,'Success','2026-11-27 14:46:12','2026-11-27 14:46:12','8bddc4d4b51cc5a08',NULL,NULL),('857d8cba741cb6e0f','Process Job Queue e0',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','8bddc4d4b51cc5a08',NULL,NULL),('862f2c81a3b3b31bf','Process Job Queue e0',0,'Success','2026-11-27 14:51:32','2026-11-27 14:51:32','8bddc4d4b51cc5a08',NULL,NULL),('87257619f23de8ced','Process Job Queue e0',0,'Success','2026-11-27 14:46:52','2026-11-27 14:46:52','8bddc4d4b51cc5a08',NULL,NULL),('875af7af4927f32f6','Process Job Queue e0',0,'Success','2026-11-27 15:03:12','2026-11-27 15:03:12','8bddc4d4b51cc5a08',NULL,NULL),('879a4ffbbec1604d9','Process Job Queue q0',0,'Success','2026-11-27 15:03:22','2026-11-27 15:03:22','c713aa60ce439bc9a',NULL,NULL),('8835c57e0e5cc4a09','Submit Popup Reminders',0,'Success','2026-11-27 14:56:42','2026-11-27 14:56:42','f041d15c2dcdd5989',NULL,NULL),('88a1f99f51019461e','Process Job Queue q1',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','edf0905f0c6934887',NULL,NULL),('88b62ad99e43475fe','Submit Popup Reminders',0,'Success','2026-11-27 14:54:22','2026-11-27 14:54:22','f041d15c2dcdd5989',NULL,NULL),('89159aaff46d9a372','Process Job Queue e0',0,'Success','2026-11-27 15:03:42','2026-11-27 15:03:42','8bddc4d4b51cc5a08',NULL,NULL),('894492aed235f87b3','Process Job Queue e0',0,'Success','2026-11-27 14:56:32','2026-11-27 14:56:32','8bddc4d4b51cc5a08',NULL,NULL),('895c1b450409d48c1','Process Job Queue e0',0,'Success','2026-11-27 15:02:32','2026-11-27 15:02:32','8bddc4d4b51cc5a08',NULL,NULL),('8a6c0740fb3058c0f','Process Job Queue e0',0,'Success','2026-11-27 14:57:02','2026-11-27 14:57:02','8bddc4d4b51cc5a08',NULL,NULL),('8b52f983ca4a4a827','Process Job Queue q1',0,'Success','2026-11-27 14:59:02','2026-11-27 14:59:02','edf0905f0c6934887',NULL,NULL),('8b98f24e9bc91bdd5','Submit Popup Reminders',0,'Success','2026-11-27 14:46:52','2026-11-27 14:46:52','f041d15c2dcdd5989',NULL,NULL),('8cda2df70acf3eff9','Submit Popup Reminders',0,'Success','2026-11-27 15:03:42','2026-11-27 15:03:42','f041d15c2dcdd5989',NULL,NULL),('8d1c00769c6337754','Process Job Queue e0',0,'Success','2026-11-27 14:54:42','2026-11-27 14:54:42','8bddc4d4b51cc5a08',NULL,NULL),('8d260accf3fc79583','Process Job Queue e0',0,'Success','2026-11-27 14:56:22','2026-11-27 14:56:22','8bddc4d4b51cc5a08',NULL,NULL),('8d3abdb7562594dda','Submit Popup Reminders',0,'Success','2026-11-27 14:46:32','2026-11-27 14:46:32','f041d15c2dcdd5989',NULL,NULL),('8d87abc2a1a3384d7','Process Job Queue e0',0,'Success','2026-11-27 14:43:22','2026-11-27 14:43:22','8bddc4d4b51cc5a08',NULL,NULL),('8e81e3dc89403850f','Process Job Queue e0',0,'Success','2026-11-27 14:59:12','2026-11-27 14:59:12','8bddc4d4b51cc5a08',NULL,NULL),('8e81eeb6ffe2e6ac9','Submit Popup Reminders',0,'Success','2026-11-27 14:58:22','2026-11-27 14:58:22','f041d15c2dcdd5989',NULL,NULL),('8e8b9a7dd47ab0e24','Process Job Queue q0',0,'Success','2026-11-27 14:59:02','2026-11-27 14:59:02','c713aa60ce439bc9a',NULL,NULL),('8e91d6ef5b1a631e2','Submit Popup Reminders',0,'Success','2026-11-27 15:03:22','2026-11-27 15:03:22','f041d15c2dcdd5989',NULL,NULL),('8f4e0ad435860b8a2','Process Job Queue e0',0,'Success','2026-11-27 14:55:12','2026-11-27 14:55:12','8bddc4d4b51cc5a08',NULL,NULL),('8f67d53f8cbf3564c','Process Job Queue e0',0,'Success','2026-11-27 14:45:42','2026-11-27 14:45:42','8bddc4d4b51cc5a08',NULL,NULL),('8fc1e66c2367a86a5','Process Job Queue q0',0,'Success','2026-11-27 14:47:52','2026-11-27 14:47:52','c713aa60ce439bc9a',NULL,NULL),('8ff48d25a022856c5','Process Job Queue e0',0,'Success','2026-11-27 15:02:12','2026-11-27 15:02:12','8bddc4d4b51cc5a08',NULL,NULL),('9018cb36fae450d16','Send Email Notifications',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','8aca52b0146c0a7ef',NULL,NULL),('903304192531229f4','Send Email Reminders',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','6f166aa21c3a77268',NULL,NULL),('903d41e446a2afe7f','Submit Popup Reminders',0,'Success','2026-11-27 14:48:32','2026-11-27 14:48:32','f041d15c2dcdd5989',NULL,NULL),('9063869de28fa4122','Submit Popup Reminders',0,'Success','2026-11-27 14:55:52','2026-11-27 14:55:52','f041d15c2dcdd5989',NULL,NULL),('90966c504658743e3','Process Job Queue q0',0,'Success','2026-11-27 14:50:12','2026-11-27 14:50:12','c713aa60ce439bc9a',NULL,NULL),('91beed124109da2b4','Process Job Queue q0',0,'Success','2026-11-27 14:57:32','2026-11-27 14:57:32','c713aa60ce439bc9a',NULL,NULL),('924324500444a4099','Process Job Queue e0',0,'Success','2026-11-27 15:00:52','2026-11-27 15:00:52','8bddc4d4b51cc5a08',NULL,NULL),('9331c0d3b13a5db5b','Submit Popup Reminders',0,'Success','2026-11-27 14:52:32','2026-11-27 14:52:32','f041d15c2dcdd5989',NULL,NULL),('9392ef5cd007df188','Submit Popup Reminders',0,'Success','2026-11-27 14:42:22','2026-11-27 14:42:22','f041d15c2dcdd5989',NULL,NULL),('95c924dcfe07298da','Process Job Queue e0',0,'Success','2026-11-27 14:49:02','2026-11-27 14:49:02','8bddc4d4b51cc5a08',NULL,NULL),('95cf445a4ef221acf','Submit Popup Reminders',0,'Success','2026-11-27 15:02:52','2026-11-27 15:02:52','f041d15c2dcdd5989',NULL,NULL),('95ed83ba5b46e356a','Auth Token Control',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','582eb22e3dbe1903c',NULL,NULL),('963fe9505ff699a18','Submit Popup Reminders',0,'Success','2026-11-27 14:43:22','2026-11-27 14:43:22','f041d15c2dcdd5989',NULL,NULL),('984e3af4b9b3d1424','Submit Popup Reminders',0,'Success','2026-11-27 14:47:32','2026-11-27 14:47:32','f041d15c2dcdd5989',NULL,NULL),('989760b73341cc3a3','Process Job Queue e0',0,'Success','2026-11-27 15:01:12','2026-11-27 15:01:12','8bddc4d4b51cc5a08',NULL,NULL),('98dce98899fa5ccf9','Process Job Queue q0',0,'Success','2026-11-27 14:43:42','2026-11-27 14:43:42','c713aa60ce439bc9a',NULL,NULL),('999feae0c76c537a5','Process Job Queue q0',0,'Success','2026-11-27 14:42:22','2026-11-27 14:42:22','c713aa60ce439bc9a',NULL,NULL),('99c731b3aa60b74e4','Process Job Queue q0',0,'Success','2026-11-27 14:54:12','2026-11-27 14:54:12','c713aa60ce439bc9a',NULL,NULL),('99fdb1a08e27ec77f','Process Job Queue e0',0,'Success','2026-11-27 14:55:32','2026-11-27 14:55:32','8bddc4d4b51cc5a08',NULL,NULL),('9a9941f6a6c883cc8','Submit Popup Reminders',0,'Success','2026-11-27 15:00:42','2026-11-27 15:00:42','f041d15c2dcdd5989',NULL,NULL),('9b01738b11e30985e','Submit Popup Reminders',0,'Success','2026-11-27 14:50:12','2026-11-27 14:50:12','f041d15c2dcdd5989',NULL,NULL),('9b4719822478ca63b','Process Job Queue q0',0,'Success','2026-11-27 15:02:12','2026-11-27 15:02:12','c713aa60ce439bc9a',NULL,NULL),('9ecbccc0c95763e67','Process Job Queue q0',0,'Success','2026-11-27 14:44:32','2026-11-27 14:44:32','c713aa60ce439bc9a',NULL,NULL),('9f8586873e82c0cbf','Process Job Queue e0',0,'Success','2026-11-27 14:55:42','2026-11-27 14:55:42','8bddc4d4b51cc5a08',NULL,NULL),('9f98fbc2cded7ae09','Process Job Queue q0',0,'Success','2026-11-27 15:02:52','2026-11-27 15:02:52','c713aa60ce439bc9a',NULL,NULL),('a03ab52c7b7b97515','Process Job Queue e0',0,'Success','2026-11-27 14:55:52','2026-11-27 14:55:52','8bddc4d4b51cc5a08',NULL,NULL),('a1045b3e3ea3ea2a0','Process Job Queue q0',0,'Success','2026-11-27 14:46:12','2026-11-27 14:46:12','c713aa60ce439bc9a',NULL,NULL),('a11d2c8ba211208c2','Process Job Queue q0',0,'Success','2026-11-27 14:50:32','2026-11-27 14:50:32','c713aa60ce439bc9a',NULL,NULL),('a16d5ea0a0b2e6875','Submit Popup Reminders',0,'Success','2026-11-27 15:00:22','2026-11-27 15:00:22','f041d15c2dcdd5989',NULL,NULL),('a1a4b358ea5dde0d7','Process Job Queue e0',0,'Success','2026-11-27 14:52:22','2026-11-27 14:52:22','8bddc4d4b51cc5a08',NULL,NULL),('a251ebc158bbd909d','Submit Popup Reminders',0,'Success','2026-11-27 14:53:52','2026-11-27 14:53:52','f041d15c2dcdd5989',NULL,NULL),('a3c8cca40dfe8de4b','Submit Popup Reminders',0,'Success','2026-11-27 14:47:12','2026-11-27 14:47:12','f041d15c2dcdd5989',NULL,NULL),('a3cb37837611ad8c1','Process Job Queue q0',0,'Success','2026-11-27 14:42:42','2026-11-27 14:42:42','c713aa60ce439bc9a',NULL,NULL),('a42aa82761f067366','Submit Popup Reminders',0,'Success','2026-11-27 14:43:02','2026-11-27 14:43:02','f041d15c2dcdd5989',NULL,NULL),('a498d1fd37827215a','Process Job Queue q0',0,'Success','2026-11-27 15:00:12','2026-11-27 15:00:12','c713aa60ce439bc9a',NULL,NULL),('a4bf0d44a91bd6610','Process Job Queue e0',0,'Success','2026-11-27 14:57:22','2026-11-27 14:57:22','8bddc4d4b51cc5a08',NULL,NULL),('a521cd7f0492541d4','Process Job Queue e0',0,'Success','2026-11-27 14:45:02','2026-11-27 14:45:02','8bddc4d4b51cc5a08',NULL,NULL),('a5452078606d65e03','Submit Popup Reminders',0,'Success','2026-11-27 14:43:52','2026-11-27 14:43:52','f041d15c2dcdd5989',NULL,NULL),('a56df087511ecc9b8','Process Job Queue q0',0,'Success','2026-11-27 14:59:42','2026-11-27 14:59:42','c713aa60ce439bc9a',NULL,NULL),('a571895041e26045e','Process Job Queue e0',0,'Success','2026-11-27 14:45:52','2026-11-27 14:45:52','8bddc4d4b51cc5a08',NULL,NULL),('a67aa756877d465bf','Process Job Queue q0',0,'Success','2026-11-27 15:00:22','2026-11-27 15:00:22','c713aa60ce439bc9a',NULL,NULL),('a79b64f4f0ed1efe4','Process Job Queue e0',0,'Success','2026-11-27 14:42:12','2026-11-27 14:42:12','8bddc4d4b51cc5a08',NULL,NULL),('aa09a32f0e6d6eae4','Process Job Queue q0',0,'Success','2026-11-27 14:48:22','2026-11-27 14:48:22','c713aa60ce439bc9a',NULL,NULL),('aaef21e8ccac7b033','Submit Popup Reminders',0,'Success','2026-11-27 15:00:12','2026-11-27 15:00:12','f041d15c2dcdd5989',NULL,NULL),('ab8b4de6b09596e5a','Process Job Queue e0',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','8bddc4d4b51cc5a08',NULL,NULL),('ab9233b87012e7f8c','Submit Popup Reminders',0,'Success','2026-11-27 14:47:02','2026-11-27 14:47:02','f041d15c2dcdd5989',NULL,NULL),('aba1eadb48b90e585','Process Job Queue e0',0,'Success','2026-11-27 14:53:42','2026-11-27 14:53:42','8bddc4d4b51cc5a08',NULL,NULL),('abdbe7464d59ad6d4','Submit Popup Reminders',0,'Success','2026-11-27 14:58:12','2026-11-27 14:58:12','f041d15c2dcdd5989',NULL,NULL),('abe2090472e700a4f','Auth Token Control',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','582eb22e3dbe1903c',NULL,NULL),('ada94837bfefdb003','Process Job Queue e0',0,'Success','2026-11-27 14:58:32','2026-11-27 14:58:32','8bddc4d4b51cc5a08',NULL,NULL),('ae7320251d965dec2','Process Job Queue e0',0,'Success','2026-11-27 14:48:42','2026-11-27 14:48:42','8bddc4d4b51cc5a08',NULL,NULL),('aea24ea21b0c90256','Submit Popup Reminders',0,'Success','2026-11-27 14:49:12','2026-11-27 14:49:12','f041d15c2dcdd5989',NULL,NULL),('aef63f2ad872f0390','Process Job Queue e0',0,'Success','2026-11-27 14:58:52','2026-11-27 14:58:52','8bddc4d4b51cc5a08',NULL,NULL),('af3a112f39db019a1','Auth Token Control',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','582eb22e3dbe1903c',NULL,NULL),('af4a3439923eede19','Process Job Queue e0',0,'Success','2026-11-27 14:53:22','2026-11-27 14:53:22','8bddc4d4b51cc5a08',NULL,NULL),('b00e2c7fb623c6ac2','Process Job Queue q0',0,'Success','2026-11-27 14:44:12','2026-11-27 14:44:12','c713aa60ce439bc9a',NULL,NULL),('b056273f5e946430c','Submit Popup Reminders',0,'Success','2026-11-27 14:59:22','2026-11-27 14:59:22','f041d15c2dcdd5989',NULL,NULL),('b088b3bdf5857cc5c','Submit Popup Reminders',0,'Success','2026-11-27 14:57:22','2026-11-27 14:57:22','f041d15c2dcdd5989',NULL,NULL),('b19675d79674b8662','Process Job Queue e0',0,'Success','2026-11-27 14:54:22','2026-11-27 14:54:22','8bddc4d4b51cc5a08',NULL,NULL),('b2eca569ec9e7d272','Process Job Queue q1',0,'Success','2026-11-27 14:55:02','2026-11-27 14:55:02','edf0905f0c6934887',NULL,NULL),('b5e5a816bf1548cbb','Process Job Queue q0',0,'Success','2026-11-27 14:49:02','2026-11-27 14:49:02','c713aa60ce439bc9a',NULL,NULL),('b5f3e126768eaf066','Submit Popup Reminders',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','f041d15c2dcdd5989',NULL,NULL),('b60416383dd7c22b8','Submit Popup Reminders',0,'Success','2026-11-27 14:42:52','2026-11-27 14:42:52','f041d15c2dcdd5989',NULL,NULL),('b60dbbb65bedfa47e','Submit Popup Reminders',0,'Success','2026-11-27 14:56:22','2026-11-27 14:56:22','f041d15c2dcdd5989',NULL,NULL),('b627496217d92203a','Process Job Queue q0',0,'Success','2026-11-27 14:52:22','2026-11-27 14:52:22','c713aa60ce439bc9a',NULL,NULL),('b780f50e2351891f3','Submit Popup Reminders',0,'Success','2026-11-27 14:51:42','2026-11-27 14:51:42','f041d15c2dcdd5989',NULL,NULL),('b7d77f56a98101c66','Process Job Queue e0',0,'Success','2026-11-27 14:52:52','2026-11-27 14:52:52','8bddc4d4b51cc5a08',NULL,NULL),('b80a6aa6f93a260c8','Process Job Queue e0',0,'Success','2026-11-27 15:01:52','2026-11-27 15:01:52','8bddc4d4b51cc5a08',NULL,NULL),('b89a42016381e9421','Process Job Queue q0',0,'Success','2026-11-27 14:45:32','2026-11-27 14:45:32','c713aa60ce439bc9a',NULL,NULL),('b9741ccdc3d67ee37','Send Email Notifications',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','8aca52b0146c0a7ef',NULL,NULL),('ba471dfb9f26635cb','Process Job Queue q0',0,'Success','2026-11-27 14:56:32','2026-11-27 14:56:32','c713aa60ce439bc9a',NULL,NULL),('ba74ce6366ce7fc84','Process Job Queue q0',0,'Success','2026-11-27 14:47:22','2026-11-27 14:47:22','c713aa60ce439bc9a',NULL,NULL),('bb18e031d77ec71c7','Submit Popup Reminders',0,'Success','2026-11-27 14:51:12','2026-11-27 14:51:12','f041d15c2dcdd5989',NULL,NULL),('bb2a0d3d8ac656304','Submit Popup Reminders',0,'Success','2026-11-27 14:56:52','2026-11-27 14:56:52','f041d15c2dcdd5989',NULL,NULL),('bba0beccb708a9acc','Process Job Queue q0',0,'Success','2026-11-27 14:56:22','2026-11-27 14:56:22','c713aa60ce439bc9a',NULL,NULL),('bc13da83dc6e36c94','Process Job Queue q0',0,'Success','2026-11-27 14:59:32','2026-11-27 14:59:32','c713aa60ce439bc9a',NULL,NULL),('bc3e77c13f2f1dbaa','Submit Popup Reminders',0,'Success','2026-11-27 14:42:32','2026-11-27 14:42:32','f041d15c2dcdd5989',NULL,NULL),('bcb623e2d17c4b3b3','Process Job Queue q0',0,'Success','2026-11-27 14:50:22','2026-11-27 14:50:22','c713aa60ce439bc9a',NULL,NULL),('bdc66f8fdfe51b96d','Process Job Queue q0',0,'Success','2026-11-27 15:02:32','2026-11-27 15:02:32','c713aa60ce439bc9a',NULL,NULL),('bde6609d43b58142c','Submit Popup Reminders',0,'Success','2026-11-27 14:55:12','2026-11-27 14:55:12','f041d15c2dcdd5989',NULL,NULL),('be4bf9e52d09d25ea','Submit Popup Reminders',0,'Success','2026-11-27 14:45:32','2026-11-27 14:45:32','f041d15c2dcdd5989',NULL,NULL),('bec87c48efa23c961','Process Job Queue q0',0,'Success','2026-11-27 14:59:52','2026-11-27 14:59:52','c713aa60ce439bc9a',NULL,NULL),('bf1d8f643b148525d','Process Job Queue e0',0,'Success','2026-11-27 14:58:22','2026-11-27 14:58:22','8bddc4d4b51cc5a08',NULL,NULL),('bf51cbe5aa89ba2b0','Process Job Queue e0',0,'Success','2026-11-27 14:50:22','2026-11-27 14:50:22','8bddc4d4b51cc5a08',NULL,NULL),('bf75d6e2fc67518fb','Submit Popup Reminders',0,'Success','2026-11-27 14:59:42','2026-11-27 14:59:42','f041d15c2dcdd5989',NULL,NULL),('bf931c6a1ff1ba61e','Submit Popup Reminders',0,'Success','2026-11-27 14:57:02','2026-11-27 14:57:02','f041d15c2dcdd5989',NULL,NULL),('c0346ce42468fc0a1','Submit Popup Reminders',0,'Success','2026-11-27 14:58:02','2026-11-27 14:58:02','f041d15c2dcdd5989',NULL,NULL),('c121f7ddc3476004d','Submit Popup Reminders',0,'Success','2026-11-27 14:57:42','2026-11-27 14:57:42','f041d15c2dcdd5989',NULL,NULL),('c159c1ec0144e1dbb','Process Job Queue q0',0,'Success','2026-11-27 14:47:12','2026-11-27 14:47:12','c713aa60ce439bc9a',NULL,NULL),('c1ed2df0f9c71d599','Process Job Queue q0',0,'Success','2026-11-27 14:57:42','2026-11-27 14:57:42','c713aa60ce439bc9a',NULL,NULL),('c23efcc47c935ed90','Process Job Queue e0',0,'Success','2026-11-27 14:49:12','2026-11-27 14:49:12','8bddc4d4b51cc5a08',NULL,NULL),('c2cb6f1312526a504','Process Job Queue q0',0,'Success','2026-11-27 14:54:52','2026-11-27 14:54:52','c713aa60ce439bc9a',NULL,NULL),('c35212d86b140c797','Submit Popup Reminders',0,'Success','2026-11-27 14:51:02','2026-11-27 14:51:02','f041d15c2dcdd5989',NULL,NULL),('c38b26732868721b9','Process Job Queue e0',0,'Success','2026-11-27 15:03:32','2026-11-27 15:03:32','8bddc4d4b51cc5a08',NULL,NULL),('c401edd2d3a678575','Process Job Queue e0',0,'Success','2026-11-27 15:01:32','2026-11-27 15:01:32','8bddc4d4b51cc5a08',NULL,NULL),('c47dec979ba370be4','Process Job Queue q0',0,'Success','2026-11-27 14:51:32','2026-11-27 14:51:32','c713aa60ce439bc9a',NULL,NULL),('c4e104dab7eea37ec','Process Job Queue e0',0,'Success','2026-11-27 14:45:12','2026-11-27 14:45:12','8bddc4d4b51cc5a08',NULL,NULL),('c55b8c2615e44b755','Process Job Queue q1',0,'Success','2026-11-27 14:51:02','2026-11-27 14:51:02','edf0905f0c6934887',NULL,NULL),('c6499875c9940cfbd','Process Job Queue q1',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','edf0905f0c6934887',NULL,NULL),('c68111e2ebede6627','Process Job Queue q0',0,'Success','2026-11-27 14:55:32','2026-11-27 14:55:32','c713aa60ce439bc9a',NULL,NULL),('c6f01f4eb04870c9f','Submit Popup Reminders',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','f041d15c2dcdd5989',NULL,NULL),('c6ffa40a464f15f04','Process Job Queue e0',0,'Success','2026-11-27 14:43:02','2026-11-27 14:43:02','8bddc4d4b51cc5a08',NULL,NULL),('ca61c54ab614c9940','Process Job Queue e0',0,'Success','2026-11-27 14:53:12','2026-11-27 14:53:12','8bddc4d4b51cc5a08',NULL,NULL),('caa6f8c3959364933','Submit Popup Reminders',0,'Success','2026-11-27 14:49:42','2026-11-27 14:49:42','f041d15c2dcdd5989',NULL,NULL),('cb764c27ab0d5e94c','Submit Popup Reminders',0,'Success','2026-11-27 14:56:32','2026-11-27 14:56:32','f041d15c2dcdd5989',NULL,NULL),('cdc3344b1b3161407','Process Job Queue e0',0,'Success','2026-11-27 14:48:32','2026-11-27 14:48:32','8bddc4d4b51cc5a08',NULL,NULL),('cde507b184e3a9db9','Submit Popup Reminders',0,'Success','2026-11-27 14:44:52','2026-11-27 14:44:52','f041d15c2dcdd5989',NULL,NULL),('cee78a7dd44735481','Process Job Queue e0',0,'Success','2026-11-27 14:49:52','2026-11-27 14:49:52','8bddc4d4b51cc5a08',NULL,NULL),('ceeca63083cd51eb1','Process Job Queue q0',0,'Success','2026-11-27 14:53:02','2026-11-27 14:53:02','c713aa60ce439bc9a',NULL,NULL),('cf579f11e8d3ee796','Process Job Queue q0',0,'Success','2026-11-27 14:53:42','2026-11-27 14:53:42','c713aa60ce439bc9a',NULL,NULL),('cfd3a9408d996a8cd','Process Job Queue e0',0,'Success','2026-11-27 14:44:52','2026-11-27 14:44:52','8bddc4d4b51cc5a08',NULL,NULL),('cfda9950af3ebcf07','Process Job Queue q0',0,'Success','2026-11-27 14:59:12','2026-11-27 14:59:12','c713aa60ce439bc9a',NULL,NULL),('d00915a274e8568fa','Process Job Queue e0',0,'Success','2026-11-27 14:52:12','2026-11-27 14:52:12','8bddc4d4b51cc5a08',NULL,NULL),('d01b4d7d5a5989f2e','Process Job Queue q0',0,'Success','2026-11-27 15:02:22','2026-11-27 15:02:22','c713aa60ce439bc9a',NULL,NULL),('d02df3c4f97848af9','Process Job Queue e0',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','8bddc4d4b51cc5a08',NULL,NULL),('d0d7f5c85c13d90b8','Process Job Queue q0',0,'Success','2026-11-27 15:01:22','2026-11-27 15:01:22','c713aa60ce439bc9a',NULL,NULL),('d14640d2fe9538661','Submit Popup Reminders',0,'Success','2026-11-27 14:53:02','2026-11-27 14:53:02','f041d15c2dcdd5989',NULL,NULL),('d1c1c6807235e908b','Process Webhook Queue',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','0846aa47fb726a67c',NULL,NULL),('d22fe0d4362c19815','Process Job Queue e0',0,'Success','2026-11-27 15:00:42','2026-11-27 15:00:42','8bddc4d4b51cc5a08',NULL,NULL),('d3081061ddaa99702','Process Job Queue e0',0,'Success','2026-11-27 14:50:42','2026-11-27 14:50:42','8bddc4d4b51cc5a08',NULL,NULL),('d33d2bbf29bdfcdf3','Submit Popup Reminders',0,'Success','2026-11-27 14:52:12','2026-11-27 14:52:12','f041d15c2dcdd5989',NULL,NULL),('d35d60d4f1b50abf9','Process Job Queue e0',0,'Success','2026-11-27 14:51:52','2026-11-27 14:51:52','8bddc4d4b51cc5a08',NULL,NULL),('d37059e9459a8df5c','Process Job Queue e0',0,'Success','2026-11-27 14:56:12','2026-11-27 14:56:12','8bddc4d4b51cc5a08',NULL,NULL),('d3a92e2b916f87706','Process Job Queue q0',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','c713aa60ce439bc9a',NULL,NULL),('d47205b2b63396044','Send Email Notifications',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','8aca52b0146c0a7ef',NULL,NULL),('d47cbd5e4b7e12c27','Process Job Queue e0',0,'Success','2026-11-27 14:43:52','2026-11-27 14:43:52','8bddc4d4b51cc5a08',NULL,NULL),('d48917f6c5d0c1844','Submit Popup Reminders',0,'Success','2026-11-27 14:55:02','2026-11-27 14:55:02','f041d15c2dcdd5989',NULL,NULL),('d4e7bd6e47dc3b6f7','Send Email Notifications',0,'Success','2026-11-27 14:56:02','2026-11-27 14:56:02','8aca52b0146c0a7ef',NULL,NULL),('d509c59b813cc9c78','Submit Popup Reminders',0,'Success','2026-11-27 14:47:22','2026-11-27 14:47:22','f041d15c2dcdd5989',NULL,NULL),('d54334726e5513746','Process Job Queue q0',0,'Success','2026-11-27 14:44:52','2026-11-27 14:44:52','c713aa60ce439bc9a',NULL,NULL),('d58fb591a4fb0c959','Process Job Queue e0',0,'Success','2026-11-27 14:58:12','2026-11-27 14:58:12','8bddc4d4b51cc5a08',NULL,NULL),('d5ca5b1048f97a3b3','Process Job Queue e0',0,'Success','2026-11-27 14:56:42','2026-11-27 14:56:42','8bddc4d4b51cc5a08',NULL,NULL),('d600862371f8f9037','Process Job Queue q0',0,'Success','2026-11-27 15:02:42','2026-11-27 15:02:42','c713aa60ce439bc9a',NULL,NULL),('d64806fb5e9e33856','Process Job Queue q0',0,'Success','2026-11-27 15:00:32','2026-11-27 15:00:32','c713aa60ce439bc9a',NULL,NULL),('d7654cedc26bf54f9','Submit Popup Reminders',0,'Success','2026-11-27 14:44:12','2026-11-27 14:44:12','f041d15c2dcdd5989',NULL,NULL),('d80e5fb9544a8247f','Process Job Queue e0',0,'Success','2026-11-27 14:53:32','2026-11-27 14:53:32','8bddc4d4b51cc5a08',NULL,NULL),('d81991e28f2f8d9b3','Process Job Queue q0',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','c713aa60ce439bc9a',NULL,NULL),('d840f1ea748fd69bf','Process Job Queue q0',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','c713aa60ce439bc9a',NULL,NULL),('d896ea1ae25ac952f','Process Job Queue e0',0,'Success','2026-11-27 14:47:12','2026-11-27 14:47:12','8bddc4d4b51cc5a08',NULL,NULL),('da206e82e016a8bc0','Process Webhook Queue',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','0846aa47fb726a67c',NULL,NULL),('db3fafa7fac04f283','Process Job Queue q0',0,'Success','2026-11-27 14:49:32','2026-11-27 14:49:32','c713aa60ce439bc9a',NULL,NULL),('db6dd0c69156b2cb4','Process Job Queue e0',0,'Success','2026-11-27 14:48:02','2026-11-27 14:48:02','8bddc4d4b51cc5a08',NULL,NULL),('db75431e4a2ba2917','Send Email Notifications',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','8aca52b0146c0a7ef',NULL,NULL),('dbfb84db8309ac004','Process Job Queue q0',0,'Success','2026-11-27 14:51:12','2026-11-27 14:51:12','c713aa60ce439bc9a',NULL,NULL),('dc4943b4461954fff','Process Job Queue q0',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','c713aa60ce439bc9a',NULL,NULL),('de04b6f9393a435cd','Process Job Queue q0',0,'Success','2026-11-27 14:46:22','2026-11-27 14:46:22','c713aa60ce439bc9a',NULL,NULL),('dea445ef20c472862','Process Job Queue q0',0,'Success','2026-11-27 14:52:52','2026-11-27 14:52:52','c713aa60ce439bc9a',NULL,NULL),('df4f74e3427444ca1','Submit Popup Reminders',0,'Success','2026-11-27 15:01:02','2026-11-27 15:01:02','f041d15c2dcdd5989',NULL,NULL),('dfc74024dfa59edf3','Submit Popup Reminders',0,'Success','2026-11-27 14:46:12','2026-11-27 14:46:12','f041d15c2dcdd5989',NULL,NULL),('dfeb1e37df3bdf64c','Process Job Queue q0',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','c713aa60ce439bc9a',NULL,NULL),('e02fc1ef8ebc453c9','Process Job Queue e0',0,'Success','2026-11-27 14:54:12','2026-11-27 14:54:12','8bddc4d4b51cc5a08',NULL,NULL),('e06eeb3e38f03a1ec','Process Job Queue q0',0,'Success','2026-11-27 14:46:42','2026-11-27 14:46:42','c713aa60ce439bc9a',NULL,NULL),('e08b98acb27e63fdc','Process Job Queue q0',0,'Success','2026-11-27 14:48:32','2026-11-27 14:48:32','c713aa60ce439bc9a',NULL,NULL),('e161c4896d732c494','Submit Popup Reminders',0,'Success','2026-11-27 14:57:32','2026-11-27 14:57:32','f041d15c2dcdd5989',NULL,NULL),('e1aff0ad2071cbbf7','Process Job Queue q1',0,'Success','2026-11-27 14:57:02','2026-11-27 14:57:02','edf0905f0c6934887',NULL,NULL),('e2df9707a71ccf9c3','Submit Popup Reminders',0,'Success','2026-11-27 14:45:22','2026-11-27 14:45:22','f041d15c2dcdd5989',NULL,NULL),('e3259ecd2ac8e4a24','Submit Popup Reminders',0,'Success','2026-11-27 14:46:42','2026-11-27 14:46:42','f041d15c2dcdd5989',NULL,NULL),('e37afadd7d9bca96d','Process Job Queue q0',0,'Success','2026-11-27 15:03:02','2026-11-27 15:03:02','c713aa60ce439bc9a',NULL,NULL),('e448371061cd5f493','Process Job Queue q0',0,'Success','2026-11-27 15:00:52','2026-11-27 15:00:52','c713aa60ce439bc9a',NULL,NULL),('e4e343d610f88a017','Submit Popup Reminders',0,'Success','2026-11-27 14:42:02','2026-11-27 14:42:02','f041d15c2dcdd5989',NULL,NULL),('e5820c37e183d4841','Send Email Notifications',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','8aca52b0146c0a7ef',NULL,NULL),('e6490ed6b4a50a21f','Submit Popup Reminders',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','f041d15c2dcdd5989',NULL,NULL),('e6a87222baa837ad2','Process Job Queue q0',0,'Success','2026-11-27 14:58:32','2026-11-27 14:58:32','c713aa60ce439bc9a',NULL,NULL),('e6b5d6412d83d84e6','Process Job Queue q0',0,'Success','2026-11-27 14:58:52','2026-11-27 14:58:52','c713aa60ce439bc9a',NULL,NULL),('e6d5d3359291502af','Process Job Queue e0',0,'Success','2026-11-27 14:57:32','2026-11-27 14:57:32','8bddc4d4b51cc5a08',NULL,NULL),('e789febb4aea3a321','Process Job Queue q0',0,'Success','2026-11-27 14:43:02','2026-11-27 14:43:02','c713aa60ce439bc9a',NULL,NULL),('e93c3525403635846','Process Job Queue q1',0,'Success','2026-11-27 14:45:02','2026-11-27 14:45:02','edf0905f0c6934887',NULL,NULL),('e976a29c44449a7c1','Process Job Queue q0',0,'Success','2026-11-27 14:49:42','2026-11-27 14:49:42','c713aa60ce439bc9a',NULL,NULL),('ea78e9e8dfef75e93','Submit Popup Reminders',0,'Success','2026-11-27 14:50:52','2026-11-27 14:50:52','f041d15c2dcdd5989',NULL,NULL),('ea8d634238c67d270','Process Job Queue q0',0,'Success','2026-11-27 15:01:42','2026-11-27 15:01:42','c713aa60ce439bc9a',NULL,NULL),('ebf35453ad33052cf','Process Job Queue q0',0,'Success','2026-11-27 14:57:12','2026-11-27 14:57:12','c713aa60ce439bc9a',NULL,NULL),('ed75d2fe8527aaee0','Process Job Queue e0',0,'Success','2026-11-27 14:47:22','2026-11-27 14:47:22','8bddc4d4b51cc5a08',NULL,NULL),('edc81f191e2f08a95','Submit Popup Reminders',0,'Success','2026-11-27 14:43:12','2026-11-27 14:43:12','f041d15c2dcdd5989',NULL,NULL),('edd59558cc49e749a','Process Job Queue q0',0,'Success','2026-11-27 14:46:02','2026-11-27 14:46:02','c713aa60ce439bc9a',NULL,NULL),('eea9f331a601d6655','Process Job Queue e0',0,'Success','2026-11-27 14:50:52','2026-11-27 14:50:52','8bddc4d4b51cc5a08',NULL,NULL),('eebc8c7958e912d86','Submit Popup Reminders',0,'Success','2026-11-27 14:53:42','2026-11-27 14:53:42','f041d15c2dcdd5989',NULL,NULL),('f0438e7adaed64a7e','Process Job Queue q0',0,'Success','2026-11-27 14:56:12','2026-11-27 14:56:12','c713aa60ce439bc9a',NULL,NULL),('f1b223501ab37b6da','Send Email Reminders',0,'Success','2026-11-27 15:00:02','2026-11-27 15:00:02','6f166aa21c3a77268',NULL,NULL),('f263c74c3c607d292','Process Job Queue q1',0,'Success','2026-11-27 14:43:02','2026-11-27 14:43:02','edf0905f0c6934887',NULL,NULL),('f2eb513302d9258a3','Process Job Queue e0',0,'Success','2026-11-27 14:45:22','2026-11-27 14:45:22','8bddc4d4b51cc5a08',NULL,NULL),('f2f4731c5853da7ee','Process Job Queue q0',0,'Success','2026-11-27 14:52:42','2026-11-27 14:52:42','c713aa60ce439bc9a',NULL,NULL),('f313a9f992f0086ea','Process Job Queue e0',0,'Success','2026-11-27 14:53:02','2026-11-27 14:53:02','8bddc4d4b51cc5a08',NULL,NULL),('f3a0ca6cf68ecb2a6','Submit Popup Reminders',0,'Success','2026-11-27 14:49:02','2026-11-27 14:49:02','f041d15c2dcdd5989',NULL,NULL),('f3eb20bb6daccc7df','Process Job Queue q0',0,'Success','2026-11-27 14:54:02','2026-11-27 14:54:02','c713aa60ce439bc9a',NULL,NULL),('f49fe6177fa63a1e5','Submit Popup Reminders',0,'Success','2026-11-27 14:59:52','2026-11-27 14:59:52','f041d15c2dcdd5989',NULL,NULL),('f4d9954d8747176b5','Process Job Queue e0',0,'Success','2026-11-27 14:43:42','2026-11-27 14:43:42','8bddc4d4b51cc5a08',NULL,NULL),('f51b0dc211f058e4b','Process Job Queue q0',0,'Success','2026-11-27 14:46:52','2026-11-27 14:46:52','c713aa60ce439bc9a',NULL,NULL),('f549636a3c309dba2','Process Job Queue q0',0,'Success','2026-11-27 14:43:22','2026-11-27 14:43:22','c713aa60ce439bc9a',NULL,NULL),('f55552bcc5c0d1235','Process Job Queue q0',0,'Success','2026-11-27 14:58:22','2026-11-27 14:58:22','c713aa60ce439bc9a',NULL,NULL),('f60c0b458fffd9f4e','Process Job Queue q1',0,'Success','2026-11-27 14:47:02','2026-11-27 14:47:02','edf0905f0c6934887',NULL,NULL),('f6bd4ef2f2ce1965e','Submit Popup Reminders',0,'Success','2026-11-27 14:48:52','2026-11-27 14:48:52','f041d15c2dcdd5989',NULL,NULL),('f81214c768631028d','Send Scheduled Emails',0,'Success','2026-11-27 14:50:02','2026-11-27 14:50:02','c302763d9bc98ae0c',NULL,NULL),('f8577882670826a9f','Send Email Notifications',0,'Success','2026-11-27 14:44:02','2026-11-27 14:44:02','8aca52b0146c0a7ef',NULL,NULL),('f85ef6f33b5af151c','Send Email Notifications',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','8aca52b0146c0a7ef',NULL,NULL),('f8cbae69a1043a836','Submit Popup Reminders',0,'Success','2026-11-27 14:50:32','2026-11-27 14:50:32','f041d15c2dcdd5989',NULL,NULL),('f8cce9669d1f500e1','Process Job Queue q0',0,'Success','2026-11-27 14:49:12','2026-11-27 14:49:12','c713aa60ce439bc9a',NULL,NULL),('f9f19fe6b17edeec2','Process Job Queue q0',0,'Success','2026-11-27 14:42:32','2026-11-27 14:42:32','c713aa60ce439bc9a',NULL,NULL),('fa91a90ffed4f1aca','Process Job Queue e0',0,'Success','2026-11-27 14:48:12','2026-11-27 14:48:12','8bddc4d4b51cc5a08',NULL,NULL),('faee6f218a4c03446','Process Job Queue e0',0,'Success','2026-11-27 14:51:12','2026-11-27 14:51:12','8bddc4d4b51cc5a08',NULL,NULL),('faffae3ce316fb4aa','Submit Popup Reminders',0,'Success','2026-11-27 14:55:22','2026-11-27 14:55:22','f041d15c2dcdd5989',NULL,NULL),('fb3b9957a2674d5b3','Submit Popup Reminders',0,'Success','2026-11-27 14:55:42','2026-11-27 14:55:42','f041d15c2dcdd5989',NULL,NULL),('fb5e776b0dec41027','Process Job Queue e0',0,'Success','2026-11-27 15:03:22','2026-11-27 15:03:22','8bddc4d4b51cc5a08',NULL,NULL),('fb8417d6414562139','Process Job Queue e0',0,'Success','2026-11-27 14:59:52','2026-11-27 14:59:52','8bddc4d4b51cc5a08',NULL,NULL),('fbc4f06538f738cca','Process Job Queue e0',0,'Success','2026-11-27 14:57:52','2026-11-27 14:57:52','8bddc4d4b51cc5a08',NULL,NULL),('fd0a02328225922c2','Process Job Queue e0',0,'Success','2026-11-27 14:49:42','2026-11-27 14:49:42','8bddc4d4b51cc5a08',NULL,NULL),('fd5fe934a5de3057f','Process Job Queue q0',0,'Success','2026-11-27 14:56:52','2026-11-27 14:56:52','c713aa60ce439bc9a',NULL,NULL),('fe158d0d487ffdc8d','Process Job Queue e0',0,'Success','2026-11-27 14:52:02','2026-11-27 14:52:02','8bddc4d4b51cc5a08',NULL,NULL),('fe3903d4fcb860f1a','Process Job Queue q1',0,'Success','2026-11-27 15:02:02','2026-11-27 15:02:02','edf0905f0c6934887',NULL,NULL),('fe46391ad78746895','Process Job Queue q0',0,'Success','2026-11-27 15:01:52','2026-11-27 15:01:52','c713aa60ce439bc9a',NULL,NULL),('fe5f78d414e02c415','Process Job Queue q0',0,'Success','2026-11-27 14:43:32','2026-11-27 14:43:32','c713aa60ce439bc9a',NULL,NULL),('ffa1531d74fa02071','Process Job Queue q0',0,'Success','2026-11-27 15:03:52','2026-11-27 15:03:52','c713aa60ce439bc9a',NULL,NULL);
/*!40000 ALTER TABLE `scheduled_job_log_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms`
--

DROP TABLE IF EXISTS `sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `from_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Archived',
  `date_sent` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `from_phone_number_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `replied_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_DATE_SENT` (`date_sent`,`deleted`),
  KEY `IDX_DATE_SENT_STATUS` (`date_sent`,`status`,`deleted`),
  KEY `IDX_FROM_PHONE_NUMBER_ID` (`from_phone_number_id`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_REPLIED_ID` (`replied_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms`
--

LOCK TABLES `sms` WRITE;
/*!40000 ALTER TABLE `sms` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_phone_number`
--

DROP TABLE IF EXISTS `sms_phone_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_phone_number` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sms_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_type` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_SMS_ID_PHONE_NUMBER_ID_ADDRESS_TYPE` (`sms_id`,`phone_number_id`,`address_type`),
  KEY `IDX_SMS_ID` (`sms_id`),
  KEY `IDX_PHONE_NUMBER_ID` (`phone_number_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_phone_number`
--

LOCK TABLES `sms_phone_number` WRITE;
/*!40000 ALTER TABLE `sms_phone_number` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms_phone_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `star_subscription`
--

DROP TABLE IF EXISTS `star_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `star_subscription` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deleted` tinyint DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ENTITY` (`user_id`,`entity_id`,`entity_type`),
  KEY `IDX_USER_ENTITY_TYPE` (`user_id`,`entity_type`),
  KEY `IDX_ENTITY` (`entity_id`,`entity_type`),
  KEY `IDX_USER` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `star_subscription`
--

LOCK TABLES `star_subscription` WRITE;
/*!40000 ALTER TABLE `star_subscription` DISABLE KEYS */;
/*!40000 ALTER TABLE `star_subscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stream_subscription`
--

DROP TABLE IF EXISTS `stream_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stream_subscription` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deleted` tinyint DEFAULT '0',
  `entity_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_USER_ENTITY` (`user_id`,`entity_id`,`entity_type`),
  KEY `IDX_ENTITY` (`entity_id`,`entity_type`),
  KEY `IDX_USER` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stream_subscription`
--

LOCK TABLES `stream_subscription` WRITE;
/*!40000 ALTER TABLE `stream_subscription` DISABLE KEYS */;
/*!40000 ALTER TABLE `stream_subscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_data`
--

DROP TABLE IF EXISTS `system_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_data` (
  `id` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `last_password_recovery_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_data`
--

LOCK TABLES `system_data` WRITE;
/*!40000 ALTER TABLE `system_data` DISABLE KEYS */;
INSERT INTO `system_data` VALUES ('1',0,NULL);
/*!40000 ALTER TABLE `system_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_state`
--

DROP TABLE IF EXISTS `system_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_state` (
  `id` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_state`
--

LOCK TABLES `system_state` WRITE;
/*!40000 ALTER TABLE `system_state` DISABLE KEYS */;
INSERT INTO `system_state` VALUES ('1',0);
/*!40000 ALTER TABLE `system_state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `target`
--

DROP TABLE IF EXISTS `target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `salutation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_postal_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `do_not_call` tinyint NOT NULL DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `middle_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_FIRST_NAME` (`first_name`,`deleted`),
  KEY `IDX_NAME` (`first_name`,`last_name`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `target`
--

LOCK TABLES `target` WRITE;
/*!40000 ALTER TABLE `target` DISABLE KEYS */;
/*!40000 ALTER TABLE `target` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `target_list`
--

DROP TABLE IF EXISTS `target_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target_list` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `category_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_AT` (`created_at`,`deleted`),
  KEY `IDX_CATEGORY_ID` (`category_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `target_list`
--

LOCK TABLES `target_list` WRITE;
/*!40000 ALTER TABLE `target_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `target_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `target_list_category`
--

DROP TABLE IF EXISTS `target_list_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target_list_category` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `order` int DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_PARENT_ID` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `target_list_category`
--

LOCK TABLES `target_list_category` WRITE;
/*!40000 ALTER TABLE `target_list_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `target_list_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `target_list_category_path`
--

DROP TABLE IF EXISTS `target_list_category_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target_list_category_path` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ascendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descendor_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_ASCENDOR_ID` (`ascendor_id`),
  KEY `IDX_DESCENDOR_ID` (`descendor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `target_list_category_path`
--

LOCK TABLES `target_list_category_path` WRITE;
/*!40000 ALTER TABLE `target_list_category_path` DISABLE KEYS */;
/*!40000 ALTER TABLE `target_list_category_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `target_list_user`
--

DROP TABLE IF EXISTS `target_list_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target_list_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_list_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opted_out` tinyint DEFAULT '0',
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ID_TARGET_LIST_ID` (`user_id`,`target_list_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_TARGET_LIST_ID` (`target_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `target_list_user`
--

LOCK TABLES `target_list_user` WRITE;
/*!40000 ALTER TABLE `target_list_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `target_list_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task`
--

DROP TABLE IF EXISTS `task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `task` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Not Started',
  `priority` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Normal',
  `date_start` datetime DEFAULT NULL,
  `date_end` datetime DEFAULT NULL,
  `date_start_date` date DEFAULT NULL,
  `date_end_date` date DEFAULT NULL,
  `date_completed` datetime DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `stream_updated_at` datetime DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  `email_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_DATE_START_STATUS` (`date_start`,`status`),
  KEY `IDX_DATE_END_STATUS` (`date_end`,`status`),
  KEY `IDX_DATE_START` (`date_start`,`deleted`),
  KEY `IDX_STATUS` (`status`,`deleted`),
  KEY `IDX_ASSIGNED_USER` (`assigned_user_id`,`deleted`),
  KEY `IDX_ASSIGNED_USER_STATUS` (`assigned_user_id`,`status`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`),
  KEY `IDX_ACCOUNT_ID` (`account_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`),
  KEY `IDX_ASSIGNED_USER_ID` (`assigned_user_id`),
  KEY `IDX_EMAIL_ID` (`email_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task`
--

LOCK TABLES `task` WRITE;
/*!40000 ALTER TABLE `task` DISABLE KEYS */;
/*!40000 ALTER TABLE `task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team`
--

DROP TABLE IF EXISTS `team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `position_list` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `layout_set_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_time_calendar_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_LAYOUT_SET_ID` (`layout_set_id`),
  KEY `IDX_WORKING_TIME_CALENDAR_ID` (`working_time_calendar_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team`
--

LOCK TABLES `team` WRITE;
/*!40000 ALTER TABLE `team` DISABLE KEYS */;
/*!40000 ALTER TABLE `team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_user`
--

DROP TABLE IF EXISTS `team_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_TEAM_ID_USER_ID` (`team_id`,`user_id`),
  KEY `IDX_TEAM_ID` (`team_id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team_user`
--

LOCK TABLES `team_user` WRITE;
/*!40000 ALTER TABLE `team_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `team_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `template`
--

DROP TABLE IF EXISTS `template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `header` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `entity_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `left_margin` double DEFAULT '10',
  `right_margin` double DEFAULT '10',
  `top_margin` double DEFAULT '10',
  `bottom_margin` double DEFAULT '20',
  `print_footer` tinyint NOT NULL DEFAULT '0',
  `print_header` tinyint NOT NULL DEFAULT '0',
  `footer_position` double DEFAULT '10',
  `header_position` double DEFAULT '0',
  `style` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `page_orientation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Portrait',
  `page_format` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'A4',
  `page_width` double DEFAULT NULL,
  `page_height` double DEFAULT NULL,
  `font_face` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filename` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_number` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `template`
--

LOCK TABLES `template` WRITE;
/*!40000 ALTER TABLE `template` DISABLE KEYS */;
/*!40000 ALTER TABLE `template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `two_factor_code`
--

DROP TABLE IF EXISTS `two_factor_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `two_factor_code` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attempts_left` int DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_AT` (`created_at`),
  KEY `IDX_USER_ID_METHOD` (`user_id`,`method`),
  KEY `IDX_USER_ID_METHOD_IS_ACTIVE` (`user_id`,`method`,`is_active`),
  KEY `IDX_USER_ID_METHOD_CREATED_AT` (`user_id`,`method`,`created_at`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `two_factor_code`
--

LOCK TABLES `two_factor_code` WRITE;
/*!40000 ALTER TABLE `two_factor_code` DISABLE KEYS */;
/*!40000 ALTER TABLE `two_factor_code` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unique_id`
--

DROP TABLE IF EXISTS `unique_id`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unique_id` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `terminate_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_NAME` (`name`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_TARGET` (`target_id`,`target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unique_id`
--

LOCK TABLES `unique_id` WRITE;
/*!40000 ALTER TABLE `unique_id` DISABLE KEYS */;
/*!40000 ALTER TABLE `unique_id` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'regular',
  `password` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_version` int NOT NULL DEFAULT '0',
  `auth_method` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salutation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `middle_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delete_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `default_team_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dashboard_template_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_time_calendar_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `layout_set_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_NAME_DELETE_ID` (`user_name`,`delete_id`),
  KEY `IDX_USER_NAME` (`user_name`),
  KEY `IDX_TYPE` (`type`),
  KEY `IDX_DEFAULT_TEAM_ID` (`default_team_id`),
  KEY `IDX_CONTACT_ID` (`contact_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_DASHBOARD_TEMPLATE_ID` (`dashboard_template_id`),
  KEY `IDX_WORKING_TIME_CALENDAR_ID` (`working_time_calendar_id`),
  KEY `IDX_LAYOUT_SET_ID` (`layout_set_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('111bcb136ba62fc34',0,'admin','admin','$2y$12$jz03tA7RhzNaLmcyXgdGnuVKUnfzJTVNxlArw.mj1DQOwidE9R2p6',1,NULL,NULL,NULL,NULL,'Admin',1,NULL,NULL,NULL,'2026-11-27 14:41:57','2026-11-27 14:41:58',NULL,'0',NULL,NULL,NULL,'system',NULL,NULL,NULL),('system',0,'system','system',NULL,0,NULL,NULL,NULL,NULL,'System',1,NULL,NULL,NULL,'2026-11-27 14:41:57','2026-11-27 14:41:57',NULL,'0',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_data`
--

DROP TABLE IF EXISTS `user_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_data` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `auth2_f_a` tinyint NOT NULL DEFAULT '0',
  `auth2_f_a_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth2_f_a_totp_secret` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth2_f_a_email_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_data`
--

LOCK TABLES `user_data` WRITE;
/*!40000 ALTER TABLE `user_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_reaction`
--

DROP TABLE IF EXISTS `user_reaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_reaction` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_PARENT_USER_TYPE` (`parent_id`,`parent_type`,`user_id`,`type`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_PARENT` (`parent_id`,`parent_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_reaction`
--

LOCK TABLES `user_reaction` WRITE;
/*!40000 ALTER TABLE `user_reaction` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_reaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_state`
--

DROP TABLE IF EXISTS `user_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_state` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email_filters_version_number` bigint DEFAULT '0',
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_state`
--

LOCK TABLES `user_state` WRITE;
/*!40000 ALTER TABLE `user_state` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_working_time_range`
--

DROP TABLE IF EXISTS `user_working_time_range`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_working_time_range` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_time_range_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_USER_ID_WORKING_TIME_RANGE_ID` (`user_id`,`working_time_range_id`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_WORKING_TIME_RANGE_ID` (`working_time_range_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_working_time_range`
--

LOCK TABLES `user_working_time_range` WRITE;
/*!40000 ALTER TABLE `user_working_time_range` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_working_time_range` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `webhook`
--

DROP TABLE IF EXISTS `webhook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `event` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `entity_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skip_own` tinyint NOT NULL DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_EVENT` (`event`),
  KEY `IDX_ENTITY_TYPE_TYPE` (`entity_type`,`type`),
  KEY `IDX_ENTITY_TYPE_FIELD` (`entity_type`,`field`),
  KEY `IDX_USER_ID` (`user_id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhook`
--

LOCK TABLES `webhook` WRITE;
/*!40000 ALTER TABLE `webhook` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhook` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `webhook_event_queue_item`
--

DROP TABLE IF EXISTS `webhook_event_queue_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_event_queue_item` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `is_processed` tinyint NOT NULL DEFAULT '0',
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_TARGET` (`target_id`,`target_type`),
  KEY `IDX_USER_ID` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhook_event_queue_item`
--

LOCK TABLES `webhook_event_queue_item` WRITE;
/*!40000 ALTER TABLE `webhook_event_queue_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhook_event_queue_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `webhook_queue_item`
--

DROP TABLE IF EXISTS `webhook_queue_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_queue_item` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint DEFAULT '0',
  `number` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `status` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `processed_at` datetime DEFAULT NULL,
  `attempts` int DEFAULT '0',
  `process_at` datetime DEFAULT NULL,
  `webhook_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_NUMBER` (`number`),
  KEY `IDX_WEBHOOK_ID` (`webhook_id`),
  KEY `IDX_TARGET` (`target_id`,`target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhook_queue_item`
--

LOCK TABLES `webhook_queue_item` WRITE;
/*!40000 ALTER TABLE `webhook_queue_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhook_queue_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `working_time_calendar`
--

DROP TABLE IF EXISTS `working_time_calendar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `working_time_calendar` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `time_zone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday0` tinyint NOT NULL DEFAULT '0',
  `weekday1` tinyint NOT NULL DEFAULT '1',
  `weekday2` tinyint NOT NULL DEFAULT '1',
  `weekday3` tinyint NOT NULL DEFAULT '1',
  `weekday4` tinyint NOT NULL DEFAULT '1',
  `weekday5` tinyint NOT NULL DEFAULT '1',
  `weekday6` tinyint NOT NULL DEFAULT '0',
  `weekday0_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday1_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday2_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday3_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday4_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday5_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weekday6_time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `working_time_calendar`
--

LOCK TABLES `working_time_calendar` WRITE;
/*!40000 ALTER TABLE `working_time_calendar` DISABLE KEYS */;
/*!40000 ALTER TABLE `working_time_calendar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `working_time_calendar_working_time_range`
--

DROP TABLE IF EXISTS `working_time_calendar_working_time_range`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `working_time_calendar_working_time_range` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `working_time_calendar_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_time_range_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_WORKING_TIME_CALENDAR_ID_WORKING_TIME_RANGE_ID` (`working_time_calendar_id`,`working_time_range_id`),
  KEY `IDX_WORKING_TIME_CALENDAR_ID` (`working_time_calendar_id`),
  KEY `IDX_WORKING_TIME_RANGE_ID` (`working_time_range_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `working_time_calendar_working_time_range`
--

LOCK TABLES `working_time_calendar_working_time_range` WRITE;
/*!40000 ALTER TABLE `working_time_calendar_working_time_range` DISABLE KEYS */;
/*!40000 ALTER TABLE `working_time_calendar_working_time_range` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `working_time_range`
--

DROP TABLE IF EXISTS `working_time_range`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `working_time_range` (
  `id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted` tinyint DEFAULT '0',
  `time_ranges` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `date_start` date DEFAULT NULL,
  `date_end` date DEFAULT NULL,
  `type` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Non-working',
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `modified_at` datetime DEFAULT NULL,
  `created_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modified_by_id` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_TYPE_RANGE` (`type`,`date_start`,`date_end`),
  KEY `IDX_TYPE` (`type`),
  KEY `IDX_CREATED_BY_ID` (`created_by_id`),
  KEY `IDX_MODIFIED_BY_ID` (`modified_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `working_time_range`
--

LOCK TABLES `working_time_range` WRITE;
/*!40000 ALTER TABLE `working_time_range` DISABLE KEYS */;
/*!40000 ALTER TABLE `working_time_range` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 15:03:54
