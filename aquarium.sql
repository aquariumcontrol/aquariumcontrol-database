/*M!999999- enable the sandbox mode */ 
-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 Uwe Martin
--
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
--
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-- SOFTWARE.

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
  `dosing_volume` float NOT NULL,
  `aborted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
  PRIMARY KEY (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `feed_log`
--

DROP TABLE IF EXISTS `feed_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `feed_log` (
  `timestamp` timestamp NOT NULL DEFAULT '1999-12-31 23:00:00' ON UPDATE current_timestamp(),
  `feeder_on_time` float NOT NULL,
  `profile_id` int(11) NOT NULL,
  `aborted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
-- Table structure for table `refill_log`
--

DROP TABLE IF EXISTS `refill_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `refill_log` (
  `timestamp` timestamp NOT NULL DEFAULT '1999-12-31 23:00:00' ON UPDATE current_timestamp(),
  `duration` float DEFAULT NULL,
  `volume` float NOT NULL,
  `error_code` int(11) NOT NULL,
  `aborted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-12-08 13:46:50