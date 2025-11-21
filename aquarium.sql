/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for osx10.20 (arm64)
--
-- Host: localhost    Database: aquarium
-- ------------------------------------------------------
-- Server version	11.7.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `balling_log`
--

DROP TABLE IF EXISTS `balling_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `balling_log` (
  `timestamp` timestamp NOT NULL DEFAULT '1999-12-31 23:00:00' ON UPDATE current_timestamp(),
  `pump_id` int(11) NOT NULL,
  `dosing_volume` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `balling_log`
--

LOCK TABLES `balling_log` WRITE;
/*!40000 ALTER TABLE `balling_log` DISABLE KEYS */;
INSERT INTO `balling_log` VALUES
('2024-04-09 06:00:00',3,0.1),
('2024-04-10 17:37:39',1,0.5),
('2024-04-10 17:38:14',1,0.5),
('2024-04-10 17:38:22',1,0.5),
('2024-04-10 17:39:43',1,0.5),
('2024-04-10 17:40:51',1,0.5),
('2024-04-10 17:43:40',1,0.5),
('2024-04-10 18:17:59',1,0.5),
('2024-04-10 18:19:39',1,0.5),
('2024-04-11 03:17:21',1,0.5),
('2024-04-11 03:52:05',1,0.5),
('2024-04-11 03:54:01',1,0.5),
('2024-04-11 03:54:51',1,0.5),
('2024-04-11 03:56:46',1,0.5),
('2024-04-11 05:27:12',1,0.5),
('2024-04-11 05:28:53',1,0.5),
('2024-04-11 05:32:33',1,0.5),
('2024-04-11 05:33:08',1,0.5),
('2024-04-11 05:34:02',1,0.5),
('2024-04-11 05:35:20',1,0.5),
('2024-04-11 05:35:35',1,0.5),
('2024-04-11 05:39:30',1,0.5),
('2024-04-11 05:39:47',1,0.5),
('2024-04-11 05:40:27',1,0.5),
('2024-04-11 05:41:59',1,0.5),
('2024-04-11 07:02:32',1,0.5),
('2024-04-11 07:42:29',1,0.5),
('2024-04-11 09:32:02',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2022-04-11 09:00:00',1,0.5),
('2024-08-30 06:11:35',1,0.5),
('2024-08-30 06:11:35',2,0.5),
('2024-08-30 06:11:36',3,0.5),
('2024-08-30 06:11:36',4,0.5),
('2024-08-30 17:53:32',1,0.5),
('2024-08-30 17:53:32',2,0.5),
('2024-08-30 17:53:33',3,0.5),
('2024-08-30 17:53:33',4,0.5),
('2024-12-06 15:26:56',1,0.5),
('2024-12-07 16:30:18',1,0.5),
('2024-12-07 17:34:27',1,0.5),
('2024-12-07 18:40:44',1,0.5),
('2025-04-26 10:56:51',1,0.5),
('2025-05-03 13:29:24',1,0.5),
('2025-07-27 11:17:31',1,0.502),
('2025-07-27 11:17:32',2,0.502),
('2025-07-27 11:17:32',3,0.502);
/*!40000 ALTER TABLE `balling_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `balling_set_vals`
--

DROP TABLE IF EXISTS `balling_set_vals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `balling_set_vals` (
  `pump_id` int(11) NOT NULL,
  `dosing_speed` float NOT NULL COMMENT 'ml/sec',
  `dosing_volume` float NOT NULL COMMENT 'ml',
  `label` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `balling_set_vals`
--

LOCK TABLES `balling_set_vals` WRITE;
/*!40000 ALTER TABLE `balling_set_vals` DISABLE KEYS */;
INSERT INTO `balling_set_vals` VALUES
(1,2,0.5,'test'),
(2,2,0.5,'test2'),
(3,2,0.5,'test3'),
(4,2,0.5,'test4');
/*!40000 ALTER TABLE `balling_set_vals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `data`
--

DROP TABLE IF EXISTS `data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `data` (
  `timestamp` timestamp NOT NULL DEFAULT '1999-12-31 23:00:00' ON UPDATE current_timestamp(),
  `water_temperature` float DEFAULT NULL,
  `water_temperature_filtered` float DEFAULT NULL,
  `ph_value` float DEFAULT NULL,
  `ph_value_filtered` float DEFAULT NULL,
  `conductivity` float DEFAULT NULL,
  `conductivity_filtered` float DEFAULT NULL,
  `refill_in_progress` tinyint(4) DEFAULT NULL,
  `tank_level_switch_position` tinyint(4) DEFAULT NULL,
  `tank_level_switch_invalid` tinyint(4) DEFAULT NULL,
  `tank_level_switch_position_stabilized` tinyint(4) DEFAULT NULL,
  `surface_ventilation_status` tinyint(4) DEFAULT NULL,
  `ambient_temperature` float DEFAULT NULL,
  `ambient_humidity` float DEFAULT NULL,
  `heater_status` tinyint(4) DEFAULT NULL,
  `TempWaterDs18B20` double DEFAULT NULL,
  `TempAmbDs18B20` double DEFAULT NULL,
  PRIMARY KEY (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data`
--

LOCK TABLES `data` WRITE;
/*!40000 ALTER TABLE `data` DISABLE KEYS */;
INSERT INTO `data` VALUES
('2024-12-07 16:30:29',26.9848,13.4924,8,4,8.59216,4.29608,0,0,0,NULL,1,24,60,0,NULL,NULL),
('2024-12-07 16:31:26',26.9764,20.2344,8,6,8.59216,6.44412,0,1,0,NULL,0,22.6086,60,0,NULL,NULL),
('2024-12-07 16:47:28',26.842,13.421,8,4,8.59216,4.29608,0,1,0,NULL,1,24,60,0,NULL,NULL),
('2024-12-07 17:05:30',26.6933,13.3467,8,4,8.59215,4.29608,0,1,0,NULL,1,24,60,0,NULL,NULL),
('2024-12-07 17:34:37',26.4922,13.2461,8,4,8.59214,4.29607,0,1,0,NULL,1,24,60,0,NULL,NULL),
('2024-12-07 17:45:46',26.4108,13.2054,8,4,8.59213,4.29607,0,1,0,NULL,1,24,60,0,NULL,NULL),
('2024-12-07 18:13:59',26.2128,13.1064,8,4,8.59212,4.29606,0,1,0,NULL,1,24,60,0,NULL,NULL),
('2024-12-07 18:32:48',26.0894,13.0447,8,4,8.59211,4.29606,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2024-12-07 18:33:57',26.082,13.041,8,4,8.59211,4.29606,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2024-12-07 18:40:55',26.0381,13.019,8,4,8.59211,4.29606,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2024-12-07 18:43:12',25,12.5,8,4,50000,25000,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2024-12-07 18:44:20',26.0166,19.2583,8,6,8.59211,12504.3,0,1,0,NULL,0,22.6077,60,0,NULL,NULL),
('2024-12-07 18:45:28',26.0097,22.634,8,7,8.59211,6256.44,0,1,0,NULL,1,22.6077,60,0,NULL,NULL),
('2024-12-07 18:46:36',26.0026,24.3183,8,7.5,8.59211,3132.52,0,1,0,NULL,0,22.6077,60,0,NULL,NULL),
('2024-12-07 18:48:01',25,12.5,8,4,50000,25000,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2024-12-07 18:49:09',25.9868,19.2434,8,6,8.59211,12504.3,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:50:16',25.9797,22.6116,8,7,8.59211,6256.44,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:51:24',25.9729,24.2922,8,7.5,8.59211,3132.52,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:52:32',25.9659,25.1291,8,7.75,8.59211,1570.56,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:53:39',25.959,25.5441,8,7.875,8.59211,789.574,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:54:46',25.9522,25.7481,8,7.9375,8.59211,399.083,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:55:54',25.9453,25.8467,8,7.96875,8.59211,203.837,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:57:01',25.9385,25.8926,8,7.98438,8.59211,106.215,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:58:09',25.9317,25.9122,8,7.99219,8.59211,57.4035,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2024-12-07 18:59:17',25.9249,25.9185,8,7.99609,8.59211,32.9978,0,1,0,NULL,0,22.6076,60,0,NULL,NULL),
('2025-04-26 10:56:52',25,12.5,8,4,50000,25000,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2025-04-26 10:58:58',25,12.5,8,4,50000,25000,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2025-04-26 11:00:59',25,18.75,8,6,50000,37500,0,1,0,NULL,0,24,60,0,NULL,NULL),
('2025-05-03 13:29:25',27.0022,13.5011,8.62606,4.31303,52102.3,26051.1,0,0,0,NULL,1,23.8462,60,0,22,25.5),
('2025-05-03 13:31:33',27.0026,20.2518,8.62607,6.46955,52102.7,39076.9,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:33:41',27.003,23.6274,8.62607,7.54781,52103.2,45590.1,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:35:44',27.0035,25.3155,8.62607,8.08694,52103.6,48846.9,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:37:46',27.0039,26.1597,8.62607,8.35651,52104.1,50475.5,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:39:54',27.0043,26.582,8.62607,8.49129,52104.5,51290,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:41:58',27.0046,26.7933,8.62607,8.55868,52104.9,51697.4,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:44:07',27.0051,26.8992,8.62607,8.59238,52105.3,51901.4,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:46:12',27.0055,26.9524,8.62607,8.60922,52105.8,52003.6,0,0,0,NULL,1,23.8461,60,0,22,25.5),
('2025-05-03 13:48:16',27.0059,26.9791,8.62608,8.61765,52106.2,52054.9,0,0,0,NULL,1,23.846,60,0,22,25.5),
('2025-05-03 13:50:23',27.0063,26.9927,8.62608,8.62187,52106.6,52080.8,0,0,0,NULL,1,23.846,60,0,22,25.5),
('2025-05-03 13:52:23',27.0067,26.9997,8.62608,8.62398,52107.1,52093.9,0,0,0,NULL,1,23.846,60,0,22,25.5),
('2025-05-03 13:54:25',27.0071,27.0034,8.62608,8.62503,52107.5,52100.7,0,0,0,NULL,1,23.846,60,0,22,25.5);
/*!40000 ALTER TABLE `data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feed_log`
--

DROP TABLE IF EXISTS `feed_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `feed_log` (
  `timestamp` timestamp NOT NULL DEFAULT '1999-12-31 23:00:00' ON UPDATE current_timestamp(),
  `feeder_on_time` float NOT NULL,
  `profile_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feed_log`
--

LOCK TABLES `feed_log` WRITE;
/*!40000 ALTER TABLE `feed_log` DISABLE KEYS */;
INSERT INTO `feed_log` VALUES
('2024-04-10 17:37:39',5.5,1),
('2024-04-10 17:38:14',5.5,1),
('2024-04-10 17:38:22',5.5,1),
('2024-04-10 17:39:43',5.5,1),
('2024-04-10 17:40:51',5.5,1),
('2024-04-10 17:43:40',5.5,1),
('2024-04-10 18:17:59',5.5,1),
('2024-04-10 18:19:39',5.5,1),
('2024-04-11 03:17:21',5.5,1),
('2024-04-11 03:52:05',5.5,1),
('2024-04-11 03:54:01',5.5,1),
('2024-04-11 03:54:51',5.5,1),
('2024-04-11 03:56:46',5.5,1),
('2024-04-11 05:27:12',5.5,1),
('2024-04-11 05:28:53',5.5,1),
('2024-04-11 05:32:33',5.5,1),
('2024-04-11 05:33:08',5.5,1),
('2024-04-11 05:34:02',5.5,1),
('2024-04-11 05:35:20',5.5,1),
('2024-04-11 05:35:35',5.5,1),
('2024-04-11 05:39:30',5.5,1),
('2024-04-11 05:39:47',5.5,1),
('2024-04-11 05:40:27',5.5,1),
('2024-04-11 05:41:59',5.5,1),
('2024-04-11 07:02:32',5.5,1),
('2024-04-11 07:42:29',5.5,1),
('2024-04-11 09:32:02',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2022-04-11 09:00:00',5.5,1),
('2024-06-29 19:10:23',0,1),
('2022-04-11 08:00:00',0,1),
('2022-04-11 09:00:00',0,1),
('2024-08-30 06:11:38',0,1),
('2024-08-30 17:53:35',0,1),
('2025-04-26 10:56:51',0,1),
('2025-05-03 13:29:24',0,1),
('2025-07-27 11:17:31',0,1);
/*!40000 ALTER TABLE `feed_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feed_profiles`
--

DROP TABLE IF EXISTS `feed_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `feed_profiles` (
  `profile_id` int(11) NOT NULL AUTO_INCREMENT,
  `profile_name` varchar(20) DEFAULT NULL,
  `pause_01_duration` int(1) DEFAULT 0,
  `pause_01_skimmer` tinyint(1) DEFAULT 0,
  `pause_01_main_pump1` tinyint(1) DEFAULT 0,
  `pause_01_main_pump2` tinyint(1) DEFAULT 0,
  `pause_01_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_01_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_01_duration` int(1) DEFAULT 0,
  `feed_01_skimmer` tinyint(1) DEFAULT 0,
  `feed_01_main_pump1` tinyint(1) DEFAULT 0,
  `feed_01_main_pump2` tinyint(1) DEFAULT 0,
  `feed_01_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_01_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_02_duration` int(2) DEFAULT 0,
  `pause_02_skimmer` tinyint(1) DEFAULT 0,
  `pause_02_main_pump1` tinyint(1) DEFAULT 0,
  `pause_02_main_pump2` tinyint(1) DEFAULT 0,
  `pause_02_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_02_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_02_duration` int(2) DEFAULT 0,
  `feed_02_skimmer` tinyint(1) DEFAULT 0,
  `feed_02_main_pump1` tinyint(1) DEFAULT 0,
  `feed_02_main_pump2` tinyint(1) DEFAULT 0,
  `feed_02_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_02_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_03_duration` int(3) DEFAULT 0,
  `pause_03_skimmer` tinyint(1) DEFAULT 0,
  `pause_03_main_pump1` tinyint(1) DEFAULT 0,
  `pause_03_main_pump2` tinyint(1) DEFAULT 0,
  `pause_03_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_03_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_03_duration` int(3) DEFAULT 0,
  `feed_03_skimmer` tinyint(1) DEFAULT 0,
  `feed_03_main_pump1` tinyint(1) DEFAULT 0,
  `feed_03_main_pump2` tinyint(1) DEFAULT 0,
  `feed_03_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_03_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_04_duration` int(4) DEFAULT 0,
  `pause_04_skimmer` tinyint(1) DEFAULT 0,
  `pause_04_main_pump1` tinyint(1) DEFAULT 0,
  `pause_04_main_pump2` tinyint(1) DEFAULT 0,
  `pause_04_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_04_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_04_duration` int(4) DEFAULT 0,
  `feed_04_skimmer` tinyint(1) DEFAULT 0,
  `feed_04_main_pump1` tinyint(1) DEFAULT 0,
  `feed_04_main_pump2` tinyint(1) DEFAULT 0,
  `feed_04_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_04_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_05_duration` int(5) DEFAULT 0,
  `pause_05_skimmer` tinyint(1) DEFAULT 0,
  `pause_05_main_pump1` tinyint(1) DEFAULT 0,
  `pause_05_main_pump2` tinyint(1) DEFAULT 0,
  `pause_05_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_05_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_05_duration` int(5) DEFAULT 0,
  `feed_05_skimmer` tinyint(1) DEFAULT 0,
  `feed_05_main_pump1` tinyint(1) DEFAULT 0,
  `feed_05_main_pump2` tinyint(1) DEFAULT 0,
  `feed_05_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_05_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_06_duration` int(6) DEFAULT 0,
  `pause_06_skimmer` tinyint(1) DEFAULT 0,
  `pause_06_main_pump1` tinyint(1) DEFAULT 0,
  `pause_06_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_06_main_pump2` tinyint(1) DEFAULT 0,
  `pause_06_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_06_duration` int(6) DEFAULT 0,
  `feed_06_skimmer` tinyint(1) DEFAULT 0,
  `feed_06_main_pump1` tinyint(1) DEFAULT 0,
  `feed_06_main_pump2` tinyint(1) DEFAULT 0,
  `feed_06_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_06_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_07_duration` int(7) DEFAULT 0,
  `pause_07_skimmer` tinyint(1) DEFAULT 0,
  `pause_07_main_pump1` tinyint(1) DEFAULT 0,
  `pause_07_main_pump2` tinyint(1) DEFAULT 0,
  `pause_07_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_07_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_07_duration` int(7) DEFAULT 0,
  `feed_07_skimmer` tinyint(1) DEFAULT 0,
  `feed_07_main_pump1` tinyint(1) DEFAULT 0,
  `feed_07_main_pump2` tinyint(1) DEFAULT 0,
  `feed_07_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_07_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_08_duration` int(8) DEFAULT 0,
  `pause_08_skimmer` tinyint(1) DEFAULT 0,
  `pause_08_main_pump1` tinyint(1) DEFAULT 0,
  `pause_08_main_pump2` tinyint(1) DEFAULT 0,
  `pause_08_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_08_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_08_duration` int(8) DEFAULT 0,
  `feed_08_skimmer` tinyint(1) DEFAULT 0,
  `feed_08_main_pump1` tinyint(1) DEFAULT 0,
  `feed_08_main_pump2` tinyint(1) DEFAULT 0,
  `feed_08_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_08_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_09_duration` int(9) DEFAULT 0,
  `pause_09_skimmer` tinyint(1) DEFAULT 0,
  `pause_09_main_pump1` tinyint(1) DEFAULT 0,
  `pause_09_main_pump2` tinyint(1) DEFAULT 0,
  `pause_09_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_09_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_09_duration` int(9) DEFAULT 0,
  `feed_09_skimmer` tinyint(1) DEFAULT 0,
  `feed_09_main_pump1` tinyint(1) DEFAULT 0,
  `feed_09_main_pump2` tinyint(1) DEFAULT 0,
  `feed_09_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_09_aux_pump2` tinyint(1) DEFAULT 0,
  `pause_10_duration` int(10) DEFAULT 0,
  `pause_10_skimmer` tinyint(1) DEFAULT 0,
  `pause_10_main_pump1` tinyint(1) DEFAULT 0,
  `pause_10_main_pump2` tinyint(1) DEFAULT 0,
  `pause_10_aux_pump1` tinyint(1) DEFAULT 0,
  `pause_10_aux_pump2` tinyint(1) DEFAULT 0,
  `feed_10_duration` int(11) DEFAULT 0,
  `feed_10_skimmer` tinyint(1) DEFAULT 0,
  `feed_10_main_pump1` tinyint(1) DEFAULT 0,
  `feed_10_main_pump2` tinyint(1) DEFAULT 0,
  `feed_10_aux_pump1` tinyint(1) DEFAULT 0,
  `feed_10_aux_pump2` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `ProfileName` (`profile_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feed_profiles`
--

LOCK TABLES `feed_profiles` WRITE;
/*!40000 ALTER TABLE `feed_profiles` DISABLE KEYS */;
INSERT INTO `feed_profiles` VALUES
(1,NULL,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(2,'NewProfile2',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `feed_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feed_schedule`
--

DROP TABLE IF EXISTS `feed_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `feed_schedule` (
  `timestamp` timestamp NOT NULL DEFAULT '2019-12-31 23:00:00' ON UPDATE current_timestamp(),
  `profile_id` int(11) DEFAULT NULL,
  `is_weekly` tinyint(1) NOT NULL,
  `is_daily` tinyint(1) NOT NULL,
  PRIMARY KEY (`timestamp`),
  UNIQUE KEY `Timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feed_schedule`
--

LOCK TABLES `feed_schedule` WRITE;
/*!40000 ALTER TABLE `feed_schedule` DISABLE KEYS */;
INSERT INTO `feed_schedule` VALUES
('2025-10-28 10:14:00',1,0,1);
/*!40000 ALTER TABLE `feed_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `heating_set_vals`
--

DROP TABLE IF EXISTS `heating_set_vals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `heating_set_vals` (
  `heating_switch_off_temp` float NOT NULL COMMENT '°C',
  `heating_switch_on_temp` float NOT NULL COMMENT '°C'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `heating_set_vals`
--

LOCK TABLES `heating_set_vals` WRITE;
/*!40000 ALTER TABLE `heating_set_vals` DISABLE KEYS */;
INSERT INTO `heating_set_vals` VALUES
(27.5,25.5);
/*!40000 ALTER TABLE `heating_set_vals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `heating_stats`
--

DROP TABLE IF EXISTS `heating_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `heating_stats` (
  `date` date NOT NULL,
  `energy` float NOT NULL,
  `ambient_temp_average` float NOT NULL,
  `ambient_temp_counter` int(11) NOT NULL,
  `water_temp_average` float NOT NULL,
  `water_temp_counter` int(11) NOT NULL,
  `heating_control_runtime` int(11) NOT NULL,
  PRIMARY KEY (`date`),
  UNIQUE KEY `Date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `heating_stats`
--

LOCK TABLES `heating_stats` WRITE;
/*!40000 ALTER TABLE `heating_stats` DISABLE KEYS */;
INSERT INTO `heating_stats` VALUES
('2024-01-01',1.1,22,60000,25,64000,68000),
('2024-01-02',1.1,22,60000,25,64000,68000),
('2024-01-03',1.1,22,60000,25,64000,68000),
('2024-04-09',0.9,22,72000,25,78000,64000),
('2024-04-10',0.9,22,72000,25,78000,64000),
('2024-04-11',0.9,22,72000,25,78000,78000),
('2024-04-12',0.9,22,72000,25,78000,64000),
('2024-04-14',0.9,22,72000,25,78000,64000),
('2024-04-16',0.9,22,72000,25,78000,64000),
('2024-04-17',0.9,22,72000,25,78000,64000),
('2024-04-18',0.9,22,72000,25,78000,64000),
('2024-04-27',0.9,22,72000,25,78000,64000),
('2024-04-28',0.9,22,72000,25,78000,64000),
('2024-04-29',0.9,22,72000,25,78000,64000),
('2024-05-04',0.9,22,72000,25,78000,64000),
('2024-05-05',0.9,22,72000,25,78000,64000),
('2024-05-06',0.9,22,72000,25,78000,64000),
('2024-05-07',0.9,22,72000,25,78000,64000),
('2024-05-10',0.9,22,72000,25,78000,64000),
('2024-05-17',0.9,22,72000,25,78000,64000),
('2024-05-18',0.9,22,72000,25,78000,64000),
('2024-05-19',0.9,22,72000,25,78000,64000),
('2024-05-20',0.9,22,72000,25,78000,64000),
('2024-05-28',0.9,22,72000,25,78000,64000),
('2024-08-30',0,22.0489,7,26.9936,7,7),
('2024-12-06',0,24,3,25.6386,3,3),
('2024-12-07',0,22.7248,7188,26.4555,7188,7188),
('2025-04-26',7.88889,24,224,25,224,224),
('2025-05-03',0,23.8461,1559,27.0048,1559,1559),
('2025-07-27',81.3889,24,1465,25,1465,1465);
/*!40000 ALTER TABLE `heating_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refill_log`
--

DROP TABLE IF EXISTS `refill_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `refill_log` (
  `timestamp` timestamp NOT NULL DEFAULT '1999-12-31 23:00:00' ON UPDATE current_timestamp(),
  `duration` float DEFAULT NULL,
  `volume` float NOT NULL,
  `error_code` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refill_log`
--

LOCK TABLES `refill_log` WRITE;
/*!40000 ALTER TABLE `refill_log` DISABLE KEYS */;
INSERT INTO `refill_log` VALUES
('2024-12-07 16:30:44',6.1,0.3,0),
('2025-05-03 13:31:12',40.1,2.005,2),
('2025-07-27 11:35:28',18,0.895,0);
/*!40000 ALTER TABLE `refill_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedule`
--

DROP TABLE IF EXISTS `schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule` (
  `schedule_type` varchar(42) NOT NULL,
  `start_time` time NOT NULL,
  `stop_time` time NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`schedule_type`),
  UNIQUE KEY `scheduleType` (`schedule_type`)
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
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `name` varchar(255) NOT NULL,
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
-- Table structure for table `ventilation_set_vals`
--

DROP TABLE IF EXISTS `ventilation_set_vals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventilation_set_vals` (
  `ventilation_switch_off_temp` float NOT NULL COMMENT '°C',
  `ventilation_switch_on_temp` float NOT NULL COMMENT '°C'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventilation_set_vals`
--

LOCK TABLES `ventilation_set_vals` WRITE;
/*!40000 ALTER TABLE `ventilation_set_vals` DISABLE KEYS */;
INSERT INTO `ventilation_set_vals` VALUES
(27.6,28);
/*!40000 ALTER TABLE `ventilation_set_vals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `version`
--

DROP TABLE IF EXISTS `version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
(0,1,1,'6da3bd640bae83983bbf634166318168d6f2419ef290eef04ca754f35c934f5a'),
(0,2,0,'f3c8cf820b72c3611365073cd107b0f3851b23c768fbf94358144371439ccff4');
/*!40000 ALTER TABLE `version` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-11-21  8:56:23
