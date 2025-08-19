-- MySQL dump 10.13  Distrib 8.0.40, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: project_DB
-- ------------------------------------------------------
-- Server version	8.0.40-0ubuntu0.24.04.1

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
-- Table structure for table `Joc`
--

DROP TABLE IF EXISTS `Joc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Joc` (
  `ID_joc` int NOT NULL,
  `Tip_joc` varchar(20) DEFAULT NULL,
  `Jucator1` int DEFAULT NULL,
  `Jucator2` int DEFAULT NULL,
  `Nr_partide` int DEFAULT NULL,
  `Nr_partide_jucate` int DEFAULT NULL,
  `Scor_jucator_1` int DEFAULT NULL,
  `Scor_jucator_2` int DEFAULT NULL,
  `Data_inceput_joc` date NOT NULL,
  `Data_sfarsit_joc` date DEFAULT NULL,
  `Invingator` int DEFAULT NULL,
  PRIMARY KEY (`ID_joc`),
  KEY `Jucator1` (`Jucator1`),
  KEY `Jucator2` (`Jucator2`),
  KEY `Invingator` (`Invingator`),
  CONSTRAINT `Joc_ibfk_1` FOREIGN KEY (`Jucator1`) REFERENCES `Jucator` (`ID_jucator`),
  CONSTRAINT `Joc_ibfk_2` FOREIGN KEY (`Jucator2`) REFERENCES `Jucator` (`ID_jucator`),
  CONSTRAINT `Joc_ibfk_3` FOREIGN KEY (`Invingator`) REFERENCES `Jucator` (`ID_jucator`),
  CONSTRAINT `c1` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `c2` CHECK ((`Scor_jucator_1` <= `Nr_partide_jucate`)),
  CONSTRAINT `Joc_chk_1` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `Joc_chk_10` CHECK (((`Data_sfarsit_joc` >= `Data_inceput_joc`) or (`Data_sfarsit_joc` is null))),
  CONSTRAINT `Joc_chk_2` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `Joc_chk_3` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `Joc_chk_4` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `Joc_chk_5` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `Joc_chk_6` CHECK ((`Scor_jucator_1` <= `Nr_partide_jucate`)),
  CONSTRAINT `Joc_chk_7` CHECK ((`ID_joc` < 1000000000)),
  CONSTRAINT `Joc_chk_8` CHECK ((`Scor_jucator_1` <= `Nr_partide_jucate`)),
  CONSTRAINT `Joc_chk_9` CHECK ((`Scor_jucator_2` <= `Nr_partide_jucate`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Joc`
--

LOCK TABLES `Joc` WRITE;
/*!40000 ALTER TABLE `Joc` DISABLE KEYS */;
INSERT INTO `Joc` VALUES (1,'sah',1,2,5,3,1,2,'2025-01-24',NULL,NULL),(2,'table',3,4,7,7,2,5,'2025-01-28','2025-01-29',4),(3,'sah',1,3,9,9,2,7,'2025-01-31','2025-01-31',3);
/*!40000 ALTER TABLE `Joc` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-01-31 17:35:05
