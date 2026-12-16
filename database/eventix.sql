-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: eventix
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
-- Table structure for table `detail_pesanan`
--

DROP TABLE IF EXISTS `detail_pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pesanan` (
  `id_detail_pesanan` int(11) NOT NULL AUTO_INCREMENT,
  `id_pesanan` int(11) NOT NULL,
  `id_tiket` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `sub_total` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_detail_pesanan`),
  KEY `fk_detail_pesanan` (`id_pesanan`),
  KEY `fk_detail_tiket` (`id_tiket`),
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE,
  CONSTRAINT `fk_detail_tiket` FOREIGN KEY (`id_tiket`) REFERENCES `tiket` (`id_tiket`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pesanan`
--

LOCK TABLES `detail_pesanan` WRITE;
/*!40000 ALTER TABLE `detail_pesanan` DISABLE KEYS */;
INSERT INTO `detail_pesanan` VALUES (5,5,36,1,2400000.00),(19,9,27,1,1100000.00),(21,11,23,1,1600000.00),(22,12,23,1,1600000.00),(23,13,20,1,3800000.00),(24,14,24,1,2900000.00),(25,15,24,1,2900000.00),(26,16,23,1,1600000.00),(27,17,22,1,2200000.00),(28,18,23,1,1600000.00),(29,19,20,1,3800000.00),(30,20,23,1,1600000.00),(31,21,22,1,2200000.00);
/*!40000 ALTER TABLE `detail_pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event` (
  `id_event` int(11) NOT NULL AUTO_INCREMENT,
  `venue` varchar(150) NOT NULL,
  `nama_event` varchar(150) NOT NULL,
  `tanggal_event` date NOT NULL,
  `jam_event` time NOT NULL,
  `pengisi_acara` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_event`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (10,'Jakarta International Stadium (JIS), Jakarta Utara','SEVENTEEN [RIGHT HERE] World Tour in Jakarta','2026-12-12','18:30:00','SEVENTEEN','Konser tur dunia SEVENTEEN kembali menyapa CARAT Indonesia dengan panggung megah berskala stadion. Open gate dimulai pukul 15:00 WIB, wajib membawa e-ticket dan kartu identitas resmi saat penukaran wristband.','poster_1795378146_c6aac4a2.jpg','2026-11-22 20:01:49'),(11,'ICE BSD City Hall 5-6, Tangerang','IU H.E.R. World Tour Concert in Jakarta','2026-12-19','19:00:00','IU','Pertunjukan solo spesial dari IU yang membawakan deretan lagu hits dan album terbaru bersama live band penuh. Seluruh kategori bersifat numbered seating, penukaran tiket dibuka mulai pukul 11:00 WIB.','poster_1795380210_07aeb798.jpg','2026-11-22 20:01:49'),(12,'Stadion Madya Gelora Bung Karno, Senayan, Jakarta','DAY6 3rd World Tour <FOREVER YOUNG> Jakarta','2027-01-09','19:00:00','DAY6','Band rock asal Korea Selatan DAY6 hadir membawakan energi live performance penuh untuk My Day Indonesia. Dilarang membawa kamera profesional, tripod, dan makanan dari luar area stadion.','poster_1795380284_8e5a64b0.jpg','2026-11-22 20:01:49'),(13,'Stadion Utama Gelora Bung Karno (SUGBK), Jakarta','BLACKPINK World Tour [BORN PINK] Jakarta','2027-01-23','19:00:00','BLACKPINK (Jisoo, Jennie, Rosé, Lisa)','Konser stadion berskala internasional dari BLACKPINK dengan produksi panggung, koreografi, dan tata kembang api spektakuler. Catatan: seluruh kuota diisi 0 untuk contoh tampilan status Habis di katalog.','poster_1795380111_15d0399e.jpg','2026-11-22 20:01:49'),(14,'Istora Senayan, Jakarta Pusat','wave to earth – 0.03 World Tour in Jakarta','2027-02-06','20:00:00','wave to earth','Trio indie rock dan lo-fi asal Seoul kembali membawa suasana hangat dan intim lewat tur 0.03 World Tour. Pintu masuk dibuka pukul 17:30 WIB dengan area merchandise resmi di selasar Istora.','poster_1795379876_ceb9d31b.png','2026-11-22 20:01:49'),(15,'Beach City International Stadium, Ancol, Jakarta','aespa LIVE TOUR – SYNK : PARALLEL LINE Jakarta','2027-02-20','19:00:00','aespa (Karina, Giselle, Winter, Ningning)','Tur dunia aespa yang memadukan konsep futuristik, visual LED imersif, serta penampilan solo dari keempat member. Tiket sudah termasuk akses masuk kawasan Ancol pada hari acara.','poster_1795380692_e8aa0b70.jpg','2026-11-22 20:01:49'),(16,'Stadion Utama Gelora Bung Karno (SUGBK), Jakarta','NCT DREAM – THE DREAM SHOW 3 in Jakarta','2027-03-06','19:00:00','NCT DREAM','Konser stadion akbar NCT DREAM bertajuk DREAM( )SCAPE yang menampilkan setlist energik, panggung bergerak, dan interaksi langsung bersama NCTzen Indonesia.','poster_1795380403_d1a97785.jpg','2026-11-22 20:01:49'),(17,'Beach City International Stadium, Ancol, Jakarta','THE DREAM REBORN World Tour in Jakarta','2027-03-20','19:30:00','DPR IAN, DPR CREAM, DPR ARTIC','Kolektif musik independen Dream Perfect Regime menghadirkan malam penuh eksplorasi visual sinematik, R&B, dan rock alternatif bersama DPR IAN, DPR CREAM, dan DPR ARTIC.','poster_1795380522_ea86fed4.jpg','2026-11-22 20:01:49'),(18,'Jakarta International Stadium (JIS), Jakarta Utara','TWICE 5TH WORLD TOUR \'READY TO BE\' in Jakarta','2027-04-10','19:00:00','TWICE','Sembilan member TWICE menyapa ONCE Indonesia dalam konser stadion megah lengkap dengan live band dan panggung solo tiap member. Shuttle bus resmi tersedia dari area parkir JIExpo.','poster_1795380743_f8bb4d16.jpg','2026-11-22 20:01:49'),(19,'Indonesia Arena Gelora Bung Karno, Jakarta Pusat','Stray Kids World Tour <dominATE> Jakarta','2027-04-24','19:00:00','Stray Kids','Stray Kids membawa energi panggung eksplosif dengan aransemen live band keras dan koreografi intens untuk STAY Indonesia di arena indoor berkapasitas besar.','poster_1795380781_2d51c890.jpg','2026-11-22 20:01:49'),(20,'ICE BSD City Hall 5-6, Tangerang','TAEYEON CONCERT – The ODD Of LOVE in Jakarta','2027-05-08','18:30:00','TAEYEON','Pertunjukan vokal memukau dari solois legendaris TAEYEON bersama full live band, menampilkan lagu-lagu balada dan pop ikonik dalam tata akustik hall terbaik.','poster_1795380816_82de562f.jpg','2026-11-22 20:01:49'),(21,'ICE BSD City Hall 5, Tangerang','BAEKHYUN ASIA TOUR [Lonsdaleite] in Jakarta','2027-05-22','19:00:00','BAEKHYUN','Tur solo Asia perdana BAEKHYUN yang menyuguhkan perpaduan vokal R&B halus, koreografi tajam, dan sesi interaksi hangat bersama EXO-L Indonesia.','poster_1795380861_abf531f8.jpg','2026-11-22 20:01:49'),(23,'Stadion Utama Gelora Bung Karno','BTS World Tour \'ARIRANG\' in Jakarta','2026-12-26','10:00:00','BTS','BTS akan kembali menyapa Jakarta melalui BTS WORLD TOUR ‘ARIRANG’, yang akan digelar selama dua malam pada 26–27 Desember 2026 di Stadion Utama Gelora Bung Karno.\r\n\r\nMenjadi konser pertama BTS di Indonesia sebagai grup lengkap dalam sembilan tahun terakhir, pertunjukan ini akan menjadi momen yang telah lama dinantikan oleh ARMY dari seluruh Indonesia dan Asia Tenggara. Sebagai bagian dari tur stadion global terbaru mereka, Jakarta akan menjadi salah satu kota yang menyaksikan rangkaian konser yang diproyeksikan sebagai tur terbesar dalam sejarah K-pop.\r\n\r\nUntuk pertama kalinya dalam sejarah tur BTS, konser ini akan menghadirkan panggung 360 derajat terbuka yang dirancang untuk memberikan pengalaman menonton yang lebih imersif dari setiap sudut stadion. BTS WORLD TOUR ‘ARIRANG’ akan menjadi perayaan yang mempertemukan kembali BTS dan ARMY dalam dua malam penuh musik, cerita, dan kenangan yang tak terlupakan.','poster_1795433403_4c6f0989.webp','2026-11-23 11:30:03'),(24,'bandung','tes','2026-12-17','19:00:00','SEVENTEEN','tes','poster_1797425129_e7262fb3.jpeg','2026-12-16 12:45:29');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konser`
--

DROP TABLE IF EXISTS `konser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `konser` (
  `id_event` int(11) NOT NULL,
  `daftar_lagu` text DEFAULT NULL,
  `genre_musik` varchar(100) NOT NULL,
  PRIMARY KEY (`id_event`),
  CONSTRAINT `fk_konser_event` FOREIGN KEY (`id_event`) REFERENCES `event` (`id_event`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konser`
--

LOCK TABLES `konser` WRITE;
/*!40000 ALTER TABLE `konser` DISABLE KEYS */;
INSERT INTO `konser` VALUES (10,'','K-Pop / Performance'),(11,'','K-Pop / Ballad'),(12,'','K-Rock / Pop Rock'),(13,'','K-Pop / Hip-Hop'),(14,'','K-Indie / Lo-Fi'),(15,'','K-Pop / Hyperpop'),(16,'','K-Pop / Dance Pop'),(17,'','K-R&B / Alternative'),(18,'','K-Pop / Pop Dance'),(19,'','K-Pop / Rap Rock'),(20,'','K-Pop / Vocal'),(21,'','K-Pop / R&B'),(23,'','K-Pop'),(24,'','indie');
/*!40000 ALTER TABLE `konser` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT,
  `id_pesanan` int(11) NOT NULL,
  `tanggal` datetime NOT NULL,
  `metode` varchar(50) NOT NULL,
  `jumlah` decimal(12,2) NOT NULL,
  `bukti_bayar` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','lunas','ditolak') NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pembayaran`),
  KEY `fk_pembayaran_pesanan` (`id_pesanan`),
  CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembayaran`
--

LOCK TABLES `pembayaran` WRITE;
/*!40000 ALTER TABLE `pembayaran` DISABLE KEYS */;
INSERT INTO `pembayaran` VALUES (1,2,'2026-11-22 00:48:41','Transfer Bank BCA',125000.00,'pay_2_20261122_004841_e40b8af7.jpg','lunas','2026-11-21 17:48:41'),(2,3,'2026-11-22 23:59:45','Verifikasi Langsung Admin',1650000.00,NULL,'lunas','2026-11-22 16:59:45'),(3,5,'2026-11-23 06:29:01','Transfer Bank BNI',2400000.00,NULL,'','2026-11-22 23:29:01'),(7,4,'2026-11-23 23:41:32','Verifikasi Langsung Admin',3800000.00,NULL,'lunas','2026-11-23 16:41:32'),(8,9,'2026-11-23 23:53:22','Transfer Bank BNI',1100000.00,NULL,'','2026-11-23 16:53:22'),(10,12,'2026-11-24 00:13:52','QRIS All E-Wallet',1600000.00,NULL,'','2026-11-23 17:13:52'),(11,15,'2026-12-02 21:42:44','Verifikasi Langsung Admin',2900000.00,NULL,'lunas','2026-12-02 14:42:44'),(12,17,'2026-12-04 02:07:31','QRIS All E-Wallet',2200000.00,NULL,'','2026-12-03 19:07:31'),(13,18,'2026-12-16 02:41:52','Verifikasi Langsung Admin',1600000.00,NULL,'lunas','2026-12-15 19:41:52'),(14,19,'2026-12-16 02:43:50','QRIS All E-Wallet',3800000.00,NULL,'','2026-12-15 19:43:50'),(15,20,'2026-12-16 19:42:41','QRIS All E-Wallet',1600000.00,NULL,'','2026-12-16 12:42:41'),(16,21,'2026-12-16 19:53:47','QRIS All E-Wallet',2200000.00,NULL,'','2026-12-16 12:53:47');
/*!40000 ALTER TABLE `pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengguna`
--

DROP TABLE IF EXISTS `pengguna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pengguna`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengguna`
--

LOCK TABLES `pengguna` WRITE;
/*!40000 ALTER TABLE `pengguna` DISABLE KEYS */;
INSERT INTO `pengguna` VALUES (1,'Administrator Eventix','admin@eventix.id','Gedung Cyber 2 Lt. 15, Jl. H.R. Rasuna Said, Jakarta Selatan','081298765432','$2y$10$Kkyb1X979om1lbGn0MFHnuyZb2BWWYScOHbFfOZAaK0cqnUbGVY2O','admin','2026-11-21 17:32:28'),(2,'Budi Santoso','budi@gmail.com','Jl. Tebet Timur Dalam Raya No. 42, Jakarta Selatan','081311223344','$2y$10$F2WYCiy5xydoLck6BlTUAOb2HQEGsu7hZq5IMWHEbxhnG0Bb5uUC2','user','2026-11-21 17:32:28'),(3,'Ahmad Nafi','ahmad.nafi@icloud.com','Terhubung via Akun Apple','081291797657','$2y$10$PzM3RwbhoLvMCC69jJvEbuHqXvKjoGfkcjY0mNv1kQER/X/OQfLOS','user','2026-11-23 16:38:28'),(4,'Dwi Dzaky','jekidzak15@gmail.com','Bandung','0895807009469','$2y$10$yAZ5OX/7/lV0RUBBvfTsN.EcUFno9Fe/DNwCXITFKD.fPMTi/7YQS','user','2026-11-23 16:50:50'),(5,'jek','ddzaky46@gmail.com','Bandung','0895807009469','$2y$10$dG9CxRZ8cdZ4zSq3Sc8/ye9qVjB.Cni4E9uozIP3j7s72RO6m4sd.','user','2026-11-23 17:06:44');
/*!40000 ALTER TABLE `pengguna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesan_kontak`
--

DROP TABLE IF EXISTS `pesan_kontak`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pesan_kontak` (
  `id_pesan` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subjek` varchar(150) NOT NULL,
  `pesan` text NOT NULL,
  `status` enum('belum_dibaca','dibaca','dibalas') NOT NULL DEFAULT 'belum_dibaca',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pesan`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesan_kontak`
--

LOCK TABLES `pesan_kontak` WRITE;
/*!40000 ALTER TABLE `pesan_kontak` DISABLE KEYS */;
INSERT INTO `pesan_kontak` VALUES (1,'Nafi Promotor Media','nafi.promotor@gmail.com','Kemitraan Penjualan Tiket Promotor','Halo tim EVENTIX, kami dari promotor musik ingin mendiskusikan integrasi sistem tiket untuk konser tur 2027. Mohon informasi kerja sama dan penawaran lebih lanjut.','dibaca','2026-11-23 17:27:58'),(2,'adwdad','adwadawd@gmail.com','Pertanyaan Pemesanan / E-Ticket','adwadadwa','dibaca','2026-11-23 17:29:27'),(3,'tes','admin@eventix.id','Pertanyaan Pemesanan / E-Ticket','adwada','dibaca','2026-11-23 17:29:38'),(4,'cek','ddzaky46@gmail.com','Lainnya','ga bisa liat riwayat pesanan','dibaca','2026-11-23 17:31:07');
/*!40000 ALTER TABLE `pesan_kontak` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan`
--

DROP TABLE IF EXISTS `pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pesanan` (
  `id_pesanan` int(11) NOT NULL AUTO_INCREMENT,
  `id_pengguna` int(11) NOT NULL,
  `tanggal` datetime NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `status` enum('menunggu','menunggu_verifikasi','lunas','ditolak') NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pesanan`),
  KEY `fk_pesanan_pengguna` (`id_pengguna`),
  CONSTRAINT `fk_pesanan_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan`
--

LOCK TABLES `pesanan` WRITE;
/*!40000 ALTER TABLE `pesanan` DISABLE KEYS */;
INSERT INTO `pesanan` VALUES (1,1,'2026-11-22 00:48:09',125000.00,'ditolak','2026-11-21 17:48:09'),(2,1,'2026-11-22 00:48:28',125000.00,'lunas','2026-11-21 17:48:28'),(3,1,'2026-11-22 23:57:35',1650000.00,'lunas','2026-11-22 16:57:35'),(4,1,'2026-11-23 01:58:29',3800000.00,'lunas','2026-11-22 18:58:29'),(5,2,'2026-11-23 06:28:51',2400000.00,'lunas','2026-11-22 23:28:51'),(9,4,'2026-11-23 23:51:12',1100000.00,'lunas','2026-11-23 16:51:12'),(11,4,'2026-11-23 23:59:08',1600000.00,'ditolak','2026-11-23 16:59:08'),(12,1,'2026-11-24 00:13:32',1600000.00,'lunas','2026-11-23 17:13:32'),(13,1,'2026-11-24 00:14:07',3800000.00,'ditolak','2026-11-23 17:14:07'),(14,2,'2026-11-24 00:16:10',2900000.00,'ditolak','2026-11-23 17:16:10'),(15,2,'2026-11-24 00:17:12',2900000.00,'lunas','2026-11-23 17:17:12'),(16,1,'2026-11-24 00:20:22',1600000.00,'ditolak','2026-11-23 17:20:22'),(17,1,'2026-12-04 02:07:28',2200000.00,'lunas','2026-12-03 19:07:28'),(18,1,'2026-12-15 15:17:57',1600000.00,'lunas','2026-12-15 08:17:57'),(19,1,'2026-12-16 02:43:36',3800000.00,'lunas','2026-12-15 19:43:36'),(20,1,'2026-12-16 19:42:38',1600000.00,'lunas','2026-12-16 12:42:38'),(21,1,'2026-12-16 19:53:44',2200000.00,'lunas','2026-12-16 12:53:44');
/*!40000 ALTER TABLE `pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tiket`
--

DROP TABLE IF EXISTS `tiket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tiket` (
  `id_tiket` int(11) NOT NULL AUTO_INCREMENT,
  `id_event` int(11) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `kuota_tersedia` int(11) NOT NULL DEFAULT 0,
  `harga` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_tiket`),
  KEY `fk_tiket_event` (`id_event`),
  CONSTRAINT `fk_tiket_event` FOREIGN KEY (`id_event`) REFERENCES `event` (`id_event`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tiket`
--

LOCK TABLES `tiket` WRITE;
/*!40000 ALTER TABLE `tiket` DISABLE KEYS */;
INSERT INTO `tiket` VALUES (20,10,'PINK Soundcheck','Standing area paling dekat panggung, akses soundcheck session, lanyard & photocard eksklusif.',199,3800000.00),(21,10,'CAT 1 (Festival)','Area festival berdiri dekat panggung utama dengan queue number.',500,2900000.00),(22,10,'CAT 2 (Lower Tribune)','Kursi bernomor di tribun bawah dengan pandangan langsung ke panggung.',398,2200000.00),(23,10,'CAT 3 (Upper Tribune)','Kursi bernomor di tribun atas dengan layar LED pendamping.',597,1600000.00),(24,11,'VIP Seated','Barisan kursi depan panggung, souvenir seat cushion & photocard spesial.',249,2900000.00),(25,11,'CAT 1','Kursi bernomor area tengah hall dengan visibilitas optimal.',400,2400000.00),(26,11,'CAT 2','Kursi bernomor area sayap kanan dan kiri hall.',450,1800000.00),(27,11,'CAT 3','Kursi bernomor area belakang dengan akses penuh ke layar utama.',499,1100000.00),(28,12,'PINK Soundcheck','Akses soundcheck, area standing terdepan, dan exclusive merchandise lanyard.',200,3400000.00),(29,12,'BLUE Festival','Area festival berdiri di tengah lapangan dekat extended stage.',450,2500000.00),(30,12,'YELLOW Tribune','Kursi tribun bernomor menghadap langsung ke panggung utama.',400,1500000.00),(31,12,'GREEN Tribune','Kursi tribun sisi kanan dan kiri dengan harga paling terjangkau.',500,850000.00),(32,13,'VIP Soundcheck','Kursi terdepan dekat panggung utama, akses soundcheck, jalur masuk khusus, dan laminate eksklusif.',0,3800000.00),(33,13,'Platinum Seated','Kursi lapangan bernomor tepat di belakang area VIP dengan jarak pandang dekat.',0,3400000.00),(34,13,'CAT 1','Area tribun bawah sisi barat dan timur stadion dengan kursi bernomor.',0,2900000.00),(35,13,'CAT 4 (Upper)','Area tribun atas stadion dengan pandangan panorama panggung dan lautan lightstick.',0,1350000.00),(36,14,'VIP Meet & Greet','Early entry ke area festival, sesi foto grup 1:6, poster bertanda tangan, dan VIP lanyard.',149,2400000.00),(37,14,'CAT 1 (Standing)','Area berdiri lantai utama tepat di depan panggung dengan audio akustik jernih.',600,1250000.00),(38,14,'CAT 2 (Seated)','Kursi tribun tengah menghadap langsung ke panggung.',400,950000.00),(39,14,'CAT 3 (Seated)','Kursi tribun bagian atas dengan suasana konser yang nyaman.',450,650000.00),(40,15,'VIP Soundcheck','Akses soundcheck eksklusif, area standing terdekat panggung, dan VIP gift set.',250,3000000.00),(41,15,'CAT 1 (Standing)','Area berdiri di sekitar extended stage dengan nomor antrean masuk.',500,2750000.00),(42,15,'CAT 2 (Seated)','Kursi tribun bernomor di lantai 2 dengan sudut pandang lurus ke panggung.',400,2550000.00),(43,15,'CAT 4 (Upper Seated)','Kursi tribun lantai atas dengan visibilitas layar utama penuh.',550,1300000.00),(44,16,'DREAM A/B Soundcheck','Area standing paling depan, akses soundcheck, jalur prioritas, dan lanyard eksklusif.',300,3350000.00),(45,16,'DREAM C (Standing)','Area festival lapangan mengelilingi panggung tengah stadion.',600,2950000.00),(46,16,'CAT 2 (Lower Seated)','Kursi tribun bawah bernomor dengan kenyamanan penuh dan pandangan jelas.',500,2550000.00),(47,16,'CAT 6 (Upper Seated)','Kursi tribun atas bernomor dengan harga terjangkau.',700,1050000.00),(48,17,'VIP Meet & Greet','Early entry, sesi foto grup bersama DPR, akses Q&A singkat, dan exclusive merch pack.',150,3800000.00),(49,17,'Early Entry Festival','Area berdiri lantai utama dengan akses masuk lebih awal sebelum penonton reguler.',350,2150000.00),(50,17,'General Standing','Area berdiri reguler di lantai utama menghadap panggung.',500,1550000.00),(51,17,'Seated Tribune','Kursi tribun bernomor dengan tata suara jernih.',450,950000.00),(52,18,'PINK Soundcheck','Kursi lapangan terdepan, akses soundcheck session, dan souvenir lanyard eksklusif.',250,3600000.00),(53,18,'BLUE Seated','Kursi bernomor di area lapangan tepat di samping panggung utama.',400,3300000.00),(54,18,'GREEN Tribune','Kursi tribun lantai 1 menghadap panggung utama secara langsung.',500,2200000.00),(55,18,'GRAY Tribune','Kursi tribun tingkat atas dengan visibilitas keseluruhan stadion.',650,1200000.00),(56,19,'VIP Soundcheck','Area standing terdekat panggung, sesi soundcheck, lanyard VIP, dan jalur antrean khusus.',200,3600000.00),(57,19,'CAT 1 (Standing)','Area festival berdiri tepat di sekitar panggung utama dan catwalk.',450,2900000.00),(58,19,'CAT 3 (Seated)','Kursi tribun bawah bernomor dengan sudut pandang optimal ke seluruh arena.',400,2200000.00),(59,19,'CAT 5 (Upper Seated)','Kursi tribun atas bernomor di dalam arena ber-AC penuh.',550,1200000.00),(60,20,'CAT 1 (Standing)','Area berdiri paling dekat panggung dengan nomor antrean masuk.',300,2900000.00),(61,20,'CAT 2 (Seated)','Kursi bernomor area depan tengah hall untuk menikmati kualitas vokal secara intim.',350,2700000.00),(62,20,'CAT 4 (Seated)','Kursi bernomor area sayap kanan dan kiri hall.',400,1900000.00),(63,20,'CAT 5 (Seated)','Kursi bernomor area belakang hall dengan dukungan layar LED besar.',450,1100000.00),(64,21,'VIP Soundcheck','Akses soundcheck, sesi send-off terbatas, area standing terdepan, dan photocard eksklusif.',200,3100000.00),(65,21,'CAT 1 (Standing)','Area berdiri dekat extended stage dengan nomor antrean.',400,2600000.00),(66,21,'CAT 2 (Seated)','Kursi bernomor area tribun tengah menghadap langsung ke panggung.',350,2200000.00),(67,21,'CAT 3 (Seated)','Kursi bernomor area belakang dengan pandangan jelas ke panggung dan layar utama.',450,1600000.00),(68,23,'CAT 3 - GENERAL SALE','',500,2150000.00),(69,23,'CAT 2 - GENERAL SALE','',400,2655000.00),(70,23,'CAT 1 - GENERAL SALE','',400,3205000.00),(71,23,'PLATINUM TRIBUNE - GENERAL SALE','',300,4140000.00),(72,23,'PLATINUM FLOOR D - GENERAL SALE','',300,4140000.00),(73,23,'PLATINUM FLOOR C - GENERAL SALE','',300,4140000.00),(74,23,'PLATINUM FLOOR B - GENERAL SALE','',300,4140000.00),(75,23,'PLATINUM FLOOR A - GENERAL SALE','',300,4140000.00),(76,23,'VIP PACKAGE D - GENERAL SALE','',100,5075000.00),(77,23,'VIP PACKAGE C - GENERAL SALE','',100,5075000.00),(78,23,'VIP PACKAGE B - GENERAL SALE','',100,5075000.00),(79,23,'VIP PACKAGE A - GENERAL SALE','',100,5075000.00),(80,24,'a','',100,100000.00),(81,24,'CAT 2 - GENERAL SALE','',90,80000.00);
/*!40000 ALTER TABLE `tiket` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 20:13:53
