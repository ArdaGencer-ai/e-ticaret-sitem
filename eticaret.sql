-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 03 May 2025, 23:13:20
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `eticaret`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cart`
--

CREATE TABLE `cart` (
  `CartID` int(11) NOT NULL,
  `CustomerID` int(11) DEFAULT NULL,
  `UrunID` varchar(50) DEFAULT NULL,
  `Price` double(12,2) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `TotalPrice` double(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `customer`
--

CREATE TABLE `customer` (
  `CustomerID` int(11) NOT NULL,
  `CustomerName` varchar(128) DEFAULT NULL,
  `CustomerPhone` varchar(12) DEFAULT NULL,
  `CustomerIC` varchar(14) DEFAULT NULL,
  `CustomerEmail` varchar(200) DEFAULT NULL,
  `CustomerAddress` varchar(200) DEFAULT NULL,
  `CustomerGender` varchar(10) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `customer`
--

INSERT INTO `customer` (`CustomerID`, `CustomerName`, `CustomerPhone`, `CustomerIC`, `CustomerEmail`, `CustomerAddress`, `CustomerGender`, `UserID`) VALUES
(3, 'Arda', '58744654', '1545616865185', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', 4),
(4, 'ARDA GENCER', '552468542', '8654685615132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', 5),
(5, 'arda', '555654568', '1546851235', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', 6),
(6, 'arda', '01254658456', '51165132', 'ardaserhatgencer@hotmail.com', 'kıml', 'Male', NULL),
(7, 'arda', '01254658456', '51165132', 'ardaserhatgencer@hotmail.com', 'kıml', 'Male', NULL),
(8, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(9, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(10, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(11, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(12, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(13, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(14, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(15, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(16, 'Tuğçe', '0213456789', '123456789123', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(17, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(18, 'arda', '0213456789', '123456789123', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(19, 'arda', '5522887449', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(20, 'arda', '0213456789', '123456789123', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Erkek', NULL),
(21, 'arda', '0213456789', '123456789123', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Erkek', NULL),
(22, 'arda', '0213456789', 'dsadsada', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(23, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(24, 'arda', '0213456789', '51165132', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(25, 'arda', '0213456789', '123456789123', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(26, 'arda', '0213456789', '51165132e', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(27, 'arda', '0213456789', '51241254254', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(28, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(29, 'arda', '5522887449', '51165132', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(30, 'arda', '0213456789', '51165132', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(31, 'arda', '0213456789', '51165132', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(32, 'arda', '0213456789', '51165132', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(33, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(34, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(35, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(36, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(37, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(38, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(39, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(40, 'Tuğçe', '5522887449', '51241254254', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(41, 'Tuğçe', '5522887449', '51241254254', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(42, 'Tuğçe', '5522887449', '51241254254', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(43, 'Tuğçe', '5522887449', '51241254254', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(44, 'Tuğçe', '0213456789', 'dsadsada', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(45, 'Tuğçe', '0213456789', 'dsadsada', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(46, 'a', '5522887449', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(47, 'a', '5522887449', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(48, 'Tuğçe', '58744654', '123456789123', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(49, 'Tuğçe', '58744654', '123456789123', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(50, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(51, 'arda', '5522887449', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(52, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(53, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(54, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(55, 'arda', '0213456789', '51165132', 'ardaserhatgencer@hotmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(56, 'Buse Duyar', '0547896247', '45442145', 'bused6@gmail.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', 7),
(57, 'arda', '01254658456', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(58, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(59, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(60, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(61, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(62, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(63, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(64, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(65, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(66, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(67, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(68, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(69, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(70, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(71, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(72, 'arda', '0213456789', '51165132', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Female', NULL),
(73, 'arda', '55478964', '51241254254', 'saman', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(74, 'arda', '5522887449', '45442145', 'dasdadas', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(75, 'arda', '5522887449', '45442145', 'dasdadas', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL),
(76, 'arda', '0213456789', '123456789123', 'asd@asd.com', 'Emek, 3042. Sk. No:5, 07600 Manavgat/Antalya', 'Male', NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `order`
--

CREATE TABLE `order` (
  `OrderID` int(11) NOT NULL,
  `CustomerID` int(11) DEFAULT NULL,
  `UrunID` varchar(50) DEFAULT NULL,
  `DatePurchase` datetime DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `TotalPrice` double(12,2) DEFAULT NULL,
  `Status` varchar(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `order`
--

INSERT INTO `order` (`OrderID`, `CustomerID`, `UrunID`, `DatePurchase`, `Quantity`, `TotalPrice`, `Status`) VALUES
(42, 29, 'C-465132', '2025-05-03 19:49:39', 1, 99.90, 'y'),
(43, 56, 'D-516813', '2025-05-03 20:56:46', 1, 200.00, 'y'),
(44, 56, 'T-001681', '2025-05-03 20:58:48', 1, 54.99, 'y'),
(45, 57, 'D-516813', '2025-05-03 20:59:12', 1, 200.00, 'y'),
(46, 56, 'D-516813', '2025-05-03 20:59:37', 1, 200.00, 'y'),
(47, 56, 'D-516813', '2025-05-03 21:14:32', 1, 200.00, 'y'),
(48, 56, 'T-001600', '2025-05-03 21:21:06', 1, 147.00, 'y'),
(49, 56, 'D-516813', '2025-05-03 21:21:06', 1, 200.00, 'y'),
(50, 56, 'C-465132', '2025-05-03 21:21:12', 1, 99.90, 'y'),
(51, 56, 'A-001655', '2025-05-03 21:21:12', 1, 59.75, 'y'),
(52, 56, 'D-001681', '2025-05-03 21:21:20', 1, 27.00, 'y'),
(53, 56, 'D-516813', '2025-05-03 21:21:20', 1, 200.00, 'y'),
(54, 56, 'T-001681', '2025-05-03 21:21:28', 1, 54.99, 'y'),
(55, 56, 'T-001655', '2025-05-03 21:21:28', 1, 192.11, 'y'),
(56, 56, 'D-001681', '2025-05-03 21:22:50', 1, 27.00, 'y'),
(57, 56, 'D-516813', '2025-05-03 21:33:49', 1, 200.00, 'y'),
(58, 56, 'D-516813', '2025-05-03 21:34:27', 1, 200.00, 'y'),
(59, 56, 'D-516813', '2025-05-03 21:36:43', 1, 200.00, 'y'),
(60, 56, 'D-516813', '2025-05-03 21:36:44', 1, 200.00, 'y'),
(61, 56, 'D-516813', '2025-05-03 21:39:01', 1, 200.00, 'y'),
(62, 56, 'D-516813', '2025-05-03 21:39:43', 1, 200.00, 'y'),
(63, 56, 'D-001681', '2025-05-03 21:40:29', 1, 27.00, 'y'),
(64, 56, 'D-516813', '2025-05-03 21:41:56', 1, 200.00, 'y'),
(65, 56, 'D-516813', '2025-05-03 21:44:02', 1, 200.00, 'y'),
(66, 56, 'D-516813', '2025-05-03 21:44:16', 1, 200.00, 'y'),
(67, 56, 'D-516813', '2025-05-03 21:44:59', 1, 200.00, 'y'),
(68, 56, 'D-001681', '2025-05-03 21:46:18', 1, 27.00, 'y'),
(69, 73, 'D-516813', '2025-05-03 22:37:37', 1, 200.00, 'y'),
(70, 56, 'D-516813', '2025-05-03 23:04:17', 1, 200.00, 'y'),
(71, 76, 'D-516813', '2025-05-03 23:04:39', 1, 200.00, 'y'),
(72, 56, 'T-001601', '2025-05-04 00:04:00', 1, 168.00, 'y'),
(73, 56, 'D-516813', '2025-05-04 00:04:41', 1, 200.00, 'y'),
(74, 56, 'D-516813', '2025-05-04 00:05:09', 1, 200.00, 'y'),
(75, 56, 'D-516813', '2025-05-04 00:05:56', 3, 600.00, 'y'),
(76, 56, 'D-516813', '2025-05-04 00:06:21', 1, 200.00, 'y'),
(77, 56, 'D-516813', '2025-05-04 00:06:21', 1, 200.00, 'y'),
(78, 56, 'D-001681', '2025-05-04 00:06:34', 2, 54.00, 'y');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urunler`
--

CREATE TABLE `urunler` (
  `UrunID` varchar(50) NOT NULL,
  `UrunAdı` varchar(200) DEFAULT NULL,
  `ISBN` varchar(20) DEFAULT NULL,
  `Price` double(12,2) DEFAULT NULL,
  `Satıcı` varchar(128) DEFAULT NULL,
  `Type` varchar(128) DEFAULT NULL,
  `Image` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `urunler`
--

INSERT INTO `urunler` (`UrunID`, `UrunAdı`, `ISBN`, `Price`, `Satıcı`, `Type`, `Image`) VALUES
('A-001655', 'Ahşap Süs', '123-476-745-8', 59.75, 'Detakfo', 'Ahşap Metal', 'image/ahşapsüs.jpg'),
('C-465132', 'Çömlek', '123-456-719-81', 99.90, 'Hepsişurada', 'Seramik Cam', 'image/çömlek.jpg'),
('D-001681', 'Kuru Çiçek', '123-456-247', 27.00, 'Koştaç', 'Doğal Detaylar', 'image/çiçekçi.jpg'),
('D-516813', 'Doğal Taş', '123-456-513-5', 200.00, 'Fakatzon', 'Doğal Detaylar', 'image/doğaltaş.jpg'),
('D-6546853', 'Demir Masa Süsü', '123-456-513-554', 116.00, 'Mahmutbaba', 'Ahsap Metal', 'image/demirsüs.jpg'),
('S-245612', 'Bardak', '123-456-789-764', 10.00, 'Madam Tok-o', 'Seramik Cam', 'image/bardak.jpg'),
('T-001600', 'El Yapımı kilim', '123-456-789-8', 147.00, 'trendkavşak', 'Tekstil', 'image/kilim.jpg'),
('T-001601', 'Yatak Örtüsü\r\n', '123-456-789-9', 168.00, 'Belloyna', 'Tekstil', 'image/yatak_örtüsü.jpg'),
('T-001655', 'Masa Örtüsü', '123-456-789-10', 192.11, 'Böcek Sepeti', 'Tekstil', 'image/masa_örtüsü.jpg'),
('T-001681', 'Yastık Seti', '123-456-789-11', 54.99, 'İstiklal', 'Tekstil', 'image/kırlend.jpg');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `UserName` varchar(128) DEFAULT NULL,
  `Password` varchar(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`UserID`, `UserName`, `Password`) VALUES
(4, 'admin', 'admin'),
(5, 'stalwart', '123'),
(6, 'baba', 'baba'),
(7, 'admin', '123');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`CartID`),
  ADD KEY `BookID` (`UrunID`),
  ADD KEY `CustomerID` (`CustomerID`);

--
-- Tablo için indeksler `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`CustomerID`),
  ADD KEY `UserID` (`UserID`);

--
-- Tablo için indeksler `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `BookID` (`UrunID`),
  ADD KEY `CustomerID` (`CustomerID`);

--
-- Tablo için indeksler `urunler`
--
ALTER TABLE `urunler`
  ADD PRIMARY KEY (`UrunID`);

--
-- Tablo için indeksler `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `cart`
--
ALTER TABLE `cart`
  MODIFY `CartID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- Tablo için AUTO_INCREMENT değeri `customer`
--
ALTER TABLE `customer`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- Tablo için AUTO_INCREMENT değeri `order`
--
ALTER TABLE `order`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- Tablo için AUTO_INCREMENT değeri `users`
--
ALTER TABLE `users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`UrunID`) REFERENCES `urunler` (`UrunID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `order_ibfk_1` FOREIGN KEY (`UrunID`) REFERENCES `urunler` (`UrunID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `order_ibfk_2` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
