-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: siakad_sekolah
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `absensi_guru`
--

DROP TABLE IF EXISTS `absensi_guru`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `absensi_guru` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `guru_id` int NOT NULL,
  `kehadiran_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `absensi_guru`
--

LOCK TABLES `absensi_guru` WRITE;
/*!40000 ALTER TABLE `absensi_guru` DISABLE KEYS */;
INSERT INTO `absensi_guru` VALUES (1,'2026-12-14',1,1,'2026-12-14 06:45:07','2026-12-14 06:45:07'),(2,'2026-12-14',2,1,'2026-12-14 06:45:07','2026-12-14 06:45:07'),(3,'2026-12-14',3,1,'2026-12-14 06:45:07','2026-12-14 06:45:07'),(4,'2026-12-14',4,1,'2026-12-14 06:45:07','2026-12-14 06:45:07'),(5,'2026-12-14',5,2,'2026-12-14 06:45:07','2026-12-14 06:45:07');
/*!40000 ALTER TABLE `absensi_guru` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guru`
--

DROP TABLE IF EXISTS `guru`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guru` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_card` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_guru` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mapel_id` int NOT NULL,
  `kode` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jk` enum('L','P') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tmp_lahir` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guru`
--

LOCK TABLES `guru` WRITE;
/*!40000 ALTER TABLE `guru` DISABLE KEYS */;
INSERT INTO `guru` VALUES (1,'00001','198504122010011008','Suwanto',2,'SWN','L','081284501120','Jakarta','1985-04-12','uploads/guru/32141516032024_Guru.png','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(2,'00002','198209182009021004','Ahmad Fauzi, S.Ag.',1,'AFZ','L','081319204411','Bandung','1982-09-18','uploads/guru/04402303012022_images.jpg','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(3,'00003','199006252015032006','Siti Rahmawati, S.Pd.',3,'SRM','P','085710398821','Yogyakarta','1990-06-25','uploads/guru/21201912072020_female.jpg','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(4,'00004','198811032014021003','Budi Santoso, S.Kom.',4,'BDS','L','081299402318','Surabaya','1988-11-03','uploads/guru/32141516032024_Guru.png','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(5,'00005','199203142018012009','Rina Kartika, S.Kom.',5,'RNK','P','081380442190','Semarang','1992-03-14','uploads/guru/21201912072020_female.jpg','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL);
/*!40000 ALTER TABLE `guru` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hari`
--

DROP TABLE IF EXISTS `hari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hari` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_hari` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hari`
--

LOCK TABLES `hari` WRITE;
/*!40000 ALTER TABLE `hari` DISABLE KEYS */;
INSERT INTO `hari` VALUES (1,'Senin','2021-01-11 01:01:19','2021-01-11 01:01:19'),(2,'Selasa','2021-01-11 01:01:19','2021-01-11 01:01:19'),(3,'Rabu','2021-01-11 01:01:19','2021-01-11 01:01:19'),(4,'Kamis','2021-01-11 01:01:19','2021-01-11 01:01:19'),(5,'Jum\'at','2021-01-11 01:01:19','2021-01-11 01:01:19');
/*!40000 ALTER TABLE `hari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jadwal`
--

DROP TABLE IF EXISTS `jadwal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jadwal` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `hari_id` int NOT NULL,
  `kelas_id` int NOT NULL,
  `mapel_id` int NOT NULL,
  `guru_id` int NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `ruang_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jadwal`
--

LOCK TABLES `jadwal` WRITE;
/*!40000 ALTER TABLE `jadwal` DISABLE KEYS */;
INSERT INTO `jadwal` VALUES (1,1,1,2,1,'07:30:00','09:45:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(2,1,1,3,3,'10:15:00','12:30:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(3,1,1,4,4,'13:15:00','16:00:00',5,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(4,1,2,5,5,'13:15:00','16:00:00',6,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(5,1,3,2,1,'13:15:00','16:00:00',3,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(6,2,1,1,2,'07:15:00','09:15:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(7,2,1,5,5,'09:45:00','12:00:00',5,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(8,2,1,2,1,'13:00:00','15:45:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(9,3,1,4,4,'07:15:00','09:15:00',5,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(10,3,1,3,3,'09:45:00','12:00:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(11,3,2,2,1,'13:00:00','15:45:00',2,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(12,4,1,5,5,'07:15:00','09:15:00',6,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(13,4,3,3,3,'09:45:00','12:00:00',3,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(14,4,1,4,4,'13:00:00','15:45:00',5,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(15,5,1,1,2,'07:15:00','09:00:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(16,5,1,2,1,'09:15:00','11:15:00',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(17,5,2,4,4,'13:00:00','15:30:00',5,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL);
/*!40000 ALTER TABLE `jadwal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kehadiran`
--

DROP TABLE IF EXISTS `kehadiran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kehadiran` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ket` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kehadiran`
--

LOCK TABLES `kehadiran` WRITE;
/*!40000 ALTER TABLE `kehadiran` DISABLE KEYS */;
INSERT INTO `kehadiran` VALUES (1,'Hadir','3C0','2021-01-11 01:01:19','2021-01-11 01:01:19'),(2,'Izin','0CF','2021-01-11 01:01:19','2021-01-11 01:01:19'),(3,'Bertugas Keluar','F90','2021-01-11 01:01:19','2021-01-11 01:01:19'),(4,'Sakit','FF0','2021-01-11 01:01:19','2021-01-11 01:01:19'),(5,'Terlambat','7F0','2021-01-11 01:01:19','2021-01-11 01:01:19'),(6,'Tanpa Keterangan','F00','2021-01-11 01:01:19','2021-01-11 01:01:19');
/*!40000 ALTER TABLE `kehadiran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kelas`
--

DROP TABLE IF EXISTS `kelas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kelas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_kelas` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `paket_id` int NOT NULL,
  `guru_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kelas`
--

LOCK TABLES `kelas` WRITE;
/*!40000 ALTER TABLE `kelas` DISABLE KEYS */;
INSERT INTO `kelas` VALUES (1,'X RPL 1',7,1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(2,'XI RPL 1',7,4,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(3,'X EI 1',3,3,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL);
/*!40000 ALTER TABLE `kelas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapel`
--

DROP TABLE IF EXISTS `mapel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapel` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_mapel` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `paket_id` int NOT NULL,
  `kelompok` enum('A','B','C') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapel`
--

LOCK TABLES `mapel` WRITE;
/*!40000 ALTER TABLE `mapel` DISABLE KEYS */;
INSERT INTO `mapel` VALUES (1,'Pendidikan Agama dan Budi Pekerti',9,'A','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(2,'Pendidikan Pancasila dan Kewarganegaraan',9,'A','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(3,'Matematika',9,'A','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(4,'Pemrograman Web dan Perangkat Bergerak',7,'C','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(5,'Basis Data',7,'C','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(6,'Dasar Listrik dan Elektronika',3,'C','2026-12-14 06:45:07','2026-12-14 06:45:07',NULL);
/*!40000 ALTER TABLE `mapel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_resets_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2020_03_12_092809_create_hari_table',1),(5,'2020_03_12_092854_create_guru_table',1),(6,'2020_03_12_092926_create_absensi_guru_table',1),(7,'2020_03_12_092941_create_jadwal_table',1),(8,'2020_03_12_092953_create_kehadiran_table',1),(9,'2020_03_12_093010_create_kelas_table',1),(10,'2020_03_12_093018_create_mapel_table',1),(11,'2020_03_12_093027_create_nilai_table',1),(12,'2020_03_12_093036_create_paket_table',1),(13,'2020_03_12_093050_create_pengumuman_table',1),(14,'2020_03_12_093102_create_rapot_table',1),(15,'2020_03_12_093117_create_ruang_table',1),(16,'2020_03_12_093130_create_siswa_table',1),(17,'2020_03_16_102220_create_ulangan_table',1),(18,'2020_04_07_094355_create_sikap_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nilai`
--

DROP TABLE IF EXISTS `nilai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nilai` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `guru_id` int NOT NULL,
  `kkm` int NOT NULL,
  `deskripsi_a` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi_b` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi_c` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi_d` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nilai`
--

LOCK TABLES `nilai` WRITE;
/*!40000 ALTER TABLE `nilai` DISABLE KEYS */;
INSERT INTO `nilai` VALUES (1,1,75,'Sangat baik dalam memahami dan mengamalkan nilai-nilai Pancasila serta kewarganegaraan di lingkungan sekolah.','Baik dalam memahami materi Pancasila, konstitusi, dan tanggung jawab sebagai warga negara.','Cukup memahami konsep dasar kewarganegaraan, namun perlu lebih aktif dalam diskusi kelas.','Perlu bimbingan lebih lanjut dalam memahami materi dasar Pendidikan Pancasila dan Kewarganegaraan.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(2,2,75,'Sangat baik dalam memahami ajaran agama serta menunjukkan akhlak dan budi pekerti yang teladan.','Baik dalam memahami materi keagamaan dan menerapkannya dalam perilaku sehari-hari.','Cukup memahami materi pokok keagamaan, perlu peningkatan konsistensi dalam praktik ibadah.','Perlu pendampingan tambahan dalam penguasaan materi Pendidikan Agama dan Budi Pekerti.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(3,3,75,'Sangat menguasai konsep logika matematika, aljabar, dan penyelesaian masalah secara sistematis.','Baik dalam menerapkan rumus dan menyelesaikan soal-soal perhitungan matematika.','Cukup mampu menyelesaikan soal dasar, namun perlu latihan lebih rutin pada soal analisis.','Perlu bimbingan intensif pada penguasaan operasi dasar matematika.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(4,4,78,'Sangat mahir merancang antarmuka web responsif serta mengimplementasikan logika aplikasi secara mandiri.','Baik dalam membangun halaman web dinamis menggunakan HTML, CSS, JavaScript, dan PHP.','Cukup memahami struktur dasar pemrograman web, perlu latihan tambahan pada integrasi backend.','Perlu pendampingan praktik laboratorium lebih lanjut pada dasar-dasar pemrograman web.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(5,5,78,'Sangat terampil merancang skema relasional, normalisasi tabel, dan menyusun query SQL kompleks.','Baik dalam membuat database, relasi tabel, serta menjalankan operasi CRUD menggunakan SQL.','Cukup memahami struktur tabel dan query dasar, perlu ketelitian lebih pada relasi antar tabel.','Perlu latihan tambahan dalam perancangan struktur tabel dan penulisan perintah dasar SQL.','2026-12-14 06:45:07','2026-12-14 06:45:07');
/*!40000 ALTER TABLE `nilai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paket`
--

DROP TABLE IF EXISTS `paket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paket` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ket` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paket`
--

LOCK TABLES `paket` WRITE;
/*!40000 ALTER TABLE `paket` DISABLE KEYS */;
INSERT INTO `paket` VALUES (1,'Bisnis kontruksi dan Properti','2021-01-11 01:01:19','2021-01-11 01:01:19'),(2,'Desain Permodelan dan Informasi Bangunan','2021-01-11 01:01:19','2021-01-11 01:01:19'),(3,'Elektronika Industri','2021-01-11 01:01:19','2021-01-11 01:01:19'),(4,'Otomasi Industri','2021-01-11 01:01:19','2021-01-11 01:01:19'),(5,'Teknik Pemesinan','2021-01-11 01:01:19','2021-01-11 01:01:19'),(6,'Teknik dan Bisnis Sepeda Motor','2021-01-11 01:01:19','2021-01-11 01:01:19'),(7,'Rekayasa Perangkat Lunak','2021-01-11 01:01:19','2021-01-11 01:01:19'),(8,'Teknik Pengelasan','2021-01-11 01:01:19','2021-01-11 01:01:19');
/*!40000 ALTER TABLE `paket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengumuman`
--

DROP TABLE IF EXISTS `pengumuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengumuman` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `opsi` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengumuman`
--

LOCK TABLES `pengumuman` WRITE;
/*!40000 ALTER TABLE `pengumuman` DISABLE KEYS */;
INSERT INTO `pengumuman` VALUES (1,'pengumuman','\n<div style=\"line-height: 1.6; color: #212529;\">\n  <div class=\"d-flex align-items-center justify-content-between flex-wrap mb-2\">\n    <h5 class=\"font-weight-bold mb-1\" style=\"color: #1f2d3d;\">\n      <i class=\"fas fa-bullhorn text-warning mr-2\"></i>Informasi Akademik Semester Ganjil 2026/2027\n    </h5>\n    <span class=\"badge badge-info px-2 py-1\">Terbaru</span>\n  </div>\n  <p class=\"text-muted mb-3\" style=\"font-size: 13.5px;\">\n    Diberitahukan kepada seluruh Bapak/Ibu Guru serta Siswa-Siswi <strong>SMK Kusuma Bangsa</strong> terkait agenda akademik akhir semester:\n  </p>\n  <div class=\"p-2 mb-2 rounded\" style=\"background-color: #fff8e6; border: 1px solid #ffe08a;\">\n    <strong>1. Pengisian Nilai &amp; E-Rapot (Guru)</strong><br>\n    <span style=\"font-size: 13.5px;\">Batas akhir input Nilai Ulangan, Nilai Sikap, dan Nilai Rapot di portal SIAKAD paling lambat <strong>Jumat, 18 Desember 2026 pukul 16.00 WIB</strong>.</span>\n  </div>\n  <div class=\"p-2 mb-2 rounded\" style=\"background-color: #eef7fb; border: 1px solid #bee5eb;\">\n    <strong>2. Pembagian Hasil Belajar Siswa</strong><br>\n    <span style=\"font-size: 13.5px;\">Siswa dapat melihat rekap nilai ulangan dan rapot semester secara daring melalui menu <strong>Nilai Rapot</strong> mulai <strong>Sabtu, 19 Desember 2026</strong>.</span>\n  </div>\n  <div class=\"p-2 mb-2 rounded\" style=\"background-color: #f4f6f9; border: 1px solid #d6dce5;\">\n    <strong>3. Presensi Harian Pengajar</strong><br>\n    <span style=\"font-size: 13.5px;\">Bapak/Ibu Guru dimohon melakukan presensi harian melalui menu <strong>Absen</strong> sebelum jam pelajaran pertama dimulai agar status kehadiran di jadwal kelas terbarui otomatis.</span>\n  </div>\n  <p class=\"mb-0 mt-3 text-right\" style=\"font-size: 12.5px; color: #495057;\">\n    <em>Bagian Kurikulum &amp; Akademik SMK Kusuma Bangsa</em>\n  </p>\n</div>\n','2021-01-11 01:01:19','2026-12-14 06:45:07');
/*!40000 ALTER TABLE `pengumuman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rapot`
--

DROP TABLE IF EXISTS `rapot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rapot` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `siswa_id` int NOT NULL,
  `kelas_id` int NOT NULL,
  `guru_id` int NOT NULL,
  `mapel_id` int NOT NULL,
  `p_nilai` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `p_predikat` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `p_deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `k_nilai` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `k_predikat` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `k_deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rapot`
--

LOCK TABLES `rapot` WRITE;
/*!40000 ALTER TABLE `rapot` DISABLE KEYS */;
INSERT INTO `rapot` VALUES (1,1,1,2,1,'90','B','Baik dalam memahami materi keagamaan dan menerapkannya dalam perilaku sehari-hari.','92','A','Sangat baik dalam mempraktikkan ibadah dan menunjukkan sikap santun di lingkungan sekolah.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(2,1,1,1,2,'88','B','Baik dalam memahami materi Pancasila, konstitusi, dan tanggung jawab sebagai warga negara.','90','B','Aktif berdiskusi, disiplin mengikuti tata tertib, dan mampu bekerja sama dalam kelompok.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(3,1,1,3,3,'84','B','Baik dalam menerapkan rumus dan menyelesaikan soal-soal perhitungan matematika.','85','B','Mampu menyajikan langkah penyelesaian soal matematika secara runtut dan tepat.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(4,1,1,4,4,'93','A','Sangat mahir merancang antarmuka web responsif serta mengimplementasikan logika aplikasi secara mandiri.','95','A','Sangat terampil menyelesaikan proyek aplikasi web berbasis Laravel sesuai spesifikasi.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(5,1,1,5,5,'89','B','Baik dalam membuat database, relasi tabel, serta menjalankan operasi CRUD menggunakan SQL.','91','A','Sangat terampil mengimplementasikan rancangan database relasional pada proyek praktikum.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(6,2,1,2,1,'91','A','Sangat baik dalam memahami ajaran agama serta menunjukkan akhlak dan budi pekerti yang teladan.','92','A','Sangat baik dan konsisten dalam praktik keagamaan sehari-hari.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(7,2,1,1,2,'89','B','Baik dalam memahami materi Pancasila, konstitusi, dan tanggung jawab sebagai warga negara.','90','B','Mampu mempresentasikan studi kasus kewarganegaraan dengan jelas.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(8,2,1,3,3,'87','B','Baik dalam menerapkan rumus dan menyelesaikan soal-soal perhitungan matematika.','88','B','Teliti dalam pengolahan data dan pemecahan soal cerita matematika.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(9,2,1,4,4,'89','B','Baik dalam membangun halaman web dinamis menggunakan HTML, CSS, JavaScript, dan PHP.','90','B','Rapi dalam penulisan kode antarmuka halaman web responsif.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(10,2,1,5,5,'90','B','Baik dalam membuat database, relasi tabel, serta menjalankan operasi CRUD menggunakan SQL.','92','A','Sangat baik dalam menyusun ERD dan optimasi query database.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(11,3,1,2,1,'84','B','Baik dalam memahami materi keagamaan dan menerapkannya dalam perilaku sehari-hari.','86','B','Baik dalam pelaksanaan praktik ibadah di sekolah.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(12,3,1,1,2,'84','B','Baik dalam memahami materi Pancasila, konstitusi, dan tanggung jawab sebagai warga negara.','85','B','Menunjukkan sikap kerja sama yang baik dalam kegiatan kelas.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(13,3,1,3,3,'80','C','Cukup mampu menyelesaikan soal dasar, namun perlu latihan lebih rutin pada soal analisis.','82','B','Mampu menyelesaikan tugas praktik perhitungan dengan bimbingan.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(14,3,1,4,4,'86','B','Baik dalam membangun halaman web dinamis menggunakan HTML, CSS, JavaScript, dan PHP.','88','B','Mampu menyelesaikan modul praktikum pemrograman web tepat waktu.','2026-12-14 06:45:07','2026-12-14 06:45:07'),(15,3,1,5,5,'84','B','Baik dalam membuat database, relasi tabel, serta menjalankan operasi CRUD menggunakan SQL.','85','B','Baik dalam pembuatan tabel dan pengisian data praktikum SQL.','2026-12-14 06:45:07','2026-12-14 06:45:07');
/*!40000 ALTER TABLE `rapot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ruang`
--

DROP TABLE IF EXISTS `ruang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ruang` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_ruang` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ruang`
--

LOCK TABLES `ruang` WRITE;
/*!40000 ALTER TABLE `ruang` DISABLE KEYS */;
INSERT INTO `ruang` VALUES (1,'Ruang 01','2021-01-11 01:01:19','2021-01-11 01:01:19'),(2,'Ruang 02','2021-01-11 01:01:19','2021-01-11 01:01:19'),(3,'Ruang 03','2021-01-11 01:01:19','2021-01-11 01:01:19'),(4,'Ruang 04','2021-01-11 01:01:19','2021-01-11 01:01:19'),(5,'Ruang 05','2021-01-11 01:01:19','2021-01-11 01:01:19'),(6,'Ruang 06','2021-01-11 01:01:19','2021-01-11 01:01:19'),(7,'Ruang 07','2021-01-11 01:01:19','2021-01-11 01:01:19'),(8,'Ruang 08','2021-01-11 01:01:19','2021-01-11 01:01:19'),(9,'Ruang 09','2021-01-11 01:01:19','2021-01-11 01:01:19'),(10,'Ruang 10','2021-01-11 01:01:19','2021-01-11 01:01:19'),(11,'Ruang 11','2021-01-11 01:01:19','2021-01-11 01:01:19'),(12,'Ruang 12','2021-01-11 01:01:19','2021-01-11 01:01:19'),(13,'Ruang 13','2021-01-11 01:01:19','2021-01-11 01:01:19'),(14,'Ruang 14','2021-01-11 01:01:19','2021-01-11 01:01:19'),(15,'Ruang 15','2021-01-11 01:01:19','2021-01-11 01:01:19'),(16,'Ruang 16','2021-01-11 01:01:19','2021-01-11 01:01:19'),(17,'Ruang 17','2021-01-11 01:01:19','2021-01-11 01:01:19'),(18,'Ruang 18','2021-01-11 01:01:19','2021-01-11 01:01:19'),(19,'Ruang 19','2021-01-11 01:01:19','2021-01-11 01:01:19'),(20,'Ruang 20','2021-01-11 01:01:19','2021-01-11 01:01:19'),(21,'Ruang 21','2021-01-11 01:01:19','2021-01-11 01:01:19'),(22,'Ruang 22','2021-01-11 01:01:19','2021-01-11 01:01:19'),(23,'Ruang 23','2021-01-11 01:01:19','2021-01-11 01:01:19'),(24,'Ruang 24','2021-01-11 01:01:19','2021-01-11 01:01:19'),(25,'Ruang 25','2021-01-11 01:01:19','2021-01-11 01:01:19'),(26,'Ruang 26','2021-01-11 01:01:19','2021-01-11 01:01:19'),(27,'Ruang 27','2021-01-11 01:01:19','2021-01-11 01:01:19'),(28,'Ruang 28','2021-01-11 01:01:19','2021-01-11 01:01:19'),(29,'Ruang 29','2021-01-11 01:01:19','2021-01-11 01:01:19'),(30,'Ruang 30','2021-01-11 01:01:19','2021-01-11 01:01:19'),(31,'Ruang 31','2021-01-11 01:01:19','2021-01-11 01:01:19'),(32,'Ruang 32','2021-01-11 01:01:19','2021-01-11 01:01:19'),(33,'Ruang 33','2021-01-11 01:01:19','2021-01-11 01:01:19'),(34,'Ruang 34','2021-01-11 01:01:19','2021-01-11 01:01:19'),(35,'Ruang 35','2021-01-11 01:01:19','2021-01-11 01:01:19'),(36,'Ruang 36','2021-01-11 01:01:19','2021-01-11 01:01:19'),(37,'Ruang 37','2021-01-11 01:01:19','2021-01-11 01:01:19'),(38,'Ruang 38','2021-01-11 01:01:19','2021-01-11 01:01:19'),(39,'Ruang 39','2021-01-11 01:01:19','2021-01-11 01:01:19'),(40,'Ruang 40','2021-01-11 01:01:19','2021-01-11 01:01:19');
/*!40000 ALTER TABLE `ruang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sikap`
--

DROP TABLE IF EXISTS `sikap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sikap` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `siswa_id` int NOT NULL,
  `kelas_id` int NOT NULL,
  `guru_id` int NOT NULL,
  `mapel_id` int NOT NULL,
  `sikap_1` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sikap_2` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sikap_3` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sikap`
--

LOCK TABLES `sikap` WRITE;
/*!40000 ALTER TABLE `sikap` DISABLE KEYS */;
INSERT INTO `sikap` VALUES (1,1,1,2,1,'4','4','4','2026-12-14 06:45:07','2026-12-14 06:45:07'),(2,1,1,1,2,'4','4','4','2026-12-14 06:45:07','2026-12-14 06:45:07'),(3,2,1,2,1,'4','4','4','2026-12-14 06:45:07','2026-12-14 06:45:07'),(4,2,1,1,2,'4','4','3','2026-12-14 06:45:07','2026-12-14 06:45:07'),(5,3,1,2,1,'4','3','4','2026-12-14 06:45:07','2026-12-14 06:45:07'),(6,3,1,1,2,'3','4','3','2026-12-14 06:45:07','2026-12-14 06:45:07');
/*!40000 ALTER TABLE `sikap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siswa`
--

DROP TABLE IF EXISTS `siswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `siswa` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `no_induk` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nis` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_siswa` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jk` enum('L','P') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tmp_lahir` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `siswa`
--

LOCK TABLES `siswa` WRITE;
/*!40000 ALTER TABLE `siswa` DISABLE KEYS */;
INSERT INTO `siswa` VALUES (1,'00001','24107001','Handika','L','081288310021','Jakarta','2008-05-14','uploads/siswa/27231912072020_male.jpg',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(2,'00002','24107002','Nabila Putri Lestari','P','081377421109','Depok','2008-08-22','uploads/guru/21201912072020_female.jpg',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(3,'00003','24107003','Rizky Pratama','L','085691023345','Bekasi','2008-02-10','uploads/siswa/27231912072020_male.jpg',1,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(4,'00004','23107014','Dewi Anggraini','P','081260984412','Bogor','2007-11-03','uploads/guru/21201912072020_female.jpg',2,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL),(5,'00005','24103005','Fajar Nugroho','L','085788231904','Tangerang','2008-07-19','uploads/siswa/27231912072020_male.jpg',3,'2026-12-14 06:45:07','2026-12-14 06:45:07',NULL);
/*!40000 ALTER TABLE `siswa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ulangan`
--

DROP TABLE IF EXISTS `ulangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ulangan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `siswa_id` int NOT NULL,
  `kelas_id` int NOT NULL,
  `guru_id` int NOT NULL,
  `mapel_id` int NOT NULL,
  `ulha_1` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ulha_2` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uts` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ulha_3` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uas` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ulangan`
--

LOCK TABLES `ulangan` WRITE;
/*!40000 ALTER TABLE `ulangan` DISABLE KEYS */;
INSERT INTO `ulangan` VALUES (1,1,1,2,1,'88','90','89','92','91','2026-12-14 06:45:07','2026-12-14 06:45:07'),(2,1,1,1,2,'86','88','87','90','89','2026-12-14 06:45:07','2026-12-14 06:45:07'),(3,1,1,3,3,'82','85','84','86','85','2026-12-14 06:45:07','2026-12-14 06:45:07'),(4,1,1,4,4,'92','94','91','95','94','2026-12-14 06:45:07','2026-12-14 06:45:07'),(5,1,1,5,5,'88','90','89','91','90','2026-12-14 06:45:07','2026-12-14 06:45:07'),(6,2,1,2,1,'90','92','91','93','92','2026-12-14 06:45:07','2026-12-14 06:45:07'),(7,2,1,1,2,'89','90','88','91','90','2026-12-14 06:45:07','2026-12-14 06:45:07'),(8,2,1,3,3,'87','88','86','89','88','2026-12-14 06:45:07','2026-12-14 06:45:07'),(9,2,1,4,4,'88','90','87','90','89','2026-12-14 06:45:07','2026-12-14 06:45:07'),(10,2,1,5,5,'90','91','89','92','91','2026-12-14 06:45:07','2026-12-14 06:45:07'),(11,3,1,2,1,'84','85','83','86','85','2026-12-14 06:45:07','2026-12-14 06:45:07'),(12,3,1,1,2,'82','84','85','84','86','2026-12-14 06:45:07','2026-12-14 06:45:07'),(13,3,1,3,3,'78','80','79','82','81','2026-12-14 06:45:07','2026-12-14 06:45:07'),(14,3,1,4,4,'85','87','86','88','87','2026-12-14 06:45:07','2026-12-14 06:45:07'),(15,3,1,5,5,'83','85','84','86','85','2026-12-14 06:45:07','2026-12-14 06:45:07');
/*!40000 ALTER TABLE `ulangan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('Admin','Guru','Siswa','Operator') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_induk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_card` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','admin123@gmail.com',NULL,'$2y$10$M8hf4Ap2/J2Qzu69yLokjetOsW8aDvX2YJd4UN3IZh7kQ91ZvaJMm','Admin',NULL,NULL,NULL,'2021-01-11 01:01:19','2022-01-03 16:27:43',NULL),(2,'Suwanto','suwanto123@gmail.com',NULL,'$2y$10$oEsouNzf9sNfONnC9/sNV.8efmn98B68TGOwKjK.e7jb8f2xBuZuK','Guru',NULL,'00001',NULL,'2022-01-03 16:42:39','2022-01-03 17:23:38',NULL),(3,'Handika','handika234@gmail.com',NULL,'$2y$10$EcNuh9cBA3FLqqXfuKSDF.RdAcU9NrGpAHOTDFgKPG1B6YFNujhX2','Siswa','00001',NULL,NULL,'2022-01-03 17:25:51','2022-01-03 17:25:51',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 14:11:35
