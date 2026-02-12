-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 04, 2025 at 02:55 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pijatin`
--

-- --------------------------------------------------------

--
-- Table structure for table `additional_services`
--

CREATE TABLE `additional_services` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `duration` enum('10 Menit','20 Menit','30 Menit') DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `additional_services`
--

INSERT INTO `additional_services` (`id`, `name`, `price`, `duration`, `description`, `created_at`, `updated_at`) VALUES
('8V5Oqv', 'Lulur', 50000, '20 Menit', 'Pengalaman kerokan unik yang menghilangkan kulit mati, merangsan', '2025-08-01 19:53:00', '2025-08-01 20:02:02'),
('ADS001', 'Pijatan Kepala', 50000, '10 Menit', 'Pijatan ringan di kepala untuk relaksasi cepat.', '2025-08-01 02:00:00', '2025-08-01 02:00:00'),
('ADS002', 'Pijatan Tangan', 40000, '10 Menit', 'Menghilangkan ketegangan pada otot tangan.', '2025-08-02 02:15:00', '2025-08-02 02:15:00'),
('ADS003', 'Pijatan Leher & Bahu', 60000, '20 Menit', 'Meredakan pegal di leher dan bahu.', '2025-08-03 02:30:00', '2025-08-03 02:30:00'),
('ADS004', 'Refleksi Tangan', 45000, '20 Menit', 'Teknik refleksi pada telapak tangan untuk relaksasi.', '2025-08-04 02:45:00', '2025-08-04 02:45:00'),
('ADS005', 'Masker Wajah', 55000, '30 Menit', 'Perawatan masker wajah untuk menyegarkan kulit.', '2025-08-05 03:00:00', '2025-08-05 03:00:00'),
('ADS006', 'Scrub Kaki', 50000, '20 Menit', 'Pengelupasan kulit mati pada kaki agar lebih halus.', '2025-08-06 03:15:00', '2025-08-06 03:15:00'),
('ADS007', 'Pijatan Punggung', 70000, '30 Menit', 'Pijatan untuk mengurangi ketegangan di punggung.', '2025-08-07 03:30:00', '2025-08-07 03:30:00'),
('ADS008', 'Aromaterapi Singkat', 30000, '10 Menit', 'Relaksasi dengan minyak aromaterapi pilihan.', '2025-08-08 03:45:00', '2025-08-08 03:45:00'),
('ADS009', 'Totok Wajah', 65000, '20 Menit', 'Teknik totok wajah untuk melancarkan sirkulasi darah.', '2025-08-09 04:00:00', '2025-08-09 04:00:00'),
('ADS010', 'Masker Kaki', 40000, '30 Menit', 'Masker perawatan kaki untuk melembutkan kulit.', '2025-08-10 04:15:00', '2025-08-10 04:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` varchar(255) NOT NULL,
  `booking_code` varchar(255) DEFAULT NULL,
  `bookings_date` date DEFAULT NULL,
  `bookings_time` time DEFAULT NULL,
  `customer_id` varchar(255) DEFAULT NULL,
  `therapist_id` varchar(255) DEFAULT NULL,
  `main_service_id` varchar(255) DEFAULT NULL,
  `additional_service_id` varchar(255) DEFAULT NULL,
  `status` enum('Dijadwalkan','Pending','Berlangsung','Menunggu','Selesai','Dibatalkan') DEFAULT NULL,
  `payment` enum('Transfer','Cash') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_code`, `bookings_date`, `bookings_time`, `customer_id`, `therapist_id`, `main_service_id`, `additional_service_id`, `status`, `payment`, `created_at`, `updated_at`) VALUES
('1', 'BKC0001', '2025-08-28', '09:00:00', '1', NULL, 'SRV001', 'ADS001', 'Selesai', 'Cash', '2025-08-13 00:14:40', '2025-08-28 06:33:52'),
('10', 'BKC0010', '2025-08-28', '13:30:00', '10', NULL, 'SRV010', 'ADS010', 'Selesai', 'Cash', '2025-08-13 00:14:40', '2025-08-28 06:40:53'),
('11', 'BKT0001', '2025-08-28', '09:00:00', '11', NULL, 'SRV001', 'ADS001', 'Selesai', 'Transfer', '2025-08-13 00:14:40', '2025-08-28 06:41:02'),
('12', 'BKT0002', '2025-08-16', '09:30:00', '12', NULL, 'SRV002', 'ADS002', 'Dibatalkan', 'Transfer', '2025-08-13 00:14:40', '2025-08-15 03:18:33'),
('13', 'BKT0003', '2025-08-16', '10:00:00', '13', NULL, 'SRV003', 'ADS003', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('14', 'BKT0004', '2025-08-16', '10:30:00', '14', NULL, 'SRV004', 'ADS004', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('15', 'BKT0005', '2025-08-16', '11:00:00', '15', NULL, 'SRV005', 'ADS005', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('16', 'BKT0006', '2025-08-16', '11:30:00', '16', NULL, 'SRV006', 'ADS006', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('17', 'BKT0007', '2025-08-16', '12:00:00', '17', NULL, 'SRV007', 'ADS007', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('18', 'BKT0008', '2025-08-16', '12:30:00', '18', NULL, 'SRV008', 'ADS008', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('19', 'BKT0009', '2025-08-16', '13:00:00', '19', NULL, 'SRV009', 'ADS009', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('2', 'BKC0002', '2025-08-15', '09:30:00', '2', NULL, 'SRV002', 'ADS002', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('20', 'BKT0010', '2025-08-16', '13:30:00', '20', NULL, 'SRV010', 'ADS010', 'Menunggu', 'Transfer', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('3', 'BKC0003', '2025-08-15', '10:00:00', '3', NULL, 'SRV003', 'ADS003', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('4', 'BKC0004', '2025-08-15', '10:30:00', '4', NULL, 'SRV004', 'ADS004', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('5', 'BKC0005', '2025-08-15', '11:00:00', '5', NULL, 'SRV005', 'ADS005', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('6', 'BKC0006', '2025-08-15', '11:30:00', '6', NULL, 'SRV006', 'ADS006', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('7', 'BKC0007', '2025-08-15', '12:00:00', '7', NULL, 'SRV007', 'ADS007', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('8', 'BKC0008', '2025-08-15', '12:30:00', '8', NULL, 'SRV008', 'ADS008', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40'),
('9', 'BKC0009', '2025-08-15', '13:00:00', '9', NULL, 'SRV009', 'ADS009', 'Menunggu', 'Cash', '2025-08-13 00:14:40', '2025-08-13 00:14:40');

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` varchar(255) NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `inauguration_date` date DEFAULT NULL,
  `status` enum('Aktif','Nonaktif') DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `branch_code` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `city`, `province`, `inauguration_date`, `status`, `email`, `address`, `description`, `branch_code`, `created_at`, `updated_at`) VALUES
('CAB001', 'Yogyakarta', 'DIY', NULL, 'Aktif', 'pijatyogyakarta@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Yogyakarta', 'CAB001', '2025-08-08 06:23:06', '2025-08-15 01:26:04'),
('CAB002', 'Semarang', 'Jawa Tengah', NULL, 'Aktif', 'pijatsemarang@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Semarang', 'CAB002', '2025-08-08 06:24:00', '2025-08-15 01:25:35'),
('CAB003', 'Bandung', 'Jawa Barat', NULL, 'Aktif', 'pijatbandung@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Bandung', 'CAB003', '2025-08-08 06:24:41', '2025-08-15 01:25:38'),
('CAB004', 'Malang', 'Jawa Timur', NULL, 'Aktif', 'pijatmalang@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Malang', 'CAB004', '2025-08-08 06:25:10', '2025-08-08 06:26:06'),
('CAB005', 'Palangkaraya', 'Kalimantan Tengah', NULL, 'Aktif', 'pijatpalangkaraya@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Palangkaraya', 'CAB005', '2025-08-08 06:25:55', '2025-08-08 06:27:59'),
('CAB006', 'Temanggung', 'Jawa Tengah', NULL, 'Aktif', 'pijattemanggung@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Temanggung', 'CAB006', '2025-08-08 06:26:51', '2025-08-13 01:59:45'),
('CAB007', 'Kudus', 'Jawa Tengah', NULL, 'Aktif', 'pijatkudus@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Kudus', 'CAB007', '2025-08-08 06:27:30', '2025-08-08 06:27:35'),
('CAB008', 'Magelang', 'Jawa Tengah', NULL, 'Aktif', 'pijatmagelang@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Magelang', 'CAB008', '2025-08-08 06:28:54', '2025-08-08 06:36:56'),
('CAB009', 'Wonosobo', 'Jawa Tengah', NULL, 'Aktif', 'pijatwonosobo@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Wonosobo', 'CAB009', '2025-08-08 06:29:48', '2025-08-08 06:37:04'),
('CAB010', 'Banjarnegara', 'Jawa Tengah', NULL, 'Aktif', 'pijatbanjarnegara@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Banjarnegara', 'CAB010', '2025-08-08 06:30:33', '2025-08-08 06:37:00'),
('CAB011', 'Bantul', 'DIY', NULL, 'Aktif', 'pijatbantul@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Bantul', 'CAB011', '2025-08-08 06:31:18', '2025-08-08 06:37:18'),
('CAB012', 'Surabaya', 'Jawa Timur', NULL, 'Aktif', 'pijatsurabaya@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Surabaya', 'CAB012', '2025-08-08 06:31:53', '2025-08-08 06:37:21'),
('CAB013', 'Majalengka', 'Jawa Barat', NULL, 'Aktif', 'pijatmajalengka@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Majalengka', 'CAB013', '2025-08-08 06:33:03', '2025-08-08 06:37:22'),
('CAB014', 'Timika', 'Papua', NULL, NULL, 'pijattimika@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Timika', 'CAB014', '2025-08-09 06:17:17', '2025-08-09 06:17:17'),
('CAB015', 'Nganjuk', 'Jawa Timur', NULL, NULL, 'pijatnganjuk@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Nganjuk', 'CAB015', '2025-08-09 11:58:01', '2025-08-09 11:58:01'),
('CAB016', 'Nganjuk', 'Jawa Timur', NULL, NULL, 'pijatnganjuk@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Nganjuk', 'CAB016', '2025-08-09 12:00:19', '2025-08-09 12:00:19'),
('CAB017', 'Nganjuk', 'Jawa Timur', NULL, NULL, 'pijatnganjuk@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Nganjuk', 'CAB017', '2025-08-09 12:00:55', '2025-08-09 12:00:55'),
('CAB018', 'Nganjuk', 'Jawa Timur', NULL, NULL, 'pijatnganjuk@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Nganjuk', 'CAB018', '2025-08-09 12:11:02', '2025-08-09 12:11:02'),
('CAB019', 'Nganjuk', 'Jawa Timur', NULL, NULL, 'pijatnganjuk@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Nganjuk', 'CAB019', '2025-08-09 12:12:01', '2025-08-09 12:12:01'),
('CAB020', 'Solo', 'Jawa Tengah', NULL, NULL, 'pijatsolo@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Solo', 'CAB020', '2025-08-09 12:12:59', '2025-08-09 12:12:59'),
('CAB021', 'Salatiga', 'Jawa Tengah', NULL, NULL, 'pijatsalatiga@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Salatiga', 'CAB021', '2025-08-09 12:14:29', '2025-08-09 12:14:29'),
('CAB022', 'Wates', 'DIY', NULL, NULL, 'pijatwates@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Wates', 'CAB022', '2025-08-09 12:15:49', '2025-08-09 12:15:49'),
('CAB023', 'Wates', 'DIY', NULL, NULL, 'pijatwates@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Wates', 'CAB023', '2025-08-09 12:16:00', '2025-08-09 12:16:00'),
('CAB024', 'Gunung Kidul', 'DIY', NULL, NULL, 'pijatgunungkidul@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Gunung Kidul', 'CAB024', '2025-08-09 12:16:36', '2025-08-09 12:16:36'),
('CAB025', 'Jayapura', 'Papua', NULL, NULL, 'pijatjayapura@gmail.com', 'Jl. Raya Janti Gg. Harjuna No.59, Jaranan, Karangjambe, Kec. Banguntapan, Kabupaten Bantul, Daerah Istimewa Yogyakarta 55198', 'Cabang Jayapura', 'CAB025', '2025-08-11 23:40:46', '2025-08-11 23:40:46');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `status` enum('Aktif','Belum Aktif') DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `photo` varbinary(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `NIK` varchar(255) DEFAULT NULL,
  `gender` enum('LakiLaki','Perempuan') DEFAULT NULL,
  `suspended_duration` enum('7 Hari','14 Hari','30 Hari','Permanen') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `city`, `status`, `phone`, `photo`, `address`, `NIK`, `gender`, `suspended_duration`, `created_at`, `updated_at`) VALUES
('1', 'Alya Putri', 'alya.putri@example.com', 'Jakarta', 'Aktif', '08110000001', NULL, 'Jl. Melati No.1', '3170101112345678', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('10', 'Reza Firmansyah', 'reza.firmansyah@example.com', 'Bogor', 'Aktif', '08110000010', NULL, 'Jl. Pajajaran No.10', '3171010112345687', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('11', 'Maya Sari', 'maya.sari@example.com', 'Malang', 'Aktif', '08110000011', NULL, 'Jl. Ijen No.11', '3371111112345688', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('12', 'Aditya Prasetyo', 'aditya.prasetyo@example.com', 'Balikpapan', 'Aktif', '08110000012', NULL, 'Jl. MT Haryono No.12', '3571212112345689', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('13', 'Lia Kurniawati', 'lia.kurniawati@example.com', 'Bandung', 'Aktif', '08110000013', NULL, 'Jl. Braga No.13', '3171313112345690', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('14', 'Rizky Ahmad', 'rizky.ahmad@example.com', 'Jakarta', 'Aktif', '08110000014', NULL, 'Jl. Thamrin No.14', '3471414112345691', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('15', 'Sinta Maharani', 'sinta.maharani@example.com', 'Surabaya', 'Aktif', '08110000015', NULL, 'Jl. Tunjungan No.15', '3371515112345692', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('16', 'Dedi Pranoto', 'dedi.pranoto@example.com', 'Yogyakarta', 'Aktif', '08110000016', NULL, 'Jl. Kusumanegara No.16', '3571616112345693', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('17', 'Fitri Lestari', 'fitri.lestari@example.com', 'Medan', 'Aktif', '08110000017', NULL, 'Jl. Sisingamangaraja No.17', '3171717112345694', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('18', 'Bagus Santoso', 'bagus.santoso@example.com', 'Makassar', 'Aktif', '08110000018', NULL, 'Jl. Sultan Alauddin No.18', '3471818112345695', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('19', 'Nina Widjaja', 'nina.widjaja@example.com', 'Semarang', 'Aktif', '08110000019', NULL, 'Jl. Pandanaran No.19', '3371919112345696', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('2', 'Rafi Santoso', 'rafi.santoso@example.com', 'Bandung', 'Aktif', '08110000002', NULL, 'Jl. Sudirman No.2', '3270202112345679', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('20', 'Hendra Gunawan', 'hendra.gunawan@example.com', 'Palembang', 'Aktif', '08110000020', NULL, 'Jl. Jendral Sudirman No.20', '3572020112345697', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('3', 'Nadia Ayu', 'nadia.ayu@example.com', 'Surabaya', 'Aktif', '08110000003', NULL, 'Jl. Pahlawan No.3', '3570303112345680', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('4', 'Bayu Pratama', 'bayu.pratama@example.com', 'Yogyakarta', 'Aktif', '08110000004', NULL, 'Jl. Malioboro No.4', '3470404112345681', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('5', 'Dina Maharani', 'dina.maharani@example.com', 'Medan', 'Aktif', '08110000005', NULL, 'Jl. Sisingamangaraja No.5', '3170505112345682', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('6', 'Iqbal Ramadhan', 'iqbal.ramadhan@example.com', 'Makassar', 'Aktif', '08110000006', NULL, 'Jl. Pettarani No.6', '3570606112345683', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('7', 'Sari Dewi', 'sari.dewi@example.com', 'Semarang', 'Aktif', '08110000007', NULL, 'Jl. Pandanaran No.7', '3370707112345684', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('8', 'Fajar Nugroho', 'fajar.nugroho@example.com', 'Palembang', 'Aktif', '08110000008', NULL, 'Jl. Jendral Sudirman No.8', '3470808112345685', 'LakiLaki', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17'),
('9', 'Intan Larasati', 'intan.larasati@example.com', 'Denpasar', 'Aktif', '08110000009', NULL, 'Jl. Raya Seminyak No.9', '3570909112345686', 'Perempuan', NULL, '2025-08-13 00:11:17', '2025-08-13 00:11:17');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `birth_place` varchar(255) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` enum('LakiLaki','Perempuan') DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `addres` varchar(255) DEFAULT NULL,
  `work_area` varchar(255) DEFAULT NULL,
  `photo` varbinary(255) DEFAULT NULL,
  `branch_id` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('Admin','Finance') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `first_name`, `last_name`, `joining_date`, `birth_place`, `birth_date`, `gender`, `phone`, `addres`, `work_area`, `photo`, `branch_id`, `email`, `password`, `role`, `created_at`, `updated_at`) VALUES
('EMP001', 'Budi', 'Santoso', '2022-01-15', 'Yogyakarta', '1990-05-20', 'LakiLaki', '081234567890', 'Jl. Malioboro No. 1', 'Yogyakarta', NULL, 'CAB001', 'budi.santoso@example.com', 'password123', 'Admin', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP002', 'Siti', 'Aminah', '2022-03-10', 'Bandung', '1992-07-11', 'Perempuan', '081234567891', 'Jl. Diponegoro No. 5', 'Bandung', NULL, 'CAB002', 'siti.aminah@example.com', 'password123', 'Finance', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP003', 'Andi', 'Wijaya', '2022-05-20', 'Jakarta', '1988-09-15', 'LakiLaki', '081234567892', 'Jl. Sudirman No. 10', 'Jakarta', NULL, 'CAB003', 'andi.wijaya@example.com', 'password123', 'Admin', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP004', 'Rina', 'Kartika', '2022-06-25', 'Surabaya', '1995-03-08', 'Perempuan', '081234567893', 'Jl. Merdeka No. 12', 'Surabaya', NULL, 'CAB004', 'rina.kartika@example.com', 'password123', 'Finance', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP005', 'Agus', 'Prabowo', '2022-08-02', 'Medan', '1989-12-30', 'LakiLaki', '081234567894', 'Jl. Ahmad Yani No. 20', 'Medan', NULL, 'CAB005', 'agus.prabowo@example.com', 'password123', 'Admin', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP006', 'Dewi', 'Lestari', '2022-09-14', 'Semarang', '1993-04-21', 'Perempuan', '081234567895', 'Jl. Gatot Subroto No. 7', 'Semarang', NULL, 'CAB006', 'dewi.lestari@example.com', 'password123', 'Finance', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP007', 'Fajar', 'Nugroho', '2022-10-30', 'Denpasar', '1991-11-05', 'LakiLaki', '081234567896', 'Jl. Diponegoro No. 3', 'Denpasar', NULL, 'CAB007', 'fajar.nugroho@example.com', 'password123', 'Admin', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP008', 'Lestari', 'Putri', '2022-11-15', 'Makassar', '1994-06-12', 'Perempuan', '081234567897', 'Jl. Hasanudin No. 8', 'Makassar', NULL, 'CAB008', 'lestari.putri@example.com', 'password123', 'Finance', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP009', 'Rudi', 'Hartono', '2023-01-05', 'Palembang', '1987-02-14', 'LakiLaki', '081234567898', 'Jl. Veteran No. 15', 'Palembang', NULL, 'CAB009', 'rudi.hartono@example.com', 'password123', 'Admin', '2025-08-13 01:41:47', '2025-08-13 01:41:47'),
('EMP010', 'Ayu', 'Wulandari', '2023-02-20', 'Balikpapan', '1996-08-25', 'Perempuan', '081234567899', 'Jl. Asia Afrika No. 2', 'Balikpapan', NULL, 'CAB010', 'ayu.wulandari@example.com', 'password123', 'Finance', '2025-08-13 01:41:47', '2025-08-13 01:41:47');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `karyawans`
--

CREATE TABLE `karyawans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `tanggal_bergabung` date NOT NULL,
  `ponsel` varchar(255) NOT NULL,
  `jenis_kelamin` varchar(255) NOT NULL,
  `area_penempatan` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_services`
--

CREATE TABLE `main_services` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `duration` enum('60 Menit','90 Menit','120 Menit') DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `main_services`
--

INSERT INTO `main_services` (`id`, `name`, `price`, `duration`, `description`, `status`, `created_at`, `updated_at`) VALUES
('SRV001', 'Pijat Relaksasi', 150000, '60 Menit', 'Pijat seluruh tubuh untuk mengurangi stres dan ketegangan otot.', 'aktif', '2025-08-01 02:00:00', '2025-08-01 02:00:00'),
('SRV002', 'Pijat Aromaterapi', 200000, '90 Menit', 'Menggunakan minyak esensial untuk memberikan efek menenangkan.', 'aktif', '2025-08-02 02:30:00', '2025-08-02 02:30:00'),
('SRV003', 'Pijat Tradisional', 120000, '60 Menit', 'Teknik pijat klasik untuk melancarkan peredaran darah.', 'aktif', '2025-08-03 03:00:00', '2025-08-03 03:00:00'),
('SRV004', 'Pijat Batu Panas', 250000, '90 Menit', 'Menggunakan batu panas untuk mengurangi pegal dan nyeri otot.', 'aktif', '2025-08-04 03:15:00', '2025-08-04 03:15:00'),
('SRV005', 'Refleksi Kaki', 100000, '60 Menit', 'Pijatan fokus pada titik-titik refleksi di telapak kaki.', 'aktif', '2025-08-05 04:00:00', '2025-08-05 04:00:00'),
('SRV006', 'Body Scrub', 180000, '90 Menit', 'Perawatan pengelupasan kulit untuk kulit lebih halus.', 'aktif', '2025-08-06 04:30:00', '2025-08-06 04:30:00'),
('SRV007', 'Facial Premium', 220000, '60 Menit', 'Perawatan wajah dengan produk premium untuk kulit sehat.', 'aktif', '2025-08-07 05:00:00', '2025-08-07 05:00:00'),
('SRV008', 'Pijat Kehamilan', 170000, '60 Menit', 'Pijat aman untuk ibu hamil guna meredakan ketegangan.', 'aktif', '2025-08-08 06:00:00', '2025-08-15 02:36:52'),
('SRV009', 'Spa Lengkap', 350000, '120 Menit', 'Paket spa menyeluruh dari pijat, scrub, hingga facial.', 'aktif', '2025-08-09 07:00:00', '2025-08-09 07:00:00'),
('SRV010', 'Pijat Olahraga', 200000, '90 Menit', 'Pijat khusus untuk pemulihan setelah aktivitas fisik berat.', 'aktif', '2025-08-10 08:00:00', '2025-08-10 08:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2025_08_06_101138_add_description_and_branch_code_to_branches_table', 1),
(2, '2025_08_06_093038_create_faqs_table', 2),
(3, '2025_08_08_201453_create_karyawan_table', 3),
(4, '2025_08_09_164204_add_new_statuses_to_bookings_table', 4),
(5, '2025_08_08_163540_create_pelanggans_table', 5),
(6, '2025_08_08_174248_create_karyawans_table', 5),
(7, '2025_08_11_065111_create_suspended_accounts_table', 5),
(8, '2025_08_12_100000_add_booking_code_to_bookings_table', 5),
(9, '2025_08_12_102846_add_work_area_to_therapists_table', 6),
(10, '2025_08_13_083255_add_work_area_to_employees_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` varchar(255) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `action` varchar(255) DEFAULT NULL,
  `target_type` varchar(255) DEFAULT NULL,
  `target_id` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `action`, `target_type`, `target_id`, `message`, `created_at`) VALUES
('NTF0001', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Selesai menjadi Pending', '2025-08-28 06:32:59'),
('NTF0002', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Pending menjadi Selesai', '2025-08-28 06:33:02'),
('NTF0003', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Selesai menjadi Menunggu', '2025-08-28 06:33:07'),
('NTF0004', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Menunggu menjadi Pending', '2025-08-28 06:33:09'),
('NTF0005', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Pending menjadi Berlangsung', '2025-08-28 06:33:11'),
('NTF0006', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Berlangsung menjadi Selesai', '2025-08-28 06:33:24'),
('NTF0007', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Selesai menjadi Dibatalkan', '2025-08-28 06:33:42'),
('NTF0008', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Pesanan BKC0001: Status Dibatalkan menjadi Selesai', '2025-08-28 06:33:52'),
('NTF0009', NULL, 'created', 'SuperAdmin', '1', 'SuperAdmin Menambahkan Layanan Lulur', '2025-09-04 12:18:53'),
('NTF0010', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Layanan Lulur', '2025-09-04 12:19:28'),
('NTF0011', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Layanan Lulur', '2025-09-04 12:20:14'),
('NTF0012', NULL, 'deleted', 'SuperAdmin', '1', 'SuperAdmin Menghapus Layanan Lulur', '2025-09-04 12:21:12'),
('NTF0013', NULL, 'created', 'SuperAdmin', '1', 'SuperAdmin Menambahkan Layanan Lulur', '2025-09-04 12:33:46'),
('NTF0014', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Layanan Lulur', '2025-09-04 12:34:05'),
('NTF0015', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Layanan Lulur', '2025-09-04 12:34:10'),
('NTF0016', NULL, 'updated', 'SuperAdmin', '1', 'SuperAdmin Memperbarui Layanan Lulur', '2025-09-04 12:34:21'),
('NTF0017', NULL, 'deleted', 'SuperAdmin', '1', 'SuperAdmin Menghapus Layanan Lulur', '2025-09-04 12:34:41'),
('NTF0018', NULL, 'created', 'SuperAdmin', '1', 'SuperAdmin Menambahkan Terapis aji', '2025-09-04 12:37:52'),
('NTF0019', NULL, 'deleted', 'SuperAdmin', '1', 'SuperAdmin Menghapus Terapis aji', '2025-09-04 12:39:52');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggans`
--

CREATE TABLE `pelanggans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `kota` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` varchar(255) NOT NULL,
  `reporter_id` varchar(255) DEFAULT NULL,
  `target_type` enum('customer','therapist') DEFAULT NULL,
  `target_id` varchar(255) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `detail_report` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `reporter_id`, `target_type`, `target_id`, `reason`, `detail_report`, `created_at`) VALUES
('RPT001', '1', 'therapist', 'THP002', 'Perilaku tidak sopan', 'Terapis berbicara dengan nada tinggi saat sesi pijat.', '2025-08-13 03:00:00'),
('RPT002', 'THP004', 'customer', '7', 'Pelanggaran aturan', 'Customer membatalkan janji tanpa pemberitahuan berulang kali.', '2025-08-13 03:05:00'),
('RPT003', '3', 'therapist', 'THP006', 'Terlambat datang', 'Terapis datang 30 menit lebih lambat dari jadwal.', '2025-08-13 03:10:00'),
('RPT004', 'THP001', 'customer', '14', 'Sikap tidak menghargai', 'Customer terus menggunakan ponsel dengan suara keras saat sesi.', '2025-08-13 03:15:00'),
('RPT005', '5', 'therapist', 'THP010', 'Kurang profesional', 'Terapis tampak tidak fokus dan sering mengecek ponsel.', '2025-08-13 03:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `super_admins`
--

CREATE TABLE `super_admins` (
  `id` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `super_admins`
--

INSERT INTO `super_admins` (`id`, `nama`, `email`, `password`) VALUES
(1, 'Aji', 'aji123@gmail.com', 'aji123'),
(2, 'superadmin', 'superadmin@gmail.com', 'superadmin');

-- --------------------------------------------------------

--
-- Table structure for table `suspended_accounts`
--

CREATE TABLE `suspended_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `suspension_id` varchar(255) NOT NULL,
  `therapist_id` bigint(20) UNSIGNED NOT NULL,
  `complaint_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `national_id_number` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `work_area` varchar(255) NOT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `duration` varchar(255) NOT NULL,
  `reason` text NOT NULL,
  `reason_description` text NOT NULL,
  `suspended_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `suspension_ends_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `therapists`
--

CREATE TABLE `therapists` (
  `id` varchar(255) NOT NULL,
  `branch_id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `birth_place` varchar(25) NOT NULL,
  `gender` enum('L','P') DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `photo` blob DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `NIK` varchar(255) DEFAULT NULL,
  `addres` varchar(255) DEFAULT NULL,
  `work_area` varchar(255) DEFAULT NULL,
  `suspended_duration` enum('7 Hari','14 Hari','30 Hari','Permanen') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `therapists`
--

INSERT INTO `therapists` (`id`, `branch_id`, `name`, `joining_date`, `birth_date`, `birth_place`, `gender`, `phone`, `photo`, `email`, `NIK`, `addres`, `work_area`, `suspended_duration`, `created_at`, `updated_at`) VALUES
('TRP0002', NULL, 'Erik Wadidaw', '2025-08-28', '2025-01-01', 'Guci Forest', 'L', '098765434567', 0x746865726170697374732f70686f746f732f313735363336333230335f6572696b2d776164696461772e6a7067, 'ERik@gmail.com', '5284071936598240', 'Jl. Raya Bekasi No. 45, Pulogadung, Jakarta Timur, Kabupaten Tegal, Jawa Tengah', 'Kabupaten Tegal, Jawa Tengah', NULL, '2025-08-28 06:40:03', '2025-08-28 06:40:03'),
('TRP0003', NULL, 'aji', '2025-09-04', '2004-07-29', 'Banyumas', 'L', '081226302018', 0x746865726170697374732f70686f746f732f313735363938393437325f616a692e6a7067, 'aji123@gmail.com', '7409153628841977', 'Jl. Raya Bekasi No. 45, Pulogadung, Jakarta Timur, Kabupaten Banyumas, Jawa Tengah', 'Kabupaten Banyumas, Jawa Tengah', NULL, '2025-09-04 12:37:52', '2025-09-04 12:37:52');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `additional_services`
--
ALTER TABLE `additional_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bookings_booking_code_unique` (`booking_code`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `therapist_id` (`therapist_id`),
  ADD KEY `main_service_id` (`main_service_id`),
  ADD KEY `additional_service_id` (`additional_service_id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `branch_id` (`branch_id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `karyawans`
--
ALTER TABLE `karyawans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_services`
--
ALTER TABLE `main_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pelanggans`
--
ALTER TABLE `pelanggans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `super_admins`
--
ALTER TABLE `super_admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `suspended_accounts`
--
ALTER TABLE `suspended_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `suspended_accounts_suspension_id_unique` (`suspension_id`);

--
-- Indexes for table `therapists`
--
ALTER TABLE `therapists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `branch_id` (`branch_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `karyawans`
--
ALTER TABLE `karyawans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pelanggans`
--
ALTER TABLE `pelanggans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suspended_accounts`
--
ALTER TABLE `suspended_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`therapist_id`) REFERENCES `therapists` (`id`),
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`main_service_id`) REFERENCES `main_services` (`id`),
  ADD CONSTRAINT `bookings_ibfk_4` FOREIGN KEY (`additional_service_id`) REFERENCES `additional_services` (`id`);

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`);

--
-- Constraints for table `therapists`
--
ALTER TABLE `therapists`
  ADD CONSTRAINT `therapists_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
