-- MariaDB dump 10.19-11.3.2-MariaDB, for osx10.19 (arm64)
--
-- Host: localhost    Database: aquarium_test
-- ------------------------------------------------------
-- Server version	11.3.2-MariaDB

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
INSERT INTO `ballingdosinglog` VALUES
('2022-04-11 09:00:00',1,0.5);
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
INSERT INTO `ballingsetvals` VALUES
(1,2,0.5,'test_pump');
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
INSERT INTO `data` VALUES
('2024-06-29 05:07:56',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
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
INSERT INTO `feedlog` VALUES
('2022-04-11 09:00:00',5.5,'Test',1);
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
  `Pause01Duration` tinyint(1) DEFAULT 0,
  `Pause01Skimmer` tinyint(1) DEFAULT 0,
  `Pause01MPmp1` tinyint(1) DEFAULT 0,
  `Pause01MPmp2` tinyint(1) DEFAULT 0,
  `Pause01APmp1` tinyint(1) DEFAULT 0,
  `Pause01APmp2` tinyint(1) DEFAULT 0,
  `Feed01Duration` tinyint(1) DEFAULT 0,
  `Feed01Skimmer` tinyint(1) DEFAULT 0,
  `Feed01MPmp1` tinyint(1) DEFAULT 0,
  `Feed01MPmp2` tinyint(1) DEFAULT 0,
  `Feed01APmp1` tinyint(1) DEFAULT 0,
  `Feed01APmp2` tinyint(1) DEFAULT 0,
  `Pause02Duration` tinyint(1) DEFAULT 0,
  `Pause02Skimmer` tinyint(1) DEFAULT 0,
  `Pause02MPmp1` tinyint(1) DEFAULT 0,
  `Pause02MPmp2` tinyint(1) DEFAULT 0,
  `Pause02APmp1` tinyint(1) DEFAULT 0,
  `Pause02APmp2` tinyint(1) DEFAULT 0,
  `Feed02Duration` tinyint(1) DEFAULT 0,
  `Feed02Skimmer` tinyint(1) DEFAULT 0,
  `Feed02MPmp1` tinyint(1) DEFAULT 0,
  `Feed02MPmp2` tinyint(1) DEFAULT 0,
  `Feed02APmp1` tinyint(1) DEFAULT 0,
  `Feed02APmp2` tinyint(1) DEFAULT 0,
  `Pause03Duration` tinyint(1) DEFAULT 0,
  `Pause03Skimmer` tinyint(1) DEFAULT 0,
  `Pause03MPmp1` tinyint(1) DEFAULT 0,
  `Pause03MPmp2` tinyint(1) DEFAULT 0,
  `Pause03APmp1` tinyint(1) DEFAULT 0,
  `Pause03APmp2` tinyint(1) DEFAULT 0,
  `Feed03Duration` tinyint(1) DEFAULT 0,
  `Feed03Skimmer` tinyint(1) DEFAULT 0,
  `Feed03MPmp1` tinyint(1) DEFAULT 0,
  `Feed03MPmp2` tinyint(1) DEFAULT 0,
  `Feed03APmp1` tinyint(1) DEFAULT 0,
  `Feed03APmp2` tinyint(1) DEFAULT 0,
  `Pause04Duration` tinyint(1) DEFAULT 0,
  `Pause04Skimmer` tinyint(1) DEFAULT 0,
  `Pause04MPmp1` tinyint(1) DEFAULT 0,
  `Pause04MPmp2` tinyint(1) DEFAULT 0,
  `Pause04APmp1` tinyint(1) DEFAULT 0,
  `Pause04APmp2` tinyint(1) DEFAULT 0,
  `Feed04Duration` tinyint(1) DEFAULT 0,
  `Feed04Skimmer` tinyint(1) DEFAULT 0,
  `Feed04MPmp1` tinyint(1) DEFAULT 0,
  `Feed04MPmp2` tinyint(1) DEFAULT 0,
  `Feed04APmp1` tinyint(1) DEFAULT 0,
  `Feed04APmp2` tinyint(1) DEFAULT 0,
  `Pause05Duration` tinyint(1) DEFAULT 0,
  `Pause05Skimmer` tinyint(1) DEFAULT 0,
  `Pause05MPmp1` tinyint(1) DEFAULT 0,
  `Pause05MPmp2` tinyint(1) DEFAULT 0,
  `Pause05APmp1` tinyint(1) DEFAULT 0,
  `Pause05APmp2` tinyint(1) DEFAULT 0,
  `Feed05Duration` tinyint(1) DEFAULT 0,
  `Feed05Skimmer` tinyint(1) DEFAULT 0,
  `Feed05MPmp1` tinyint(1) DEFAULT 0,
  `Feed05MPmp2` tinyint(1) DEFAULT 0,
  `Feed05APmp1` tinyint(1) DEFAULT 0,
  `Feed05APmp2` tinyint(1) DEFAULT 0,
  `Pause06Duration` tinyint(1) DEFAULT 0,
  `Pause06Skimmer` tinyint(1) DEFAULT 0,
  `Pause06MPmp1` tinyint(1) DEFAULT 0,
  `Pause06APmp1` tinyint(1) DEFAULT 0,
  `Pause06MPmp2` tinyint(1) DEFAULT 0,
  `Pause06APmp2` tinyint(1) DEFAULT 0,
  `Feed06Duration` tinyint(1) DEFAULT 0,
  `Feed06Skimmer` tinyint(1) DEFAULT 0,
  `Feed06MPmp1` tinyint(1) DEFAULT 0,
  `Feed06MPmp2` tinyint(1) DEFAULT 0,
  `Feed06APmp1` tinyint(1) DEFAULT 0,
  `Feed06APmp2` tinyint(1) DEFAULT 0,
  `Pause07Duration` tinyint(1) DEFAULT 0,
  `Pause07Skimmer` tinyint(1) DEFAULT 0,
  `Pause07MPmp1` tinyint(1) DEFAULT 0,
  `Pause07MPmp2` tinyint(1) DEFAULT 0,
  `Pause07APmp1` tinyint(1) DEFAULT 0,
  `Pause07APmp2` tinyint(1) DEFAULT 0,
  `Feed07Duration` tinyint(1) DEFAULT 0,
  `Feed07Skimmer` tinyint(1) DEFAULT 0,
  `Feed07MPmp1` tinyint(1) DEFAULT 0,
  `Feed07MPmp2` tinyint(1) DEFAULT 0,
  `Feed07APmp1` tinyint(1) DEFAULT 0,
  `Feed07APmp2` tinyint(1) DEFAULT 0,
  `Pause08Duration` tinyint(1) DEFAULT 0,
  `Pause08Skimmer` tinyint(1) DEFAULT 0,
  `Pause08MPmp1` tinyint(1) DEFAULT 0,
  `Pause08MPmp2` tinyint(1) DEFAULT 0,
  `Pause08APmp1` tinyint(1) DEFAULT 0,
  `Pause08APmp2` tinyint(1) DEFAULT 0,
  `Feed08Duration` tinyint(1) DEFAULT 0,
  `Feed08Skimmer` tinyint(1) DEFAULT 0,
  `Feed08MPmp1` tinyint(1) DEFAULT 0,
  `Feed08MPmp2` tinyint(1) DEFAULT 0,
  `Feed08APmp1` tinyint(1) DEFAULT 0,
  `Feed08APmp2` tinyint(1) DEFAULT 0,
  `Pause09Duration` tinyint(1) DEFAULT 0,
  `Pause09Skimmer` tinyint(1) DEFAULT 0,
  `Pause09MPmp1` tinyint(1) DEFAULT 0,
  `Pause09MPmp2` tinyint(1) DEFAULT 0,
  `Pause09APmp1` tinyint(1) DEFAULT 0,
  `Pause09APmp2` tinyint(1) DEFAULT 0,
  `Feed09Duration` tinyint(1) DEFAULT 0,
  `Feed09Skimmer` tinyint(1) DEFAULT 0,
  `Feed09MPmp1` tinyint(1) DEFAULT 0,
  `Feed09MPmp2` tinyint(1) DEFAULT 0,
  `Feed09APmp1` tinyint(1) DEFAULT 0,
  `Feed09APmp2` tinyint(1) DEFAULT 0,
  `Pause10Duration` tinyint(1) DEFAULT 0,
  `Pause10Skimmer` tinyint(1) DEFAULT 0,
  `Pause10MPmp1` tinyint(1) DEFAULT 0,
  `Pause10MPmp2` tinyint(1) DEFAULT 0,
  `Pause10APmp1` tinyint(1) DEFAULT 0,
  `Pause10APmp2` tinyint(1) DEFAULT 0,
  `Feed10Duration` tinyint(1) DEFAULT 0,
  `Feed10Skimmer` tinyint(1) DEFAULT 0,
  `Feed10MPmp1` tinyint(1) DEFAULT 0,
  `Feed10MPmp2` tinyint(1) DEFAULT 0,
  `Feed10APmp1` tinyint(1) DEFAULT 0,
  `Feed10APmp2` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`ProfileID`),
  UNIQUE KEY `ProfileName` (`ProfileName`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedpatterns`
--

LOCK TABLES `feedpatterns` WRITE;
/*!40000 ALTER TABLE `feedpatterns` DISABLE KEYS */;
INSERT INTO `feedpatterns` VALUES
(1,'test',0,1,0,0,0,0,1,0,1,0,0,0,2,0,0,1,0,0,3,0,0,0,1,0,4,0,0,0,0,1,5,1,1,0,0,0,6,1,0,1,0,0,7,1,0,0,1,0,8,1,0,0,0,1,9,1,1,1,0,0,10,1,1,0,1,0,11,1,1,0,0,1,12,1,1,1,1,0,13,1,1,1,0,1,14,1,1,1,1,1,15,1,1,1,1,0,16,1,1,1,0,0,17,1,1,0,0,0,18,1,0,0,0,0,19,0,0,0,0,0);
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
INSERT INTO `heatingstats` VALUES
('2024-06-29',1,22.1,72001,25.1,78001,64001);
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
INSERT INTO `refill` VALUES
('2024-06-29 05:09:34',0.1,0.005,0),
('2024-06-29 05:09:34',0.1,0,1),
('2024-06-29 05:09:36',2.1,0.105,0),
('2024-06-29 05:09:36',2.2,0.105,1),
('2024-06-29 05:09:38',4.1,0.2,0),
('2024-06-29 05:09:40',6.2,0.305,0),
('2024-06-29 05:09:50',16,0.8,2),
('2024-06-29 11:09:01',0.1,0,1),
('2024-06-29 11:09:01',0.1,0.005,0),
('2024-06-29 11:09:03',2.1,0.105,0),
('2024-06-29 11:09:03',2.2,0.105,1),
('2024-06-29 11:09:05',4.1,0.2,0),
('2024-06-29 11:09:07',6.2,0.305,0),
('2024-06-29 11:09:17',16,0.8,2),
('2024-06-29 11:11:12',0.1,0,1),
('2024-06-29 11:11:12',0.1,0.005,0),
('2024-06-29 11:11:14',2.1,0.105,0),
('2024-06-29 11:11:14',2.2,0.105,1),
('2024-06-29 11:11:16',4.1,0.2,0),
('2024-06-29 11:11:18',6.2,0.305,0),
('2024-06-29 11:11:28',16,0.8,2);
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
INSERT INTO `schedule` VALUES
('Balling','01:00:00','23:00:00',1),
('Heating','00:00:00','23:59:00',1),
('Refill','02:00:00','22:00:00',1),
('Ventilation','03:00:00','21:00:00',1);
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
INSERT INTO `users` VALUES
('uwe','$2y$11$uH54ohmDX8yKCdF4F6lRGuAM4Tdzkv.QY8v/j4M4iIH1lBJgsso.2'),
('natalia','$2y$10$B2TOYoQQ7QHDGE7Ghtty1O/oEys49dM3SKVYUV08y5FwpOeLK1B92');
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
INSERT INTO `version` VALUES
(-1,-1,-1,'void'),
(0,1,1,'wrong');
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

-- Dump completed on 2024-06-29 22:05:08
