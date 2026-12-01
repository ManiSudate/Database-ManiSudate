/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: gestione_eventi
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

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
-- Table structure for table `album`
--

DROP TABLE IF EXISTS `album`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `album` (
  `id_album` int(11) NOT NULL AUTO_INCREMENT,
  `Titolo` varchar(150) NOT NULL,
  `TracceTotali` int(11) DEFAULT NULL CHECK (`TracceTotali` > 0),
  PRIMARY KEY (`id_album`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `album`
--

LOCK TABLES `album` WRITE;
/*!40000 ALTER TABLE `album` DISABLE KEYS */;
/*!40000 ALTER TABLE `album` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `area_eventi`
--

DROP TABLE IF EXISTS `area_eventi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `area_eventi` (
  `id_area_eventi` int(11) NOT NULL AUTO_INCREMENT,
  `NomeArea` varchar(100) NOT NULL,
  `id_comune` int(11) NOT NULL,
  PRIMARY KEY (`id_area_eventi`),
  KEY `id_comune` (`id_comune`),
  CONSTRAINT `area_eventi_ibfk_1` FOREIGN KEY (`id_comune`) REFERENCES `comune` (`id_comune`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `area_eventi`
--

LOCK TABLES `area_eventi` WRITE;
/*!40000 ALTER TABLE `area_eventi` DISABLE KEYS */;
/*!40000 ALTER TABLE `area_eventi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artista`
--

DROP TABLE IF EXISTS `artista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `artista` (
  `id_artista` int(11) NOT NULL AUTO_INCREMENT,
  `NomeArte` varchar(100) NOT NULL,
  `GenerePrincipale` varchar(50) DEFAULT NULL,
  `AnnoInizio` year(4) DEFAULT NULL,
  `id_nazione` int(11) NOT NULL,
  PRIMARY KEY (`id_artista`),
  KEY `id_nazione` (`id_nazione`),
  CONSTRAINT `artista_ibfk_1` FOREIGN KEY (`id_nazione`) REFERENCES `nazione` (`id_nazione`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artista`
--

LOCK TABLES `artista` WRITE;
/*!40000 ALTER TABLE `artista` DISABLE KEYS */;
/*!40000 ALTER TABLE `artista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biglietto`
--

DROP TABLE IF EXISTS `biglietto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `biglietto` (
  `id_biglietto` int(11) NOT NULL AUTO_INCREMENT,
  `DataEmissione` date NOT NULL,
  `id_concerto` int(11) NOT NULL,
  `id_spettatore` int(11) NOT NULL,
  PRIMARY KEY (`id_biglietto`),
  KEY `id_concerto` (`id_concerto`),
  KEY `id_spettatore` (`id_spettatore`),
  CONSTRAINT `biglietto_ibfk_1` FOREIGN KEY (`id_concerto`) REFERENCES `concerto` (`id_concerto`) ON UPDATE CASCADE,
  CONSTRAINT `biglietto_ibfk_2` FOREIGN KEY (`id_spettatore`) REFERENCES `spettatore` (`id_spettatore`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biglietto`
--

LOCK TABLES `biglietto` WRITE;
/*!40000 ALTER TABLE `biglietto` DISABLE KEYS */;
/*!40000 ALTER TABLE `biglietto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brano`
--

DROP TABLE IF EXISTS `brano`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `brano` (
  `id_brano` int(11) NOT NULL AUTO_INCREMENT,
  `Titolo` varchar(150) NOT NULL,
  `DurataSec` int(11) DEFAULT NULL CHECK (`DurataSec` > 0),
  `AnnoPubbl` year(4) DEFAULT NULL,
  `id_album` int(11) NOT NULL,
  PRIMARY KEY (`id_brano`),
  KEY `id_album` (`id_album`),
  CONSTRAINT `brano_ibfk_1` FOREIGN KEY (`id_album`) REFERENCES `album` (`id_album`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brano`
--

LOCK TABLES `brano` WRITE;
/*!40000 ALTER TABLE `brano` DISABLE KEYS */;
/*!40000 ALTER TABLE `brano` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compone`
--

DROP TABLE IF EXISTS `compone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `compone` (
  `id_artista` int(11) NOT NULL,
  `id_brano` int(11) NOT NULL,
  PRIMARY KEY (`id_artista`,`id_brano`),
  KEY `id_brano` (`id_brano`),
  CONSTRAINT `compone_ibfk_1` FOREIGN KEY (`id_artista`) REFERENCES `artista` (`id_artista`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `compone_ibfk_2` FOREIGN KEY (`id_brano`) REFERENCES `brano` (`id_brano`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compone`
--

LOCK TABLES `compone` WRITE;
/*!40000 ALTER TABLE `compone` DISABLE KEYS */;
/*!40000 ALTER TABLE `compone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comune`
--

DROP TABLE IF EXISTS `comune`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comune` (
  `id_comune` int(11) NOT NULL AUTO_INCREMENT,
  `denominazione` varchar(100) NOT NULL,
  `id_provincia` int(11) NOT NULL,
  PRIMARY KEY (`id_comune`),
  KEY `id_provincia` (`id_provincia`),
  CONSTRAINT `comune_ibfk_1` FOREIGN KEY (`id_provincia`) REFERENCES `provincia` (`id_provincia`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comune`
--

LOCK TABLES `comune` WRITE;
/*!40000 ALTER TABLE `comune` DISABLE KEYS */;
INSERT INTO `comune` VALUES
(1,'Alessandria',1),
(2,'Asti',2),
(3,'Biella',3),
(4,'Cuneo',4),
(5,'Novara',5),
(6,'Torino',6),
(7,'Verbania',7),
(8,'Vercelli',8),
(9,'Aosta',9),
(10,'Bergamo',10),
(11,'Brescia',11),
(12,'Como',12),
(13,'Cremona',13),
(14,'Lecco',14),
(15,'Lodi',15),
(16,'Mantova',16),
(17,'Milano',17),
(18,'Monza',18),
(19,'Pavia',19),
(20,'Sondrio',20),
(21,'Varese',21),
(22,'Bolzano',22),
(23,'Trento',23),
(24,'Belluno',24),
(25,'Padova',25),
(26,'Rovigo',26),
(27,'Treviso',27),
(28,'Venezia',28),
(29,'Verona',29),
(30,'Vicenza',30),
(31,'Gorizia',31),
(32,'Pordenone',32),
(33,'Trieste',33),
(34,'Udine',34),
(35,'Genova',35),
(36,'Imperia',36),
(37,'La Spezia',37),
(38,'Savona',38),
(39,'Bologna',39),
(40,'Ferrara',40),
(41,'Forlì',41),
(42,'Modena',42),
(43,'Parma',43),
(44,'Piacenza',44),
(45,'Ravenna',45),
(46,'Reggio nell\'Emilia',46),
(47,'Rimini',47),
(48,'Arezzo',48),
(49,'Firenze',49),
(50,'Grosseto',50),
(51,'Livorno',51),
(52,'Lucca',52),
(53,'Massa',53),
(54,'Pisa',54),
(55,'Pistoia',55),
(56,'Prato',56),
(57,'Siena',57),
(58,'Perugia',58),
(59,'Terni',59),
(60,'Ancona',60),
(61,'Ascoli Piceno',61),
(62,'Fermo',62),
(63,'Macerata',63),
(64,'Pesaro',64),
(65,'Frosinone',65),
(66,'Latina',66),
(67,'Rieti',67),
(68,'Roma',68),
(69,'Viterbo',69),
(70,'L\'Aquila',70),
(71,'Chieti',71),
(72,'Pescara',72),
(73,'Teramo',73),
(74,'Campobasso',74),
(75,'Isernia',75),
(76,'Avellino',76),
(77,'Benevento',77),
(78,'Caserta',78),
(79,'Napoli',79),
(80,'Salerno',80),
(81,'Bari',81),
(82,'Barletta',82),
(83,'Brindisi',83),
(84,'Foggia',84),
(85,'Lecce',85),
(86,'Taranto',86),
(87,'Matera',87),
(88,'Potenza',88),
(89,'Catanzaro',89),
(90,'Cosenza',90),
(91,'Crotone',91),
(92,'Reggio Calabria',92),
(93,'Vibo Valentia',93),
(94,'Agrigento',94),
(95,'Caltanissetta',95),
(96,'Catania',96),
(97,'Enna',97),
(98,'Messina',98),
(99,'Palermo',99),
(100,'Ragusa',100),
(101,'Siracusa',101),
(102,'Trapani',102),
(103,'Cagliari',103),
(104,'Nuoro',104),
(105,'Oristano',105),
(106,'Sassari',106),
(107,'Carbonia',107);
/*!40000 ALTER TABLE `comune` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `concerto`
--

DROP TABLE IF EXISTS `concerto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `concerto` (
  `id_concerto` int(11) NOT NULL AUTO_INCREMENT,
  `Data` date NOT NULL,
  `OraInizio` time NOT NULL,
  `PrezzoBiglietto` decimal(8,2) NOT NULL CHECK (`PrezzoBiglietto` >= 0),
  `id_palco` int(11) NOT NULL,
  PRIMARY KEY (`id_concerto`),
  KEY `id_palco` (`id_palco`),
  CONSTRAINT `concerto_ibfk_1` FOREIGN KEY (`id_palco`) REFERENCES `palco` (`id_palco`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `concerto`
--

LOCK TABLES `concerto` WRITE;
/*!40000 ALTER TABLE `concerto` DISABLE KEYS */;
/*!40000 ALTER TABLE `concerto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `continente`
--

DROP TABLE IF EXISTS `continente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `continente` (
  `id_continente` int(11) NOT NULL AUTO_INCREMENT,
  `denominazione` varchar(50) NOT NULL,
  PRIMARY KEY (`id_continente`),
  UNIQUE KEY `denominazione` (`denominazione`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `continente`
--

LOCK TABLES `continente` WRITE;
/*!40000 ALTER TABLE `continente` DISABLE KEYS */;
INSERT INTO `continente` VALUES
(3,'Africa'),
(4,'America del Nord'),
(5,'America del Sud'),
(2,'Asia'),
(1,'Europa'),
(6,'Oceania');
/*!40000 ALTER TABLE `continente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nazione`
--

DROP TABLE IF EXISTS `nazione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nazione` (
  `id_nazione` int(11) NOT NULL AUTO_INCREMENT,
  `denominazione` varchar(80) NOT NULL,
  `id_continente` int(11) NOT NULL,
  PRIMARY KEY (`id_nazione`),
  UNIQUE KEY `denominazione` (`denominazione`),
  KEY `id_continente` (`id_continente`),
  CONSTRAINT `nazione_ibfk_1` FOREIGN KEY (`id_continente`) REFERENCES `continente` (`id_continente`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nazione`
--

LOCK TABLES `nazione` WRITE;
/*!40000 ALTER TABLE `nazione` DISABLE KEYS */;
INSERT INTO `nazione` VALUES
(1,'Italia',1),
(2,'Francia',1),
(3,'Germania',1),
(4,'Spagna',1),
(5,'Regno Unito',1),
(6,'Irlanda',1),
(7,'Paesi Bassi',1),
(8,'Belgio',1),
(9,'Svizzera',1),
(10,'Austria',1),
(11,'Portogallo',1),
(12,'Grecia',1),
(13,'Svezia',1),
(14,'Norvegia',1),
(15,'Danimarca',1),
(16,'Finlandia',1),
(17,'Polonia',1),
(18,'Giappone',2),
(19,'Corea del Sud',2),
(20,'Cina',2),
(21,'India',2),
(22,'Israele',2),
(23,'Thailandia',2),
(24,'Nigeria',3),
(25,'Sudafrica',3),
(26,'Egitto',3),
(27,'Marocco',3),
(28,'Ghana',3),
(29,'Kenya',3),
(30,'Stati Uniti',4),
(31,'Canada',4),
(32,'Messico',4),
(33,'Giamaica',4),
(34,'Cuba',4),
(35,'Brasile',5),
(36,'Argentina',5),
(37,'Colombia',5),
(38,'Cile',5),
(39,'Perù',5),
(40,'Uruguay',5),
(41,'Australia',6),
(42,'Nuova Zelanda',6);
/*!40000 ALTER TABLE `nazione` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `palco`
--

DROP TABLE IF EXISTS `palco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `palco` (
  `id_palco` int(11) NOT NULL AUTO_INCREMENT,
  `Denominazione` varchar(100) NOT NULL,
  `CapienzaMax` int(11) NOT NULL CHECK (`CapienzaMax` > 0),
  `TipoCopertura` varchar(50) DEFAULT NULL,
  `id_area_eventi` int(11) NOT NULL,
  PRIMARY KEY (`id_palco`),
  KEY `id_area_eventi` (`id_area_eventi`),
  CONSTRAINT `palco_ibfk_1` FOREIGN KEY (`id_area_eventi`) REFERENCES `area_eventi` (`id_area_eventi`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `palco`
--

LOCK TABLES `palco` WRITE;
/*!40000 ALTER TABLE `palco` DISABLE KEYS */;
/*!40000 ALTER TABLE `palco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personale_sicurezza`
--

DROP TABLE IF EXISTS `personale_sicurezza`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `personale_sicurezza` (
  `id_personale_sicurezza` int(11) NOT NULL AUTO_INCREMENT,
  `Nome` varchar(50) NOT NULL,
  `Cognome` varchar(50) NOT NULL,
  `Qualifica` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_personale_sicurezza`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personale_sicurezza`
--

LOCK TABLES `personale_sicurezza` WRITE;
/*!40000 ALTER TABLE `personale_sicurezza` DISABLE KEYS */;
/*!40000 ALTER TABLE `personale_sicurezza` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provincia`
--

DROP TABLE IF EXISTS `provincia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `provincia` (
  `id_provincia` int(11) NOT NULL AUTO_INCREMENT,
  `denominazione` varchar(50) NOT NULL,
  `id_regione` int(11) NOT NULL,
  PRIMARY KEY (`id_provincia`),
  KEY `id_regione` (`id_regione`),
  CONSTRAINT `provincia_ibfk_1` FOREIGN KEY (`id_regione`) REFERENCES `regione` (`id_regione`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provincia`
--

LOCK TABLES `provincia` WRITE;
/*!40000 ALTER TABLE `provincia` DISABLE KEYS */;
INSERT INTO `provincia` VALUES
(1,'Alessandria',1),
(2,'Asti',1),
(3,'Biella',1),
(4,'Cuneo',1),
(5,'Novara',1),
(6,'Torino',1),
(7,'Verbano-Cusio-Ossola',1),
(8,'Vercelli',1),
(9,'Aosta',2),
(10,'Bergamo',3),
(11,'Brescia',3),
(12,'Como',3),
(13,'Cremona',3),
(14,'Lecco',3),
(15,'Lodi',3),
(16,'Mantova',3),
(17,'Milano',3),
(18,'Monza e della Brianza',3),
(19,'Pavia',3),
(20,'Sondrio',3),
(21,'Varese',3),
(22,'Bolzano',4),
(23,'Trento',4),
(24,'Belluno',5),
(25,'Padova',5),
(26,'Rovigo',5),
(27,'Treviso',5),
(28,'Venezia',5),
(29,'Verona',5),
(30,'Vicenza',5),
(31,'Gorizia',6),
(32,'Pordenone',6),
(33,'Trieste',6),
(34,'Udine',6),
(35,'Genova',7),
(36,'Imperia',7),
(37,'La Spezia',7),
(38,'Savona',7),
(39,'Bologna',8),
(40,'Ferrara',8),
(41,'Forlì-Cesena',8),
(42,'Modena',8),
(43,'Parma',8),
(44,'Piacenza',8),
(45,'Ravenna',8),
(46,'Reggio nell\'Emilia',8),
(47,'Rimini',8),
(48,'Arezzo',9),
(49,'Firenze',9),
(50,'Grosseto',9),
(51,'Livorno',9),
(52,'Lucca',9),
(53,'Massa-Carrara',9),
(54,'Pisa',9),
(55,'Pistoia',9),
(56,'Prato',9),
(57,'Siena',9),
(58,'Perugia',10),
(59,'Terni',10),
(60,'Ancona',11),
(61,'Ascoli Piceno',11),
(62,'Fermo',11),
(63,'Macerata',11),
(64,'Pesaro e Urbino',11),
(65,'Frosinone',12),
(66,'Latina',12),
(67,'Rieti',12),
(68,'Roma',12),
(69,'Viterbo',12),
(70,'L\'Aquila',13),
(71,'Chieti',13),
(72,'Pescara',13),
(73,'Teramo',13),
(74,'Campobasso',14),
(75,'Isernia',14),
(76,'Avellino',15),
(77,'Benevento',15),
(78,'Caserta',15),
(79,'Napoli',15),
(80,'Salerno',15),
(81,'Bari',16),
(82,'Barletta-Andria-Trani',16),
(83,'Brindisi',16),
(84,'Foggia',16),
(85,'Lecce',16),
(86,'Taranto',16),
(87,'Matera',17),
(88,'Potenza',17),
(89,'Catanzaro',18),
(90,'Cosenza',18),
(91,'Crotone',18),
(92,'Reggio Calabria',18),
(93,'Vibo Valentia',18),
(94,'Agrigento',19),
(95,'Caltanissetta',19),
(96,'Catania',19),
(97,'Enna',19),
(98,'Messina',19),
(99,'Palermo',19),
(100,'Ragusa',19),
(101,'Siracusa',19),
(102,'Trapani',19),
(103,'Cagliari',20),
(104,'Nuoro',20),
(105,'Oristano',20),
(106,'Sassari',20),
(107,'Sud Sardegna',20);
/*!40000 ALTER TABLE `provincia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regione`
--

DROP TABLE IF EXISTS `regione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `regione` (
  `id_regione` int(11) NOT NULL AUTO_INCREMENT,
  `denominazione` varchar(50) NOT NULL,
  PRIMARY KEY (`id_regione`),
  UNIQUE KEY `denominazione` (`denominazione`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regione`
--

LOCK TABLES `regione` WRITE;
/*!40000 ALTER TABLE `regione` DISABLE KEYS */;
INSERT INTO `regione` VALUES
(13,'Abruzzo'),
(17,'Basilicata'),
(18,'Calabria'),
(15,'Campania'),
(8,'Emilia-Romagna'),
(6,'Friuli-Venezia Giulia'),
(12,'Lazio'),
(7,'Liguria'),
(3,'Lombardia'),
(11,'Marche'),
(14,'Molise'),
(1,'Piemonte'),
(16,'Puglia'),
(20,'Sardegna'),
(19,'Sicilia'),
(9,'Toscana'),
(4,'Trentino-Alto Adige'),
(10,'Umbria'),
(2,'Valle d\'Aosta'),
(5,'Veneto');
/*!40000 ALTER TABLE `regione` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `si_esibisce`
--

DROP TABLE IF EXISTS `si_esibisce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `si_esibisce` (
  `id_concerto` int(11) NOT NULL,
  `id_artista` int(11) NOT NULL,
  PRIMARY KEY (`id_concerto`,`id_artista`),
  KEY `id_artista` (`id_artista`),
  CONSTRAINT `si_esibisce_ibfk_1` FOREIGN KEY (`id_concerto`) REFERENCES `concerto` (`id_concerto`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `si_esibisce_ibfk_2` FOREIGN KEY (`id_artista`) REFERENCES `artista` (`id_artista`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `si_esibisce`
--

LOCK TABLES `si_esibisce` WRITE;
/*!40000 ALTER TABLE `si_esibisce` DISABLE KEYS */;
/*!40000 ALTER TABLE `si_esibisce` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `spettatore`
--

DROP TABLE IF EXISTS `spettatore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `spettatore` (
  `id_spettatore` int(11) NOT NULL AUTO_INCREMENT,
  `Nome` varchar(50) NOT NULL,
  `Cognome` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `DataNascita` date DEFAULT NULL,
  PRIMARY KEY (`id_spettatore`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spettatore`
--

LOCK TABLES `spettatore` WRITE;
/*!40000 ALTER TABLE `spettatore` DISABLE KEYS */;
/*!40000 ALTER TABLE `spettatore` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supervisiona`
--

DROP TABLE IF EXISTS `supervisiona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supervisiona` (
  `id_palco` int(11) NOT NULL,
  `id_personale_sicurezza` int(11) NOT NULL,
  `DataTurno` date NOT NULL,
  `OraInizio` time NOT NULL,
  `OraFine` time NOT NULL,
  PRIMARY KEY (`id_palco`,`id_personale_sicurezza`,`DataTurno`,`OraInizio`),
  KEY `id_personale_sicurezza` (`id_personale_sicurezza`),
  CONSTRAINT `supervisiona_ibfk_1` FOREIGN KEY (`id_palco`) REFERENCES `palco` (`id_palco`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `supervisiona_ibfk_2` FOREIGN KEY (`id_personale_sicurezza`) REFERENCES `personale_sicurezza` (`id_personale_sicurezza`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`OraFine` > `OraInizio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supervisiona`
--

LOCK TABLES `supervisiona` WRITE;
/*!40000 ALTER TABLE `supervisiona` DISABLE KEYS */;
/*!40000 ALTER TABLE `supervisiona` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 21:53:10
