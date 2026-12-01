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
  `CodiceAlbum` int(11) NOT NULL AUTO_INCREMENT,
  `Titolo` varchar(150) NOT NULL,
  `TracceTotali` int(11) DEFAULT NULL CHECK (`TracceTotali` > 0),
  PRIMARY KEY (`CodiceAlbum`)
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
  `CodiceArea` int(11) NOT NULL AUTO_INCREMENT,
  `NomeArea` varchar(100) NOT NULL,
  `Citta` int(11) NOT NULL,
  PRIMARY KEY (`CodiceArea`),
  KEY `Citta` (`Citta`),
  CONSTRAINT `area_eventi_ibfk_1` FOREIGN KEY (`Citta`) REFERENCES `comune` (`CodiceComune`) ON UPDATE CASCADE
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
  `CodiceArtista` int(11) NOT NULL AUTO_INCREMENT,
  `NomeArte` varchar(100) NOT NULL,
  `GenerePrincipale` varchar(50) DEFAULT NULL,
  `AnnoInizio` year(4) DEFAULT NULL,
  `CodiceNazione` int(11) NOT NULL,
  PRIMARY KEY (`CodiceArtista`),
  KEY `CodiceNazione` (`CodiceNazione`),
  CONSTRAINT `artista_ibfk_1` FOREIGN KEY (`CodiceNazione`) REFERENCES `nazione` (`CodiceNazione`) ON UPDATE CASCADE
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
  `CodiceTicket` int(11) NOT NULL AUTO_INCREMENT,
  `DataEmissione` date NOT NULL,
  `CodiceConcerto` int(11) NOT NULL,
  `CodiceUtente` int(11) NOT NULL,
  PRIMARY KEY (`CodiceTicket`),
  KEY `CodiceConcerto` (`CodiceConcerto`),
  KEY `CodiceUtente` (`CodiceUtente`),
  CONSTRAINT `biglietto_ibfk_1` FOREIGN KEY (`CodiceConcerto`) REFERENCES `concerto` (`CodiceConcerto`) ON UPDATE CASCADE,
  CONSTRAINT `biglietto_ibfk_2` FOREIGN KEY (`CodiceUtente`) REFERENCES `spettatore` (`CodiceUtente`) ON UPDATE CASCADE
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
  `CodiceBrano` int(11) NOT NULL AUTO_INCREMENT,
  `Titolo` varchar(150) NOT NULL,
  `DurataSec` int(11) DEFAULT NULL CHECK (`DurataSec` > 0),
  `AnnoPubbl` year(4) DEFAULT NULL,
  `CodiceAlbum` int(11) NOT NULL,
  PRIMARY KEY (`CodiceBrano`),
  KEY `CodiceAlbum` (`CodiceAlbum`),
  CONSTRAINT `brano_ibfk_1` FOREIGN KEY (`CodiceAlbum`) REFERENCES `album` (`CodiceAlbum`) ON UPDATE CASCADE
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
  `CodiceArtista` int(11) NOT NULL,
  `CodiceBrano` int(11) NOT NULL,
  PRIMARY KEY (`CodiceArtista`,`CodiceBrano`),
  KEY `CodiceBrano` (`CodiceBrano`),
  CONSTRAINT `compone_ibfk_1` FOREIGN KEY (`CodiceArtista`) REFERENCES `artista` (`CodiceArtista`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `compone_ibfk_2` FOREIGN KEY (`CodiceBrano`) REFERENCES `brano` (`CodiceBrano`) ON DELETE CASCADE ON UPDATE CASCADE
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
  `CodiceComune` int(11) NOT NULL AUTO_INCREMENT,
  `NomeComune` varchar(100) NOT NULL,
  `CAP` char(5) DEFAULT NULL,
  `CodiceProvincia` int(11) NOT NULL,
  PRIMARY KEY (`CodiceComune`),
  KEY `CodiceProvincia` (`CodiceProvincia`),
  CONSTRAINT `comune_ibfk_1` FOREIGN KEY (`CodiceProvincia`) REFERENCES `provincia` (`CodiceProvincia`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comune`
--

LOCK TABLES `comune` WRITE;
/*!40000 ALTER TABLE `comune` DISABLE KEYS */;
INSERT INTO `comune` VALUES
(1,'Alessandria',NULL,1),
(2,'Asti',NULL,2),
(3,'Biella',NULL,3),
(4,'Cuneo',NULL,4),
(5,'Novara',NULL,5),
(6,'Torino',NULL,6),
(7,'Verbania',NULL,7),
(8,'Vercelli',NULL,8),
(9,'Aosta',NULL,9),
(10,'Bergamo',NULL,10),
(11,'Brescia',NULL,11),
(12,'Como',NULL,12),
(13,'Cremona',NULL,13),
(14,'Lecco',NULL,14),
(15,'Lodi',NULL,15),
(16,'Mantova',NULL,16),
(17,'Milano',NULL,17),
(18,'Monza',NULL,18),
(19,'Pavia',NULL,19),
(20,'Sondrio',NULL,20),
(21,'Varese',NULL,21),
(22,'Bolzano',NULL,22),
(23,'Trento',NULL,23),
(24,'Belluno',NULL,24),
(25,'Padova',NULL,25),
(26,'Rovigo',NULL,26),
(27,'Treviso',NULL,27),
(28,'Venezia',NULL,28),
(29,'Verona',NULL,29),
(30,'Vicenza',NULL,30),
(31,'Gorizia',NULL,31),
(32,'Pordenone',NULL,32),
(33,'Trieste',NULL,33),
(34,'Udine',NULL,34),
(35,'Genova',NULL,35),
(36,'Imperia',NULL,36),
(37,'La Spezia',NULL,37),
(38,'Savona',NULL,38),
(39,'Bologna',NULL,39),
(40,'Ferrara',NULL,40),
(41,'Forlì',NULL,41),
(42,'Modena',NULL,42),
(43,'Parma',NULL,43),
(44,'Piacenza',NULL,44),
(45,'Ravenna',NULL,45),
(46,'Reggio nell\'Emilia',NULL,46),
(47,'Rimini',NULL,47),
(48,'Arezzo',NULL,48),
(49,'Firenze',NULL,49),
(50,'Grosseto',NULL,50),
(51,'Livorno',NULL,51),
(52,'Lucca',NULL,52),
(53,'Massa',NULL,53),
(54,'Pisa',NULL,54),
(55,'Pistoia',NULL,55),
(56,'Prato',NULL,56),
(57,'Siena',NULL,57),
(58,'Perugia',NULL,58),
(59,'Terni',NULL,59),
(60,'Ancona',NULL,60),
(61,'Ascoli Piceno',NULL,61),
(62,'Fermo',NULL,62),
(63,'Macerata',NULL,63),
(64,'Pesaro',NULL,64),
(65,'Frosinone',NULL,65),
(66,'Latina',NULL,66),
(67,'Rieti',NULL,67),
(68,'Roma',NULL,68),
(69,'Viterbo',NULL,69),
(70,'L\'Aquila',NULL,70),
(71,'Chieti',NULL,71),
(72,'Pescara',NULL,72),
(73,'Teramo',NULL,73),
(74,'Campobasso',NULL,74),
(75,'Isernia',NULL,75),
(76,'Avellino',NULL,76),
(77,'Benevento',NULL,77),
(78,'Caserta',NULL,78),
(79,'Napoli',NULL,79),
(80,'Salerno',NULL,80),
(81,'Bari',NULL,81),
(82,'Barletta',NULL,82),
(83,'Brindisi',NULL,83),
(84,'Foggia',NULL,84),
(85,'Lecce',NULL,85),
(86,'Taranto',NULL,86),
(87,'Matera',NULL,87),
(88,'Potenza',NULL,88),
(89,'Catanzaro',NULL,89),
(90,'Cosenza',NULL,90),
(91,'Crotone',NULL,91),
(92,'Reggio Calabria',NULL,92),
(93,'Vibo Valentia',NULL,93),
(94,'Agrigento',NULL,94),
(95,'Caltanissetta',NULL,95),
(96,'Catania',NULL,96),
(97,'Enna',NULL,97),
(98,'Messina',NULL,98),
(99,'Palermo',NULL,99),
(100,'Ragusa',NULL,100),
(101,'Siracusa',NULL,101),
(102,'Trapani',NULL,102),
(103,'Cagliari',NULL,103),
(104,'Nuoro',NULL,104),
(105,'Oristano',NULL,105),
(106,'Sassari',NULL,106),
(107,'Carbonia',NULL,107);
/*!40000 ALTER TABLE `comune` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `concerto`
--

DROP TABLE IF EXISTS `concerto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `concerto` (
  `CodiceConcerto` int(11) NOT NULL AUTO_INCREMENT,
  `Data` date NOT NULL,
  `OraInizio` time NOT NULL,
  `PrezzoBiglietto` decimal(8,2) NOT NULL CHECK (`PrezzoBiglietto` >= 0),
  `CodicePalco` int(11) NOT NULL,
  PRIMARY KEY (`CodiceConcerto`),
  KEY `CodicePalco` (`CodicePalco`),
  CONSTRAINT `concerto_ibfk_1` FOREIGN KEY (`CodicePalco`) REFERENCES `palco` (`CodicePalco`) ON UPDATE CASCADE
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
  `CodiceContinente` int(11) NOT NULL AUTO_INCREMENT,
  `NomeContinente` varchar(50) NOT NULL,
  PRIMARY KEY (`CodiceContinente`),
  UNIQUE KEY `NomeContinente` (`NomeContinente`)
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
  `CodiceNazione` int(11) NOT NULL AUTO_INCREMENT,
  `NomeNazione` varchar(80) NOT NULL,
  `CodiceContinente` int(11) NOT NULL,
  PRIMARY KEY (`CodiceNazione`),
  UNIQUE KEY `NomeNazione` (`NomeNazione`),
  KEY `CodiceContinente` (`CodiceContinente`),
  CONSTRAINT `nazione_ibfk_1` FOREIGN KEY (`CodiceContinente`) REFERENCES `continente` (`CodiceContinente`) ON UPDATE CASCADE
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
  `CodicePalco` int(11) NOT NULL AUTO_INCREMENT,
  `Denominazione` varchar(100) NOT NULL,
  `CapienzaMax` int(11) NOT NULL CHECK (`CapienzaMax` > 0),
  `TipoCopertura` varchar(50) DEFAULT NULL,
  `CodiceArea` int(11) NOT NULL,
  PRIMARY KEY (`CodicePalco`),
  KEY `CodiceArea` (`CodiceArea`),
  CONSTRAINT `palco_ibfk_1` FOREIGN KEY (`CodiceArea`) REFERENCES `area_eventi` (`CodiceArea`) ON UPDATE CASCADE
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
  `CodiceOperatore` int(11) NOT NULL AUTO_INCREMENT,
  `Nome` varchar(50) NOT NULL,
  `Cognome` varchar(50) NOT NULL,
  `Qualifica` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`CodiceOperatore`)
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
  `CodiceProvincia` int(11) NOT NULL AUTO_INCREMENT,
  `NomeProvincia` varchar(50) NOT NULL,
  `Sigla` char(2) NOT NULL,
  `CodiceRegione` int(11) NOT NULL,
  PRIMARY KEY (`CodiceProvincia`),
  UNIQUE KEY `Sigla` (`Sigla`),
  KEY `CodiceRegione` (`CodiceRegione`),
  CONSTRAINT `provincia_ibfk_1` FOREIGN KEY (`CodiceRegione`) REFERENCES `regione` (`CodiceRegione`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provincia`
--

LOCK TABLES `provincia` WRITE;
/*!40000 ALTER TABLE `provincia` DISABLE KEYS */;
INSERT INTO `provincia` VALUES
(1,'Alessandria','AL',1),
(2,'Asti','AT',1),
(3,'Biella','BI',1),
(4,'Cuneo','CN',1),
(5,'Novara','NO',1),
(6,'Torino','TO',1),
(7,'Verbano-Cusio-Ossola','VB',1),
(8,'Vercelli','VC',1),
(9,'Aosta','AO',2),
(10,'Bergamo','BG',3),
(11,'Brescia','BS',3),
(12,'Como','CO',3),
(13,'Cremona','CR',3),
(14,'Lecco','LC',3),
(15,'Lodi','LO',3),
(16,'Mantova','MN',3),
(17,'Milano','MI',3),
(18,'Monza e della Brianza','MB',3),
(19,'Pavia','PV',3),
(20,'Sondrio','SO',3),
(21,'Varese','VA',3),
(22,'Bolzano','BZ',4),
(23,'Trento','TN',4),
(24,'Belluno','BL',5),
(25,'Padova','PD',5),
(26,'Rovigo','RO',5),
(27,'Treviso','TV',5),
(28,'Venezia','VE',5),
(29,'Verona','VR',5),
(30,'Vicenza','VI',5),
(31,'Gorizia','GO',6),
(32,'Pordenone','PN',6),
(33,'Trieste','TS',6),
(34,'Udine','UD',6),
(35,'Genova','GE',7),
(36,'Imperia','IM',7),
(37,'La Spezia','SP',7),
(38,'Savona','SV',7),
(39,'Bologna','BO',8),
(40,'Ferrara','FE',8),
(41,'Forlì-Cesena','FC',8),
(42,'Modena','MO',8),
(43,'Parma','PR',8),
(44,'Piacenza','PC',8),
(45,'Ravenna','RA',8),
(46,'Reggio nell\'Emilia','RE',8),
(47,'Rimini','RN',8),
(48,'Arezzo','AR',9),
(49,'Firenze','FI',9),
(50,'Grosseto','GR',9),
(51,'Livorno','LI',9),
(52,'Lucca','LU',9),
(53,'Massa-Carrara','MS',9),
(54,'Pisa','PI',9),
(55,'Pistoia','PT',9),
(56,'Prato','PO',9),
(57,'Siena','SI',9),
(58,'Perugia','PG',10),
(59,'Terni','TR',10),
(60,'Ancona','AN',11),
(61,'Ascoli Piceno','AP',11),
(62,'Fermo','FM',11),
(63,'Macerata','MC',11),
(64,'Pesaro e Urbino','PU',11),
(65,'Frosinone','FR',12),
(66,'Latina','LT',12),
(67,'Rieti','RI',12),
(68,'Roma','RM',12),
(69,'Viterbo','VT',12),
(70,'L\'Aquila','AQ',13),
(71,'Chieti','CH',13),
(72,'Pescara','PE',13),
(73,'Teramo','TE',13),
(74,'Campobasso','CB',14),
(75,'Isernia','IS',14),
(76,'Avellino','AV',15),
(77,'Benevento','BN',15),
(78,'Caserta','CE',15),
(79,'Napoli','NA',15),
(80,'Salerno','SA',15),
(81,'Bari','BA',16),
(82,'Barletta-Andria-Trani','BT',16),
(83,'Brindisi','BR',16),
(84,'Foggia','FG',16),
(85,'Lecce','LE',16),
(86,'Taranto','TA',16),
(87,'Matera','MT',17),
(88,'Potenza','PZ',17),
(89,'Catanzaro','CZ',18),
(90,'Cosenza','CS',18),
(91,'Crotone','KR',18),
(92,'Reggio Calabria','RC',18),
(93,'Vibo Valentia','VV',18),
(94,'Agrigento','AG',19),
(95,'Caltanissetta','CL',19),
(96,'Catania','CT',19),
(97,'Enna','EN',19),
(98,'Messina','ME',19),
(99,'Palermo','PA',19),
(100,'Ragusa','RG',19),
(101,'Siracusa','SR',19),
(102,'Trapani','TP',19),
(103,'Cagliari','CA',20),
(104,'Nuoro','NU',20),
(105,'Oristano','OR',20),
(106,'Sassari','SS',20),
(107,'Sud Sardegna','SU',20);
/*!40000 ALTER TABLE `provincia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regione`
--

DROP TABLE IF EXISTS `regione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `regione` (
  `CodiceRegione` int(11) NOT NULL AUTO_INCREMENT,
  `NomeRegione` varchar(50) NOT NULL,
  PRIMARY KEY (`CodiceRegione`),
  UNIQUE KEY `NomeRegione` (`NomeRegione`)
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
  `CodiceConcerto` int(11) NOT NULL,
  `CodiceArtista` int(11) NOT NULL,
  PRIMARY KEY (`CodiceConcerto`,`CodiceArtista`),
  KEY `CodiceArtista` (`CodiceArtista`),
  CONSTRAINT `si_esibisce_ibfk_1` FOREIGN KEY (`CodiceConcerto`) REFERENCES `concerto` (`CodiceConcerto`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `si_esibisce_ibfk_2` FOREIGN KEY (`CodiceArtista`) REFERENCES `artista` (`CodiceArtista`) ON DELETE CASCADE ON UPDATE CASCADE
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
  `CodiceUtente` int(11) NOT NULL AUTO_INCREMENT,
  `Nome` varchar(50) NOT NULL,
  `Cognome` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `DataNascita` date DEFAULT NULL,
  PRIMARY KEY (`CodiceUtente`),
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
  `CodicePalco` int(11) NOT NULL,
  `CodiceOperatore` int(11) NOT NULL,
  `DataTurno` date NOT NULL,
  `OraInizio` time NOT NULL,
  `OraFine` time NOT NULL,
  PRIMARY KEY (`CodicePalco`,`CodiceOperatore`,`DataTurno`,`OraInizio`),
  KEY `CodiceOperatore` (`CodiceOperatore`),
  CONSTRAINT `supervisiona_ibfk_1` FOREIGN KEY (`CodicePalco`) REFERENCES `palco` (`CodicePalco`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `supervisiona_ibfk_2` FOREIGN KEY (`CodiceOperatore`) REFERENCES `personale_sicurezza` (`CodiceOperatore`) ON DELETE CASCADE ON UPDATE CASCADE,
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

-- Dump completed on 2026-12-01 21:41:28
