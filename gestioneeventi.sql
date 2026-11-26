-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: gestioneeventi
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
-- Table structure for table `comune`
--

DROP TABLE IF EXISTS `comune`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comune` (
  `idcomune` int(11) NOT NULL,
  `denominazione` varchar(50) NOT NULL,
  `idprovincia` int(11) NOT NULL,
  PRIMARY KEY (`idcomune`),
  UNIQUE KEY `uq_comune_nome` (`denominazione`),
  KEY `idprovincia` (`idprovincia`),
  CONSTRAINT `comune_ibfk_1` FOREIGN KEY (`idprovincia`) REFERENCES `provincia` (`idprovincia`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comune`
--

LOCK TABLES `comune` WRITE;
/*!40000 ALTER TABLE `comune` DISABLE KEYS */;
INSERT INTO `comune` VALUES (1,'Colleferro',1),(2,'Mestre',2),(3,'Legnano',8),(4,'Vinovo',9);
/*!40000 ALTER TABLE `comune` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `continente`
--

DROP TABLE IF EXISTS `continente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `continente` (
  `idcontinente` int(11) NOT NULL,
  `denominazione` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idcontinente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `continente`
--

LOCK TABLES `continente` WRITE;
/*!40000 ALTER TABLE `continente` DISABLE KEYS */;
INSERT INTO `continente` VALUES (1,'Europa'),(2,'Asia'),(3,'Africa'),(4,'America'),(5,'Oceania'),(6,'Antartide');
/*!40000 ALTER TABLE `continente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nazione`
--

DROP TABLE IF EXISTS `nazione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nazione` (
  `idnazione` int(11) NOT NULL,
  `nome` varchar(50) DEFAULT NULL,
  `idcontinente` int(11) DEFAULT NULL,
  PRIMARY KEY (`idnazione`),
  KEY `idcontinente` (`idcontinente`),
  CONSTRAINT `nazione_ibfk_1` FOREIGN KEY (`idcontinente`) REFERENCES `continente` (`idcontinente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nazione`
--

LOCK TABLES `nazione` WRITE;
/*!40000 ALTER TABLE `nazione` DISABLE KEYS */;
INSERT INTO `nazione` VALUES (1,'Italia',1),(2,'Cina',2),(3,'Marocco',3),(4,'USA',4),(5,'Australia',5);
/*!40000 ALTER TABLE `nazione` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provincia`
--

DROP TABLE IF EXISTS `provincia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `provincia` (
  `idprovincia` int(11) NOT NULL,
  `denominazione` varchar(50) NOT NULL,
  `idregione` int(11) NOT NULL,
  `sigla` char(2) DEFAULT NULL,
  PRIMARY KEY (`idprovincia`),
  UNIQUE KEY `uq_regione_nome` (`denominazione`),
  UNIQUE KEY `uq_provincia_nome` (`denominazione`),
  KEY `idregione` (`idregione`),
  CONSTRAINT `provincia_ibfk_1` FOREIGN KEY (`idregione`) REFERENCES `regione` (`idregione`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provincia`
--

LOCK TABLES `provincia` WRITE;
/*!40000 ALTER TABLE `provincia` DISABLE KEYS */;
INSERT INTO `provincia` VALUES (1,'Roma',1,NULL),(2,'Frosinone',1,NULL),(3,'Latina',1,NULL),(4,'Viterbo',1,NULL),(5,'Venezia',2,NULL),(6,'Verona',2,NULL),(7,'Vicenza',2,NULL),(8,'Milano',3,NULL),(9,'Torino',4,NULL);
/*!40000 ALTER TABLE `provincia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regione`
--

DROP TABLE IF EXISTS `regione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `regione` (
  `idregione` int(11) NOT NULL,
  `denominazione` varchar(30) NOT NULL,
  `idnazione` int(11) DEFAULT NULL,
  PRIMARY KEY (`idregione`),
  UNIQUE KEY `uq_regione_nome` (`denominazione`),
  KEY `idnazione` (`idnazione`),
  CONSTRAINT `regione_ibfk_1` FOREIGN KEY (`idnazione`) REFERENCES `nazione` (`idnazione`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regione`
--

LOCK TABLES `regione` WRITE;
/*!40000 ALTER TABLE `regione` DISABLE KEYS */;
INSERT INTO `regione` VALUES (1,'Lazio',1),(2,'Veneto',1),(3,'Lombardia',1),(4,'Marche',1),(5,'Toscana',1),(6,'Piemonte',1);
/*!40000 ALTER TABLE `regione` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 12:54:13
