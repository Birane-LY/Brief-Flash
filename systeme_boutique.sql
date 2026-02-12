-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: boutique_gestion_systeme
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `Categories`
--

DROP TABLE IF EXISTS `Categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categories` (
  `id_categorie` int NOT NULL AUTO_INCREMENT,
  `nom_categorie` varchar(255) NOT NULL,
  PRIMARY KEY (`id_categorie`),
  UNIQUE KEY `nom_categorie` (`nom_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categories`
--

LOCK TABLES `Categories` WRITE;
/*!40000 ALTER TABLE `Categories` DISABLE KEYS */;
INSERT INTO `Categories` VALUES (5,'Électronique'),(1,'Informatique'),(6,'Matériel'),(4,'Mobilier'),(3,'Papeterie'),(7,'Vêtement');
/*!40000 ALTER TABLE `Categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Comptes`
--

DROP TABLE IF EXISTS `Comptes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Comptes` (
  `id_compte` int NOT NULL AUTO_INCREMENT,
  `mot_de_passe` varchar(255) NOT NULL,
  `date_creation` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_utilisateur` int DEFAULT NULL,
  `date_connexion` datetime DEFAULT NULL,
  `date_deconnexion` datetime DEFAULT NULL,
  PRIMARY KEY (`id_compte`),
  KEY `id_utilisateur` (`id_utilisateur`),
  CONSTRAINT `Comptes_ibfk_1` FOREIGN KEY (`id_utilisateur`) REFERENCES `Utilisateurs` (`id_utilisateur`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Comptes`
--

LOCK TABLES `Comptes` WRITE;
/*!40000 ALTER TABLE `Comptes` DISABLE KEYS */;
INSERT INTO `Comptes` VALUES (1,'0081dbeba936f82429981caed1b00e17ce3101d6d8b008e9ca6618009e54c4f0d53302399771f241354d6ebe51787f8d1331f0da40de3d962c1dcd94d4a1051b','2026-02-10 21:21:29',1,'2026-02-12 10:31:25','2026-02-11 20:15:11'),(2,'fe59c196aabb73b7f988430af611b63fffbdedb686ca215880002a49e2a0af281d4f78820b2fc1fe6c5bd219141b79a2c1d30c979228e2c1ed2ed2f170cd9930','2026-02-10 21:25:30',2,'2026-02-11 13:05:37',NULL),(3,'8657540e0083a2a6323bdb81f633d556e1cfeea61d59c6cc81593be4a057144619c7986d0419039c4c667c16e929b1b7013d8e67c7fcb362574f597fd66e872b','2026-02-10 21:27:52',3,'2026-02-11 08:40:41',NULL),(4,'c66493953940daa9c1d1ee6b6bc1b705393df55675b56236dc9209a8ad5e81d21d04d7640d61fc2867984d942f8f4db554240e0aa7c5a61043e5cc53421179bb','2026-02-10 21:32:32',4,'2026-02-11 13:08:17',NULL),(5,'d53a248aa93d7bc4e6b80cdaa09ca70f9ce0f91b34e066b5acd5c72ca8e10c481a0430fba5663ce7ad6b28d3100c9c5fc829b9d16e3078f663666e7c17b37fdf','2026-02-11 15:46:11',7,'2026-02-11 16:43:25',NULL),(8,'e6cfee65f407f42e784edfc5567fc0b5e9a17a60ad1f0ec8d019cddf1c99489bce2c211ba807382fdd23d517d5c01a0a61aed20d89a9615cb75894639b5dfc03','2026-02-11 16:01:00',10,'2026-02-12 09:42:52','2026-02-12 09:42:54');
/*!40000 ALTER TABLE `Comptes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Mouvements`
--

DROP TABLE IF EXISTS `Mouvements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Mouvements` (
  `id_mouvement` int NOT NULL AUTO_INCREMENT,
  `nature_mouvement` enum('Achat','Vente') NOT NULL,
  `quantite_mouv` int NOT NULL,
  `date_mouvement` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_produit` int DEFAULT NULL,
  PRIMARY KEY (`id_mouvement`),
  KEY `id_produit` (`id_produit`),
  CONSTRAINT `Mouvements_ibfk_1` FOREIGN KEY (`id_produit`) REFERENCES `Produits` (`id_produit`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Mouvements`
--

LOCK TABLES `Mouvements` WRITE;
/*!40000 ALTER TABLE `Mouvements` DISABLE KEYS */;
INSERT INTO `Mouvements` VALUES (1,'Achat',15,'2026-02-10 07:43:38',1),(2,'Achat',10,'2026-02-10 08:47:30',2),(3,'Vente',12,'2026-02-10 10:33:19',1),(4,'Vente',3,'2026-02-10 10:35:06',1),(6,'Achat',20,'2026-02-10 11:21:54',4),(7,'Vente',6,'2026-02-10 13:12:09',2),(8,'Achat',6,'2026-02-10 13:31:36',5),(9,'Achat',30,'2026-02-10 13:41:36',6);
/*!40000 ALTER TABLE `Mouvements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Produits`
--

DROP TABLE IF EXISTS `Produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Produits` (
  `id_produit` int NOT NULL AUTO_INCREMENT,
  `code_produit` varchar(20) DEFAULT NULL,
  `designation` varchar(255) NOT NULL,
  `prix` float NOT NULL,
  `quantite` int DEFAULT '0',
  `statut_produit` enum('Disponible','En rupture') DEFAULT 'Disponible',
  `id_categorie` int DEFAULT NULL,
  `est_actif` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_produit`),
  UNIQUE KEY `code_produit` (`code_produit`),
  KEY `id_categorie` (`id_categorie`),
  CONSTRAINT `Produits_ibfk_1` FOREIGN KEY (`id_categorie`) REFERENCES `Categories` (`id_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Produits`
--

LOCK TABLES `Produits` WRITE;
/*!40000 ALTER TABLE `Produits` DISABLE KEYS */;
INSERT INTO `Produits` VALUES (1,'P001','Ordinateur',150000,0,'En rupture',5,1),(2,'P002','Souris portable',6000,4,'Disponible',5,1),(4,'P004','Pack crayon',800,20,'Disponible',3,1),(5,'P005','Bureau',50000,6,'Disponible',4,1),(6,'P006','T-shirt',1000,30,'Disponible',7,1);
/*!40000 ALTER TABLE `Produits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Utilisateurs`
--

DROP TABLE IF EXISTS `Utilisateurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Utilisateurs` (
  `id_utilisateur` int NOT NULL AUTO_INCREMENT,
  `prenom` varchar(50) DEFAULT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('Admin','Personnel') DEFAULT 'Personnel',
  PRIMARY KEY (`id_utilisateur`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Utilisateurs`
--

LOCK TABLES `Utilisateurs` WRITE;
/*!40000 ALTER TABLE `Utilisateurs` DISABLE KEYS */;
INSERT INTO `Utilisateurs` VALUES (1,'Birane','LY','biranely25@gmail.com','Admin'),(2,'Arame','DIENG','arame.dieng@gmail.com','Personnel'),(3,'Aissatou','CAMARA','aissatou00@gmail.com','Personnel'),(4,'Ibrahima','SAMB','khalilsamb@gmail.sn','Personnel'),(7,'Mariama','DIALLO','mariama.diallo@gmail.com','Personnel'),(10,'Aby','LY','aby@gmail.com','Personnel');
/*!40000 ALTER TABLE `Utilisateurs` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-12 13:14:31
