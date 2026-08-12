-- MySQL dump 10.13  Distrib 9.6.0, for Linux (x86_64)
--
-- Host: localhost    Database: sistem_perpustakaan
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '00610bb7-3bf3-11f1-af68-8c04ba0dd73a:1-42';

--
-- Table structure for table `ANGGOTA`
--

DROP TABLE IF EXISTS `ANGGOTA`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ANGGOTA` (
  `id_anggota` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `no_telp` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_bergabung` date NOT NULL,
  PRIMARY KEY (`id_anggota`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ANGGOTA`
--

LOCK TABLES `ANGGOTA` WRITE;
/*!40000 ALTER TABLE `ANGGOTA` DISABLE KEYS */;
INSERT INTO `ANGGOTA` VALUES ('A001','Zahid Ahnaful','Ponorogo','08123456789','2025-09-01'),('A002','Giorno Giovanna','Surakarta','08987654321','2025-09-01');
/*!40000 ALTER TABLE `ANGGOTA` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BUKU`
--

DROP TABLE IF EXISTS `BUKU`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BUKU` (
  `isbn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `judul` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengarang` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tahun_terbit` int DEFAULT NULL,
  `stok` int DEFAULT '0',
  `id_kategori` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`isbn`),
  KEY `id_kategori` (`id_kategori`),
  CONSTRAINT `BUKU_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `KATEGORI` (`id_kategori`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BUKU`
--

LOCK TABLES `BUKU` WRITE;
/*!40000 ALTER TABLE `BUKU` DISABLE KEYS */;
INSERT INTO `BUKU` VALUES ('978-602-01','Pemrograman Python Lanjut','Ahmad Ridwan',2022,10,'KAT01'),('978-602-02','Basis Data Relasional','Budi Santoso',2021,5,'KAT01'),('978-602-03','Jaringan Komputer & Keamanan','Eko Prasetyo',2023,7,'KAT01');
/*!40000 ALTER TABLE `BUKU` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `KATEGORI`
--

DROP TABLE IF EXISTS `KATEGORI`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `KATEGORI` (
  `id_kategori` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kategori` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `KATEGORI`
--

LOCK TABLES `KATEGORI` WRITE;
/*!40000 ALTER TABLE `KATEGORI` DISABLE KEYS */;
INSERT INTO `KATEGORI` VALUES ('KAT01','Informatika'),('KAT02','Sistem Informasi'),('KAT03','Sains & Matematika');
/*!40000 ALTER TABLE `KATEGORI` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PEMINJAMAN`
--

DROP TABLE IF EXISTS `PEMINJAMAN`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PEMINJAMAN` (
  `no_pinjam` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali_seharusnya` date NOT NULL,
  `id_anggota` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_petugas` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isbn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`no_pinjam`),
  KEY `id_anggota` (`id_anggota`),
  KEY `id_petugas` (`id_petugas`),
  KEY `isbn` (`isbn`),
  CONSTRAINT `PEMINJAMAN_ibfk_1` FOREIGN KEY (`id_anggota`) REFERENCES `ANGGOTA` (`id_anggota`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `PEMINJAMAN_ibfk_2` FOREIGN KEY (`id_petugas`) REFERENCES `PETUGAS` (`id_petugas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `PEMINJAMAN_ibfk_3` FOREIGN KEY (`isbn`) REFERENCES `BUKU` (`isbn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PEMINJAMAN`
--

LOCK TABLES `PEMINJAMAN` WRITE;
/*!40000 ALTER TABLE `PEMINJAMAN` DISABLE KEYS */;
/*!40000 ALTER TABLE `PEMINJAMAN` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PENGEMBALIAN`
--

DROP TABLE IF EXISTS `PENGEMBALIAN`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PENGEMBALIAN` (
  `no_kembali` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_pinjam` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_aktual_kembali` date NOT NULL,
  `denda` decimal(10,2) DEFAULT '0.00',
  `id_petugas` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`no_kembali`),
  KEY `no_pinjam` (`no_pinjam`),
  KEY `id_petugas` (`id_petugas`),
  CONSTRAINT `PENGEMBALIAN_ibfk_1` FOREIGN KEY (`no_pinjam`) REFERENCES `PEMINJAMAN` (`no_pinjam`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `PENGEMBALIAN_ibfk_2` FOREIGN KEY (`id_petugas`) REFERENCES `PETUGAS` (`id_petugas`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PENGEMBALIAN`
--

LOCK TABLES `PENGEMBALIAN` WRITE;
/*!40000 ALTER TABLE `PENGEMBALIAN` DISABLE KEYS */;
/*!40000 ALTER TABLE `PENGEMBALIAN` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PETUGAS`
--

DROP TABLE IF EXISTS `PETUGAS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PETUGAS` (
  `id_petugas` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_petugas` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shift` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp_petugas` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_petugas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PETUGAS`
--

LOCK TABLES `PETUGAS` WRITE;
/*!40000 ALTER TABLE `PETUGAS` DISABLE KEYS */;
/*!40000 ALTER TABLE `PETUGAS` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-12 17:36:51
