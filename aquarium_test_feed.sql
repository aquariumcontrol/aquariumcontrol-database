-- MySQL dump 10.19  Distrib 10.3.39-MariaDB, for debian-linux-gnueabihf (armv7l)
--
-- Host: localhost    Database: aquarium_test_feed
-- ------------------------------------------------------
-- Server version	10.3.39-MariaDB-0+deb10u2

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
-- Table structure for table `ballingdosinglog`
--

DROP TABLE IF EXISTS `ballingdosinglog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ballingdosinglog` (
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `pumpid` int(11) NOT NULL,
  `dosingvolume` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ballingdosinglog`
--

LOCK TABLES `ballingdosinglog` WRITE;
/*!40000 ALTER TABLE `ballingdosinglog` DISABLE KEYS */;
INSERT INTO `ballingdosinglog` VALUES ('2024-07-25 17:47:27',1,0.5),('2024-07-25 17:45:47',2,0.5),('2024-07-25 17:44:07',3,0.5),('2024-07-25 17:42:27',4,0.5);
/*!40000 ALTER TABLE `ballingdosinglog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ballingsetvals`
--

DROP TABLE IF EXISTS `ballingsetvals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ballingsetvals` (
  `pumpid` int(11) NOT NULL,
  `dosingspeed` float NOT NULL COMMENT 'ml/sec',
  `dosingvolume` float NOT NULL COMMENT 'ml',
  `label` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ballingsetvals`
--

LOCK TABLES `ballingsetvals` WRITE;
/*!40000 ALTER TABLE `ballingsetvals` DISABLE KEYS */;
INSERT INTO `ballingsetvals` VALUES (1,2,0.5,'test_pump');
/*!40000 ALTER TABLE `ballingsetvals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `data`
--

DROP TABLE IF EXISTS `data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `data` (
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Temperature` float DEFAULT NULL,
  `TemperatureFiltered` float DEFAULT NULL,
  `pH` float DEFAULT NULL,
  `pHFiltered` float DEFAULT NULL,
  `Conductivity` float DEFAULT NULL,
  `ConductivityFiltered` float DEFAULT NULL,
  `ConductivityCompensated` float DEFAULT NULL,
  `RefillInProgress` tinyint(4) DEFAULT NULL,
  `TankLevelSwitchPosition` tinyint(4) DEFAULT NULL,
  `TankLevelSwitchInvalid` tinyint(4) DEFAULT NULL,
  `SurfaceVentilation` tinyint(4) DEFAULT NULL,
  `AmbTemp` float DEFAULT NULL,
  `AmbHum` float DEFAULT NULL,
  `Heater` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`Timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data`
--

LOCK TABLES `data` WRITE;
/*!40000 ALTER TABLE `data` DISABLE KEYS */;
INSERT INTO `data` VALUES ('2024-06-30 09:29:38',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedlog`
--

DROP TABLE IF EXISTS `feedlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedlog` (
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `FeederOnTime` float NOT NULL,
  `ProfileName` varchar(256) NOT NULL,
  `ProfileIdx` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedlog`
--

LOCK TABLES `feedlog` WRITE;
/*!40000 ALTER TABLE `feedlog` DISABLE KEYS */;
INSERT INTO `feedlog` VALUES ('2022-04-11 09:00:00',5.5,'Test',1),('2024-06-30 09:33:00',100,'testOneTime',1),('2024-06-30 09:33:25',100,'testOneTime',1),('2024-06-30 09:34:29',100,'testOneTime',1),('2024-06-30 10:50:25',100,'testOneTime',1),('2024-06-30 10:50:27',46,'testRepeat',2),('2024-06-30 10:50:42',100,'testOneTime',1),('2024-06-30 10:50:44',46,'testRepeat',2),('2024-07-02 05:18:51',100,'testOneTime',1),('2024-07-02 05:18:53',46,'testRepeat',2),('2024-07-02 05:35:58',100,'testOneTime',1),('2024-07-02 05:36:00',46,'testRepeat',2),('2024-07-07 14:23:03',100,'testOneTime',1),('2024-07-07 14:23:05',46,'testRepeat',2),('2024-07-08 05:16:43',100,'testOneTime',1),('2024-07-08 05:16:45',46,'testRepeat',2),('2024-07-08 05:19:20',100,'testOneTime',1),('2024-07-08 05:19:22',46,'testRepeat',2),('2024-07-08 05:22:15',100,'testOneTime',1),('2024-07-08 05:22:17',46,'testRepeat',2),('2024-07-08 05:22:54',100,'testOneTime',1),('2024-07-08 05:22:56',46,'testRepeat',2),('2024-07-08 05:23:55',100,'testOneTime',1),('2024-07-08 05:23:57',46,'testRepeat',2),('2024-07-08 05:32:35',100,'testOneTime',1),('2024-07-08 05:34:36',100,'testOneTime',1),('2024-07-08 05:34:38',46,'testRepeat',2),('2024-07-08 05:35:09',100,'testOneTime',1),('2024-07-08 05:38:09',100,'testOneTime',1),('2024-07-08 05:39:52',100,'testOneTime',1),('2024-07-08 05:39:54',46,'testRepeat',2),('2024-07-08 05:40:56',100,'testOneTime',1),('2024-07-08 05:40:58',46,'testRepeat',2),('2024-07-08 05:47:32',100,'testOneTime',1),('2024-07-08 05:47:34',46,'testRepeat',2),('2024-07-08 05:49:26',100,'testOneTime',1),('2024-07-08 05:49:28',46,'testRepeat',2),('2024-07-08 05:50:07',100,'testOneTime',1),('2024-07-08 05:50:09',46,'testRepeat',2),('2024-07-23 06:14:36',100,'testOneTime',1),('2024-07-23 06:14:38',46,'testRepeat',2),('2024-07-25 05:10:43',100,'testOneTime',1),('2024-07-25 05:10:45',46,'testRepeat',2),('2024-07-26 18:15:35',100,'testOneTime',1),('2024-07-26 18:15:37',46,'testRepeat',2),('2024-07-26 18:21:18',100,'testOneTime',1),('2024-07-26 18:21:20',46,'testRepeat',2),('2024-07-26 18:46:13',100,'testOneTime',1),('2024-07-26 18:46:15',46,'testRepeat',2),('2024-07-26 18:55:56',100,'testOneTime',1),('2024-07-26 18:55:58',46,'testRepeat',2),('2024-07-26 19:53:59',100,'testOneTime',1),('2024-07-26 19:54:01',46,'testRepeat',2),('2024-07-26 20:19:47',100,'testOneTime',1),('2024-07-26 20:19:49',46,'testRepeat',2),('2024-07-27 10:29:33',100,'testOneTime',1),('2024-07-27 10:29:35',46,'testRepeat',2),('2024-07-27 10:35:31',100,'testOneTime',1),('2024-07-27 10:35:33',46,'testRepeat',2),('2024-07-27 10:39:37',100,'testOneTime',1),('2024-07-27 10:39:39',46,'testRepeat',2),('2024-07-27 10:40:13',100,'testOneTime',1),('2024-07-27 10:40:15',46,'testRepeat',2),('2024-07-27 10:40:53',100,'testOneTime',1),('2024-07-27 10:40:55',46,'testRepeat',2),('2024-07-28 14:01:11',100,'testOneTime',1),('2024-07-28 14:01:13',46,'testRepeat',2),('2024-07-31 06:04:43',100,'testOneTime',1),('2024-07-31 06:04:45',46,'testRepeat',2),('2024-08-01 17:11:22',100,'testOneTime',1),('2024-08-01 17:11:24',46,'testRepeat',2),('2024-08-01 18:46:30',100,'testOneTime',1),('2024-08-01 18:46:32',46,'testRepeat',2),('2024-08-04 12:51:19',100,'testOneTime',1),('2024-08-04 12:51:21',46,'testRepeat',2),('2024-08-04 12:53:13',100,'testOneTime',1),('2024-08-04 12:53:15',46,'testRepeat',2),('2024-08-04 12:58:23',100,'testOneTime',1),('2024-08-04 12:58:25',46,'testRepeat',2),('2024-08-04 13:31:48',100,'testOneTime',1),('2024-08-04 13:31:50',46,'testRepeat',2),('2024-08-10 15:41:06',100,'testOneTime',1),('2024-08-10 15:41:08',46,'testRepeat',2),('2024-08-10 15:43:37',100,'testOneTime',1),('2024-08-10 15:43:39',46,'testRepeat',2),('2024-08-10 15:45:55',100,'testOneTime',1),('2024-08-10 15:45:57',46,'testRepeat',2),('2024-08-10 15:55:17',100,'testOneTime',1),('2024-08-10 15:55:19',46,'testRepeat',2),('2024-08-11 11:20:00',100,'testOneTime',1),('2024-08-11 11:20:02',46,'testRepeat',2),('2024-08-13 06:02:06',100,'test',1),('2024-08-13 06:02:08',46,'second',2),('2024-08-14 06:10:11',100,'test',1),('2024-08-14 06:10:13',46,'second',2),('2024-08-15 06:06:44',100,'test',1),('2024-08-15 06:06:46',46,'second',2),('2024-08-15 09:37:29',100,'test',1),('2024-08-15 09:37:31',46,'second',2),('2024-08-15 14:26:34',100,'test',1),('2024-08-15 14:26:37',46,'second',2),('2024-08-15 16:50:30',100,'test',1),('2024-08-15 16:50:32',46,'second',2),('2024-08-16 13:19:15',100,'test',1),('2024-08-16 13:19:17',46,'second',2),('2024-08-16 17:46:59',100,'test',1),('2024-08-16 17:47:01',46,'second',2),('2024-08-17 05:36:54',100,'test',1),('2024-08-17 05:36:56',46,'second',2),('2024-08-17 05:43:02',100,'test',1),('2024-08-17 05:43:04',46,'second',2),('2024-08-17 07:41:49',100,'test',1),('2024-08-17 07:41:51',46,'second',2),('2024-08-17 08:02:57',100,'test',1),('2024-08-17 08:02:59',46,'second',2),('2024-08-17 12:25:54',100,'test',1),('2024-08-17 12:25:56',46,'second',2),('2024-08-17 15:30:56',100,'test',1),('2024-08-17 15:31:55',100,'test',1),('2024-08-17 15:33:23',100,'test',1),('2024-08-17 15:33:25',46,'second',2),('2024-08-17 15:34:01',100,'test',1),('2024-08-17 16:19:50',100,'test',1),('2024-08-17 16:20:00',100,'test',1),('2024-08-17 16:22:55',100,'test',1),('2024-08-17 16:23:04',100,'test',1),('2024-08-17 16:24:32',100,'test',1),('2024-08-17 16:24:35',46,'second',2),('2024-08-17 16:25:13',100,'test',1),('2024-08-17 16:25:23',100,'test',1),('2024-08-17 16:28:00',100,'test',1),('2024-08-17 16:28:02',46,'second',2),('2024-08-17 16:28:39',100,'test',1),('2024-08-17 16:28:49',100,'test',1),('2024-08-18 05:31:05',100,'test',1),('2024-08-18 05:31:07',46,'second',2),('2024-08-18 05:31:44',100,'test',1),('2024-08-18 05:31:54',100,'test',1),('2024-08-18 05:34:41',100,'test',1),('2024-08-18 05:34:43',46,'second',2),('2024-08-18 05:35:19',100,'test',1),('2024-08-18 05:35:29',100,'test',1),('2024-08-18 06:06:59',100,'test',1),('2024-08-18 06:07:01',46,'second',2),('2024-08-18 06:07:38',100,'test',1),('2024-08-18 06:07:48',100,'test',1),('2024-08-18 07:08:32',100,'test',1),('2024-08-18 07:08:34',46,'second',2),('2024-08-18 07:09:11',100,'test',1),('2024-08-18 07:09:21',100,'test',1),('2024-09-07 10:34:44',100,'test',1),('2024-09-07 10:34:46',46,'second',2),('2024-09-07 10:37:13',100,'test',1),('2024-09-07 10:37:22',100,'test',1),('2024-09-07 10:39:38',100,'test',1),('2024-09-07 10:39:47',100,'test',1),('2024-09-07 10:47:29',100,'test',1),('2024-09-07 10:47:38',100,'test',1),('2024-09-07 11:52:33',100,'test',1),('2024-09-07 11:52:43',100,'test',1),('2024-09-07 15:06:05',100,'test',1),('2024-09-07 15:06:07',46,'second',2),('2024-09-07 15:06:49',100,'test',1),('2024-09-07 15:06:58',100,'test',1),('2024-09-07 15:11:18',100,'test',1),('2024-09-07 15:11:20',46,'second',2),('2024-09-07 15:12:01',100,'test',1),('2024-09-07 15:12:11',100,'test',1),('2024-10-06 15:38:40',100,'test',1),('2024-10-06 15:38:41',100,'test',1),('2024-10-06 15:39:17',100,'test',1),('2024-10-06 15:39:19',46,'second',2),('2024-10-06 15:43:53',100,'test',1),('2024-10-06 15:43:54',100,'test',1),('2024-10-07 20:32:57',100,'test',1),('2024-10-07 20:32:59',46,'second',2),('2024-10-07 20:33:22',100,'test',1),('2024-10-07 20:33:23',100,'test',1),('2024-10-07 20:33:44',100,'test',1),('2024-10-07 20:33:46',46,'second',2),('2024-10-07 20:34:09',100,'test',1),('2024-10-07 20:34:10',100,'test',1),('2024-10-07 20:35:24',100,'test',1),('2024-10-07 20:35:34',100,'test',1),('2024-10-07 20:36:09',100,'test',1),('2024-10-07 20:36:10',100,'test',1),('2024-10-07 20:41:50',100,'test',1),('2024-10-07 20:42:00',100,'test',1),('2024-10-07 20:43:03',100,'test',1),('2024-10-07 20:43:13',100,'test',1),('2024-10-07 20:50:42',100,'test',1),('2024-10-07 20:50:52',100,'test',1),('2024-10-07 20:57:38',100,'test',1),('2024-10-07 20:57:40',46,'second',2),('2024-10-07 20:57:56',100,'test',1),('2024-10-07 20:58:06',100,'test',1),('2024-10-07 21:03:07',100,'test',1),('2024-10-07 21:03:17',100,'test',1),('2024-12-13 08:54:12',100,'test',1),('2024-12-13 08:54:14',46,'second',2),('2024-12-13 09:02:24',100,'test',1),('2024-12-13 09:02:26',46,'second',2),('2024-12-13 09:09:41',100,'test',1),('2024-12-13 09:09:43',46,'second',2),('2024-12-13 09:20:26',100,'test',1),('2024-12-13 09:20:28',46,'second',2),('2024-12-13 09:28:56',100,'test',1),('2024-12-13 09:28:58',46,'second',2),('2024-12-17 21:18:45',100,'test',1),('2024-12-17 21:18:47',46,'second',2),('2024-12-18 06:24:04',100,'test',1),('2024-12-18 06:24:06',46,'second',2),('2024-12-19 06:44:08',100,'test',1),('2024-12-19 06:44:10',46,'second',2),('2024-12-21 13:00:08',100,'test',1),('2024-12-21 13:00:10',46,'second',2),('2024-12-21 13:56:17',100,'test',1),('2024-12-21 13:56:19',46,'second',2);
/*!40000 ALTER TABLE `feedlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedpatterns`
--

DROP TABLE IF EXISTS `feedpatterns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedpatterns` (
  `ProfileID` int(11) NOT NULL AUTO_INCREMENT,
  `ProfileName` varchar(20) NOT NULL,
  `Pause01Duration` smallint(6) DEFAULT 0,
  `Pause01Skimmer` tinyint(1) DEFAULT 0,
  `Pause01MPmp1` tinyint(1) DEFAULT 0,
  `Pause01MPmp2` tinyint(1) DEFAULT 0,
  `Pause01APmp1` tinyint(1) DEFAULT 0,
  `Pause01APmp2` tinyint(1) DEFAULT 0,
  `Feed01Duration` smallint(6) DEFAULT 0,
  `Feed01Skimmer` tinyint(1) DEFAULT 0,
  `Feed01MPmp1` tinyint(1) DEFAULT 0,
  `Feed01MPmp2` tinyint(1) DEFAULT 0,
  `Feed01APmp1` tinyint(1) DEFAULT 0,
  `Feed01APmp2` tinyint(1) DEFAULT 0,
  `Pause02Duration` smallint(6) DEFAULT 0,
  `Pause02Skimmer` tinyint(1) DEFAULT 0,
  `Pause02MPmp1` tinyint(1) DEFAULT 0,
  `Pause02MPmp2` tinyint(1) DEFAULT 0,
  `Pause02APmp1` tinyint(1) DEFAULT 0,
  `Pause02APmp2` tinyint(1) DEFAULT 0,
  `Feed02Duration` smallint(6) DEFAULT 0,
  `Feed02Skimmer` tinyint(1) DEFAULT 0,
  `Feed02MPmp1` tinyint(1) DEFAULT 0,
  `Feed02MPmp2` tinyint(1) DEFAULT 0,
  `Feed02APmp1` tinyint(1) DEFAULT 0,
  `Feed02APmp2` tinyint(1) DEFAULT 0,
  `Pause03Duration` smallint(6) DEFAULT 0,
  `Pause03Skimmer` tinyint(1) DEFAULT 0,
  `Pause03MPmp1` tinyint(1) DEFAULT 0,
  `Pause03MPmp2` tinyint(1) DEFAULT 0,
  `Pause03APmp1` tinyint(1) DEFAULT 0,
  `Pause03APmp2` tinyint(1) DEFAULT 0,
  `Feed03Duration` smallint(6) DEFAULT 0,
  `Feed03Skimmer` tinyint(1) DEFAULT 0,
  `Feed03MPmp1` tinyint(1) DEFAULT 0,
  `Feed03MPmp2` tinyint(1) DEFAULT 0,
  `Feed03APmp1` tinyint(1) DEFAULT 0,
  `Feed03APmp2` tinyint(1) DEFAULT 0,
  `Pause04Duration` smallint(6) DEFAULT 0,
  `Pause04Skimmer` tinyint(1) DEFAULT 0,
  `Pause04MPmp1` tinyint(1) DEFAULT 0,
  `Pause04MPmp2` tinyint(1) DEFAULT 0,
  `Pause04APmp1` tinyint(1) DEFAULT 0,
  `Pause04APmp2` tinyint(1) DEFAULT 0,
  `Feed04Duration` smallint(6) DEFAULT 0,
  `Feed04Skimmer` tinyint(1) DEFAULT 0,
  `Feed04MPmp1` tinyint(1) DEFAULT 0,
  `Feed04MPmp2` tinyint(1) DEFAULT 0,
  `Feed04APmp1` tinyint(1) DEFAULT 0,
  `Feed04APmp2` tinyint(1) DEFAULT 0,
  `Pause05Duration` smallint(6) DEFAULT 0,
  `Pause05Skimmer` tinyint(1) DEFAULT 0,
  `Pause05MPmp1` tinyint(1) DEFAULT 0,
  `Pause05MPmp2` tinyint(1) DEFAULT 0,
  `Pause05APmp1` tinyint(1) DEFAULT 0,
  `Pause05APmp2` tinyint(1) DEFAULT 0,
  `Feed05Duration` smallint(6) DEFAULT 0,
  `Feed05Skimmer` tinyint(1) DEFAULT 0,
  `Feed05MPmp1` tinyint(1) DEFAULT 0,
  `Feed05MPmp2` tinyint(1) DEFAULT 0,
  `Feed05APmp1` tinyint(1) DEFAULT 0,
  `Feed05APmp2` tinyint(1) DEFAULT 0,
  `Pause06Duration` smallint(6) DEFAULT 0,
  `Pause06Skimmer` tinyint(1) DEFAULT 0,
  `Pause06MPmp1` tinyint(1) DEFAULT 0,
  `Pause06APmp1` tinyint(1) DEFAULT 0,
  `Pause06MPmp2` tinyint(1) DEFAULT 0,
  `Pause06APmp2` tinyint(1) DEFAULT 0,
  `Feed06Duration` smallint(6) DEFAULT 0,
  `Feed06Skimmer` tinyint(1) DEFAULT 0,
  `Feed06MPmp1` tinyint(1) DEFAULT 0,
  `Feed06MPmp2` tinyint(1) DEFAULT 0,
  `Feed06APmp1` tinyint(1) DEFAULT 0,
  `Feed06APmp2` tinyint(1) DEFAULT 0,
  `Pause07Duration` smallint(6) DEFAULT 0,
  `Pause07Skimmer` tinyint(1) DEFAULT 0,
  `Pause07MPmp1` tinyint(1) DEFAULT 0,
  `Pause07MPmp2` tinyint(1) DEFAULT 0,
  `Pause07APmp1` tinyint(1) DEFAULT 0,
  `Pause07APmp2` tinyint(1) DEFAULT 0,
  `Feed07Duration` smallint(6) DEFAULT 0,
  `Feed07Skimmer` tinyint(1) DEFAULT 0,
  `Feed07MPmp1` tinyint(1) DEFAULT 0,
  `Feed07MPmp2` tinyint(1) DEFAULT 0,
  `Feed07APmp1` tinyint(1) DEFAULT 0,
  `Feed07APmp2` tinyint(1) DEFAULT 0,
  `Pause08Duration` smallint(6) DEFAULT 0,
  `Pause08Skimmer` tinyint(1) DEFAULT 0,
  `Pause08MPmp1` tinyint(1) DEFAULT 0,
  `Pause08MPmp2` tinyint(1) DEFAULT 0,
  `Pause08APmp1` tinyint(1) DEFAULT 0,
  `Pause08APmp2` tinyint(1) DEFAULT 0,
  `Feed08Duration` smallint(6) DEFAULT 0,
  `Feed08Skimmer` tinyint(1) DEFAULT 0,
  `Feed08MPmp1` tinyint(1) DEFAULT 0,
  `Feed08MPmp2` tinyint(1) DEFAULT 0,
  `Feed08APmp1` tinyint(1) DEFAULT 0,
  `Feed08APmp2` tinyint(1) DEFAULT 0,
  `Pause09Duration` smallint(6) DEFAULT 0,
  `Pause09Skimmer` tinyint(1) DEFAULT 0,
  `Pause09MPmp1` tinyint(1) DEFAULT 0,
  `Pause09MPmp2` tinyint(1) DEFAULT 0,
  `Pause09APmp1` tinyint(1) DEFAULT 0,
  `Pause09APmp2` tinyint(1) DEFAULT 0,
  `Feed09Duration` smallint(6) DEFAULT 0,
  `Feed09Skimmer` tinyint(1) DEFAULT 0,
  `Feed09MPmp1` tinyint(1) DEFAULT 0,
  `Feed09MPmp2` tinyint(1) DEFAULT 0,
  `Feed09APmp1` tinyint(1) DEFAULT 0,
  `Feed09APmp2` tinyint(1) DEFAULT 0,
  `Pause10Duration` smallint(6) DEFAULT 0,
  `Pause10Skimmer` tinyint(1) DEFAULT 0,
  `Pause10MPmp1` tinyint(1) DEFAULT 0,
  `Pause10MPmp2` tinyint(1) DEFAULT 0,
  `Pause10APmp1` tinyint(1) DEFAULT 0,
  `Pause10APmp2` tinyint(1) DEFAULT 0,
  `Feed10Duration` smallint(6) DEFAULT 0,
  `Feed10Skimmer` tinyint(1) DEFAULT 0,
  `Feed10MPmp1` tinyint(1) DEFAULT 0,
  `Feed10MPmp2` tinyint(1) DEFAULT 0,
  `Feed10APmp1` tinyint(1) DEFAULT 0,
  `Feed10APmp2` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`ProfileID`),
  UNIQUE KEY `ProfileName` (`ProfileName`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedpatterns`
--

LOCK TABLES `feedpatterns` WRITE;
/*!40000 ALTER TABLE `feedpatterns` DISABLE KEYS */;
INSERT INTO `feedpatterns` VALUES (1,'test',0,1,0,0,0,0,1,0,1,0,0,0,2,0,0,1,0,0,3,0,0,0,1,0,4,0,0,0,0,1,5,1,1,0,0,0,6,1,0,1,0,0,7,1,0,0,1,0,8,1,0,0,0,1,9,1,1,1,0,0,10,1,1,0,1,0,11,1,1,0,0,1,12,1,1,1,1,0,13,1,1,1,0,1,14,1,1,1,1,1,15,1,1,1,1,0,16,1,1,1,0,0,17,1,1,0,0,0,18,1,0,0,0,0,19,0,0,0,0,0),(2,'second',1,1,1,1,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,2,2,3,3,3,3,3,3,3,3,3,3,3,3,4,4,4,4,4,4,4,4,4,4,4,4,5,5,5,5,5,5,5,5,5,5,5,5,6,6,6,6,6,6,6,6,6,6,6,6,7,7,7,7,7,7,7,7,7,7,7,7,8,8,8,8,8,8,8,8,8,8,8,8,9,9,9,9,9,9,9,9,9,9,9,9,1,1,1,1,1,1,1,1,1,1,1,1);
/*!40000 ALTER TABLE `feedpatterns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedschedule`
--

DROP TABLE IF EXISTS `feedschedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedschedule` (
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ProfileId` int(11) DEFAULT NULL,
  `ProfileName` varchar(255) NOT NULL,
  `IsWeekly` tinyint(1) NOT NULL,
  `IsDaily` tinyint(1) NOT NULL,
  PRIMARY KEY (`Timestamp`),
  UNIQUE KEY `Timestamp` (`Timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedschedule`
--

LOCK TABLES `feedschedule` WRITE;
/*!40000 ALTER TABLE `feedschedule` DISABLE KEYS */;
INSERT INTO `feedschedule` VALUES ('2024-12-22 13:56:18',2,'testRepeat',0,1);
/*!40000 ALTER TABLE `feedschedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `heatingstats`
--

DROP TABLE IF EXISTS `heatingstats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `heatingstats` (
  `Date` date NOT NULL,
  `Energy` float NOT NULL,
  `AmbientTempAverage` float NOT NULL,
  `AmbientTempCounter` int(11) NOT NULL,
  `WaterTempAverage` float NOT NULL,
  `WaterTempCounter` int(11) NOT NULL,
  `HeatingControlRuntime` int(11) NOT NULL,
  PRIMARY KEY (`Date`),
  UNIQUE KEY `Date` (`Date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `heatingstats`
--

LOCK TABLES `heatingstats` WRITE;
/*!40000 ALTER TABLE `heatingstats` DISABLE KEYS */;
INSERT INTO `heatingstats` VALUES ('2024-06-30',1,22.1,72001,25.1,78001,64001);
/*!40000 ALTER TABLE `heatingstats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refill`
--

DROP TABLE IF EXISTS `refill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `refill` (
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Duration` float DEFAULT NULL,
  `Volume` float NOT NULL,
  `ErrorCode` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refill`
--

LOCK TABLES `refill` WRITE;
/*!40000 ALTER TABLE `refill` DISABLE KEYS */;
INSERT INTO `refill` VALUES ('2022-04-11 08:00:00',3.6,0.4,0),('2024-06-29 21:29:38',5,0.25,-2),('2024-06-30 09:29:08',5,0.25,-2),('2024-06-30 09:29:41',2.2,0.105,1),('2024-06-30 09:29:41',0.1,0.005,0),('2024-06-30 09:29:41',0.1,0,1),('2024-06-30 09:29:42',2.1,0.105,0),('2024-06-30 09:29:45',6.2,0.305,0),('2024-06-30 09:29:45',4.1,0.2,0),('2024-06-30 09:29:57',16,0.8,2);
/*!40000 ALTER TABLE `refill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedule`
--

DROP TABLE IF EXISTS `schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `schedule` (
  `scheduleType` varchar(42) NOT NULL,
  `startTime` time NOT NULL,
  `stopTime` time NOT NULL,
  `isActive` tinyint(1) NOT NULL,
  PRIMARY KEY (`scheduleType`),
  UNIQUE KEY `scheduleType` (`scheduleType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedule`
--

LOCK TABLES `schedule` WRITE;
/*!40000 ALTER TABLE `schedule` DISABLE KEYS */;
INSERT INTO `schedule` VALUES ('Balling','01:00:00','23:00:00',1),('Heating','00:00:00','23:59:00',1),('Refill','02:00:00','22:00:00',1),('Ventilation','03:00:00','21:00:00',1);
/*!40000 ALTER TABLE `schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('uwe','$2y$11$uH54ohmDX8yKCdF4F6lRGuAM4Tdzkv.QY8v/j4M4iIH1lBJgsso.2'),('natalia','$2y$10$B2TOYoQQ7QHDGE7Ghtty1O/oEys49dM3SKVYUV08y5FwpOeLK1B92');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `version`
--

DROP TABLE IF EXISTS `version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `version` (
  `major` int(11) DEFAULT NULL,
  `minor` int(11) DEFAULT NULL,
  `build` int(11) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `version`
--

LOCK TABLES `version` WRITE;
/*!40000 ALTER TABLE `version` DISABLE KEYS */;
INSERT INTO `version` VALUES (-1,-1,-1,'void'),(0,1,1,'wrong');
/*!40000 ALTER TABLE `version` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-12-21 16:01:42
