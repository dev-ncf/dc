-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 21, 2026 at 10:04 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dc_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `book_chapters`
--

CREATE TABLE `book_chapters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_name` varchar(255) NOT NULL,
  `author_qualification` varchar(255) DEFAULT NULL,
  `chapter_title` varchar(255) NOT NULL,
  `book_title` varchar(255) NOT NULL,
  `isbn_doi` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'Moçambique',
  `publication_year` year(4) NOT NULL DEFAULT 2025,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `book_chapters`
--

INSERT INTO `book_chapters` (`id`, `user_id`, `author_name`, `author_qualification`, `chapter_title`, `book_title`, `isbn_doi`, `link`, `country`, `publication_year`, `created_at`, `updated_at`, `file_path`) VALUES
(1, NULL, 'Ligia Muquissirima ', 'Doutor', 'wd hw dhqw dqw', 'qwdwqjdjndqjnjqwdwd', '23nj33', NULL, 'Moçambique', '2025', '2026-09-29 06:40:23', '2026-09-29 06:40:23', 'book-chapters/01M3P54YBCWSBQ4ECT9RP30AQ2.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('direccao-cientifica-unirovuma-cache-53ac720d599a72bdf075cd5cc332ac88b0642983', 'i:2;', 1797500115),
('direccao-cientifica-unirovuma-cache-53ac720d599a72bdf075cd5cc332ac88b0642983:timer', 'i:1797500115;', 1797500115),
('direccao-cientifica-unirovuma-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1796746264),
('direccao-cientifica-unirovuma-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1796746264;', 1796746264),
('direccao-cientifica-unirovuma-cache-5e1ee35e43a8b1eebe4f864ce9922e3dd82c7b8c', 'i:1;', 1797692391),
('direccao-cientifica-unirovuma-cache-5e1ee35e43a8b1eebe4f864ce9922e3dd82c7b8c:timer', 'i:1797692391;', 1797692391),
('direccao-cientifica-unirovuma-cache-66486fa1d769980b1e01ed93455e315ba163f256', 'i:4;', 1797689106),
('direccao-cientifica-unirovuma-cache-66486fa1d769980b1e01ed93455e315ba163f256:timer', 'i:1797689106;', 1797689106),
('direccao-cientifica-unirovuma-cache-c709c5d0ea08c92325680201d395dc326cd7bc04', 'i:1;', 1796748713),
('direccao-cientifica-unirovuma-cache-c709c5d0ea08c92325680201d395dc326cd7bc04:timer', 'i:1796748713;', 1796748713),
('direccao-cientifica-unirovuma-cache-d69b5063cbf5f8215a8f87444be02e8d4cb25b53', 'i:2;', 1796998749),
('direccao-cientifica-unirovuma-cache-d69b5063cbf5f8215a8f87444be02e8d4cb25b53:timer', 'i:1796998749;', 1796998749),
('direccao-cientifica-unirovuma-cache-f2a6c8a2acb23bde8cc07e911e130f002fe44157', 'i:9;', 1796801034),
('direccao-cientifica-unirovuma-cache-f2a6c8a2acb23bde8cc07e911e130f002fe44157:timer', 'i:1796801034;', 1796801034),
('direccao-cientifica-unirovuma-cache-home_quick_stats', 'a:7:{s:12:\"publications\";i:2;s:8:\"projects\";i:13;s:12:\"all_projects\";i:29;s:5:\"units\";i:12;s:9:\"faculties\";i:8;s:10:\"institutes\";i:4;s:9:\"all_units\";i:21;}', 1797837997),
('direccao-cientifica-unirovuma-cache-ip_geo_104.197.111.254', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797078589),
('direccao-cientifica-unirovuma-cache-ip_geo_136.113.235.86', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:14:\"Council Bluffs\";}', 1797342858),
('direccao-cientifica-unirovuma-cache-ip_geo_136.243.228.178', 'a:2:{s:7:\"country\";s:7:\"Germany\";s:4:\"city\";s:11:\"Falkenstein\";}', 1797365127),
('direccao-cientifica-unirovuma-cache-ip_geo_138.201.157.96', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797047681),
('direccao-cientifica-unirovuma-cache-ip_geo_154.196.140.231', 'a:2:{s:7:\"country\";s:9:\"Singapore\";s:4:\"city\";s:9:\"Singapore\";}', 1797415701),
('direccao-cientifica-unirovuma-cache-ip_geo_161.114.102.195', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797793517),
('direccao-cientifica-unirovuma-cache-ip_geo_172.121.254.80', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797018329),
('direccao-cientifica-unirovuma-cache-ip_geo_172.252.239.74', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:11:\"Santa Clara\";}', 1796843130),
('direccao-cientifica-unirovuma-cache-ip_geo_177.10.23.145', 'a:2:{s:7:\"country\";s:6:\"Brazil\";s:4:\"city\";s:8:\"Varginha\";}', 1797297002),
('direccao-cientifica-unirovuma-cache-ip_geo_178.105.9.229', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797047499),
('direccao-cientifica-unirovuma-cache-ip_geo_184.83.113.18', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797123812),
('direccao-cientifica-unirovuma-cache-ip_geo_192.236.169.26', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797790699),
('direccao-cientifica-unirovuma-cache-ip_geo_192.236.170.52', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797786411),
('direccao-cientifica-unirovuma-cache-ip_geo_196.200.41.135', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797706412),
('direccao-cientifica-unirovuma-cache-ip_geo_196.210.65.35', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797564715),
('direccao-cientifica-unirovuma-cache-ip_geo_197.218.107.211', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797786509),
('direccao-cientifica-unirovuma-cache-ip_geo_197.235.13.34', 'a:2:{s:7:\"country\";s:10:\"Mozambique\";s:4:\"city\";s:6:\"Maputo\";}', 1796895863),
('direccao-cientifica-unirovuma-cache-ip_geo_197.249.132.114', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797579520),
('direccao-cientifica-unirovuma-cache-ip_geo_200.50.206.13', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797490426),
('direccao-cientifica-unirovuma-cache-ip_geo_34.56.228.200', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:14:\"Council Bluffs\";}', 1797338873),
('direccao-cientifica-unirovuma-cache-ip_geo_35.208.179.253', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797868139),
('direccao-cientifica-unirovuma-cache-ip_geo_35.208.214.72', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797868127),
('direccao-cientifica-unirovuma-cache-ip_geo_35.208.86.109', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:14:\"Council Bluffs\";}', 1797399834),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.107.131', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797786295),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.13.83', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797786306),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.155.217', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797625574),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.166.210', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797868147),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.224.217', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:14:\"Council Bluffs\";}', 1797296764),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.41.169', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797782018),
('direccao-cientifica-unirovuma-cache-ip_geo_35.209.89.12', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797786281),
('direccao-cientifica-unirovuma-cache-ip_geo_37.56.0.109', 'a:2:{s:7:\"country\";s:12:\"Saudi Arabia\";s:4:\"city\";s:6:\"Jeddah\";}', 1796864503),
('direccao-cientifica-unirovuma-cache-ip_geo_40.77.167.48', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797003364),
('direccao-cientifica-unirovuma-cache-ip_geo_41.210.144.55', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797055464),
('direccao-cientifica-unirovuma-cache-ip_geo_43.155.27.244', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1796997787),
('direccao-cientifica-unirovuma-cache-ip_geo_47.79.13.109', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797729113),
('direccao-cientifica-unirovuma-cache-ip_geo_47.79.13.8', 'a:2:{s:7:\"country\";s:9:\"Singapore\";s:4:\"city\";s:9:\"Singapore\";}', 1797228639),
('direccao-cientifica-unirovuma-cache-ip_geo_47.79.13.91', 'a:2:{s:7:\"country\";s:9:\"Singapore\";s:4:\"city\";s:9:\"Singapore\";}', 1797351435),
('direccao-cientifica-unirovuma-cache-ip_geo_47.82.11.12', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797811114),
('direccao-cientifica-unirovuma-cache-ip_geo_47.82.11.43', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797743098),
('direccao-cientifica-unirovuma-cache-ip_geo_49.146.58.147', 'a:2:{s:7:\"country\";s:11:\"Philippines\";s:4:\"city\";s:9:\"Tantangan\";}', 1797322172),
('direccao-cientifica-unirovuma-cache-ip_geo_50.27.180.206', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797024806),
('direccao-cientifica-unirovuma-cache-ip_geo_64.40.17.141', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797018323),
('direccao-cientifica-unirovuma-cache-ip_geo_66.249.65.35', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797893904),
('direccao-cientifica-unirovuma-cache-ip_geo_66.249.65.36', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:13:\"Mountain View\";}', 1797310960),
('direccao-cientifica-unirovuma-cache-ip_geo_66.249.65.37', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797830980),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.227.134', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796881625),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.228.255', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796925629),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.241.57', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796881926),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.242.165', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796911055),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.243.222', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796881925),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.243.57', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796925614),
('direccao-cientifica-unirovuma-cache-ip_geo_78.45.8.132', 'a:2:{s:7:\"country\";s:7:\"Czechia\";s:4:\"city\";s:16:\"Ústí nad Labem\";}', 1796915126),
('direccao-cientifica-unirovuma-cache-ip_geo_81.188.100.141', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797789861),
('direccao-cientifica-unirovuma-cache-ip_geo_9.129.50.26', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797146301),
('direccao-cientifica-unirovuma-cache-ip_geo_9.129.50.29', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1797146295),
('direccao-cientifica-unirovuma-cache-ip_geo_95.10.27.235', 'a:2:{s:7:\"country\";s:8:\"Türkiye\";s:4:\"city\";s:5:\"Bursa\";}', 1796887415),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:04eb7fbde70f65dff2bb482e2ce9c05a504902f0', 'i:1;', 1796746686),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:04eb7fbde70f65dff2bb482e2ce9c05a504902f0:timer', 'i:1796746686;', 1796746686),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:11a01d55765dfdf8b14196ebc023d646406d3f7e', 'i:1;', 1797075036),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:11a01d55765dfdf8b14196ebc023d646406d3f7e:timer', 'i:1797075036;', 1797075036),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:20e6980554d24898df208002d7f67538ae7ed0c3', 'i:1;', 1797594298),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:20e6980554d24898df208002d7f67538ae7ed0c3:timer', 'i:1797594298;', 1797594298),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:265bb8c8e2d750d1cfcf5a5d8bc2344f7fdfe573', 'i:1;', 1797592977),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:265bb8c8e2d750d1cfcf5a5d8bc2344f7fdfe573:timer', 'i:1797592977;', 1797592977),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:31cdfb502c4bc483ed07f4571f1e1301498c81ae', 'i:1;', 1797328392),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:31cdfb502c4bc483ed07f4571f1e1301498c81ae:timer', 'i:1797328392;', 1797328392),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:471a37a1e1eeeccbdbdf525559a662db45edcd6c', 'i:1;', 1797429474),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:471a37a1e1eeeccbdbdf525559a662db45edcd6c:timer', 'i:1797429474;', 1797429474),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:4fa8b3487c5dcfd22a07e6f1638da1fa59065692', 'i:2;', 1796753508),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:4fa8b3487c5dcfd22a07e6f1638da1fa59065692:timer', 'i:1796753508;', 1796753508),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:522045e1673ac4337837b26d70d734cfc8835484', 'i:1;', 1797691293),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:522045e1673ac4337837b26d70d734cfc8835484:timer', 'i:1797691293;', 1797691293),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:82bfc09689f0b2cc3f6d58236fcc4623a27d926f', 'i:1;', 1797682523),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:82bfc09689f0b2cc3f6d58236fcc4623a27d926f:timer', 'i:1797682523;', 1797682523),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:1;', 1797840385),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1797840385;', 1797840385),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:b68cf1dd9d2e99f9cd0c53159442b22355c5e561', 'i:1;', 1796915459),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:b68cf1dd9d2e99f9cd0c53159442b22355c5e561:timer', 'i:1796915459;', 1796915459),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:d44aa625b4aae4f37278eb89e1c9ab0a53a391cf', 'i:1;', 1797628600),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:d44aa625b4aae4f37278eb89e1c9ab0a53a391cf:timer', 'i:1797628600;', 1797628600),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:dbb104aa9b3777f0205a4ace3372a68405122ea5', 'i:1;', 1797837129),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:dbb104aa9b3777f0205a4ace3372a68405122ea5:timer', 'i:1797837129;', 1797837129),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:ffceb3ced5f6170ebc921a31a920f24d88af4d9f', 'i:1;', 1797409087),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:ffceb3ced5f6170ebc921a31a920f24d88af4d9f:timer', 'i:1797409087;', 1797409087);
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('direccao-cientifica-unirovuma-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:318:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:9:\"view_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:13:\"view_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:11:\"create_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"update_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:11:\"delete_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:15:\"delete_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:15:\"view_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:13:\"create_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:13:\"update_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:14:\"restore_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:18:\"restore_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:16:\"replicate_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:14:\"reorder_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:13:\"delete_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:17:\"delete_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:19:\"force_delete_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:23:\"force_delete_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:10:\"view_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:12:\"create_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:12:\"update_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:13:\"restore_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:17:\"restore_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:15:\"replicate_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:13:\"reorder_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:12:\"delete_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:16:\"delete_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:18:\"force_delete_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:22:\"force_delete_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:23:\"view_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:27:\"view_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:25:\"create_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:25:\"update_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:26:\"restore_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:30:\"restore_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:28:\"replicate_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:26:\"reorder_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:25:\"delete_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:29:\"delete_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:31:\"force_delete_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:35:\"force_delete_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:24:\"view_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:28:\"view_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:26:\"create_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:26:\"update_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:27:\"restore_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:31:\"restore_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:29:\"replicate_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:27:\"reorder_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:26:\"delete_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:30:\"delete_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:32:\"force_delete_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:36:\"force_delete_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:18:\"view_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:20:\"create_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:20:\"update_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:21:\"restore_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:25:\"restore_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"replicate_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:21:\"reorder_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:20:\"delete_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:24:\"delete_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:26:\"force_delete_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:30:\"force_delete_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:9:\"view_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:13:\"view_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:11:\"create_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:11:\"update_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:12:\"restore_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:16:\"restore_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:14:\"replicate_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:12:\"reorder_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:11:\"delete_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:15:\"delete_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:17:\"force_delete_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:21:\"force_delete_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:9:\"view_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:13:\"view_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:11:\"create_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:11:\"update_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:12:\"restore_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:16:\"restore_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:14:\"replicate_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:12:\"reorder_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:11:\"delete_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"delete_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"force_delete_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:21:\"force_delete_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:24:\"view_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:28:\"view_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:26:\"create_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:26:\"update_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:27:\"restore_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:31:\"restore_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:29:\"replicate_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:27:\"reorder_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:26:\"delete_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:30:\"delete_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:32:\"force_delete_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:36:\"force_delete_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:19:\"view_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:23:\"view_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:21:\"create_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:21:\"update_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:22:\"restore_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:26:\"restore_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:24:\"replicate_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:22:\"reorder_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:21:\"delete_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:25:\"delete_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:27:\"force_delete_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:31:\"force_delete_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:21:\"view_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:25:\"view_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:23:\"create_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:23:\"update_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:24:\"restore_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:28:\"restore_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:26:\"replicate_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:24:\"reorder_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:23:\"delete_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:27:\"delete_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:29:\"force_delete_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:33:\"force_delete_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:22:\"view_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:26:\"view_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:24:\"create_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:24:\"update_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:25:\"restore_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:29:\"restore_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:27:\"replicate_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:133;a:4:{s:1:\"a\";i:134;s:1:\"b\";s:25:\"reorder_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:134;a:4:{s:1:\"a\";i:135;s:1:\"b\";s:24:\"delete_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:135;a:4:{s:1:\"a\";i:136;s:1:\"b\";s:28:\"delete_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:136;a:4:{s:1:\"a\";i:137;s:1:\"b\";s:30:\"force_delete_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:137;a:4:{s:1:\"a\";i:138;s:1:\"b\";s:34:\"force_delete_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:138;a:4:{s:1:\"a\";i:139;s:1:\"b\";s:15:\"view_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:139;a:4:{s:1:\"a\";i:140;s:1:\"b\";s:19:\"view_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:140;a:4:{s:1:\"a\";i:141;s:1:\"b\";s:17:\"create_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:141;a:4:{s:1:\"a\";i:142;s:1:\"b\";s:17:\"update_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:142;a:4:{s:1:\"a\";i:143;s:1:\"b\";s:18:\"restore_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:143;a:4:{s:1:\"a\";i:144;s:1:\"b\";s:22:\"restore_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:144;a:4:{s:1:\"a\";i:145;s:1:\"b\";s:20:\"replicate_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:145;a:4:{s:1:\"a\";i:146;s:1:\"b\";s:18:\"reorder_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:146;a:4:{s:1:\"a\";i:147;s:1:\"b\";s:17:\"delete_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:147;a:4:{s:1:\"a\";i:148;s:1:\"b\";s:21:\"delete_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:148;a:4:{s:1:\"a\";i:149;s:1:\"b\";s:23:\"force_delete_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:149;a:4:{s:1:\"a\";i:150;s:1:\"b\";s:27:\"force_delete_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:150;a:4:{s:1:\"a\";i:151;s:1:\"b\";s:9:\"view_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:151;a:4:{s:1:\"a\";i:152;s:1:\"b\";s:13:\"view_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:152;a:4:{s:1:\"a\";i:153;s:1:\"b\";s:11:\"create_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:153;a:4:{s:1:\"a\";i:154;s:1:\"b\";s:11:\"update_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:154;a:4:{s:1:\"a\";i:155;s:1:\"b\";s:12:\"restore_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:155;a:4:{s:1:\"a\";i:156;s:1:\"b\";s:16:\"restore_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:156;a:4:{s:1:\"a\";i:157;s:1:\"b\";s:14:\"replicate_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:157;a:4:{s:1:\"a\";i:158;s:1:\"b\";s:12:\"reorder_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:158;a:4:{s:1:\"a\";i:159;s:1:\"b\";s:11:\"delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:159;a:4:{s:1:\"a\";i:160;s:1:\"b\";s:15:\"delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:160;a:4:{s:1:\"a\";i:161;s:1:\"b\";s:17:\"force_delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:161;a:4:{s:1:\"a\";i:162;s:1:\"b\";s:21:\"force_delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:162;a:4:{s:1:\"a\";i:163;s:1:\"b\";s:20:\"widget_ProjectsChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:163;a:4:{s:1:\"a\";i:164;s:1:\"b\";s:20:\"widget_StatsOverview\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:164;a:4:{s:1:\"a\";i:165;s:1:\"b\";s:21:\"widget_LatestProjects\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:165;a:4:{s:1:\"a\";i:166;s:1:\"b\";s:26:\"view_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:166;a:4:{s:1:\"a\";i:167;s:1:\"b\";s:30:\"view_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:167;a:4:{s:1:\"a\";i:168;s:1:\"b\";s:28:\"create_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:168;a:4:{s:1:\"a\";i:169;s:1:\"b\";s:28:\"update_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:169;a:4:{s:1:\"a\";i:170;s:1:\"b\";s:29:\"restore_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:170;a:4:{s:1:\"a\";i:171;s:1:\"b\";s:33:\"restore_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:171;a:4:{s:1:\"a\";i:172;s:1:\"b\";s:31:\"replicate_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:172;a:4:{s:1:\"a\";i:173;s:1:\"b\";s:29:\"reorder_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:173;a:4:{s:1:\"a\";i:174;s:1:\"b\";s:28:\"delete_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:174;a:4:{s:1:\"a\";i:175;s:1:\"b\";s:32:\"delete_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:175;a:4:{s:1:\"a\";i:176;s:1:\"b\";s:34:\"force_delete_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:176;a:4:{s:1:\"a\";i:177;s:1:\"b\";s:38:\"force_delete_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:177;a:4:{s:1:\"a\";i:178;s:1:\"b\";s:19:\"view_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:178;a:4:{s:1:\"a\";i:179;s:1:\"b\";s:23:\"view_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:179;a:4:{s:1:\"a\";i:180;s:1:\"b\";s:21:\"create_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:180;a:4:{s:1:\"a\";i:181;s:1:\"b\";s:21:\"update_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:181;a:4:{s:1:\"a\";i:182;s:1:\"b\";s:22:\"restore_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:182;a:4:{s:1:\"a\";i:183;s:1:\"b\";s:26:\"restore_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:183;a:4:{s:1:\"a\";i:184;s:1:\"b\";s:24:\"replicate_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:184;a:4:{s:1:\"a\";i:185;s:1:\"b\";s:22:\"reorder_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:185;a:4:{s:1:\"a\";i:186;s:1:\"b\";s:21:\"delete_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:186;a:4:{s:1:\"a\";i:187;s:1:\"b\";s:25:\"delete_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:187;a:4:{s:1:\"a\";i:188;s:1:\"b\";s:27:\"force_delete_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:188;a:4:{s:1:\"a\";i:189;s:1:\"b\";s:31:\"force_delete_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:189;a:4:{s:1:\"a\";i:190;s:1:\"b\";s:24:\"view_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:190;a:4:{s:1:\"a\";i:191;s:1:\"b\";s:28:\"view_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:191;a:4:{s:1:\"a\";i:192;s:1:\"b\";s:26:\"create_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:192;a:4:{s:1:\"a\";i:193;s:1:\"b\";s:26:\"update_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:193;a:4:{s:1:\"a\";i:194;s:1:\"b\";s:27:\"restore_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:194;a:4:{s:1:\"a\";i:195;s:1:\"b\";s:31:\"restore_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:195;a:4:{s:1:\"a\";i:196;s:1:\"b\";s:29:\"replicate_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:196;a:4:{s:1:\"a\";i:197;s:1:\"b\";s:27:\"reorder_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:197;a:4:{s:1:\"a\";i:198;s:1:\"b\";s:26:\"delete_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:198;a:4:{s:1:\"a\";i:199;s:1:\"b\";s:30:\"delete_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:199;a:4:{s:1:\"a\";i:200;s:1:\"b\";s:32:\"force_delete_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:200;a:4:{s:1:\"a\";i:201;s:1:\"b\";s:36:\"force_delete_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:201;a:4:{s:1:\"a\";i:202;s:1:\"b\";s:20:\"view_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:202;a:4:{s:1:\"a\";i:203;s:1:\"b\";s:24:\"view_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:203;a:4:{s:1:\"a\";i:204;s:1:\"b\";s:22:\"create_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:204;a:4:{s:1:\"a\";i:205;s:1:\"b\";s:22:\"update_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:205;a:4:{s:1:\"a\";i:206;s:1:\"b\";s:23:\"restore_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:206;a:4:{s:1:\"a\";i:207;s:1:\"b\";s:27:\"restore_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:207;a:4:{s:1:\"a\";i:208;s:1:\"b\";s:25:\"replicate_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:208;a:4:{s:1:\"a\";i:209;s:1:\"b\";s:23:\"reorder_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:209;a:4:{s:1:\"a\";i:210;s:1:\"b\";s:22:\"delete_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:210;a:4:{s:1:\"a\";i:211;s:1:\"b\";s:26:\"delete_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:211;a:4:{s:1:\"a\";i:212;s:1:\"b\";s:28:\"force_delete_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:212;a:4:{s:1:\"a\";i:213;s:1:\"b\";s:32:\"force_delete_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:213;a:4:{s:1:\"a\";i:214;s:1:\"b\";s:9:\"view_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:214;a:4:{s:1:\"a\";i:215;s:1:\"b\";s:13:\"view_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:215;a:4:{s:1:\"a\";i:216;s:1:\"b\";s:11:\"create_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:216;a:4:{s:1:\"a\";i:217;s:1:\"b\";s:11:\"update_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:217;a:4:{s:1:\"a\";i:218;s:1:\"b\";s:12:\"restore_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:218;a:4:{s:1:\"a\";i:219;s:1:\"b\";s:16:\"restore_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:219;a:4:{s:1:\"a\";i:220;s:1:\"b\";s:14:\"replicate_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:220;a:4:{s:1:\"a\";i:221;s:1:\"b\";s:12:\"reorder_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:221;a:4:{s:1:\"a\";i:222;s:1:\"b\";s:11:\"delete_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:222;a:4:{s:1:\"a\";i:223;s:1:\"b\";s:15:\"delete_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:223;a:4:{s:1:\"a\";i:224;s:1:\"b\";s:17:\"force_delete_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:224;a:4:{s:1:\"a\";i:225;s:1:\"b\";s:21:\"force_delete_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:225;a:4:{s:1:\"a\";i:226;s:1:\"b\";s:13:\"view_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:226;a:4:{s:1:\"a\";i:227;s:1:\"b\";s:17:\"view_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:227;a:4:{s:1:\"a\";i:228;s:1:\"b\";s:15:\"create_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:228;a:4:{s:1:\"a\";i:229;s:1:\"b\";s:15:\"update_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:229;a:4:{s:1:\"a\";i:230;s:1:\"b\";s:16:\"restore_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:230;a:4:{s:1:\"a\";i:231;s:1:\"b\";s:20:\"restore_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:231;a:4:{s:1:\"a\";i:232;s:1:\"b\";s:18:\"replicate_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:232;a:4:{s:1:\"a\";i:233;s:1:\"b\";s:16:\"reorder_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:233;a:4:{s:1:\"a\";i:234;s:1:\"b\";s:15:\"delete_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:234;a:4:{s:1:\"a\";i:235;s:1:\"b\";s:19:\"delete_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:235;a:4:{s:1:\"a\";i:236;s:1:\"b\";s:21:\"force_delete_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:236;a:4:{s:1:\"a\";i:237;s:1:\"b\";s:25:\"force_delete_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:237;a:4:{s:1:\"a\";i:238;s:1:\"b\";s:16:\"view_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:238;a:4:{s:1:\"a\";i:239;s:1:\"b\";s:20:\"view_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:239;a:4:{s:1:\"a\";i:240;s:1:\"b\";s:18:\"create_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:240;a:4:{s:1:\"a\";i:241;s:1:\"b\";s:18:\"update_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:241;a:4:{s:1:\"a\";i:242;s:1:\"b\";s:19:\"restore_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:242;a:4:{s:1:\"a\";i:243;s:1:\"b\";s:23:\"restore_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:243;a:4:{s:1:\"a\";i:244;s:1:\"b\";s:21:\"replicate_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:244;a:4:{s:1:\"a\";i:245;s:1:\"b\";s:19:\"reorder_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:245;a:4:{s:1:\"a\";i:246;s:1:\"b\";s:18:\"delete_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:246;a:4:{s:1:\"a\";i:247;s:1:\"b\";s:22:\"delete_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:247;a:4:{s:1:\"a\";i:248;s:1:\"b\";s:24:\"force_delete_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:248;a:4:{s:1:\"a\";i:249;s:1:\"b\";s:28:\"force_delete_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:249;a:3:{s:1:\"a\";i:250;s:1:\"b\";s:27:\"view_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:250;a:3:{s:1:\"a\";i:251;s:1:\"b\";s:31:\"view_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:251;a:3:{s:1:\"a\";i:252;s:1:\"b\";s:29:\"create_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:252;a:3:{s:1:\"a\";i:253;s:1:\"b\";s:29:\"update_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:253;a:3:{s:1:\"a\";i:254;s:1:\"b\";s:30:\"restore_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:254;a:3:{s:1:\"a\";i:255;s:1:\"b\";s:34:\"restore_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:255;a:3:{s:1:\"a\";i:256;s:1:\"b\";s:32:\"replicate_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:256;a:3:{s:1:\"a\";i:257;s:1:\"b\";s:30:\"reorder_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:257;a:3:{s:1:\"a\";i:258;s:1:\"b\";s:29:\"delete_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:258;a:3:{s:1:\"a\";i:259;s:1:\"b\";s:33:\"delete_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:259;a:3:{s:1:\"a\";i:260;s:1:\"b\";s:35:\"force_delete_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:260;a:3:{s:1:\"a\";i:261;s:1:\"b\";s:39:\"force_delete_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:261;a:4:{s:1:\"a\";i:262;s:1:\"b\";s:25:\"view_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:262;a:4:{s:1:\"a\";i:263;s:1:\"b\";s:29:\"view_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:263;a:4:{s:1:\"a\";i:264;s:1:\"b\";s:27:\"create_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:264;a:4:{s:1:\"a\";i:265;s:1:\"b\";s:27:\"update_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:265;a:4:{s:1:\"a\";i:266;s:1:\"b\";s:28:\"restore_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:266;a:4:{s:1:\"a\";i:267;s:1:\"b\";s:32:\"restore_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:267;a:4:{s:1:\"a\";i:268;s:1:\"b\";s:30:\"replicate_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:268;a:4:{s:1:\"a\";i:269;s:1:\"b\";s:28:\"reorder_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:269;a:4:{s:1:\"a\";i:270;s:1:\"b\";s:27:\"delete_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:270;a:4:{s:1:\"a\";i:271;s:1:\"b\";s:31:\"delete_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:271;a:4:{s:1:\"a\";i:272;s:1:\"b\";s:33:\"force_delete_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:272;a:4:{s:1:\"a\";i:273;s:1:\"b\";s:37:\"force_delete_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:273;a:4:{s:1:\"a\";i:274;s:1:\"b\";s:30:\"view_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:274;a:4:{s:1:\"a\";i:275;s:1:\"b\";s:34:\"view_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:275;a:4:{s:1:\"a\";i:276;s:1:\"b\";s:32:\"create_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:276;a:4:{s:1:\"a\";i:277;s:1:\"b\";s:32:\"update_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:277;a:4:{s:1:\"a\";i:278;s:1:\"b\";s:33:\"restore_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:278;a:4:{s:1:\"a\";i:279;s:1:\"b\";s:37:\"restore_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:279;a:4:{s:1:\"a\";i:280;s:1:\"b\";s:35:\"replicate_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:280;a:4:{s:1:\"a\";i:281;s:1:\"b\";s:33:\"reorder_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:281;a:4:{s:1:\"a\";i:282;s:1:\"b\";s:32:\"delete_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:282;a:4:{s:1:\"a\";i:283;s:1:\"b\";s:36:\"delete_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:283;a:4:{s:1:\"a\";i:284;s:1:\"b\";s:38:\"force_delete_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:284;a:4:{s:1:\"a\";i:285;s:1:\"b\";s:42:\"force_delete_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:285;a:4:{s:1:\"a\";i:286;s:1:\"b\";s:25:\"view_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:286;a:4:{s:1:\"a\";i:287;s:1:\"b\";s:29:\"view_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:287;a:4:{s:1:\"a\";i:288;s:1:\"b\";s:27:\"create_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:288;a:4:{s:1:\"a\";i:289;s:1:\"b\";s:27:\"update_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:289;a:4:{s:1:\"a\";i:290;s:1:\"b\";s:28:\"restore_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:290;a:4:{s:1:\"a\";i:291;s:1:\"b\";s:32:\"restore_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:291;a:4:{s:1:\"a\";i:292;s:1:\"b\";s:30:\"replicate_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:292;a:4:{s:1:\"a\";i:293;s:1:\"b\";s:28:\"reorder_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:293;a:4:{s:1:\"a\";i:294;s:1:\"b\";s:27:\"delete_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:294;a:4:{s:1:\"a\";i:295;s:1:\"b\";s:31:\"delete_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:295;a:4:{s:1:\"a\";i:296;s:1:\"b\";s:33:\"force_delete_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:296;a:4:{s:1:\"a\";i:297;s:1:\"b\";s:37:\"force_delete_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:297;a:4:{s:1:\"a\";i:298;s:1:\"b\";s:28:\"widget_DireccaoStatsOverview\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:298;a:4:{s:1:\"a\";i:299;s:1:\"b\";s:28:\"widget_DocentesFormacaoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:299;a:4:{s:1:\"a\";i:300;s:1:\"b\";s:25:\"widget_EventosGeneroChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:300;a:4:{s:1:\"a\";i:301;s:1:\"b\";s:31:\"widget_PendenciasRecentesWidget\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:301;a:4:{s:1:\"a\";i:302;s:1:\"b\";s:30:\"widget_ProducaoPorUnidadeChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:302;a:4:{s:1:\"a\";i:303;s:1:\"b\";s:31:\"widget_PublicacoesEvolucaoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:303;a:4:{s:1:\"a\";i:304;s:1:\"b\";s:30:\"widget_PublicacoesPorTipoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:304;a:4:{s:1:\"a\";i:305;s:1:\"b\";s:31:\"widget_RelatoriosProgressoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:305;a:4:{s:1:\"a\";i:306;s:1:\"b\";s:14:\"page_Dashboard\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:306;a:4:{s:1:\"a\";i:307;s:1:\"b\";s:23:\"view_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:307;a:4:{s:1:\"a\";i:308;s:1:\"b\";s:27:\"view_any_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:308;a:4:{s:1:\"a\";i:309;s:1:\"b\";s:25:\"create_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:309;a:4:{s:1:\"a\";i:310;s:1:\"b\";s:25:\"update_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:310;a:4:{s:1:\"a\";i:311;s:1:\"b\";s:26:\"restore_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:311;a:4:{s:1:\"a\";i:312;s:1:\"b\";s:30:\"restore_any_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:312;a:4:{s:1:\"a\";i:313;s:1:\"b\";s:28:\"replicate_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:313;a:4:{s:1:\"a\";i:314;s:1:\"b\";s:26:\"reorder_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:314;a:4:{s:1:\"a\";i:315;s:1:\"b\";s:25:\"delete_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:315;a:4:{s:1:\"a\";i:316;s:1:\"b\";s:29:\"delete_any_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:316;a:4:{s:1:\"a\";i:317;s:1:\"b\";s:31:\"force_delete_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:317;a:4:{s:1:\"a\";i:318;s:1:\"b\";s:35:\"force_delete_any_official::document\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"super_admin\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:6:\"Gestor\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:10:\"gestor_fae\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:16:\"docente_formacao\";s:1:\"c\";s:3:\"web\";}}}', 1797923469);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `community_id` bigint(20) UNSIGNED NOT NULL,
  `sub_community_id` bigint(20) UNSIGNED DEFAULT NULL,
  `document_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `code` varchar(15) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`id`, `community_id`, `sub_community_id`, `document_type_id`, `code`, `name`, `slug`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 7, '1.1', 'Regulamentos', 'regulamentos', 1, '2026-11-30 07:38:22', '2026-11-30 07:38:22'),
(2, 1, NULL, 8, '1.2', 'Deliberações', 'deliberacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(3, 1, NULL, 9, '1.3', 'Calendários e Agendas', 'calendarios-e-agendas', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(4, 1, NULL, 10, '1.4', 'Outros documentos normativos', 'outros-documentos-normativos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(5, 2, 1, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(6, 2, 1, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(7, 2, 1, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(8, 2, 1, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(9, 2, 1, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(10, 2, 2, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(11, 2, 2, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(12, 2, 2, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(13, 2, 2, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(14, 2, 3, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(15, 2, 3, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(16, 2, 3, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(17, 2, 3, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(18, 2, 3, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(19, 2, 3, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(20, 2, 3, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(21, 2, 3, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(22, 2, 3, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(23, 2, 4, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(24, 3, 5, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(25, 3, 5, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(26, 3, 5, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(27, 3, 5, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(28, 3, 5, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(29, 3, 6, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(30, 3, 6, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(31, 3, 6, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(32, 3, 6, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(33, 3, 7, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(34, 3, 7, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(35, 3, 7, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(36, 3, 7, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(37, 3, 7, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(38, 3, 7, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(39, 3, 7, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(40, 3, 7, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(41, 3, 7, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(42, 3, 8, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(43, 4, 9, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(44, 4, 9, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(45, 4, 9, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(46, 4, 9, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(47, 4, 9, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(48, 4, 10, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(49, 4, 10, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(50, 4, 10, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(51, 4, 10, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(52, 4, 11, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(53, 4, 11, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(54, 4, 11, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(55, 4, 11, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(56, 4, 11, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(57, 4, 11, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(58, 4, 11, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(59, 4, 11, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(60, 4, 11, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(61, 4, 12, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(62, 5, 13, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(63, 5, 13, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(64, 5, 13, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(65, 5, 13, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(66, 5, 13, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(67, 5, 14, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(68, 5, 14, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(69, 5, 14, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(70, 5, 14, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(71, 5, 15, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(72, 5, 15, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(73, 5, 15, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(74, 5, 15, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(75, 5, 15, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(76, 5, 15, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(77, 5, 15, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(78, 5, 15, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(79, 5, 15, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(80, 5, 16, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(81, 6, 17, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(82, 6, 17, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(83, 6, 17, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(84, 6, 17, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(85, 6, 17, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(86, 6, 18, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(87, 6, 18, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(88, 6, 18, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(89, 6, 18, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(90, 6, 19, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(91, 6, 19, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(92, 6, 19, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(93, 6, 19, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(94, 6, 19, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(95, 6, 19, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(96, 6, 19, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(97, 6, 19, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(98, 6, 19, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(99, 6, 20, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(100, 7, 21, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(101, 7, 21, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(102, 7, 21, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(103, 7, 21, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(104, 7, 21, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(105, 7, 22, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(106, 7, 22, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(107, 7, 22, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(108, 7, 22, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(109, 7, 23, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(110, 7, 23, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(111, 7, 23, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(112, 7, 23, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(113, 7, 23, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(114, 7, 23, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(115, 7, 23, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(116, 7, 23, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(117, 7, 23, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(118, 7, 24, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(119, 8, 25, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(120, 8, 25, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(121, 8, 25, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(122, 8, 25, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(123, 8, 25, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(124, 8, 26, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(125, 8, 26, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(126, 8, 26, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(127, 8, 26, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(128, 8, 27, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(129, 8, 27, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(130, 8, 27, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(131, 8, 27, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(132, 8, 27, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(133, 8, 27, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(134, 8, 27, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(135, 8, 27, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(136, 8, 27, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(137, 8, 28, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(138, 9, 29, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(139, 9, 29, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(140, 9, 29, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(141, 9, 29, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(142, 9, 29, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(143, 9, 30, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(144, 9, 30, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(145, 9, 30, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(146, 9, 30, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(147, 9, 31, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(148, 9, 31, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(149, 9, 31, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(150, 9, 31, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(151, 9, 31, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(152, 9, 31, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(153, 9, 31, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(154, 9, 31, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(155, 9, 31, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(156, 9, 32, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(157, 10, 33, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(158, 10, 33, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(159, 10, 33, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(160, 10, 33, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(161, 10, 33, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(162, 10, 34, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(163, 10, 34, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(164, 10, 34, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(165, 10, 34, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(166, 10, 35, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(167, 10, 35, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(168, 10, 35, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(169, 10, 35, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(170, 10, 35, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(171, 10, 35, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(172, 10, 35, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(173, 10, 35, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(174, 10, 35, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(175, 10, 36, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(176, 11, 37, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(177, 11, 37, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(178, 11, 37, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(179, 11, 37, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(180, 11, 37, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(181, 11, 38, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(182, 11, 38, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(183, 11, 38, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(184, 11, 38, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(185, 11, 39, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(186, 11, 39, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(187, 11, 39, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(188, 11, 39, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(189, 11, 39, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(190, 11, 39, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(191, 11, 39, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(192, 11, 39, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(193, 11, 39, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(194, 11, 40, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(195, 12, 41, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(196, 12, 41, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(197, 12, 41, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(198, 12, 41, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(199, 12, 41, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(200, 12, 42, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(201, 12, 42, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(202, 12, 42, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(203, 12, 42, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(204, 12, 43, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(205, 12, 43, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(206, 12, 43, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(207, 12, 43, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(208, 12, 43, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(209, 12, 43, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(210, 12, 43, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(211, 12, 43, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(212, 12, 43, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(213, 12, 44, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(214, 13, 45, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(215, 13, 45, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(216, 13, 45, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(217, 13, 45, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(218, 13, 45, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(219, 13, 46, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(220, 13, 46, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(221, 13, 46, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(222, 13, 46, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(223, 13, 47, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(224, 13, 47, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(225, 13, 47, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(226, 13, 47, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(227, 13, 47, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(228, 13, 47, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(229, 13, 47, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(230, 13, 47, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(231, 13, 47, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(232, 13, 48, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(233, 14, 49, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(234, 14, 49, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(235, 14, 49, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(236, 14, 49, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(237, 14, 49, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(238, 14, 50, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(239, 14, 50, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(240, 14, 50, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(241, 14, 50, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(242, 14, 51, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(243, 14, 51, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(244, 14, 51, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(245, 14, 51, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(246, 14, 51, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(247, 14, 51, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(248, 14, 51, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(249, 14, 51, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(250, 14, 51, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(251, 14, 52, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(252, 15, 53, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(253, 15, 53, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(254, 15, 53, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(255, 15, 53, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(256, 15, 53, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(257, 15, 54, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(258, 15, 54, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(259, 15, 54, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(260, 15, 54, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(261, 15, 55, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(262, 15, 55, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(263, 15, 55, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(264, 15, 55, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(265, 15, 55, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(266, 15, 55, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(267, 15, 55, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(268, 15, 55, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(269, 15, 55, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(270, 15, 56, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(271, 16, 57, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(272, 16, 57, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(273, 16, 57, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(274, 16, 57, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(275, 16, 57, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(276, 16, 58, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(277, 16, 58, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(278, 16, 58, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(279, 16, 58, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(280, 16, 59, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(281, 16, 59, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(282, 16, 59, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(283, 16, 59, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(284, 16, 59, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(285, 16, 59, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(286, 16, 59, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(287, 16, 59, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(288, 16, 59, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(289, 16, 60, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(290, 17, 61, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(291, 17, 61, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(292, 17, 61, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(293, 17, 61, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(294, 17, 61, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(295, 17, 62, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(296, 17, 62, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(297, 17, 62, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(298, 17, 62, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(299, 17, 63, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(300, 17, 63, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(301, 17, 63, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(302, 17, 63, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(303, 17, 63, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(304, 17, 63, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(305, 17, 63, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(306, 17, 63, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(307, 17, 63, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(308, 17, 64, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(309, 18, 65, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(310, 18, 65, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(311, 18, 65, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(312, 18, 65, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(313, 18, 65, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(314, 18, 66, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(315, 18, 66, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(316, 18, 66, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(317, 18, 66, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(318, 18, 67, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(319, 18, 67, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(320, 18, 67, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(321, 18, 67, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(322, 18, 67, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(323, 18, 67, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(324, 18, 67, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(325, 18, 67, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(326, 18, 67, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(327, 18, 68, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(328, 19, 69, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(329, 19, 69, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(330, 19, 69, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(331, 19, 69, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(332, 19, 69, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(333, 19, 70, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(334, 19, 70, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(335, 19, 70, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(336, 19, 70, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(337, 19, 71, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(338, 19, 71, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(339, 19, 71, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(340, 19, 71, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(341, 19, 71, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(342, 19, 71, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(343, 19, 71, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(344, 19, 71, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(345, 19, 71, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(346, 19, 72, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(347, 20, 73, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(348, 20, 73, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(349, 20, 73, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(350, 20, 73, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(351, 20, 73, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(352, 20, 74, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(353, 20, 74, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(354, 20, 74, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(355, 20, 74, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(356, 20, 75, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(357, 20, 75, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(358, 20, 75, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(359, 20, 75, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(360, 20, 75, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(361, 20, 75, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(362, 20, 75, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(363, 20, 75, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(364, 20, 75, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(365, 20, 76, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(366, 21, 77, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(367, 21, 77, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(368, 21, 77, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(369, 21, 77, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(370, 21, 77, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(371, 21, 78, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(372, 21, 78, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(373, 21, 78, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(374, 21, 78, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(375, 21, 79, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(376, 21, 79, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(377, 21, 79, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(378, 21, 79, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(379, 21, 79, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(380, 21, 79, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(381, 21, 79, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(382, 21, 79, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(383, 21, 79, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(384, 21, 80, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(385, 22, 81, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(386, 22, 81, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(387, 22, 81, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(388, 22, 81, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(389, 22, 81, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(390, 22, 82, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(391, 22, 82, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(392, 22, 82, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(393, 22, 82, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(394, 22, 83, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(395, 22, 83, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(396, 22, 83, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(397, 22, 83, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(398, 22, 83, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(399, 22, 83, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(400, 22, 83, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(401, 22, 83, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(402, 22, 83, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(403, 22, 84, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(404, 23, 85, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(405, 23, 85, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(406, 23, 85, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(407, 23, 85, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(408, 23, 85, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(409, 23, 86, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(410, 23, 86, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(411, 23, 86, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(412, 23, 86, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(413, 23, 87, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(414, 23, 87, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(415, 23, 87, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(416, 23, 87, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(417, 23, 87, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(418, 23, 87, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(419, 23, 87, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(420, 23, 87, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(421, 23, 87, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(422, 23, 88, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(423, 24, 89, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(424, 24, 89, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(425, 24, 89, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(426, 24, 89, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(427, 24, 89, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(428, 24, 90, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(429, 24, 90, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(430, 24, 90, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(431, 24, 90, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(432, 24, 91, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(433, 24, 91, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(434, 24, 91, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(435, 24, 91, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(436, 24, 91, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(437, 24, 91, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(438, 24, 91, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(439, 24, 91, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(440, 24, 91, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(441, 24, 92, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(442, 25, 93, 11, '1.1', 'Livros', 'livros', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(443, 25, 93, 12, '1.2', 'Manuais', 'manuais', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(444, 25, 93, 13, '1.3', 'Capítulos de livros', 'capitulos-de-livros', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(445, 25, 93, 14, '1.4', 'Artigos', 'artigos', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(446, 25, 93, 15, '1.5', 'Outras publicações', 'outras-publicacoes', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(447, 25, 94, 16, '2.1', 'Monografias', 'monografias', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(448, 25, 94, 17, '2.2', 'Dissertações', 'dissertacoes', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(449, 25, 94, 18, '2.3', 'Teses', 'teses', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(450, 25, 94, 19, '2.4', 'Outros trabalhos de conclusão de curso', 'outros-trabalhos-de-conclusao-de-curso', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(451, 25, 95, 20, '3.1', 'Conferência', 'conferencia', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(452, 25, 95, 21, '3.2', 'Congresso', 'congresso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(453, 25, 95, 22, '3.3', 'Simpósio', 'simposio', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(454, 25, 95, 23, '3.4', 'Colóquio', 'coloquio', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(455, 25, 95, 24, '3.5', 'Seminário', 'seminario', 5, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(456, 25, 95, 25, '3.6', 'Workshop', 'workshop', 6, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(457, 25, 95, 26, '3.7', 'Mesa-Redonda', 'mesa-redonda', 7, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(458, 25, 95, 27, '3.8', 'Jornadas Científicas', 'jornadas-cientificas', 8, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(459, 25, 95, 28, '3.9', 'Outras comunicações orais', 'outras-comunicacoes-orais', 9, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(460, 25, 96, 29, '4.1', 'Linhas de pesquisa', 'linhas-de-pesquisa', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24');

-- --------------------------------------------------------

--
-- Table structure for table `communities`
--

CREATE TABLE `communities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `number` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `has_subcommunities` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `communities`
--

INSERT INTO `communities` (`id`, `number`, `name`, `slug`, `description`, `organic_unit_id`, `has_subcommunities`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Documentos normativos', 'documentos-normativos', NULL, NULL, 0, 1, '2026-11-30 07:34:30', '2026-11-30 07:34:30'),
(2, 2, 'Centro de Estudo de Ciências Aplicadas, Inovação e Transferência de Tecnologia', 'centro-de-estudo-de-ciencias-aplicadas-inovacao-e-transferencia-de-tecnologia', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(3, 3, 'Centro de Estudo em Governação, Conflitos e Direitos Humanos', 'centro-de-estudo-em-governacao-conflitos-e-direitos-humanos', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(4, 4, 'Centro de Estudo em Negócio e Empreendedorismo', 'centro-de-estudo-em-negocio-e-empreendedorismo', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(5, 5, 'Centro de Estudo em Políticas e Práticas Educativas', 'centro-de-estudo-em-politicas-e-praticas-educativas', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(6, 6, 'Centro de Estudo em Psicologia Aplicada', 'centro-de-estudo-em-psicologia-aplicada', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(7, 7, 'Centro de Estudo em Territórios, Ambiente e Recursos Naturais', 'centro-de-estudo-em-territorios-ambiente-e-recursos-naturais', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(8, 8, 'Centro de Estudos Linguísticos e Culturais', 'centro-de-estudos-linguisticos-e-culturais', NULL, 17, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(9, 9, 'Centro de Prática e Treinamento Desportivo', 'centro-de-pratica-e-treinamento-desportivo', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(10, 10, 'Centro de Produção e Processamento de Alimentos', 'centro-de-producao-e-processamento-de-alimentos', NULL, 18, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(11, 11, 'Escola Superior de Ciências Marinhas e Pescas', 'escola-superior-de-ciencias-marinhas-e-pescas', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(12, 12, 'Escola Superior de Comunicação, Artes e Design', 'escola-superior-de-comunicacao-artes-e-design', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(13, 13, 'Faculdade de Ciências', 'faculdade-de-ciencias', NULL, 12, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(14, 14, 'Faculdade de Ciências Alimentares e Agrárias', 'faculdade-de-ciencias-alimentares-e-agrarias', NULL, 7, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(15, 15, 'Faculdade de Ciências de Desporto', 'faculdade-de-ciencias-de-desporto', NULL, NULL, 1, 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(16, 16, 'Faculdade de Ciências Económicas e Empresariais', 'faculdade-de-ciencias-economicas-e-empresariais', NULL, 8, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(17, 17, 'Faculdade de Ciências Sociais e Filosofia', 'faculdade-de-ciencias-sociais-e-filosofia', NULL, 3, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(18, 18, 'Faculdade de Direito', 'faculdade-de-direito', NULL, 11, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(19, 19, 'Faculdade de Educação e Psicologia', 'faculdade-de-educacao-e-psicologia', NULL, 5, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(20, 20, 'Faculdade de Engenharia', 'faculdade-de-engenharia', NULL, 1, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(21, 21, 'Faculdade de Letras', 'faculdade-de-letras', NULL, 10, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(22, 22, 'Instituto Superior de Desenvolvimento Rural e Biociências', 'instituto-superior-de-desenvolvimento-rural-e-biociencias', NULL, 2, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(23, 23, 'Instituto Superior de Educação Aberta e à Distância', 'instituto-superior-de-educacao-aberta-e-a-distancia', NULL, 9, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(24, 24, 'Instituto Superior de Recursos Naturais e Ambiente', 'instituto-superior-de-recursos-naturais-e-ambiente', NULL, 16, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(25, 25, 'Instituto Superior de Transportes, Logística e Telecomunicações', 'instituto-superior-de-transportes-logistica-e-telecomunicacoes', NULL, NULL, 1, 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24');

-- --------------------------------------------------------

--
-- Table structure for table `cooperation_agreements`
--

CREATE TABLE `cooperation_agreements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL COMMENT 'Ex: Acordo de Cooperação Científica e Mobilidade',
  `agreement_number` varchar(255) NOT NULL COMMENT 'Nº de Registo ex: AC/UR/2026/05',
  `type` enum('Memorando de Entendimento (MoU)','Acordo-Quadro','Protocolo Específico','Convénio de Estágio','Carta de Intenções','Adenda / Aditivo') NOT NULL DEFAULT 'Memorando de Entendimento (MoU)',
  `partner_name` varchar(255) NOT NULL COMMENT 'Nome da Universidade / Embaixada / ONG parceira',
  `partner_country` varchar(255) NOT NULL DEFAULT 'Moçambique',
  `scope` enum('Nacional','Regional (SADC)','CPLP','Internacional Geral') NOT NULL DEFAULT 'Internacional Geral',
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `focal_point_id` bigint(20) UNSIGNED DEFAULT NULL,
  `areas_of_cooperation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Ex: Pesquisa, Mobilidade, Pós-graduação',
  `objectives` text DEFAULT NULL,
  `signature_date` date NOT NULL COMMENT 'Data de assinatura',
  `expiration_date` date DEFAULT NULL COMMENT 'Data limite',
  `auto_renew` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Renovação automática',
  `document_file_path` varchar(255) DEFAULT NULL COMMENT 'PDF do acordo assinado com carimbo',
  `status` enum('negotiation','active','expired','renewing','terminated') NOT NULL DEFAULT 'active',
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cooperation_projects`
--

CREATE TABLE `cooperation_projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL COMMENT 'Título completo do projeto de cooperação',
  `code` varchar(255) DEFAULT NULL COMMENT 'Código interno ou do financiador (ex: ERASMUS-2026-UR)',
  `partner_institution` varchar(255) NOT NULL COMMENT 'Universidade ou entidade parceira',
  `partner_country` varchar(255) NOT NULL DEFAULT 'Moçambique',
  `scope` enum('Nacional','Internacional (Bilateral)','Regional (SADC)','Comunidade CPLP','Multilateral / Consórcio') NOT NULL DEFAULT 'Internacional (Bilateral)',
  `modality` enum('Investigação Científica Conjunta','Mobilidade Académica (Docente/Estudantil)','Desenvolvimento Institucional e Infraestrutura','Pós-Graduação e Formação Doutoral','Capacitação Pedagógica e Curricular','Extensão Comunitária Internacional','Outro') NOT NULL DEFAULT 'Investigação Científica Conjunta',
  `coordinator_id` bigint(20) UNSIGNED DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `external_coordinator_name` varchar(255) DEFAULT NULL COMMENT 'Responsável no parceiro',
  `external_coordinator_email` varchar(255) DEFAULT NULL,
  `abstract` text DEFAULT NULL,
  `expected_results` text DEFAULT NULL COMMENT 'Artigos, teses, equipamentos ou relatórios previstos',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_funded` tinyint(1) NOT NULL DEFAULT 0,
  `funding_agency` varchar(255) DEFAULT NULL COMMENT 'Ex: União Europeia, DAAD, FNI, Camões, Banco Mundial',
  `budget` decimal(15,2) DEFAULT NULL,
  `currency` varchar(10) NOT NULL DEFAULT 'MZN',
  `document_path` varchar(255) DEFAULT NULL COMMENT 'PDF do projeto ou contrato de cooperação',
  `status` enum('proposal','approved','in_progress','completed','suspended','canceled') NOT NULL DEFAULT 'in_progress',
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cooperation_projects`
--

INSERT INTO `cooperation_projects` (`id`, `title`, `code`, `partner_institution`, `partner_country`, `scope`, `modality`, `coordinator_id`, `organic_unit_id`, `knowledge_area_id`, `external_coordinator_name`, `external_coordinator_email`, `abstract`, `expected_results`, `start_date`, `end_date`, `is_funded`, `funding_agency`, `budget`, `currency`, `document_path`, `status`, `is_public`, `created_at`, `updated_at`) VALUES
(2, 'Projecto de Mobilidade de Estudantes e Funcionário do Ensino Superior do Programa Erasmus+', NULL, 'Universidade de Marburg - Alemanha', 'Alemanhã', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', 2, NULL, 1, NULL, NULL, 'Trouca de experiencias', NULL, NULL, NULL, 0, NULL, NULL, 'MZN', NULL, 'in_progress', 1, '2026-12-06 10:04:11', '2026-12-06 10:04:11'),
(3, 'MOBILIDADE DOCENTE E ESTUDANTIL	ECONOMIA E  GESTAO', NULL, 'Alemanhã ', 'Alemanhã ', 'Internacional (Bilateral)', 'Mobilidade Académica (Docente/Estudantil)', 72, 8, NULL, NULL, NULL, 'MOBILIDADE DOCENTE E ESTUDANTIL	ECONOMIA EGESTAO\n', NULL, NULL, NULL, 0, NULL, NULL, 'MZN', NULL, 'in_progress', 1, '2026-12-08 08:16:50', '2026-12-08 08:16:50'),
(4, 'FEMOZ ', NULL, 'TH Koln Alemanhã ', 'Alemanhã ', 'Internacional (Bilateral)', 'Pós-Graduação e Formação Doutoral', 9, 7, 1, 'Sabine Schluter,  Alemanhã ', NULL, 'Segurança Alimentar e Mudanças Climáticas \n', NULL, NULL, NULL, 0, NULL, NULL, 'MZN', NULL, 'in_progress', 1, '2026-12-08 08:30:31', '2026-12-08 08:30:31'),
(5, 'Food EPI (Food Environment Policy Index)', NULL, 'TH Koln Alemanhã ', 'Alemanhã ', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', 9, 7, 1, 'Karin Fiege', NULL, 'Segurança Alimentar \n', NULL, '2023-04-05', '2003-02-01', 1, NULL, 128.00, 'MZN', NULL, 'completed', 1, '2026-12-08 08:40:26', '2026-12-08 08:40:26'),
(6, 'Conservação', NULL, 'PPGeo/UEG ', 'Brasil', 'Internacional (Bilateral)', 'Outro', 35, 6, NULL, 'Vandervilson Alves Carneiro,', NULL, 'Fundação de Amparo à Pesquisa do Estado de Goiás (FAPEG)		\n', NULL, '2024-09-01', '2025-08-01', 1, NULL, 195.61, 'MZN', NULL, 'in_progress', 1, '2026-12-08 08:54:44', '2026-12-08 08:54:44'),
(7, 'Geociencias', NULL, 'FACULDADE DE CIENCIAS - UNIROVUMA', 'Mozambique', 'Nacional', 'Outro', 44, 12, NULL, NULL, NULL, '2\n', NULL, '2024-06-01', '2024-03-07', 1, 'HELVETAS', 16.00, 'MZN', NULL, 'completed', 1, '2026-12-08 09:08:24', '2026-12-08 09:10:46'),
(8, 'Mobilidade de estudantes e funcionários do ensino superior', NULL, 'Alemanhã ', 'Alemanhã ', 'Internacional (Bilateral)', 'Mobilidade Académica (Docente/Estudantil)', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'União Europeia através do Programa ERASMUS+.', 15.60, 'EUR', NULL, 'in_progress', 1, '2026-12-18 19:32:07', '2026-12-18 19:34:10'),
(9, 'Instalação de uma Incubadora de Negócios', NULL, ' UFG Brasil', 'Brasil', 'Internacional (Bilateral)', 'Outro', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'UFG Brasil', 2.00, 'MZN', NULL, 'in_progress', 1, '2026-12-18 19:40:07', '2026-12-18 19:40:07'),
(10, 'Mobilidade docente', NULL, 'Erasmus Mundus, Plus', 'Alemanhã ', 'Internacional (Bilateral)', 'Mobilidade Académica (Docente/Estudantil)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'União Europeia', 6.00, 'MZN', NULL, 'in_progress', 1, '2026-12-18 19:46:18', '2026-12-18 19:46:18'),
(11, 'Projecto Mobile 24 -Mobilidade docente', NULL, 'Univesidade de Porto-Portugal/', 'Portugal', 'Internacional (Bilateral)', 'Mobilidade Académica (Docente/Estudantil)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'União Europeia', 25.00, 'EUR', NULL, 'in_progress', 1, '2026-12-18 19:52:10', '2026-12-18 19:52:10'),
(12, 'Projecto Mobilidade estudante Erasmus+', NULL, 'Leipzig-Alemanha', 'Alemanhã ', 'Internacional (Bilateral)', 'Mobilidade Académica (Docente/Estudantil)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'União Europeia', 11.80, 'EUR', NULL, 'in_progress', 1, '2026-12-18 19:57:10', '2026-12-18 19:57:10'),
(13, 'Conhecimentos e saberes: Moçambique e Brasil', NULL, 'CAPES', 'Brasil', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'CAPES', 3.20, 'MZN', NULL, 'in_progress', 1, '2026-12-18 20:02:04', '2026-12-18 20:02:04'),
(14, 'Project: Empowering Women and Young People Through Agri-Entrepreneurship and Technology: Phase 2 of the Pathway MozResearch Exchange Launches Between Ireland and Mozambique', NULL, 'SETU', 'Irlanda', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'SETU', 101100.00, 'MZN', NULL, 'in_progress', 1, '2026-12-18 20:12:30', '2026-12-18 20:12:30'),
(15, 'Promoção de iniciativas locais de gestão de recursos marinhos de águas interiores e meios de vida sustentáveis no Lago Niassa, Moçambique', NULL, 'Associação Umoji-Manda-wilderness/ distrito do Lago', 'Mozambique', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'OIKOS', 9.00, 'MZN', NULL, 'in_progress', 1, '2026-12-18 20:16:12', '2026-12-18 20:16:12'),
(16, 'Capacitação dos produtores do centro de reassentamento de Corrane em boas práticas apícolas e agrícolas e a respectiva avaliação da qualidade e segurança dos seus produtos para garantir a qualidade e a segurança alimentar.', NULL, 'Centro de Estudos Africanos-Universidade Porto, Portugal', 'Portugal', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'FCT', 850.73, 'MZN', NULL, 'in_progress', 1, '2026-12-18 20:23:25', '2026-12-18 20:23:25'),
(17, 'Estudo da cadeia de valor do mel', NULL, 'MINED, ALIMENTARIUS ', 'Mozambique', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'MINED', 1.21, 'MZN', NULL, 'in_progress', 1, '2026-12-18 20:30:47', '2026-12-18 20:30:47');

-- --------------------------------------------------------

--
-- Table structure for table `cooperation_project_organic_unit`
--

CREATE TABLE `cooperation_project_organic_unit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cooperation_project_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cooperation_project_organic_unit`
--

INSERT INTO `cooperation_project_organic_unit` (`id`, `cooperation_project_id`, `organic_unit_id`, `created_at`, `updated_at`) VALUES
(1, 3, 8, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(2, 4, 7, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(3, 5, 7, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(4, 6, 6, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(5, 7, 12, '2026-12-08 13:04:56', '2026-12-08 13:04:56'),
(6, 8, 5, '2026-12-18 19:32:07', '2026-12-18 19:32:07'),
(7, 9, 1, '2026-12-18 19:40:07', '2026-12-18 19:40:07'),
(8, 10, 1, '2026-12-18 19:46:18', '2026-12-18 19:46:18'),
(9, 11, 10, '2026-12-18 19:52:10', '2026-12-18 19:52:10'),
(10, 12, 10, '2026-12-18 19:57:10', '2026-12-18 19:57:10'),
(11, 13, 2, '2026-12-18 20:02:04', '2026-12-18 20:02:04'),
(12, 14, 2, '2026-12-18 20:12:30', '2026-12-18 20:12:30'),
(13, 15, 2, '2026-12-18 20:16:12', '2026-12-18 20:16:12'),
(14, 16, 18, '2026-12-18 20:23:25', '2026-12-18 20:23:25'),
(15, 17, 18, '2026-12-18 20:30:47', '2026-12-18 20:30:47');

-- --------------------------------------------------------

--
-- Table structure for table `cooperation_project_researcher`
--

CREATE TABLE `cooperation_project_researcher` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cooperation_project_id` bigint(20) UNSIGNED NOT NULL,
  `researcher_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cooperation_project_researcher`
--

INSERT INTO `cooperation_project_researcher` (`id`, `cooperation_project_id`, `researcher_id`, `created_at`, `updated_at`) VALUES
(1, 2, 2, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(2, 3, 72, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(3, 4, 9, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(4, 5, 9, '2026-12-08 13:04:55', '2026-12-08 13:04:55'),
(5, 6, 35, '2026-12-08 13:04:56', '2026-12-08 13:04:56'),
(6, 7, 44, '2026-12-08 13:04:56', '2026-12-08 13:04:56'),
(7, 8, 71, '2026-12-18 19:32:07', '2026-12-18 19:32:07'),
(8, 9, 36, '2026-12-18 19:40:07', '2026-12-18 19:40:07'),
(9, 10, 36, '2026-12-18 19:46:18', '2026-12-18 19:46:18'),
(10, 11, 12, '2026-12-18 19:52:10', '2026-12-18 19:52:10'),
(11, 12, 12, '2026-12-18 19:57:10', '2026-12-18 19:57:10'),
(12, 13, 10, '2026-12-18 20:02:04', '2026-12-18 20:02:04'),
(13, 14, 10, '2026-12-18 20:12:30', '2026-12-18 20:12:30'),
(14, 15, 10, '2026-12-18 20:16:12', '2026-12-18 20:16:12'),
(15, 16, 42, '2026-12-18 20:23:25', '2026-12-18 20:23:25'),
(16, 17, 42, '2026-12-18 20:30:47', '2026-12-18 20:30:47'),
(17, 17, 118, '2026-12-18 20:30:47', '2026-12-18 20:30:47');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `edition` varchar(20) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `level` varchar(255) NOT NULL,
  `regime` varchar(255) NOT NULL DEFAULT 'Pós-Laboral',
  `duration` text DEFAULT NULL,
  `start_date` varchar(7) DEFAULT NULL,
  `end_date` varchar(7) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'por_iniciar',
  `is_manual_status` tinyint(1) NOT NULL DEFAULT 0,
  `ponto_situacao` text DEFAULT NULL,
  `ponto_situacao_updated_at` timestamp NULL DEFAULT NULL,
  `finalized_at` timestamp NULL DEFAULT NULL,
  `finalization_notes` text DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `has_approved_curriculum` tinyint(1) NOT NULL DEFAULT 0,
  `curriculum_approval_ref` varchar(255) DEFAULT NULL,
  `curriculum_plan_file` varchar(255) DEFAULT NULL,
  `has_postgrad_regulation` tinyint(1) NOT NULL DEFAULT 0,
  `regulation_file` varchar(255) DEFAULT NULL,
  `coordinator_name` varchar(255) DEFAULT NULL,
  `coordination_functioning` varchar(255) DEFAULT NULL,
  `scientific_committee_active` tinyint(1) NOT NULL DEFAULT 0,
  `academic_calendar_compliance` varchar(255) DEFAULT NULL,
  `governance_notes` text DEFAULT NULL,
  `teachers_male` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_female` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_phd` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_masters` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_other_qualifications` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_full_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_part_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `teachers_with_research` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `research_experience_notes` text DEFAULT NULL,
  `students_male` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `students_female` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `students_foreign` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `pass_rate` decimal(5,2) DEFAULT NULL,
  `dropout_rate` decimal(5,2) DEFAULT NULL,
  `retention_rate` decimal(5,2) DEFAULT NULL,
  `supervisor_monitoring_status` varchar(255) DEFAULT NULL,
  `academic_support_mechanisms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`academic_support_mechanisms`)),
  `student_monitoring_notes` text DEFAULT NULL,
  `supervisor_assignment_criteria` text DEFAULT NULL,
  `active_supervisors_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `max_students_per_supervisor` int(10) UNSIGNED DEFAULT NULL,
  `has_work_plans_and_schedules` varchar(255) DEFAULT NULL,
  `defenses_completed_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `defense_evaluation_procedures` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `name`, `edition`, `description`, `level`, `regime`, `duration`, `start_date`, `end_date`, `status`, `is_manual_status`, `ponto_situacao`, `ponto_situacao_updated_at`, `finalized_at`, `finalization_notes`, `organic_unit_id`, `created_at`, `updated_at`, `has_approved_curriculum`, `curriculum_approval_ref`, `curriculum_plan_file`, `has_postgrad_regulation`, `regulation_file`, `coordinator_name`, `coordination_functioning`, `scientific_committee_active`, `academic_calendar_compliance`, `governance_notes`, `teachers_male`, `teachers_female`, `teachers_phd`, `teachers_masters`, `teachers_other_qualifications`, `teachers_full_time`, `teachers_part_time`, `teachers_with_research`, `research_experience_notes`, `students_male`, `students_female`, `students_foreign`, `pass_rate`, `dropout_rate`, `retention_rate`, `supervisor_monitoring_status`, `academic_support_mechanisms`, `student_monitoring_notes`, `supervisor_assignment_criteria`, `active_supervisors_count`, `max_students_per_supervisor`, `has_work_plans_and_schedules`, `defenses_completed_count`, `defense_evaluation_procedures`) VALUES
(1, 'Mestrado em Informática Educacional', 'I', '<p>O Programa de Mestrado em Informática Educacional tem a duração de 2 anos (4 semestres). Este mestrado tem como objectivo propiciar estudos aprofundados na área de Informática na Educação, formando, prioritariamente, pessoal de alto nível para o exercício das actividades de pesquisa, ensino e extensão.&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', '2026-01', '2026-12', 'concluido', 1, NULL, NULL, NULL, NULL, 1, '2026-08-19 15:29:21', '2026-12-08 11:49:03', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(2, 'Doutoramento em Psicologia', 'I', '<p>O Programa tem a duração de 4 anos (8 semestres) e tem como objectivo principal promover a formação avançada em Psicologia através da investigação, contribuindo para o desenvolvimento do conhecimento e para a formação de investigadores e profissionais de elevada capacidade científica.&nbsp;&nbsp;</p>', 'Doutoramento', 'Pós-Laboral', '4 anos', '2026-01', '2026-06', 'atrasado', 0, NULL, NULL, NULL, NULL, 5, '2026-10-27 12:13:59', '2026-12-08 11:54:04', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(3, 'Doutoramento em Políticas Públicas e Desenvolvimento', NULL, '<p>O Programa de Doutoramento em Políticas Públicas e Desenvolvimento tem a duração de quatro (4) anos correspondentes a oito (8) semestre. O objectivo do Programa é&nbsp; formar técnicos superiores qualificados com o nível de doutoramento nas áreas de Políticas Públicas e Desenvolvimento.&nbsp;</p>', 'Doutoramento', 'Pós-Laboral', '4 anos', NULL, NULL, 'por_iniciar', 0, NULL, NULL, NULL, NULL, 3, '2026-11-27 10:04:19', '2026-11-27 10:04:19', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(4, 'Mestrado em Ordenamento do Território e Planeamento Ambiental', NULL, '<p>O Programa de Mestrado em Ordenamento do Território e Planeamento Ambiental tem a duração de 2 anos (24 meses). O Objectivo principal do Programa é formar profissionais qualificados de modo a relacionar conhecimento através do estudo crítico das teorias de ordenamento urbano, regional e planeamento ambiental enfatizando a acção, a prática e integração multidisciplinar de saberes.&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', NULL, NULL, 'por_iniciar', 0, NULL, NULL, NULL, NULL, 12, '2026-12-02 05:48:47', '2026-12-02 06:18:26', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(5, 'Mestrado em Ciência e Inovação Tecnológica', NULL, '<p>O Programa tem a duração de 2 anos correspondentes a 24 semestres. O objectivo principal do Programa é formar profissionais habilitados em inovação tecnológica nas áreas de ciências naturais, ciências ambientais, ciências de materiais, matemática e informática.&nbsp;&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', NULL, NULL, 'por_iniciar', 0, NULL, NULL, NULL, NULL, 12, '2026-12-02 05:54:22', '2026-12-02 05:54:22', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(6, 'Mestrado em Formação de Formadores de Professores Primários', NULL, '<p>O Programa tem a duração de 2 anos e seu principal objectivo é formar profissionais de educação com bases sólidas para formar professores do ensino primário qualificados para a promoção de um ensino e aprendizagem de qualidade.&nbsp;&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', NULL, NULL, 'por_iniciar', 0, NULL, NULL, NULL, NULL, 5, '2026-12-02 06:02:33', '2026-12-02 06:02:33', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(7, 'Mestrado em Avaliação Educacional ', 'II', '<p>&nbsp;O curso tem como principal objectivo assegurar uma formação sólida na área da Avaliação Educacional.</p>', 'Mestrado', 'Pós-Laboral', '2 Ano', ' 2024', ' 2026', 'em_curso', 1, 'A turma está na fase final do curso, e alguns estudantes encontram-se neste momento a defender as suas dissertações.', '2026-12-08 16:27:39', NULL, NULL, 2, '2026-12-08 16:27:39', '2026-12-08 17:22:48', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(8, 'Mestrado em Administração e Gestão Educacional ', 'II', '<p>O curso de Mestrado em Administração e Gestão Educacional tem como objectivo assegurar uma formação científica, técnica e profissional sólida na área da administração e gestão das instituições educativas, desenvolvendo competências de liderança, planificação, organização, direcção, supervisão e avaliação de processos e políticas educacionais.</p>', 'Mestrado', 'Pós-Laboral', '2 Ano', '2024', '2026', 'finalizado', 1, 'A turma está na fase final do curso, e alguns estudantes encontram-se neste momento a defender as suas dissertações.', '2026-12-08 16:56:22', NULL, NULL, 16, '2026-12-08 16:56:22', '2026-12-08 17:20:19', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(9, 'Mestrado em Gestão Ambiental', 'II', '<p>O curso de Mestrado em Gestão Ambiental tem como objectivo assegurar uma formação científica, técnica e profissional sólida na área da gestão ambiental, desenvolvendo competências para identificar, analisar e solucionar problemas ambientais, promover a conservação dos recursos naturais e implementar estratégias de gestão sustentável do ambiente.</p>', 'Mestrado', 'Pós-Laboral', '2 Ano', '2024', '2026', 'em_curso', 1, 'A turma está na fase final do curso, e alguns estudantes encontram-se neste momento a defender as suas dissertações.', '2026-12-08 17:07:32', NULL, NULL, 2, '2026-12-08 17:07:32', '2026-12-08 17:18:54', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(10, 'Doutoramento em Psicologia', 'I', '<p>O Programa de Doutoramento em Psicologia tem como objetivo aprofundar os conhecimentos científicos e teóricos sobre o comportamento humano, os processos mentais, as emoções e as relações sociais, proporcionando aos estudantes competências para compreender, analisar e interpretar o comportamento das pessoas em diferentes contextos.</p>', 'Doutoramento', 'Pós-Laboral', '4 Anos', '2025-08', '2028-08', 'em_curso', 0, 'O curso de Doutoramento em Psicologia encontra-se em funcionamento desde 2025, estando actualmente no seu 3.º semestre de implementação.', '2026-12-15 05:33:30', NULL, NULL, 5, '2026-12-15 05:33:30', '2026-12-15 05:33:30', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL),
(11, 'Políticas Públicas e Desenvolvimento', 'I', '<p>O curso de Doutoramento em&nbsp;<strong>Políticas Públicas e Desenvolvimento</strong> tem como objectivo formar profissionais e investigadores com conhecimentos científicos, teóricos e metodológicos aprofundados na área das políticas públicas, capazes de analisar, formular, implementar, monitorar e avaliar políticas, programas e estratégias de desenvolvimento.</p>', 'Doutoramento', 'Pós-Laboral', '4 Anos', '2025-08', '2028-08', 'em_curso', 0, 'O curso de Doutoramento em Políticas Públicas e Desenvolvimento, encontra-se em funcionamento desde 2025, estando actualmente no seu 3.º semestre de implementação.', '2026-12-15 05:40:45', NULL, NULL, 3, '2026-12-15 05:40:45', '2026-12-15 05:40:45', 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `docentes_em_formacao`
--

CREATE TABLE `docentes_em_formacao` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `bi_passaporte` varchar(255) DEFAULT NULL,
  `sexo` enum('Masculino','Feminino') NOT NULL,
  `data_nascimento` date NOT NULL,
  `categoria` enum('Assistente estagiário','Assistente Universitário','Professor Auxiliar','Professor Associado','Professor Catedrático') NOT NULL,
  `ano_ingresso` smallint(5) UNSIGNED NOT NULL,
  `vinculo` enum('Quadro','Contratado') NOT NULL,
  `nivel_actual` enum('Licenciado','Mestrado','Doutorado','Pós-doutorado') NOT NULL,
  `area_actual` varchar(255) NOT NULL,
  `nivel_em_curso` enum('Mestrado','Doutorado','Pós-doutorado') NOT NULL,
  `area_em_curso` varchar(255) NOT NULL,
  `curso` varchar(255) NOT NULL,
  `instituicao` varchar(255) NOT NULL,
  `pais` varchar(255) NOT NULL,
  `provincia_estado` varchar(255) DEFAULT NULL,
  `cidade` varchar(255) NOT NULL,
  `ano_inicio` smallint(5) UNSIGNED NOT NULL,
  `bolsa_inicio` date DEFAULT NULL,
  `ano_previsao_fim` smallint(5) UNSIGNED NOT NULL,
  `bolsa_fim` date DEFAULT NULL,
  `regime_bolsa` enum('Parcial','Integral','Sem bolsa') NOT NULL,
  `financiador` varchar(255) DEFAULT NULL,
  `despacho_edital` varchar(255) NOT NULL,
  `possui_contrato` tinyint(1) NOT NULL DEFAULT 0,
  `periodicidade_relatorio` enum('trimestral','semestral','anual') NOT NULL DEFAULT 'semestral',
  `email` varchar(255) NOT NULL,
  `telefone` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `docentes_em_formacao`
--

INSERT INTO `docentes_em_formacao` (`id`, `user_id`, `organic_unit_id`, `nome_completo`, `bi_passaporte`, `sexo`, `data_nascimento`, `categoria`, `ano_ingresso`, `vinculo`, `nivel_actual`, `area_actual`, `nivel_em_curso`, `area_em_curso`, `curso`, `instituicao`, `pais`, `provincia_estado`, `cidade`, `ano_inicio`, `bolsa_inicio`, `ano_previsao_fim`, `bolsa_fim`, `regime_bolsa`, `financiador`, `despacho_edital`, `possui_contrato`, `periodicidade_relatorio`, `email`, `telefone`, `created_at`, `updated_at`) VALUES
(2, NULL, 12, 'Abelardo Gregório Banze', NULL, 'Masculino', '1983-10-08', 'Assistente estagiário', 2012, 'Quadro', 'Licenciado', 'Quimica', 'Mestrado', 'Química', 'Química', 'Universidade Federal de Goias', 'Brasil', 'Goiás', 'Goiânia', 2024, '2024-03-01', 2028, '2028-12-31', 'Integral', 'GCUB', '1/2024, de 29 de Janeiro', 1, 'semestral', 'abanze@unirovuma.ac.mz', '870000000', '2026-12-04 08:24:50', '2026-12-07 08:16:03'),
(3, NULL, 12, 'Brito Henriques dos Santos Caetano', NULL, 'Masculino', '1977-10-15', 'Assistente estagiário', 2008, 'Quadro', 'Licenciado', 'Geologia', 'Mestrado', 'Geologia', 'Processos Geológicos', 'Universidade de Coimbra', 'Portugal', 'Coimbra', 'Coimbra', 2018, '2018-01-01', 2025, '2025-12-31', 'Integral', 'Universidade Rovuma', '2017', 1, 'semestral', 'bricasantos@yahoo.com.br', '824558300', '2026-12-07 08:29:25', '2026-12-07 08:35:07'),
(4, NULL, 12, 'Carlos Suizane Bonga', NULL, 'Masculino', '1973-04-23', 'Assistente estagiário', 2008, 'Quadro', 'Licenciado', 'Geologia', 'Mestrado', 'Geologia', 'Processos Geológicos', 'Universidade de Coimbra', 'Portugal', 'Coimbra', 'Coimbra', 2018, '2018-01-01', 2025, '2025-12-31', 'Integral', 'Universidade Rovuma', '2017', 1, 'semestral', 'suizanejb@gmail.com', '848606607', '2026-12-07 08:34:10', '2026-12-07 08:34:10'),
(5, NULL, 12, 'Manuel Samussone', NULL, 'Masculino', '1983-04-01', 'Assistente estagiário', 2010, 'Quadro', 'Licenciado', 'Biologia', 'Mestrado', 'Engenharia', 'Engenharia do Ambiente', 'Universidade de Coimbra', 'Portugal', 'Coimbra', 'Coimbra', 2022, '2022-11-01', 2026, '2026-11-01', 'Integral', 'Universidade Rovuma', '2018', 1, 'semestral', 'samsons181@gmail.com', '855047769', '2026-12-07 09:45:10', '2026-12-07 10:06:54'),
(6, NULL, 12, 'Rodolfo Bernardo Chissico', NULL, 'Masculino', '1985-12-06', 'Assistente estagiário', 2010, 'Quadro', 'Licenciado', 'Ciências do Ambiente', 'Mestrado', 'Ciências do Ambiente', 'Climate Smart Agriculture and Biodiversity Conservation', 'Haramaya University', 'Etiópia', 'Dire Dawa', 'Dire Dawa', 2023, '2023-01-01', 2027, '2027-12-31', 'Integral', 'RSIF-PASET', '2022', 0, 'semestral', 'rchissico@unirovuma.ac.mz', '870000000', '2026-12-07 10:05:34', '2026-12-07 10:05:34'),
(7, NULL, 12, 'Vanessa Abel Nota Passe', NULL, 'Masculino', '1991-08-11', 'Assistente estagiário', 2017, 'Quadro', 'Licenciado', 'Geografia', 'Mestrado', 'Ciências Ambientais', 'Ciências Ambientais', 'Universidade Federal do Oeste da Bahia', 'Brasil', 'Bahia', 'Barreiras', 2025, '2025-03-01', 2026, '2026-12-31', 'Integral', 'GCUB', '1/2025, de 28 de Janeiro', 1, 'semestral', 'vanesnota@gmail.com', '+258847393411', '2026-12-08 09:29:09', '2026-12-08 09:29:09');

-- --------------------------------------------------------

--
-- Table structure for table `document_types`
--

CREATE TABLE `document_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_types`
--

INSERT INTO `document_types` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Monografia', 'monografia', '2026-08-19 15:22:29', '2026-08-19 15:22:29'),
(2, 'Tese', 'tese', '2026-08-19 15:22:42', '2026-08-19 15:22:42'),
(3, 'Dissertacao', 'dissertacao', '2026-08-19 15:22:55', '2026-08-19 15:22:55'),
(4, 'Artigo cientifico', 'artigo-cientifico', '2026-09-01 06:17:23', '2026-09-01 06:17:23'),
(5, 'Livro', 'livro', '2026-09-30 04:32:56', '2026-09-30 04:32:56'),
(6, 'Capitulo de Livro', 'capitulo-de-livro', '2026-09-30 04:33:28', '2026-09-30 04:33:28'),
(7, 'Regulamentos', NULL, '2026-11-30 07:38:22', '2026-11-30 07:38:22'),
(8, 'Deliberações', NULL, '2026-11-30 07:38:22', '2026-11-30 07:38:22'),
(9, 'Calendários e Agendas', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(10, 'Outros documentos normativos', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(11, 'Livros', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(12, 'Manuais', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(13, 'Capítulos de livros', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(14, 'Artigos', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(15, 'Outras publicações', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(16, 'Monografias', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(17, 'Dissertações', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(18, 'Teses', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(19, 'Outros trabalhos de conclusão de curso', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(20, 'Conferência', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(21, 'Congresso', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(22, 'Simpósio', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(23, 'Colóquio', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(24, 'Seminário', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(25, 'Workshop', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(26, 'Mesa-Redonda', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(27, 'Jornadas Científicas', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(28, 'Outras comunicações orais', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(29, 'Linhas de pesquisa', NULL, '2026-11-30 07:38:23', '2026-11-30 07:38:23');

-- --------------------------------------------------------

--
-- Table structure for table `evaluations`
--

CREATE TABLE `evaluations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `evaluable_type` varchar(255) NOT NULL,
  `evaluable_id` bigint(20) UNSIGNED NOT NULL,
  `reviewer_id` bigint(20) UNSIGNED NOT NULL,
  `comment` text NOT NULL,
  `score` int(11) DEFAULT NULL,
  `decision` enum('approved','correction_required','rejected') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `registration_url` varchar(255) DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `submitter_name` varchar(255) DEFAULT NULL,
  `submitter_email` varchar(255) DEFAULT NULL,
  `event_type` varchar(255) DEFAULT NULL,
  `scope` varchar(255) DEFAULT NULL,
  `scientific_area` varchar(255) DEFAULT NULL,
  `organizing_institution` varchar(255) DEFAULT NULL,
  `partners` text DEFAULT NULL,
  `director_name` varchar(255) DEFAULT NULL,
  `professors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `students` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `staff_cta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `results_obtained` text DEFAULT NULL,
  `main_constraints` text DEFAULT NULL,
  `evidence_photos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `participants_list_pdf` varchar(255) DEFAULT NULL,
  `modality` varchar(255) NOT NULL DEFAULT 'Presencial',
  `link` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `participants_male` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `participants_female` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `slug`, `description`, `featured_image`, `start_date`, `end_date`, `location`, `registration_url`, `organic_unit_id`, `user_id`, `is_published`, `created_at`, `updated_at`, `submitter_name`, `submitter_email`, `event_type`, `scope`, `scientific_area`, `organizing_institution`, `partners`, `director_name`, `professors`, `students`, `staff_cta`, `is_completed`, `results_obtained`, `main_constraints`, `evidence_photos`, `participants_list_pdf`, `modality`, `link`, `province`, `participants_male`, `participants_female`) VALUES
(1, 'Universidade Rovuma', 'universidade-rovuma', '<p>.</p>', 'events/01M1KE8MPZ2ZSJTSBKY9RBBHAM.jpg', '2026-09-04 12:38:00', '2026-10-26 12:38:00', 'Centro Cultural', NULL, 1, NULL, 1, '2026-09-03 08:41:14', '2026-12-18 09:24:58', 'bhdbhbdsh', 'nchance@unirovuma.ac.mz', 'Lançamento de livro', 'Local', NULL, NULL, NULL, NULL, '[\"Ana\",\"Donaldo\"]', '[]', '[]', 0, NULL, NULL, '[\"events\\/evidences\\/01M6214QD5Y5KE5RV2Z5GT40ED.jpg\",\"events\\/evidences\\/01M6214QE091SNY8MVAVVBTYPY.jpg\"]', NULL, 'Híbrido', 'https://www.google.com/search', 'Nampula', 0, 0),
(2, 'Aula Inagural DINTER', 'aula-inagural-dinter-914', 'Aula Inagural DINTER', 'events/LH6tFIG4pxM3nbuKCl3UiJVTenOeapoouWXd1fRZ.jpg', '2026-09-03 14:58:00', '2026-09-03 16:00:00', 'Centro Cultural', NULL, 1, NULL, 1, '2026-09-03 08:57:16', '2026-09-03 08:57:44', 'Ntwali Chance Filme', 'ntwalichancefilme@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Presencial', NULL, NULL, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `extension_projects`
--

CREATE TABLE `extension_projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `coordinator_id` bigint(20) UNSIGNED DEFAULT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED NOT NULL,
  `community_partner` varchar(255) NOT NULL,
  `target_beneficiaries` varchar(255) DEFAULT NULL,
  `abstract` text DEFAULT NULL,
  `expected_impact` text DEFAULT NULL,
  `project_file_path` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_funded` tinyint(1) NOT NULL DEFAULT 0,
  `requested_budget` decimal(12,2) DEFAULT NULL,
  `funding_source` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `extension_projects`
--

INSERT INTO `extension_projects` (`id`, `title`, `coordinator_id`, `knowledge_area_id`, `community_partner`, `target_beneficiaries`, `abstract`, `expected_impact`, `project_file_path`, `start_date`, `end_date`, `is_funded`, `requested_budget`, `funding_source`, `status`, `is_public`, `created_at`, `updated_at`) VALUES
(3, 'Estratégias de Conservação de Peixe Chambo. Uma Revisão Sustentável no Seio da População Utente do Lago Niassa', NULL, 2, ' População Utente do Lago Niassa', 'Estudantes e Docentes', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 'in_execution', 1, '2026-12-21 05:50:41', '2026-12-21 05:51:03');

-- --------------------------------------------------------

--
-- Table structure for table `extension_project_coordinator`
--

CREATE TABLE `extension_project_coordinator` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `extension_project_id` bigint(20) UNSIGNED NOT NULL,
  `researcher_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `extension_project_coordinator`
--

INSERT INTO `extension_project_coordinator` (`id`, `extension_project_id`, `researcher_id`, `created_at`, `updated_at`) VALUES
(1, 3, 44, '2026-12-21 05:50:41', '2026-12-21 05:50:41');

-- --------------------------------------------------------

--
-- Table structure for table `extension_project_organic_unit`
--

CREATE TABLE `extension_project_organic_unit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `extension_project_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `extension_project_organic_unit`
--

INSERT INTO `extension_project_organic_unit` (`id`, `extension_project_id`, `organic_unit_id`, `created_at`, `updated_at`) VALUES
(1, 3, 12, '2026-12-21 05:50:41', '2026-12-21 05:50:41');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `innovation_projects`
--

CREATE TABLE `innovation_projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `inventor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED NOT NULL,
  `innovation_type` varchar(255) NOT NULL,
  `trl_level` varchar(255) NOT NULL DEFAULT 'trl_3',
  `abstract` text DEFAULT NULL,
  `market_potential` text DEFAULT NULL,
  `project_file_path` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_funded` tinyint(1) NOT NULL DEFAULT 0,
  `funding_source` varchar(255) DEFAULT NULL,
  `requested_budget` decimal(15,2) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `innovation_project_organic_unit`
--

CREATE TABLE `innovation_project_organic_unit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `innovation_project_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `innovation_project_researcher`
--

CREATE TABLE `innovation_project_researcher` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `innovation_project_id` bigint(20) UNSIGNED NOT NULL,
  `researcher_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `institutional_infos`
--

CREATE TABLE `institutional_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `institutional_infos`
--

INSERT INTO `institutional_infos` (`id`, `type`, `title`, `content`, `icon`, `is_active`, `created_at`, `updated_at`) VALUES
(3, 'values', 'Valores', '<ol><li>Excelência académica;</li><li>Cultura académica;</li><li>Liberdade de pensamento e de expressão;</li><li>Autonomia;</li><li>Internacionalização;</li><li>Humanismo e integridade;</li><li>Igualdade e equidade;</li><li>Reforço da cidadania, do patriotismo, da consciência cívica e ética;</li><li>Laicidade;</li><li>Inserção comunitária;</li><li>Inovação e criatividade.</li></ol>', 'heroicon-o-star', 1, '2026-09-08 06:02:14', '2026-12-01 11:30:42'),
(4, 'history', 'Historial', '<p><strong>Texto em construção!</strong></p><p><br></p>', 'heroicon-o-clock', 1, '2026-09-08 06:09:47', '2026-12-08 08:30:25'),
(5, 'vision', 'Visão', '<p>Ser uma instituição de ensino superior de qualidade e excelência no processo de ensino e aprendizagem e nos serviços de pesquisa e extensão a nível nacional, regional e internacional.</p>', 'heroicon-o-eye', 1, '2026-12-01 13:19:23', '2026-12-01 13:19:23'),
(6, 'mission', 'Missão', '<p>A Universidade tem como missão formar técnicos superiores com qualidade de modo a que contribuam de forma criativa para um desenvolvimento económico, sociocultural sustentável.</p>', 'heroicon-o-rocket-launch', 1, '2026-12-01 13:20:36', '2026-12-01 13:20:36');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `knowledge_areas`
--

CREATE TABLE `knowledge_areas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `knowledge_areas`
--

INSERT INTO `knowledge_areas` (`id`, `name`, `parent_id`, `created_at`, `updated_at`) VALUES
(1, 'Tecnologia Inovadora', NULL, '2026-08-11 04:32:17', '2026-08-11 04:32:17'),
(2, ' Ciências Matemáticas e Naturais', NULL, '2026-12-19 12:45:35', '2026-12-19 12:45:35'),
(3, 'Engenharias e Computação', NULL, '2026-12-19 12:45:57', '2026-12-19 12:45:57'),
(4, 'Ciências Biológicas', NULL, '2026-12-19 12:46:17', '2026-12-19 12:46:17'),
(5, 'Ciências Médicas e da Saúde', NULL, '2026-12-19 12:46:38', '2026-12-19 12:46:38'),
(6, 'Ciências Agronômicas e Veterinárias', NULL, '2026-12-19 12:46:49', '2026-12-19 12:46:49'),
(7, 'Ciências Humanas', NULL, '2026-12-19 12:50:51', '2026-12-19 12:50:51'),
(8, 'Ciências Socialmente Aplicáveis', NULL, '2026-12-19 12:51:12', '2026-12-19 12:51:12'),
(9, 'Linguagens e Artes', NULL, '2026-12-19 12:51:28', '2026-12-19 12:51:28');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `is_external` tinyint(1) NOT NULL DEFAULT 0,
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `type` varchar(255) NOT NULL DEFAULT 'header',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `label`, `url`, `parent_id`, `sort`, `is_external`, `is_visible`, `type`, `created_at`, `updated_at`) VALUES
(1, 'Sobre Nós', '/identidade-estrategica', NULL, 0, 0, 1, 'header', '2026-08-11 07:29:24', '2026-09-08 05:59:00'),
(2, 'Missão, Visão e Valores', '/identidade-estrategica', 1, 0, 0, 1, 'header', '2026-08-11 07:30:54', '2026-09-24 09:32:58'),
(3, 'Ensino', '/ensino', NULL, 0, 0, 1, 'header', '2026-08-19 10:30:18', '2026-08-19 10:30:18'),
(4, 'Investigação', '/investigacao', NULL, 0, 0, 1, 'header', '2026-08-19 10:46:41', '2026-08-19 10:46:41'),
(5, 'Eventos Científicos', '/agenda', NULL, 0, 0, 1, 'header', '2026-08-19 10:47:27', '2026-09-03 08:17:36'),
(6, 'Documentos', '/documentos', NULL, 0, 0, 1, 'header', '2026-08-19 10:48:32', '2026-09-01 07:13:45'),
(7, 'Cursos de Pós-graduação ', '/cursos', 3, 0, 0, 1, 'header', '2026-08-19 10:51:27', '2026-09-03 07:17:28'),
(8, 'Linhas de Pesquisa', '/investigacao/linhas', 4, 0, 0, 1, 'header', '2026-08-19 10:53:26', '2026-09-03 07:42:17'),
(9, 'Projectos de Pesquisas', '/projectos', 4, 0, 0, 1, 'header', '2026-08-19 10:54:10', '2026-12-08 09:21:48'),
(13, 'Repositório de Publicações Científicas', '/repositorio', 4, 5, 0, 1, 'header', '2026-08-19 11:00:10', '2026-09-09 07:22:22'),
(14, 'Estrutura Orgânica', '/estructura', 1, 0, 0, 1, 'header', '2026-08-19 11:01:07', '2026-09-08 06:31:22'),
(15, 'Historial', '/historial', 1, 0, 0, 1, 'header', '2026-09-01 07:15:51', '2026-09-08 06:11:42'),
(16, 'Projectos de Extensão', '/projectos-extensao', 4, 0, 0, 1, 'header', '2026-09-01 07:18:20', '2026-09-09 07:38:28'),
(17, 'Projectos de Inovação', '/projectos-inovacao', 4, 0, 0, 1, 'header', '2026-09-01 07:19:21', '2026-09-09 07:39:15'),
(19, 'Mestrado', '/cursos/mestrado', 7, 0, 0, 1, 'header', '2026-09-24 09:35:40', '2026-09-24 09:35:40'),
(20, 'Doutoramento', '/cursos/doutoramento', 7, 0, 0, 1, 'header', '2026-09-24 09:36:27', '2026-09-24 09:50:52'),
(21, 'Formação Docente ', '/docentes-em-formacao', NULL, 0, 0, 1, 'header', '2026-10-26 09:29:55', '2026-11-26 08:12:17'),
(22, 'Projectos de Cooperação', '/projetos-cooperacao', 4, 0, 0, 1, 'header', '2026-10-27 10:12:34', '2026-10-27 10:12:34'),
(23, 'Especialização', '#', 7, 0, 0, 1, 'header', '2026-12-02 09:50:45', '2026-12-02 09:52:03');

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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_06_165705_create_organic_units_table', 2),
(5, '2026_08_06_165708_create_knowledge_areas_table', 2),
(6, '2026_08_06_165734_add_custom_fields_to_users_table', 2),
(7, '2026_08_06_165955_create_posts_table', 2),
(8, '2026_08_06_165958_create_publications_table', 2),
(9, '2026_08_06_170002_create_research_projects_table', 2),
(10, '2026_08_06_170005_create_evaluations_table', 2),
(11, '2026_08_06_190309_create_permission_tables', 3),
(12, '2026_08_06_190643_create_notifications_table', 4),
(13, '2026_08_11_054244_create_menus_table', 5),
(14, '2026_08_11_054252_create_pages_table', 5),
(15, '2026_08_11_085729_add_is_visible_to_menus_table', 6),
(16, '2026_08_19_141031_add_featured_image_column_to_pages_table', 7),
(17, '2026_08_05_163428_create_document_types_table', 8),
(18, '2026_08_05_163452_create_courses_table', 8),
(19, '2026_08_19_164529_pub', 9),
(20, '2026_08_19_170720_pub', 10),
(21, '2026_08_19_182305_pub_change_user_id_publications_table', 11),
(22, '2026_09_03_085247_create_institutional_infos_table', 12),
(23, '2026_09_03_092732_create_research_lines_table', 13),
(24, '2026_09_03_100235_create_events_table', 14),
(25, '2026_09_03_102041_add_contact_to_events_table', 15),
(26, '2026_09_03_112124_add_columns_to_research_projects_table', 16),
(27, '2026_09_03_113033_add_columns_to_research_projects_table', 17),
(28, '2026_09_08_081906_create_officials_table', 18),
(29, '2026_09_09_085811_create_extension_projects_table', 19),
(30, '2026_09_09_092816_create_innovation_projects_table', 20),
(31, '2026_09_09_094414_create_research_policies_table', 21),
(32, '2026_09_09_095134_create_publication_policies_table', 22),
(33, '2026_09_24_115335_add_level_to_courses_table', 23),
(34, '2026_09_24_122948_create_researchers_table', 24),
(35, '2026_09_24_122949_create_research_line_researcher_table', 24),
(36, '2026_09_24_123709_add_course_id_to_research_lines_table', 24),
(37, '2026_09_24_134254_add_details_to_courses_table', 25),
(38, '2026_09_29_080445_create_published_books_table', 26),
(39, '2026_09_29_080447_create_book_chapters_table', 26),
(40, '2026_09_29_080448_create_scientific_articles_table', 26),
(41, '2026_09_29_080449_create_thesis_defenses_stats_table', 26),
(42, '2026_09_29_082843_add_file_path_to_published_books_table', 27),
(43, '2026_09_29_083726_add_file_path_to_published_book_chapters_table', 28),
(44, '2026_09_29_083802_add_file_path_to_book_chapters_table', 28),
(45, '2026_09_29_084540_add_file_path_to_scientific_articles_table', 29),
(46, '2026_09_30_063902_add_scientific_production_fields_to_publications_table', 30),
(50, '2026_08_04_165701_create_organic_units_table', 31),
(51, '2026_09_30_064933_change_keywords_column_to_json_in_publications_table', 31),
(52, '2026_10_25_095707_create_docente_em_formacaos_table', 31),
(53, '2026_10_25_110843_add_scientific_production_fields_to_publications_table', 32),
(54, '2026_10_27_092219_create_cooperation_agreements_table', 33),
(55, '2026_10_27_092719_create_cooperation_projects_table', 34),
(56, '2026_10_28_081152_create_publication_access_logs_table', 35),
(57, '2026_10_28_185415_add_columns_to_events_table', 36),
(58, '2026_10_28_190325_add_columns_to_events_table', 36),
(59, '2026_11_01_142052_add_partners_and_results_to_events_table', 37),
(61, '2026_11_30_083521_add_colunas_participantes_to_eventos_table', 38),
(62, '2026_11_30_092742_create_repo_table', 39),
(63, '2026_11_30_174707_add_colunas_todocentes_em_formacao_table', 40),
(64, '2026_12_04_093655_add_colunas_to_reseachers_table', 41),
(65, '2026_12_08_134326_add_edition_dates_status_to_courses_table', 42),
(66, '2026_12_08_135155_add_finalization_fields_to_courses_table', 43),
(67, '2026_12_08_143143_create_official_documents_table', 44),
(68, '2026_12_08_150403_update_cooperation_projects_for_multi_relations_and_funding', 45),
(69, '2026_12_08_151141_update_research_projects_for_multi_relations_and_funding', 46),
(70, '2026_12_08_151709_change_research_projects_coordinator_to_researchers', 47),
(71, '2026_12_08_152228_setup_research_projects_researchers_and_funding', 48),
(72, '2026_12_08_152604_setup_extension_projects_researchers_and_funding', 49),
(73, '2026_12_08_154901_setup_innovation_projects_researchers_and_funding', 50),
(74, '2026_12_21_075739_add_postgrad_management_fields_to_courses_table', 51),
(75, '2026_12_21_083223_add_status_to_researchers_table', 52);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 3),
(1, 'App\\Models\\User', 4),
(1, 'App\\Models\\User', 5),
(1, 'App\\Models\\User', 7),
(3, 'App\\Models\\User', 2),
(4, 'App\\Models\\User', 1),
(5, 'App\\Models\\User', 6);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `officials`
--

CREATE TABLE `officials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `academic_level` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `officials`
--

INSERT INTO `officials` (`id`, `name`, `academic_level`, `position`, `image_path`, `bio`, `organic_unit_id`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Calisto Adelino Silvestre', 'Prof. Doutor', 'Chefe do Departamento de Pós-graduação, Pesquisa, Inovação e Publicação ', NULL, '<p>É Doutor em Educação, com ênfase em Supervisão Educacional, pela Universidade Católica de Moçambique (UCM), desde 2021. É Mestre em Administração e Gestão Educacional, com ênfase em Avaliação Educacional, pela Universidade Pedagógica de Maputo (2018). Possui formação em Bacharelato e Licenciatura em Psicologia Escolar pela então Universidade Pedagógica de Moçambique – Delegação de Nampula (2012). Possui experiência profissional e académica nas áreas de Psicologia e Educação, com particular enfoque em Psicometria, Avaliação Psicológica, Supervisão Educacional e Avaliação Educacional. Actualmente é Assistente Universitário na Universidade Rovuma, na Faculdade de Educação e Psicologia, onde desenvolve actividades de docência nos cursos de graduação e pós-graduação, com incidência nas áreas de Avaliação Educacional e Supervisão Educacional. O seu percurso académico e profissional está orientado para o ensino superior, a investigação científica, a avaliação das aprendizagens, a supervisão das práticas educativas e a melhoria da qualidade dos processos educativos.</p>', 4, 1, 1, '2026-09-08 06:41:12', '2026-12-02 05:39:27'),
(2, 'Manecas Cândido Azevedo', 'Prof. Doutor', 'Chefe de Departamento de Extensão Universitária ', 'officials/01M8TV0RTCJ1P45TRXV6PPTDZ0.jpg', '<p>É Bacharel em Ensino de Biologia, Licenciado em Ensino de Biologia, Mestrado em Educação/ Ensino de Biologia pela Universidade Pedagógica de Moçambique&nbsp; e&nbsp; Doutorado&nbsp; em Educação em Ciências pela Universidade do Minho, Portugal. É docente universitário desde o ano de 2010 e possui mais de duas dezenas de artigos científicos&nbsp; publicados em revistas cientificais nacionais, estrangeiras e vários livros publicados. Áreas de pesquisa – Actividades Experimentais de Microbiologia usando Material Didáctico de Fácil Acesso, Formação de Professores de Ciências e Manuais Escolares de Ciências Naturais /Biologia. Actualmente&nbsp; é Chefe de Departamento de Extensão Universitária na Direcção Científica&nbsp;</p>', 4, 1, 1, '2026-09-08 06:44:40', '2026-12-02 05:38:14'),
(3, 'Crissantos Arnaldo Matias Reveque', 'Mestre', 'Chefe de Departamento de Formação e Desenvolvimento do Corpo Docente e de Investigadores', 'officials/01M8TTTVY1XS9K20MXAYCK63PM.jpg', '<p>É Mestre em Desenvolvimento do Território e Gestão Urbana pela Universidade Lúrio, Moçambique (2021). Bacharel e Licenciado em Ensino de Geografia pela Universidade Pedagógica de Moçambique - Delegação de Nampula (2013). É docente nos cursos de graduação em geografia, gestão do ambiente e do território, e geoprocessamento e análise de risco, na Faculdade de Ciências, Universidade Rovuma. Actua nas áreas de geoprocessamento e gestão urbana.</p>', 4, 1, 1, '2026-09-08 06:45:35', '2026-12-02 05:34:48'),
(4, 'Vanito Viriato Marcelino Frei', 'Prof. Doutor', 'Director ', 'officials/01M8TTHN368Z7GS13XSEMJNWJV.jpg', '<p>É Doutor em Geografia, com ênfase em Gestão de Recursos Naturais pelo Instituto de Estudos Socioambientais da Universidade Federal de Goiás, Brasil (2017). Mestre em Geografia, com ênfase em Geografia Agrária pela Universidade Federal de Goiás, Regional Jataí (2013). Possui Bacharelato e Licenciatura em Ensino de Geografia pela então Universidade Pedagógica de Moçambique - Delegação de Nampula (2008). Tem experiência na área de Geografia, com ênfase em Geografia Humana, actuando principalmente na área de Organização e Produção do Espaço; Dinâmica Territorial; Gestão de Recursos Naturais; Geografia Agrária; Ambiente, Políticas Públicas, Comunidades Locais e Desenvolvimento Territorial. Trabalha como Professor Auxiliar nos cursos de graduação e pós-graduação em geografia e em gestão ambiental, na Faculdade de Ciências, Universidade Rovuma. &nbsp;</p>', 4, 0, 1, '2026-09-08 06:46:45', '2026-12-02 05:29:46'),
(5, 'Jenete Azizi', 'Mestre', 'Chefe de Departamento de Estudos e Mobilização de Projectos', 'officials/01M8TTW0TJ89Y937JFGM5QGW2Q.jpg', '<p>É doutoranda em Ciências da Linguagem, na especialidade de Linguística Aplicada ao Ensino de Línguas, na Universidade Pedagógica de Moçambique, em Maputo. É Mestre em Educação, na área de Ensino de Inglês, pela mesma universidade, desde 2021. É igualmente Bacharel e Licenciada em Ensino da Língua Inglesa (English Language Teaching – ELT) pela Universidade Pedagógica de Moçambique, Delegação de Nampula, formação concluída em 2012. Os seus interesses académicos e de investigação centram-se na Linguística Aplicada ao Ensino de Línguas, com particular enfoque no ensino e aprendizagem de Inglês como Língua Estrangeira (EFL), na formação de professores de línguas, na aquisição e aprendizagem de segundas línguas, na educação multilingue, nas políticas linguísticas e na integração das tecnologias digitais nos processos de ensino e aprendizagem de línguas.</p>', 4, 1, 1, '2026-11-26 16:47:55', '2026-12-02 05:35:26'),
(6, 'Rafael Natárcio Cuamba', 'Licenciado', 'Corpo Técnico Administrativo', 'officials/01M8TTX36AWF842BKWQCXKR13D.jpg', '<p>&nbsp;É licenciado em Planificação e Administração para Gestão da Educação pela Universidade Pedagógica de Nampula, Mestrando em Psicologia Organizacional pela Universidade Pedagógica.<br>Técnico administrativo, Especialista.</p>', 4, 2, 1, '2026-11-26 16:49:48', '2026-12-02 05:36:01');

-- --------------------------------------------------------

--
-- Table structure for table `official_documents`
--

CREATE TABLE `official_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `document_number` varchar(255) DEFAULT NULL,
  `category` varchar(255) NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `document_file_path` varchar(255) NOT NULL,
  `version_year` smallint(5) UNSIGNED NOT NULL DEFAULT 2026,
  `published_at` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organic_units`
--

CREATE TABLE `organic_units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `sigla` varchar(20) NOT NULL,
  `type` enum('reitoria','faculdade','extensao','direccao_central','departamento','centro') NOT NULL DEFAULT 'faculdade',
  `location` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organic_units`
--

INSERT INTO `organic_units` (`id`, `name`, `sigla`, `type`, `location`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Faculdade de Engenharia', 'FaE', 'faculdade', 'Nampula', 'faculdade-de-engenharia', '2026-08-11 04:33:20', '2026-11-26 08:32:32'),
(2, 'Instituto Superior de Desenvolvimento Rural e Biociências', 'ISDRB', 'extensao', 'Lichinga', 'instituto-superior-de-desenvolvimento-rural-e-biociencias', '2026-11-26 17:16:09', '2026-11-26 17:16:09'),
(3, 'Faculdade de Ciências Sociais e Filosofia', 'FCSF', 'faculdade', 'Nampula', 'faculdade-de-ciencias-sociais-e-filosofia', '2026-11-26 17:19:13', '2026-11-26 17:19:13'),
(4, 'Direcção Científica ', 'DC', 'reitoria', 'Nampula', 'direccao-cientifica', '2026-11-26 17:23:02', '2026-11-26 17:23:02'),
(5, 'Faculdade de Educação e Psicologia ', 'FEP', 'faculdade', 'Nampula', 'faculdade-de-educacao-e-psicologia', '2026-11-26 17:24:22', '2026-11-26 17:24:22'),
(6, 'Instituto Superior de Transportes,  Logística e Telecomunicações', 'ISTLT', 'extensao', 'Nacala', 'instituto-superior-de-transportes-logistica-e-telecomunicacoes', '2026-11-26 17:25:47', '2026-11-26 17:25:47'),
(7, 'Faculdade de Ciências Alimentares e Agrárias', 'FCAA', 'faculdade', 'Nampula', 'faculdade-de-ciencias-alimentares-e-agrarias', '2026-11-26 17:26:42', '2026-11-26 17:26:42'),
(8, 'Faculdade de Ciências Económicas e Empresariais', 'FACEE', 'faculdade', 'Nampula', 'faculdade-de-ciencias-economicas-e-empresariais', '2026-11-26 17:27:41', '2026-11-26 17:27:41'),
(9, 'Instituto Superior de Educação Aberta e a Distância ', 'ISEAD', 'extensao', 'Pemba', 'instituto-superior-de-educacao-aberta-e-a-distancia', '2026-11-26 17:29:09', '2026-11-26 17:29:09'),
(10, 'Faculdade de Letras ', 'FaL', 'faculdade', 'Nampula', 'faculdade-de-letras', '2026-11-26 17:30:27', '2026-11-26 17:33:07'),
(11, 'Faculdade de Direito', 'FADIUR', 'faculdade', 'Nampula', 'faculdade-de-direito', '2026-11-26 17:31:17', '2026-11-26 18:15:15'),
(12, 'Faculdade de Ciências ', 'FC', 'faculdade', 'Nampula', 'faculdade-de-ciencias', '2026-11-26 17:33:52', '2026-11-26 17:33:52'),
(13, 'Centro de Estudos em Governação, Conflitos e Direitos Humanos', 'CEGCDH', 'reitoria', 'Nampula', 'centro-de-estudo-em-governacao-conflitos-e-direitos-humanos', '2026-11-26 17:38:01', '2026-11-27 07:30:48'),
(14, 'Centro de Estudos em Políticas e Práticas Educativas', 'CEPPE', 'reitoria', 'Nampula', 'centro-de-estudo-em-politicas-e-praticas-educativas', '2026-11-26 17:39:06', '2026-11-27 07:27:45'),
(15, 'Centro de Estudos em Territórios, Ambiente e Recursos Naturais', 'CETARN', 'reitoria', 'Nampula', 'centro-de-estudo-em-territorios-ambiente-e-recursos-naturais', '2026-11-26 17:40:14', '2026-11-27 07:30:29'),
(16, 'Instituto Superior de Recursos Naturais e Ambiente', 'ISRNA', 'extensao', 'Montepuez', 'instituto-superior-de-recursos-naturais-e-ambiente', '2026-11-26 17:41:58', '2026-11-26 17:41:58'),
(17, 'Centro de Estudos Linguísticos e Culturais', 'CELC', 'reitoria', 'Cuamba', 'centro-de-estudos-linguisticos-e-culturais', '2026-11-26 17:43:14', '2026-11-26 17:43:14'),
(18, 'Centro de Produção e Processamento de Alimentos', 'CEPROPA', 'reitoria', 'Nampula', 'centro-de-producao-e-processamento-de-alimentos', '2026-11-26 17:44:36', '2026-11-27 07:28:28'),
(19, 'Reitoria', 'Reitoria', 'reitoria', 'Nampula', 'reitoria', '2026-11-27 07:40:35', '2026-11-27 07:40:35'),
(20, 'Centro de Estudos em Psicologia Aplicada', 'CEPA', 'reitoria', 'Nampula', 'centro-de-estudos-em-psicologia-aplicada', '2026-11-27 08:11:36', '2026-11-27 08:11:36'),
(21, 'Centro de Formação Técnico Profissional', 'CFTP', 'reitoria', 'Nampula', 'centro-de-formacao-tecnico-profissional', '2026-11-27 09:43:53', '2026-11-27 09:43:53');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `featured_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `content`, `is_active`, `featured_image`, `created_at`, `updated_at`) VALUES
(1, 'sobre nos', 'sobre-nos', '<p>cxuydgcuvd</p><p>asdufhiurehbfyure</p><p>7huvurevhuyrvhfuhreuhvuhfrv</p><p>8vfr7uhrev7uery</p>', 1, NULL, '2026-08-11 08:37:34', '2026-08-19 11:09:58'),
(2, 'Cursos de pos graduacao', 'cursos-de-pos-graduacao', '<p>fryghjhjgfs</p><p>gfjdihjakjgfsdg</p><p>argdnfrejhgasdvfrdrgf</p><p><br></p>', 1, NULL, '2026-08-19 11:20:37', '2026-08-19 11:29:24'),
(3, 'Linhas de Pesquisa', 'linhas-de-pesquisa', '<p>hjhghhhbvygfgfcvjhhjhhv</p><p>shfdghjgfhjgsfgjhsf</p><p>sfjhkusfhkjhskfjhfsj</p>', 1, NULL, '2026-08-19 11:31:05', '2026-08-19 11:31:05'),
(4, 'linhas de investigacao', 'linhas-de-investigacao', '<p>hsbgfuygtrds</p><p>hgguygtr</p>', 1, 'pages/covers/01M0D5VNTYC01EHJXTFVA3AG2B.jpg', '2026-08-19 11:32:10', '2026-08-19 12:12:32');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view_role', 'web', '2026-08-06 17:03:53', '2026-08-06 17:03:53'),
(2, 'view_any_role', 'web', '2026-08-06 17:03:53', '2026-08-06 17:03:53'),
(3, 'create_role', 'web', '2026-08-06 17:03:53', '2026-08-06 17:03:53'),
(4, 'update_role', 'web', '2026-08-06 17:03:53', '2026-08-06 17:03:53'),
(5, 'delete_role', 'web', '2026-08-06 17:03:53', '2026-08-06 17:03:53'),
(6, 'delete_any_role', 'web', '2026-08-06 17:03:53', '2026-08-06 17:03:53'),
(7, 'view_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(8, 'view_any_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(9, 'create_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(10, 'update_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(11, 'restore_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(12, 'restore_any_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(13, 'replicate_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(14, 'reorder_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(15, 'delete_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(16, 'delete_any_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(17, 'force_delete_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(18, 'force_delete_any_course', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(19, 'view_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(20, 'view_any_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(21, 'create_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(22, 'update_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(23, 'restore_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(24, 'restore_any_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(25, 'replicate_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(26, 'reorder_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(27, 'delete_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(28, 'delete_any_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(29, 'force_delete_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(30, 'force_delete_any_event', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(31, 'view_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(32, 'view_any_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(33, 'create_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(34, 'update_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(35, 'restore_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(36, 'restore_any_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(37, 'replicate_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(38, 'reorder_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(39, 'delete_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(40, 'delete_any_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(41, 'force_delete_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(42, 'force_delete_any_extension::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(43, 'view_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(44, 'view_any_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(45, 'create_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(46, 'update_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(47, 'restore_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(48, 'restore_any_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(49, 'replicate_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(50, 'reorder_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(51, 'delete_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(52, 'delete_any_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(53, 'force_delete_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(54, 'force_delete_any_innovation::project', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(55, 'view_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(56, 'view_any_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(57, 'create_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(58, 'update_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(59, 'restore_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(60, 'restore_any_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(61, 'replicate_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(62, 'reorder_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(63, 'delete_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(64, 'delete_any_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(65, 'force_delete_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(66, 'force_delete_any_organic::unit', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(67, 'view_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(68, 'view_any_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(69, 'create_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(70, 'update_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(71, 'restore_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(72, 'restore_any_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(73, 'replicate_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(74, 'reorder_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(75, 'delete_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(76, 'delete_any_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(77, 'force_delete_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(78, 'force_delete_any_page', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(79, 'view_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(80, 'view_any_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(81, 'create_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(82, 'update_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(83, 'restore_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(84, 'restore_any_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(85, 'replicate_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(86, 'reorder_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(87, 'delete_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(88, 'delete_any_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(89, 'force_delete_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(90, 'force_delete_any_post', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(91, 'view_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(92, 'view_any_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(93, 'create_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(94, 'update_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(95, 'restore_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(96, 'restore_any_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(97, 'replicate_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(98, 'reorder_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(99, 'delete_publication::policy', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(100, 'delete_any_publication::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(101, 'force_delete_publication::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(102, 'force_delete_any_publication::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(103, 'view_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(104, 'view_any_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(105, 'create_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(106, 'update_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(107, 'restore_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(108, 'restore_any_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(109, 'replicate_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(110, 'reorder_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(111, 'delete_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(112, 'delete_any_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(113, 'force_delete_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(114, 'force_delete_any_research::line', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(115, 'view_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(116, 'view_any_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(117, 'create_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(118, 'update_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(119, 'restore_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(120, 'restore_any_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(121, 'replicate_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(122, 'reorder_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(123, 'delete_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(124, 'delete_any_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(125, 'force_delete_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(126, 'force_delete_any_research::policy', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(127, 'view_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(128, 'view_any_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(129, 'create_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(130, 'update_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(131, 'restore_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(132, 'restore_any_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(133, 'replicate_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(134, 'reorder_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(135, 'delete_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(136, 'delete_any_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(137, 'force_delete_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(138, 'force_delete_any_research::project', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(139, 'view_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(140, 'view_any_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(141, 'create_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(142, 'update_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(143, 'restore_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(144, 'restore_any_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(145, 'replicate_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(146, 'reorder_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(147, 'delete_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(148, 'delete_any_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(149, 'force_delete_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(150, 'force_delete_any_researcher', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(151, 'view_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(152, 'view_any_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(153, 'create_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(154, 'update_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(155, 'restore_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(156, 'restore_any_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(157, 'replicate_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(158, 'reorder_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(159, 'delete_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(160, 'delete_any_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(161, 'force_delete_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(162, 'force_delete_any_user', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(163, 'widget_ProjectsChart', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(164, 'widget_StatsOverview', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(165, 'widget_LatestProjects', 'web', '2026-10-27 06:32:22', '2026-10-27 06:32:22'),
(166, 'view_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(167, 'view_any_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(168, 'create_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(169, 'update_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(170, 'restore_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(171, 'restore_any_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(172, 'replicate_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(173, 'reorder_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(174, 'delete_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(175, 'delete_any_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(176, 'force_delete_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(177, 'force_delete_any_docente::em::formacao', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(178, 'view_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(179, 'view_any_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(180, 'create_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(181, 'update_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(182, 'restore_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(183, 'restore_any_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(184, 'replicate_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(185, 'reorder_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(186, 'delete_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(187, 'delete_any_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(188, 'force_delete_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(189, 'force_delete_any_document::type', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(190, 'view_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(191, 'view_any_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(192, 'create_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(193, 'update_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(194, 'restore_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(195, 'restore_any_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(196, 'replicate_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(197, 'reorder_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(198, 'delete_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(199, 'delete_any_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(200, 'force_delete_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(201, 'force_delete_any_institutional::info', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(202, 'view_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(203, 'view_any_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(204, 'create_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(205, 'update_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(206, 'restore_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(207, 'restore_any_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(208, 'replicate_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(209, 'reorder_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(210, 'delete_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(211, 'delete_any_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(212, 'force_delete_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(213, 'force_delete_any_knowledge::area', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(214, 'view_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(215, 'view_any_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(216, 'create_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(217, 'update_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(218, 'restore_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(219, 'restore_any_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(220, 'replicate_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(221, 'reorder_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(222, 'delete_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(223, 'delete_any_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(224, 'force_delete_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(225, 'force_delete_any_menu', 'web', '2026-10-27 06:49:54', '2026-10-27 06:49:54'),
(226, 'view_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(227, 'view_any_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(228, 'create_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(229, 'update_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(230, 'restore_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(231, 'restore_any_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(232, 'replicate_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(233, 'reorder_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(234, 'delete_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(235, 'delete_any_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(236, 'force_delete_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(237, 'force_delete_any_official', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(238, 'view_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(239, 'view_any_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(240, 'create_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(241, 'update_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(242, 'restore_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(243, 'restore_any_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(244, 'replicate_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(245, 'reorder_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(246, 'delete_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(247, 'delete_any_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(248, 'force_delete_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(249, 'force_delete_any_publication', 'web', '2026-10-27 06:49:55', '2026-10-27 06:49:55'),
(250, 'view_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(251, 'view_any_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(252, 'create_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(253, 'update_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(254, 'restore_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(255, 'restore_any_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(256, 'replicate_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(257, 'reorder_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(258, 'delete_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(259, 'delete_any_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(260, 'force_delete_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(261, 'force_delete_any_cooperation::agreement', 'web', '2026-10-27 07:24:43', '2026-10-27 07:24:43'),
(262, 'view_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(263, 'view_any_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(264, 'create_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(265, 'update_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(266, 'restore_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(267, 'restore_any_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(268, 'replicate_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(269, 'reorder_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(270, 'delete_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(271, 'delete_any_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(272, 'force_delete_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(273, 'force_delete_any_cooperation::project', 'web', '2026-10-27 07:28:58', '2026-10-27 07:28:58'),
(274, 'view_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(275, 'view_any_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(276, 'create_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(277, 'update_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(278, 'restore_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(279, 'restore_any_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(280, 'replicate_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(281, 'reorder_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(282, 'delete_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(283, 'delete_any_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(284, 'force_delete_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(285, 'force_delete_any_meu::relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(286, 'view_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(287, 'view_any_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(288, 'create_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(289, 'update_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(290, 'restore_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(291, 'restore_any_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(292, 'replicate_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(293, 'reorder_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(294, 'delete_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(295, 'delete_any_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(296, 'force_delete_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(297, 'force_delete_any_relatorio::progresso', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(298, 'widget_DireccaoStatsOverview', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(299, 'widget_DocentesFormacaoChart', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(300, 'widget_EventosGeneroChart', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(301, 'widget_PendenciasRecentesWidget', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(302, 'widget_ProducaoPorUnidadeChart', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(303, 'widget_PublicacoesEvolucaoChart', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(304, 'widget_PublicacoesPorTipoChart', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(305, 'widget_RelatoriosProgressoChart', 'web', '2026-11-30 18:43:16', '2026-11-30 18:43:16'),
(306, 'page_Dashboard', 'web', '2026-11-30 18:49:27', '2026-11-30 18:49:27'),
(307, 'view_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(308, 'view_any_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(309, 'create_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(310, 'update_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(311, 'restore_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(312, 'restore_any_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(313, 'replicate_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(314, 'reorder_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(315, 'delete_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(316, 'delete_any_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(317, 'force_delete_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19'),
(318, 'force_delete_any_official::document', 'web', '2026-12-08 12:40:19', '2026-12-08 12:40:19');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `type` enum('news','event','announcement','regulation','institutional') NOT NULL DEFAULT 'news',
  `event_start_date` datetime DEFAULT NULL,
  `event_end_date` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `slug`, `content`, `featured_image`, `type`, `event_start_date`, `event_end_date`, `location`, `attachment_path`, `user_id`, `organic_unit_id`, `is_published`, `published_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'VICE-REITOR  APELA AO REFORÇO DA PRODUÇÃO E DIVULGAÇÃO CIENTÍFICA ', 'vice-reitor-apela-ao-reforco-da-producao-e-divulgacao-cientifica', '<p>O Vive-reitor para a área Académica da Universidade Rovuma (UniRovuma) instou aos gestores, pesquisadores e docentes para reforçarem a produção científica desenvolvida na província do Niassa e a sua posterior divulgação para o bem institucional, em particular, e da região, em geral.</p><p>O Prof. Ibraimo Hassane Mussagy lançou este apelo, na última Terça-feira, em Lichinga, no decorrer da sua visita ao Instituto Superior de Desenvolvimento Rural e Biociências (ISDRB), uma unidade académica da UniRovuma.</p><p>Para o Prof. Hassane Mussagy, essa produção e divulgação&nbsp; deve observar requisitos científicos apurados dos artigos, monografias, dissertações, teses e materiais didáticos disponibilizados em plataformas acadêmicas.</p><p>Durante um encontro com gestores de cursos, departamentos académicos e administrativos do Instituto, o responsável destacou a necessidade de dar uma maior visibilidade nacional e internacional ao conhecimento intelectual produzido na região.</p><p>\" É fundamental registar, divulgar e expôr as inovações que são desenvolvidas em Niassa\", sublinhou o Prof. Ibraimo Mussagy, exortando aos responsáveis institucionais para assumirem uma postura mais activa na identificação e desenvolvimento de projectos que respondam às potencialidades e aos desafios da província.</p><p>Segundo a fonte, Niassa possui diversas potencialidades que devem ser aproveitadas pelo ISDRB, pelo que \"devemos despertar a nossa atenção para melhor explorarmos essas potencialidades, para o nosso próprio benefício como pesquisadores e para a província como detentora dessas riquezas\".</p><p>O encontro dirigido pelo Vice-reitor Académico serviu, igualmente, como espaço para auscultação e alinhamento entre os gestores locais e centrais da UniRovuma, em matéria académica</p>', 'blog/01M0DDE2QH8TZYRH89ZPNEM36K.jpg', 'news', NULL, NULL, NULL, NULL, 1, NULL, 1, NULL, '2026-08-19 14:24:55', '2026-08-19 14:24:55', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `project_user`
--

CREATE TABLE `project_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_project_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('researcher','assistant','student_grantee','consultant') NOT NULL DEFAULT 'researcher',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `publications`
--

CREATE TABLE `publications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `community_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sub_community_id` bigint(20) UNSIGNED DEFAULT NULL,
  `collection_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `journal_edition` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `abstract` text NOT NULL,
  `keywords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_name` varchar(255) NOT NULL,
  `author_degree` enum('Licenciatura','Mestrado','Doutoramento','Pós-Doutoramento','Outro') DEFAULT NULL,
  `author_qualification` varchar(255) DEFAULT NULL,
  `advisor_name` varchar(255) DEFAULT NULL,
  `issuing_institution` varchar(255) DEFAULT 'Universidade Rovuma',
  `document_type_id` bigint(20) UNSIGNED NOT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `publication_year` year(4) NOT NULL,
  `publication_country` varchar(255) NOT NULL DEFAULT 'Moçambique',
  `url` varchar(255) DEFAULT NULL,
  `doi` varchar(255) DEFAULT NULL,
  `isbn` varchar(255) DEFAULT NULL,
  `issn` varchar(255) DEFAULT NULL,
  `journal_name` varchar(255) DEFAULT NULL,
  `volume_issue` varchar(255) DEFAULT NULL,
  `book_title` varchar(255) DEFAULT NULL,
  `publisher` varchar(255) DEFAULT NULL,
  `isbn_issn` varchar(255) DEFAULT NULL,
  `language` varchar(255) NOT NULL DEFAULT 'Português',
  `file_path` varchar(255) NOT NULL,
  `external_link` text DEFAULT NULL,
  `visibility` enum('public','metadata_only','restricted') NOT NULL DEFAULT 'public',
  `status` enum('draft','pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `rejection_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `publications`
--

INSERT INTO `publications` (`id`, `community_id`, `sub_community_id`, `collection_id`, `title`, `journal_edition`, `slug`, `abstract`, `keywords`, `user_id`, `author_name`, `author_degree`, `author_qualification`, `advisor_name`, `issuing_institution`, `document_type_id`, `knowledge_area_id`, `organic_unit_id`, `course_id`, `publication_year`, `publication_country`, `url`, `doi`, `isbn`, `issn`, `journal_name`, `volume_issue`, `book_title`, `publisher`, `isbn_issn`, `language`, `file_path`, `external_link`, `visibility`, `status`, `rejection_reason`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 20, 74, 352, 'Desenvolimento de um sistema informatizado', NULL, 'desenvolimento-de-um-sistema-informatizado', 'sdhgfsdhfhhdhdshcbhds\nsdbvhfsdhabdsfbca\nsdfhbgchdbvc sdbfhbgashdfa\nsdhbfbsd dfhsdbfh ', '[\"nmn; desenvolimento, gestao escolar\"]', 3, 'Ana-Maria Miguel', NULL, 'Doutoramento', NULL, 'Universidade Rovuma', 16, 1, 1, NULL, '2025', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Português', 'repository/01M5Y7HDFZKA336GARGMQW9TK0.pdf', NULL, 'public', 'approved', NULL, '2026-08-19 15:41:37', '2026-11-30 07:47:09', NULL),
(2, NULL, NULL, NULL, ' a pesquisa no mundo digital', NULL, 'a-pesquisa-no-mundo-digital-5637', 'no mudo digital a pesqui e dependente ao sistema tecnologicos', '[\"Engenharia de software\"]', 1, 'Abdul Noor Ali', NULL, NULL, NULL, 'Universidade Rovuma', 1, 1, NULL, NULL, '2025', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Português', '[]', NULL, 'public', 'approved', NULL, '2026-08-19 17:03:22', '2026-12-08 09:46:46', '2026-12-08 09:46:46'),
(3, NULL, NULL, NULL, 'bhbhnbhbhhvhh hbhbj', NULL, 'bhbhnbhbhhvhh-hbhbj-8366', 'vgvhvhvhbvgvhv\niuygfcgvhbjnm\njhdfcgvhbnmmn\njhgdcgvh/\njhgcgvhb\njvcvhbjm', '[\"hhb hvhvhbh hbhbhbh\"]', 1, 'Ze Ninguem', NULL, NULL, NULL, 'Universidade Rovuma', 4, 1, NULL, NULL, '2024', 'Moçambique', NULL, NULL, NULL, NULL, 'Departamento de Desenvolvimento de Aplicação', NULL, NULL, NULL, NULL, 'Português', 'repository/01M7MQ266BQJRA0DZ8X5DDVBBR.pdf', NULL, 'public', 'approved', NULL, '2026-09-03 09:03:48', '2026-12-08 09:46:55', '2026-12-08 09:46:55'),
(4, NULL, NULL, NULL, ' a pesquisa no mundo digital', NULL, 'a-pesquisa-no-mundo-digital', 'Conversa do Modo IA: ghhhhh\nghhhhh\nParece que digitou uma sequência aleatória de letras (ghhhhh). Se isto foi um erro de digitação ou um teste, não há problema!\nPor outro lado, se estava à procura de algum conteúdo específico com esse nome, existem algumas referências online com este título:\n• Música e Áudio: O arquivo de voz por Studio Dream no Audio.com ou a página do artista Ggghhh Ghhhhh no SoundCloud.', '[]', 1, 'Abdul Noor Ali', NULL, 'PhD', NULL, 'Universidade Rovuma', 5, 1, NULL, NULL, '2025', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hghg6546dgc', 'Português', '{\"2827ad92-b57a-4c85-ab2c-af8488613a11\":\"repository\\/01M3RHR1HM3JX35KN2RKYHH2YZ.pdf\"}', NULL, 'public', 'approved', NULL, '2026-09-30 04:59:00', '2026-12-08 09:47:04', '2026-12-08 09:47:04'),
(6, NULL, NULL, NULL, 'Desenvolimento de um sistema ', NULL, 'desenvolimento-de-um-sistema', 'hbhdshbchdbsdhnbc\nsdchjsbjbcjs\nsdcjbjbscjbjcs\ndscnkcnsknksdc\nscdnncsnmnmsd', '[\"jxhchnsd\",\"sdfjhjhdsjfhjdsf\",\"sdfnjndsjfnjndsf\"]', 1, 'Januario Jorge Padre', NULL, NULL, NULL, 'Universidade Rovuma', 4, 1, NULL, NULL, '2026', 'Moçambique', NULL, NULL, NULL, NULL, 'Revis', NULL, NULL, NULL, NULL, 'Português', 'repository/01M5YTW3P1R4B3FQ8QQ3EZ98W2.pdf', NULL, 'public', 'approved', NULL, '2026-10-27 12:05:21', '2026-12-08 09:47:21', '2026-12-08 09:47:21'),
(7, NULL, NULL, NULL, 'sistema informatizado Desenvolimento de um sistema informatizado', NULL, 'sistema-informatizado-desenvolimento-de-um-sistema-informatizado', 'uhuehujr\nfehcurhuhbucrj\necrnuhnrububjcr\ncrncru3nucr3\n3rcinuncr3', '[]', 1, 'Joao Maria', NULL, NULL, NULL, 'Universidade Rovuma', 5, 1, NULL, NULL, '2026', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Português', 'repository/01M8B91B8WJQ61PXWDR5HVNTEP.pdf', NULL, 'public', 'approved', NULL, '2026-11-26 06:35:10', '2026-11-26 06:35:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `publication_access_logs`
--

CREATE TABLE `publication_access_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `publication_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('view','download') NOT NULL,
  `country` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `publication_access_logs`
--

INSERT INTO `publication_access_logs` (`id`, `publication_id`, `type`, `country`, `city`, `ip_address`, `created_at`, `updated_at`) VALUES
(1, 6, 'view', 'Angola', 'Luanda', '127.0.0.1', '2026-10-28 06:55:05', '2026-10-28 06:55:05'),
(2, 6, 'download', 'Angola', 'Luanda', '127.0.0.1', '2026-10-28 06:55:18', '2026-10-28 06:55:18'),
(3, 4, 'view', 'Mozambique', 'Maputo', '127.0.0.1', '2026-10-28 07:20:48', '2026-10-28 07:20:48'),
(4, 6, 'view', 'Mozambique', 'Maputo', '127.0.0.1', '2026-10-28 16:24:43', '2026-10-28 16:24:43'),
(5, 6, 'view', 'Mozambique', 'Nampula', '127.0.0.1', '2026-11-01 16:35:30', '2026-11-01 16:35:30'),
(6, 6, 'download', 'Mozambique', 'Nampula', '127.0.0.1', '2026-11-01 16:37:46', '2026-11-01 16:37:46'),
(7, 6, 'view', 'Mozambique', 'Nampula', '197.218.112.148', '2026-11-06 15:54:15', '2026-11-06 15:54:15'),
(8, 6, 'download', 'Mozambique', 'Nampula', '197.218.112.148', '2026-11-06 15:54:41', '2026-11-06 15:54:41'),
(9, 6, 'view', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:54:58', '2026-11-07 03:54:58'),
(10, 4, 'view', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:01', '2026-11-07 03:55:01'),
(11, 3, 'view', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:05', '2026-11-07 03:55:05'),
(12, 2, 'view', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:08', '2026-11-07 03:55:08'),
(13, 1, 'view', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:12', '2026-11-07 03:55:12'),
(14, 6, 'download', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:38', '2026-11-07 03:55:38'),
(15, 4, 'download', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:46', '2026-11-07 03:55:46'),
(16, 3, 'download', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:55:59', '2026-11-07 03:55:59'),
(17, 2, 'download', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:56:13', '2026-11-07 03:56:13'),
(18, 1, 'download', 'Australia', 'Sydney', '139.99.237.35', '2026-11-07 03:56:25', '2026-11-07 03:56:25'),
(19, 4, 'view', 'United States', 'Mountain View', '66.249.66.4', '2026-11-10 00:14:22', '2026-11-10 00:14:22'),
(20, 4, 'view', 'United States', 'Mountain View', '66.249.66.4', '2026-11-10 00:14:46', '2026-11-10 00:14:46'),
(21, 2, 'view', 'United States', 'Mountain View', '66.249.66.6', '2026-11-10 00:43:36', '2026-11-10 00:43:36'),
(22, 4, 'view', 'United States', 'Mountain View', '66.249.66.4', '2026-11-10 02:16:12', '2026-11-10 02:16:12'),
(23, 6, 'view', 'United States', 'Cupertino', '17.166.23.104', '2026-11-13 18:36:01', '2026-11-13 18:36:01'),
(24, 4, 'view', 'Desconhecido', 'Desconhecido', '17.166.24.162', '2026-11-13 19:47:16', '2026-11-13 19:47:16'),
(25, 2, 'view', 'United States', 'Cupertino', '17.166.154.68', '2026-11-13 20:00:06', '2026-11-13 20:00:06'),
(26, 3, 'view', 'United States', 'Cupertino', '17.166.153.192', '2026-11-14 01:29:45', '2026-11-14 01:29:45'),
(27, 1, 'view', 'United States', 'Cupertino', '17.166.151.228', '2026-11-14 02:22:10', '2026-11-14 02:22:10'),
(28, 1, 'view', 'United States', 'Cupertino', '17.166.21.199', '2026-11-14 20:55:18', '2026-11-14 20:55:18'),
(29, 3, 'view', 'United States', 'Cupertino', '17.166.150.168', '2026-11-14 20:57:27', '2026-11-14 20:57:27'),
(30, 3, 'view', 'United States', 'Cupertino', '17.166.23.136', '2026-11-14 22:32:01', '2026-11-14 22:32:01'),
(31, 4, 'view', 'United States', 'Cupertino', '17.166.155.75', '2026-11-15 02:16:45', '2026-11-15 02:16:45'),
(32, 2, 'view', 'United States', 'Cupertino', '17.166.152.186', '2026-11-15 05:38:10', '2026-11-15 05:38:10'),
(33, 1, 'view', 'United States', 'Cupertino', '17.166.152.74', '2026-11-15 06:33:41', '2026-11-15 06:33:41'),
(34, 2, 'view', 'United States', 'Cupertino', '17.166.20.241', '2026-11-15 10:13:18', '2026-11-15 10:13:18'),
(35, 6, 'view', 'United States', 'Cupertino', '17.166.24.14', '2026-11-15 10:47:38', '2026-11-15 10:47:38'),
(36, 4, 'view', 'United States', 'Cupertino', '17.166.235.204', '2026-11-15 11:58:25', '2026-11-15 11:58:25'),
(37, 6, 'view', 'United States', 'Cupertino', '17.166.233.134', '2026-11-15 14:28:51', '2026-11-15 14:28:51'),
(38, 4, 'view', 'United States', 'Cupertino', '17.166.153.229', '2026-11-15 17:01:38', '2026-11-15 17:01:38'),
(39, 2, 'view', 'United States', 'Cupertino', '17.166.152.219', '2026-11-16 02:05:20', '2026-11-16 02:05:20'),
(40, 6, 'view', 'United States', 'Cupertino', '17.166.154.138', '2026-11-16 02:23:58', '2026-11-16 02:23:58'),
(41, 3, 'view', 'United States', 'Cupertino', '17.166.234.248', '2026-11-16 05:20:59', '2026-11-16 05:20:59'),
(42, 1, 'view', 'United States', 'Cupertino', '17.166.155.206', '2026-11-16 11:01:51', '2026-11-16 11:01:51'),
(43, 3, 'download', 'United States', 'Cupertino', '17.166.23.96', '2026-11-16 20:59:47', '2026-11-16 20:59:47'),
(44, 4, 'download', 'United States', 'Cupertino', '17.166.236.82', '2026-11-16 21:03:07', '2026-11-16 21:03:07'),
(45, 2, 'download', 'United States', 'Cupertino', '17.166.155.52', '2026-11-17 07:43:27', '2026-11-17 07:43:27'),
(46, 6, 'download', 'United States', 'Cupertino', '17.166.24.104', '2026-11-17 07:49:55', '2026-11-17 07:49:55'),
(47, 6, 'download', 'United States', 'Cupertino', '17.166.234.131', '2026-11-17 09:40:01', '2026-11-17 09:40:01'),
(48, 1, 'download', 'United States', 'Cupertino', '17.166.21.229', '2026-11-17 13:26:20', '2026-11-17 13:26:20'),
(49, 1, 'download', 'United States', 'Cupertino', '17.166.236.146', '2026-11-17 17:19:25', '2026-11-17 17:19:25'),
(50, 3, 'download', 'United States', 'Cupertino', '17.166.151.114', '2026-11-17 18:05:32', '2026-11-17 18:05:32'),
(51, 4, 'download', 'United States', 'Cupertino', '17.166.154.252', '2026-11-17 18:34:53', '2026-11-17 18:34:53'),
(52, 1, 'download', 'United States', 'Cupertino', '17.166.233.42', '2026-11-17 20:05:10', '2026-11-17 20:05:10'),
(53, 1, 'download', 'United States', 'Cupertino', '17.166.150.79', '2026-11-17 20:28:24', '2026-11-17 20:28:24'),
(54, 6, 'download', 'United States', 'Cupertino', '17.166.155.177', '2026-11-18 04:47:01', '2026-11-18 04:47:01'),
(55, 4, 'download', 'United States', 'Cupertino', '17.166.232.17', '2026-11-18 04:58:22', '2026-11-18 04:58:22'),
(56, 1, 'download', 'United States', 'Cupertino', '17.166.232.137', '2026-11-18 08:34:54', '2026-11-18 08:34:54'),
(57, 6, 'download', 'United States', 'Cupertino', '17.166.151.109', '2026-11-18 10:21:06', '2026-11-18 10:21:06'),
(58, 1, 'download', 'United States', 'Cupertino', '17.166.23.105', '2026-11-18 10:21:54', '2026-11-18 10:21:54'),
(59, 4, 'download', 'United States', 'Cupertino', '17.166.154.196', '2026-11-18 11:29:53', '2026-11-18 11:29:53'),
(60, 6, 'download', 'United States', 'Cupertino', '17.166.155.223', '2026-11-18 11:54:51', '2026-11-18 11:54:51'),
(61, 1, 'download', 'United States', 'Cupertino', '17.166.237.63', '2026-11-18 14:53:32', '2026-11-18 14:53:32'),
(62, 2, 'download', 'United States', 'Cupertino', '17.166.232.145', '2026-11-18 14:58:16', '2026-11-18 14:58:16'),
(63, 6, 'download', 'United States', 'Cupertino', '17.166.153.180', '2026-11-18 22:45:34', '2026-11-18 22:45:34'),
(64, 6, 'download', 'United States', 'Cupertino', '17.166.235.70', '2026-11-19 01:38:29', '2026-11-19 01:38:29'),
(65, 2, 'download', 'United States', 'Cupertino', '17.166.25.31', '2026-11-19 01:58:52', '2026-11-19 01:58:52'),
(66, 3, 'download', 'United States', 'Cupertino', '17.166.25.33', '2026-11-19 23:17:00', '2026-11-19 23:17:00'),
(67, 6, 'download', 'United States', 'Cupertino', '17.166.24.226', '2026-11-20 03:16:29', '2026-11-20 03:16:29'),
(68, 1, 'download', 'United States', 'Cupertino', '17.166.233.151', '2026-11-20 08:03:14', '2026-11-20 08:03:14'),
(69, 2, 'download', 'United States', 'Cupertino', '17.166.233.219', '2026-11-20 13:37:00', '2026-11-20 13:37:00'),
(70, 3, 'download', 'United States', 'Cupertino', '17.166.151.139', '2026-11-20 17:12:52', '2026-11-20 17:12:52'),
(71, 1, 'download', 'United States', 'Cupertino', '17.166.21.243', '2026-11-21 02:39:53', '2026-11-21 02:39:53'),
(72, 6, 'view', 'Mozambique', 'Pemba', '197.218.46.149', '2026-11-26 06:24:47', '2026-11-26 06:24:47'),
(73, 4, 'view', 'Mozambique', 'Pemba', '197.218.46.149', '2026-11-26 06:25:15', '2026-11-26 06:25:15'),
(74, 2, 'view', 'Mozambique', 'Pemba', '197.218.46.149', '2026-11-26 06:25:32', '2026-11-26 06:25:32'),
(75, 7, 'view', 'Mozambique', 'Pemba', '197.218.46.149', '2026-11-26 06:35:28', '2026-11-26 06:35:28'),
(76, 7, 'download', 'Mozambique', 'Nampula', '197.218.107.247', '2026-11-26 07:11:54', '2026-11-26 07:11:54'),
(77, 6, 'download', 'Mozambique', 'Nampula', '197.218.107.247', '2026-11-26 07:19:42', '2026-11-26 07:19:42'),
(78, 7, 'download', 'Mozambique', 'Nampula', '197.218.107.247', '2026-11-26 07:25:11', '2026-11-26 07:25:11'),
(79, 4, 'view', 'United Kingdom', 'Romford', '31.94.4.220', '2026-11-27 02:28:11', '2026-11-27 02:28:11'),
(80, 2, 'view', 'Colombia', 'Piedecuesta', '138.117.42.40', '2026-11-27 02:29:09', '2026-11-27 02:29:09'),
(81, 3, 'view', 'South Africa', 'Johannesburg', '169.0.155.227', '2026-11-27 02:29:17', '2026-11-27 02:29:17'),
(82, 1, 'view', 'Morocco', 'Casablanca', '41.251.87.171', '2026-11-27 02:29:25', '2026-11-27 02:29:25'),
(83, 6, 'view', 'Spain', 'Cadiz', '79.117.157.236', '2026-11-27 02:29:38', '2026-11-27 02:29:38'),
(84, 1, 'view', 'Mozambique', 'Nampula', '127.0.0.1', '2026-11-30 07:47:30', '2026-11-30 07:47:30'),
(85, 1, 'download', 'Mozambique', 'Nampula', '127.0.0.1', '2026-11-30 07:47:48', '2026-11-30 07:47:48'),
(86, 6, 'view', 'Canada', 'Montreal', '158.69.55.148', '2026-12-01 13:09:12', '2026-12-01 13:09:12'),
(87, 7, 'view', 'Canada', 'Montreal', '158.69.55.148', '2026-12-01 13:09:12', '2026-12-01 13:09:12'),
(88, 4, 'view', 'Canada', 'Montreal', '158.69.55.148', '2026-12-01 13:09:12', '2026-12-01 13:09:12'),
(89, 1, 'view', 'Canada', 'Montreal', '158.69.55.148', '2026-12-01 13:09:12', '2026-12-01 13:09:12'),
(90, 3, 'view', 'Canada', 'Montreal', '158.69.55.148', '2026-12-01 13:09:12', '2026-12-01 13:09:12'),
(91, 2, 'view', 'Canada', 'Montreal', '158.69.55.148', '2026-12-01 13:09:12', '2026-12-01 13:09:12'),
(92, 6, 'view', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:24:06', '2026-12-01 13:24:06'),
(93, 4, 'view', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:24:06', '2026-12-01 13:24:06'),
(94, 1, 'view', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:24:06', '2026-12-01 13:24:06'),
(95, 3, 'view', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:24:06', '2026-12-01 13:24:06'),
(96, 2, 'view', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:24:06', '2026-12-01 13:24:06'),
(97, 7, 'view', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:24:06', '2026-12-01 13:24:06'),
(98, 1, 'view', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:41', '2026-12-01 13:37:41'),
(99, 4, 'view', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:41', '2026-12-01 13:37:41'),
(100, 2, 'view', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:41', '2026-12-01 13:37:41'),
(101, 6, 'view', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:42', '2026-12-01 13:37:42'),
(102, 7, 'view', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:42', '2026-12-01 13:37:42'),
(103, 3, 'view', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:43', '2026-12-01 13:37:43'),
(104, 1, 'download', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:46', '2026-12-01 13:37:46'),
(105, 4, 'download', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:51', '2026-12-01 13:37:51'),
(106, 2, 'download', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:51', '2026-12-01 13:37:51'),
(107, 6, 'download', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:51', '2026-12-01 13:37:51'),
(108, 3, 'download', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:37:54', '2026-12-01 13:37:54'),
(109, 7, 'download', 'United States', 'Atlanta', '74.7.242.19', '2026-12-01 13:38:00', '2026-12-01 13:38:00'),
(110, 6, 'download', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:38:04', '2026-12-01 13:38:04'),
(111, 4, 'download', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:38:04', '2026-12-01 13:38:04'),
(112, 1, 'download', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:38:05', '2026-12-01 13:38:05'),
(113, 2, 'download', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:38:06', '2026-12-01 13:38:06'),
(114, 3, 'download', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:38:07', '2026-12-01 13:38:07'),
(115, 7, 'download', 'United States', 'Columbus', '216.73.216.176', '2026-12-01 13:38:08', '2026-12-01 13:38:08'),
(116, 1, 'view', 'Canada', 'Montreal', '158.69.117.45', '2026-12-01 14:21:21', '2026-12-01 14:21:21'),
(117, 2, 'view', 'Canada', 'Montreal', '158.69.117.45', '2026-12-01 14:21:21', '2026-12-01 14:21:21'),
(118, 4, 'view', 'Canada', 'Montreal', '158.69.117.45', '2026-12-01 14:21:21', '2026-12-01 14:21:21'),
(119, 7, 'view', 'Canada', 'Montreal', '158.69.117.45', '2026-12-01 14:21:21', '2026-12-01 14:21:21'),
(120, 6, 'view', 'Canada', 'Montreal', '158.69.117.45', '2026-12-01 14:21:21', '2026-12-01 14:21:21'),
(121, 3, 'view', 'Canada', 'Montreal', '158.69.117.45', '2026-12-01 14:21:22', '2026-12-01 14:21:22'),
(122, 4, 'view', 'United States', 'Boydton', '52.167.144.228', '2026-12-02 06:10:54', '2026-12-02 06:10:54'),
(123, 7, 'view', 'United States', 'Boydton', '52.167.144.228', '2026-12-02 06:10:55', '2026-12-02 06:10:55'),
(124, 1, 'view', 'United States', 'Boydton', '52.167.144.228', '2026-12-02 06:10:55', '2026-12-02 06:10:55'),
(125, 6, 'view', 'United States', 'Quincy', '207.46.13.107', '2026-12-02 06:10:59', '2026-12-02 06:10:59'),
(126, 2, 'view', 'United States', 'Quincy', '207.46.13.107', '2026-12-02 06:10:59', '2026-12-02 06:10:59'),
(127, 6, 'view', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:18:53', '2026-12-02 11:18:53'),
(128, 3, 'view', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:18:54', '2026-12-02 11:18:54'),
(129, 2, 'view', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:18:56', '2026-12-02 11:18:56'),
(130, 4, 'view', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:00', '2026-12-02 11:19:00'),
(131, 2, 'download', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:03', '2026-12-02 11:19:03'),
(132, 6, 'download', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:09', '2026-12-02 11:19:09'),
(133, 1, 'view', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:16', '2026-12-02 11:19:16'),
(134, 4, 'download', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:17', '2026-12-02 11:19:17'),
(135, 7, 'view', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:19', '2026-12-02 11:19:19'),
(136, 3, 'download', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:20', '2026-12-02 11:19:20'),
(137, 1, 'download', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:23', '2026-12-02 11:19:23'),
(138, 7, 'download', 'United States', 'Atlanta', '74.7.242.21', '2026-12-02 11:19:28', '2026-12-02 11:19:28'),
(139, 7, 'view', 'United States', 'Mountain View', '66.249.65.42', '2026-12-02 14:36:32', '2026-12-02 14:36:32'),
(140, 7, 'view', 'United States', 'Mountain View', '66.249.65.43', '2026-12-02 15:10:39', '2026-12-02 15:10:39'),
(141, 1, 'view', 'United States', 'Mountain View', '66.249.65.42', '2026-12-02 15:33:46', '2026-12-02 15:33:46'),
(142, 7, 'download', 'United States', 'Mountain View', '66.249.65.44', '2026-12-02 15:54:57', '2026-12-02 15:54:57'),
(143, 6, 'view', 'United States', 'Mountain View', '66.249.65.43', '2026-12-02 16:35:22', '2026-12-02 16:35:22'),
(144, 4, 'view', 'United States', 'Mountain View', '66.249.65.42', '2026-12-02 17:08:43', '2026-12-02 17:08:43'),
(145, 2, 'view', 'United States', 'Mountain View', '66.249.65.44', '2026-12-02 17:19:06', '2026-12-02 17:19:06'),
(146, 3, 'view', 'United States', 'Mountain View', '66.249.65.44', '2026-12-02 17:25:27', '2026-12-02 17:25:27'),
(147, 1, 'view', 'United States', 'Mountain View', '66.249.65.43', '2026-12-02 19:18:34', '2026-12-02 19:18:34'),
(148, 4, 'view', 'United States', 'Boydton', '52.167.144.204', '2026-12-02 23:15:25', '2026-12-02 23:15:25'),
(149, 2, 'view', 'United States', 'Boydton', '52.167.144.204', '2026-12-02 23:15:25', '2026-12-02 23:15:25'),
(150, 6, 'view', 'United States', 'Quincy', '157.55.39.58', '2026-12-03 00:00:00', '2026-12-03 00:00:00'),
(151, 1, 'view', 'United States', 'Quincy', '157.55.39.58', '2026-12-03 00:00:50', '2026-12-03 00:00:50'),
(152, 7, 'view', 'United States', 'Quincy', '207.46.13.7', '2026-12-03 00:18:56', '2026-12-03 00:18:56'),
(153, 4, 'download', 'United States', 'Mountain View', '66.249.65.43', '2026-12-03 00:35:33', '2026-12-03 00:35:33'),
(154, 1, 'view', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:50', '2026-12-03 11:41:50'),
(155, 4, 'view', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:50', '2026-12-03 11:41:50'),
(156, 2, 'view', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:51', '2026-12-03 11:41:51'),
(157, 6, 'view', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:51', '2026-12-03 11:41:51'),
(158, 7, 'view', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:52', '2026-12-03 11:41:52'),
(159, 3, 'view', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:52', '2026-12-03 11:41:52'),
(160, 4, 'download', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:56', '2026-12-03 11:41:56'),
(161, 2, 'download', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:57', '2026-12-03 11:41:57'),
(162, 6, 'download', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:41:57', '2026-12-03 11:41:57'),
(163, 1, 'download', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:42:01', '2026-12-03 11:42:01'),
(164, 3, 'download', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:42:04', '2026-12-03 11:42:04'),
(165, 7, 'download', 'United States', 'Atlanta', '74.7.227.147', '2026-12-03 11:42:05', '2026-12-03 11:42:05'),
(166, 3, 'view', 'United States', 'Quincy', '157.55.39.16', '2026-12-03 11:48:12', '2026-12-03 11:48:12'),
(167, 6, 'view', 'United States', 'Boydton', '52.167.144.197', '2026-12-03 11:48:16', '2026-12-03 11:48:16'),
(168, 2, 'view', 'United States', 'Boydton', '52.167.144.197', '2026-12-03 11:48:16', '2026-12-03 11:48:16'),
(169, 1, 'view', 'United States', 'Quincy', '157.55.39.16', '2026-12-03 11:48:51', '2026-12-03 11:48:51'),
(170, 7, 'view', 'United States', 'Quincy', '157.55.39.52', '2026-12-03 11:52:32', '2026-12-03 11:52:32'),
(171, 4, 'download', 'United States', 'Quincy', '157.55.39.53', '2026-12-03 12:18:35', '2026-12-03 12:18:35'),
(172, 4, 'view', 'United States', 'Quincy', '157.55.39.56', '2026-12-03 12:28:54', '2026-12-03 12:28:54'),
(173, 2, 'download', 'United States', 'Boydton', '40.77.167.241', '2026-12-03 13:22:23', '2026-12-03 13:22:23'),
(174, 4, 'view', 'France', 'Roubaix', '79.137.67.90', '2026-12-03 20:45:46', '2026-12-03 20:45:46'),
(175, 2, 'view', 'France', 'Roubaix', '79.137.67.90', '2026-12-03 20:45:49', '2026-12-03 20:45:49'),
(176, 3, 'view', 'France', 'Roubaix', '79.137.67.90', '2026-12-03 20:45:53', '2026-12-03 20:45:53'),
(177, 6, 'view', 'France', 'Roubaix', '79.137.67.90', '2026-12-03 20:45:57', '2026-12-03 20:45:57'),
(178, 1, 'view', 'France', 'Roubaix', '79.137.67.90', '2026-12-03 20:46:00', '2026-12-03 20:46:00'),
(179, 7, 'view', 'France', 'Roubaix', '79.137.67.90', '2026-12-03 20:46:03', '2026-12-03 20:46:03'),
(180, 1, 'download', 'United States', 'Mountain View', '66.249.65.44', '2026-12-03 22:13:47', '2026-12-03 22:13:47'),
(181, 2, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.189', '2026-12-04 05:43:23', '2026-12-04 05:43:23'),
(182, 6, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.189', '2026-12-04 05:43:34', '2026-12-04 05:43:34'),
(183, 1, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.189', '2026-12-04 05:43:35', '2026-12-04 05:43:35'),
(184, 2, 'download', 'Desconhecido', 'Desconhecido', '52.167.144.161', '2026-12-04 05:44:11', '2026-12-04 05:44:11'),
(185, 6, 'download', 'Desconhecido', 'Desconhecido', '52.167.144.161', '2026-12-04 05:44:24', '2026-12-04 05:44:24'),
(186, 4, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.212', '2026-12-04 05:56:43', '2026-12-04 05:56:43'),
(187, 4, 'download', 'Desconhecido', 'Desconhecido', '40.77.167.68', '2026-12-04 05:57:24', '2026-12-04 05:57:24'),
(188, 3, 'view', 'United States', 'Mountain View', '66.249.65.42', '2026-12-04 09:56:14', '2026-12-04 09:56:14'),
(189, 1, 'download', 'United States', 'Mountain View', '66.249.65.42', '2026-12-04 10:43:48', '2026-12-04 10:43:48'),
(190, 7, 'view', 'United States', 'Atlanta', '74.7.243.62', '2026-12-04 12:47:55', '2026-12-04 12:47:55'),
(191, 6, 'view', 'United States', 'Atlanta', '74.7.229.92', '2026-12-04 12:48:03', '2026-12-04 12:48:03'),
(192, 1, 'view', 'United States', 'Quincy', '157.55.39.61', '2026-12-04 13:00:29', '2026-12-04 13:00:29'),
(193, 6, 'view', 'United States', 'Quincy', '157.55.39.61', '2026-12-04 13:00:30', '2026-12-04 13:00:30'),
(194, 4, 'view', 'United States', 'Quincy', '157.55.39.61', '2026-12-04 13:01:17', '2026-12-04 13:01:17'),
(195, 2, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.161', '2026-12-04 13:33:40', '2026-12-04 13:33:40'),
(196, 1, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.161', '2026-12-04 13:33:41', '2026-12-04 13:33:41'),
(197, 6, 'view', 'United States', 'Boydton', '52.167.144.139', '2026-12-04 13:33:46', '2026-12-04 13:33:46'),
(198, 4, 'view', 'United States', 'Boydton', '40.77.167.11', '2026-12-04 13:33:53', '2026-12-04 13:33:53'),
(199, 7, 'view', 'Desconhecido', 'Desconhecido', '52.167.144.161', '2026-12-04 13:33:58', '2026-12-04 13:33:58'),
(200, 2, 'view', 'United States', 'Boydton', '40.77.167.44', '2026-12-04 14:12:46', '2026-12-04 14:12:46'),
(201, 1, 'view', 'United States', 'Des Moines', '20.15.133.175', '2026-12-04 14:13:15', '2026-12-04 14:13:15'),
(202, 2, 'download', 'United States', 'Boydton', '52.167.144.172', '2026-12-04 14:25:34', '2026-12-04 14:25:34'),
(203, 1, 'view', 'United States', 'Boydton', '40.77.167.52', '2026-12-04 14:34:03', '2026-12-04 14:34:03'),
(204, 4, 'view', 'United States', 'Boydton', '52.167.144.180', '2026-12-04 15:19:24', '2026-12-04 15:19:24'),
(205, 2, 'view', 'United States', 'Boydton', '40.77.167.224', '2026-12-04 15:19:49', '2026-12-04 15:19:49'),
(206, 4, 'download', 'United States', 'Boydton', '52.167.144.185', '2026-12-04 15:20:06', '2026-12-04 15:20:06'),
(207, 7, 'view', 'United States', 'Boydton', '52.167.144.185', '2026-12-04 15:22:05', '2026-12-04 15:22:05'),
(208, 1, 'view', 'United States', 'Atlanta', '74.7.228.248', '2026-12-04 15:25:38', '2026-12-04 15:25:38'),
(209, 7, 'download', 'United States', 'Boydton', '52.167.144.163', '2026-12-04 15:26:21', '2026-12-04 15:26:21'),
(210, 4, 'view', 'Norway', 'Straume', '88.88.184.158', '2026-12-04 16:04:55', '2026-12-04 16:04:55'),
(211, 2, 'view', 'Norway', 'Straume', '88.88.184.158', '2026-12-04 16:04:59', '2026-12-04 16:04:59'),
(212, 3, 'view', 'Norway', 'Straume', '88.88.184.158', '2026-12-04 16:05:01', '2026-12-04 16:05:01'),
(213, 6, 'view', 'Norway', 'Straume', '88.88.184.158', '2026-12-04 16:05:02', '2026-12-04 16:05:02'),
(214, 1, 'view', 'Norway', 'Straume', '88.88.184.158', '2026-12-04 16:05:10', '2026-12-04 16:05:10'),
(215, 7, 'view', 'Norway', 'Straume', '88.88.184.158', '2026-12-04 16:05:11', '2026-12-04 16:05:11'),
(216, 6, 'view', 'United States', 'Chicago', '66.80.45.82', '2026-12-04 16:30:27', '2026-12-04 16:30:27'),
(217, 3, 'view', 'United States', 'Boydton', '52.167.144.166', '2026-12-04 17:48:10', '2026-12-04 17:48:10'),
(218, 7, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-04 17:49:34', '2026-12-04 17:49:34'),
(219, 2, 'download', 'Norway', 'Bergen', '81.167.26.57', '2026-12-04 17:52:00', '2026-12-04 17:52:00'),
(220, 4, 'download', 'Norway', 'Bergen', '81.167.26.57', '2026-12-04 17:52:10', '2026-12-04 17:52:10'),
(221, 3, 'download', 'Norway', 'Bergen', '81.167.26.57', '2026-12-04 17:52:19', '2026-12-04 17:52:19'),
(222, 1, 'download', 'Norway', 'Bergen', '81.167.26.57', '2026-12-04 17:52:28', '2026-12-04 17:52:28'),
(223, 6, 'download', 'Norway', 'Bergen', '81.167.26.57', '2026-12-04 17:52:35', '2026-12-04 17:52:35'),
(224, 7, 'download', 'Norway', 'Bergen', '81.167.26.57', '2026-12-04 17:52:43', '2026-12-04 17:52:43'),
(225, 1, 'view', 'United States', 'Mountain View', '66.249.73.69', '2026-12-04 17:53:13', '2026-12-04 17:53:13'),
(226, 6, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-04 17:56:53', '2026-12-04 17:56:53'),
(227, 4, 'view', 'United States', 'Mountain View', '66.249.73.68', '2026-12-04 18:00:34', '2026-12-04 18:00:34'),
(228, 2, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-04 18:04:13', '2026-12-04 18:04:13'),
(229, 6, 'view', 'United States', 'Mountain View', '66.249.65.44', '2026-12-04 18:07:54', '2026-12-04 18:07:54'),
(230, 6, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-04 18:35:46', '2026-12-04 18:35:46'),
(231, 7, 'download', 'United States', 'Mountain View', '66.249.73.70', '2026-12-04 18:42:48', '2026-12-04 18:42:48'),
(232, 3, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-04 18:50:25', '2026-12-04 18:50:25'),
(233, 4, 'view', 'United States', 'Atlanta', '74.7.243.62', '2026-12-04 18:51:22', '2026-12-04 18:51:22'),
(234, 2, 'download', 'United States', 'Mountain View', '66.249.73.68', '2026-12-04 19:22:21', '2026-12-04 19:22:21'),
(235, 4, 'download', 'United States', 'Mountain View', '66.249.73.68', '2026-12-04 19:35:34', '2026-12-04 19:35:34'),
(236, 1, 'download', 'United States', 'Mountain View', '66.249.73.68', '2026-12-04 19:48:51', '2026-12-04 19:48:51'),
(237, 3, 'view', 'United States', 'Boydton', '40.77.167.25', '2026-12-04 19:51:16', '2026-12-04 19:51:16'),
(238, 6, 'view', 'United States', 'Boydton', '40.77.167.254', '2026-12-04 19:55:25', '2026-12-04 19:55:25'),
(239, 3, 'view', 'United States', 'Atlanta', '74.7.228.246', '2026-12-04 20:34:13', '2026-12-04 20:34:13'),
(240, 7, 'view', 'France', 'Lauterbourg', '178.18.254.158', '2026-12-04 20:52:28', '2026-12-04 20:52:28'),
(241, 6, 'view', 'France', 'Lauterbourg', '80.241.210.62', '2026-12-04 20:52:28', '2026-12-04 20:52:28'),
(242, 1, 'view', 'France', 'Lauterbourg', '178.18.254.158', '2026-12-04 20:52:28', '2026-12-04 20:52:28'),
(243, 3, 'view', 'France', 'Lauterbourg', '80.241.210.62', '2026-12-04 20:52:29', '2026-12-04 20:52:29'),
(244, 2, 'view', 'France', 'Lauterbourg', '212.47.68.115', '2026-12-04 20:52:29', '2026-12-04 20:52:29'),
(245, 4, 'view', 'France', 'Lauterbourg', '212.47.74.127', '2026-12-04 20:52:29', '2026-12-04 20:52:29'),
(246, 7, 'download', 'France', 'Lauterbourg', '178.18.254.158', '2026-12-04 20:52:30', '2026-12-04 20:52:30'),
(247, 6, 'download', 'France', 'Lauterbourg', '80.241.210.62', '2026-12-04 20:52:31', '2026-12-04 20:52:31'),
(248, 1, 'download', 'France', 'Lauterbourg', '212.47.74.127', '2026-12-04 20:52:32', '2026-12-04 20:52:32'),
(249, 3, 'download', 'France', 'Lauterbourg', '212.47.68.115', '2026-12-04 20:52:32', '2026-12-04 20:52:32'),
(250, 2, 'download', 'France', 'Lauterbourg', '178.18.254.158', '2026-12-04 20:52:33', '2026-12-04 20:52:33'),
(251, 4, 'download', 'France', 'Lauterbourg', '178.18.254.158', '2026-12-04 20:52:34', '2026-12-04 20:52:34'),
(252, 2, 'download', 'United States', 'Boydton', '52.167.144.163', '2026-12-04 23:24:24', '2026-12-04 23:24:24'),
(253, 7, 'view', 'United States', 'Boydton', '52.167.144.205', '2026-12-04 23:47:28', '2026-12-04 23:47:28'),
(254, 4, 'download', 'United States', 'Boydton', '40.77.167.18', '2026-12-04 23:59:04', '2026-12-04 23:59:04'),
(255, 6, 'view', 'United States', 'Boydton', '52.167.144.142', '2026-12-05 00:15:30', '2026-12-05 00:15:30'),
(256, 7, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-05 02:35:04', '2026-12-05 02:35:04'),
(257, 3, 'view', 'United States', 'Mountain View', '66.249.73.69', '2026-12-05 02:42:52', '2026-12-05 02:42:52'),
(258, 1, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-05 03:25:30', '2026-12-05 03:25:30'),
(259, 1, 'download', 'United States', 'Mountain View', '66.249.73.70', '2026-12-05 03:45:53', '2026-12-05 03:45:53'),
(260, 6, 'view', 'United States', 'Mountain View', '66.249.73.69', '2026-12-05 04:35:04', '2026-12-05 04:35:04'),
(261, 2, 'view', 'United States', 'Mountain View', '66.249.73.68', '2026-12-05 04:35:05', '2026-12-05 04:35:05'),
(262, 4, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-05 04:51:33', '2026-12-05 04:51:33'),
(263, 3, 'view', 'United States', 'Mountain View', '66.249.73.70', '2026-12-05 05:09:03', '2026-12-05 05:09:03'),
(264, 6, 'view', 'United States', 'Atlanta', '74.7.228.246', '2026-12-05 05:50:53', '2026-12-05 05:50:53'),
(265, 3, 'view', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:48', '2026-12-05 08:26:48'),
(266, 4, 'view', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:50', '2026-12-05 08:26:50'),
(267, 6, 'view', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:50', '2026-12-05 08:26:50'),
(268, 2, 'view', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:54', '2026-12-05 08:26:54'),
(269, 3, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:55', '2026-12-05 08:26:55'),
(270, 4, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:56', '2026-12-05 08:26:56'),
(271, 6, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:57', '2026-12-05 08:26:57'),
(272, 2, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:59', '2026-12-05 08:26:59'),
(273, 6, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:26:59', '2026-12-05 08:26:59'),
(274, 1, 'view', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:27:01', '2026-12-05 08:27:01'),
(275, 1, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:27:09', '2026-12-05 08:27:09'),
(276, 7, 'view', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:27:16', '2026-12-05 08:27:16'),
(277, 7, 'download', 'Singapore', 'Singapore', '116.87.109.133', '2026-12-05 08:27:19', '2026-12-05 08:27:19'),
(278, 3, 'view', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:37', '2026-12-05 09:15:37'),
(279, 4, 'view', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:39', '2026-12-05 09:15:39'),
(280, 6, 'view', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:40', '2026-12-05 09:15:40'),
(281, 2, 'view', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:43', '2026-12-05 09:15:43'),
(282, 3, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:44', '2026-12-05 09:15:44'),
(283, 4, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:45', '2026-12-05 09:15:45'),
(284, 6, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:46', '2026-12-05 09:15:46'),
(285, 2, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:49', '2026-12-05 09:15:49'),
(286, 6, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:50', '2026-12-05 09:15:50'),
(287, 1, 'view', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:15:53', '2026-12-05 09:15:53'),
(288, 1, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:16:00', '2026-12-05 09:16:00'),
(289, 7, 'view', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:16:06', '2026-12-05 09:16:06'),
(290, 7, 'download', 'Singapore', 'Singapore', '57.155.85.16', '2026-12-05 09:16:09', '2026-12-05 09:16:09'),
(291, 7, 'view', 'United States', 'Atlanta', '74.7.228.246', '2026-12-05 09:58:01', '2026-12-05 09:58:01'),
(292, 4, 'download', 'United States', 'Boydton', '52.167.144.238', '2026-12-05 12:01:47', '2026-12-05 12:01:47'),
(293, 6, 'download', 'United States', 'Mountain View', '66.249.65.43', '2026-12-05 12:34:54', '2026-12-05 12:34:54'),
(294, 3, 'view', 'United States', 'Washington', '185.191.171.4', '2026-12-05 13:27:25', '2026-12-05 13:27:25'),
(295, 1, 'view', 'United States', 'Ashburn', '85.208.96.212', '2026-12-05 13:29:34', '2026-12-05 13:29:34'),
(296, 3, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-05 13:45:20', '2026-12-05 13:45:20'),
(297, 2, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-05 14:18:30', '2026-12-05 14:18:30'),
(298, 7, 'view', 'United States', 'Washington', '185.191.171.5', '2026-12-05 14:26:35', '2026-12-05 14:26:35'),
(299, 4, 'view', 'United States', 'Washington', '185.191.171.10', '2026-12-05 14:43:04', '2026-12-05 14:43:04'),
(300, 3, 'view', 'United States', 'Washington', '185.191.171.10', '2026-12-05 14:44:12', '2026-12-05 14:44:12'),
(301, 7, 'view', 'United States', 'Washington', '185.191.171.4', '2026-12-05 14:58:10', '2026-12-05 14:58:10'),
(302, 6, 'view', 'United States', 'Ashburn', '85.208.96.196', '2026-12-05 14:58:18', '2026-12-05 14:58:18'),
(303, 3, 'view', 'United States', 'Washington', '185.191.171.17', '2026-12-05 15:38:07', '2026-12-05 15:38:07'),
(304, 6, 'view', 'United States', 'Ashburn', '85.208.96.193', '2026-12-05 15:49:52', '2026-12-05 15:49:52'),
(305, 1, 'view', 'United States', 'Atlanta', '74.7.243.35', '2026-12-05 16:11:21', '2026-12-05 16:11:21'),
(306, 4, 'view', 'United States', 'Ashburn', '85.208.96.202', '2026-12-05 16:15:05', '2026-12-05 16:15:05'),
(307, 2, 'view', 'United States', 'Washington', '185.191.171.6', '2026-12-05 16:16:41', '2026-12-05 16:16:41'),
(308, 4, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-05 16:24:48', '2026-12-05 16:24:48'),
(309, 2, 'view', 'United States', 'Ashburn', '85.208.96.202', '2026-12-05 16:34:02', '2026-12-05 16:34:02'),
(310, 4, 'view', 'United States', 'Ashburn', '85.208.96.208', '2026-12-05 16:35:46', '2026-12-05 16:35:46'),
(311, 6, 'view', 'United States', 'Washington', '185.191.171.4', '2026-12-05 16:44:34', '2026-12-05 16:44:34'),
(312, 3, 'view', 'United States', 'Ashburn', '85.208.96.198', '2026-12-05 17:07:13', '2026-12-05 17:07:13'),
(313, 4, 'view', 'United States', 'Mountain View', '66.249.65.44', '2026-12-05 17:14:51', '2026-12-05 17:14:51'),
(314, 6, 'view', 'United States', 'Washington', '185.191.171.3', '2026-12-05 17:19:00', '2026-12-05 17:19:00'),
(315, 1, 'view', 'United States', 'Ashburn', '85.208.96.197', '2026-12-05 17:28:07', '2026-12-05 17:28:07'),
(316, 7, 'download', 'United States', 'Mountain View', '66.249.65.43', '2026-12-05 17:37:49', '2026-12-05 17:37:49'),
(317, 3, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-05 18:17:34', '2026-12-05 18:17:34'),
(318, 7, 'view', 'United States', 'Washington', '185.191.171.14', '2026-12-05 18:40:30', '2026-12-05 18:40:30'),
(319, 4, 'download', 'United States', 'Boydton', '52.167.144.210', '2026-12-05 19:00:33', '2026-12-05 19:00:33'),
(320, 2, 'view', 'United States', 'Washington', '185.191.171.18', '2026-12-05 19:11:15', '2026-12-05 19:11:15'),
(321, 4, 'view', 'United States', 'Boydton', '40.77.167.37', '2026-12-05 19:31:12', '2026-12-05 19:31:12'),
(322, 4, 'view', 'United States', 'Boydton', '52.167.144.161', '2026-12-05 19:34:02', '2026-12-05 19:34:02'),
(323, 1, 'view', 'United States', 'Washington', '185.191.171.3', '2026-12-05 19:47:43', '2026-12-05 19:47:43'),
(324, 2, 'view', 'United States', 'Boydton', '40.77.167.8', '2026-12-05 19:54:31', '2026-12-05 19:54:31'),
(325, 1, 'view', 'United States', 'Boydton', '40.77.167.8', '2026-12-05 19:54:32', '2026-12-05 19:54:32'),
(326, 4, 'download', 'United States', 'Boydton', '40.77.167.8', '2026-12-05 19:54:32', '2026-12-05 19:54:32'),
(327, 2, 'download', 'United States', 'Boydton', '40.77.167.8', '2026-12-05 19:54:33', '2026-12-05 19:54:33'),
(328, 1, 'view', 'United States', 'Ashburn', '85.208.96.197', '2026-12-05 19:54:58', '2026-12-05 19:54:58'),
(329, 7, 'view', 'United States', 'Washington', '185.191.171.5', '2026-12-05 20:08:40', '2026-12-05 20:08:40'),
(330, 1, 'view', 'United States', 'Ashburn', '85.208.96.196', '2026-12-05 20:25:08', '2026-12-05 20:25:08'),
(331, 2, 'view', 'United States', 'Ashburn', '85.208.96.204', '2026-12-05 21:11:47', '2026-12-05 21:11:47'),
(332, 7, 'view', 'United States', 'Ashburn', '85.208.96.198', '2026-12-05 21:15:55', '2026-12-05 21:15:55'),
(333, 3, 'view', 'United States', 'Ashburn', '85.208.96.193', '2026-12-05 21:27:07', '2026-12-05 21:27:07'),
(334, 1, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-05 22:18:28', '2026-12-05 22:18:28'),
(335, 4, 'view', 'United States', 'Washington', '185.191.171.10', '2026-12-05 22:21:56', '2026-12-05 22:21:56'),
(336, 6, 'view', 'Desconhecido', 'Desconhecido', '185.191.171.19', '2026-12-05 22:33:11', '2026-12-05 22:33:11'),
(337, 6, 'view', 'United States', 'Washington', '185.191.171.18', '2026-12-05 22:33:31', '2026-12-05 22:33:31'),
(338, 1, 'view', 'Desconhecido', 'Desconhecido', '40.77.167.55', '2026-12-05 22:34:52', '2026-12-05 22:34:52'),
(339, 2, 'view', 'Desconhecido', 'Desconhecido', '85.208.96.205', '2026-12-05 22:36:58', '2026-12-05 22:36:58'),
(340, 4, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-05 22:52:25', '2026-12-05 22:52:25'),
(341, 2, 'view', 'Desconhecido', 'Desconhecido', '185.191.171.15', '2026-12-05 22:56:09', '2026-12-05 22:56:09'),
(342, 1, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-05 22:56:28', '2026-12-05 22:56:28'),
(343, 2, 'view', 'United States', 'Washington', '185.191.171.6', '2026-12-05 22:56:30', '2026-12-05 22:56:30'),
(344, 4, 'view', 'Desconhecido', 'Desconhecido', '185.191.171.2', '2026-12-05 22:57:24', '2026-12-05 22:57:24'),
(345, 1, 'download', 'United States', 'Mountain View', '66.249.65.43', '2026-12-05 23:00:34', '2026-12-05 23:00:34'),
(346, 3, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-05 23:04:46', '2026-12-05 23:04:46'),
(347, 7, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-05 23:09:10', '2026-12-05 23:09:10'),
(348, 2, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.192', '2026-12-05 23:13:36', '2026-12-05 23:13:36'),
(349, 6, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-05 23:18:01', '2026-12-05 23:18:01'),
(350, 2, 'view', 'Desconhecido', 'Desconhecido', '40.77.167.157', '2026-12-05 23:22:43', '2026-12-05 23:22:43'),
(351, 3, 'view', 'Desconhecido', 'Desconhecido', '66.249.73.70', '2026-12-05 23:41:00', '2026-12-05 23:41:00'),
(352, 6, 'view', 'United States', 'Ashburn', '85.208.96.212', '2026-12-06 00:01:14', '2026-12-06 00:01:14'),
(353, 1, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 00:48:21', '2026-12-06 00:48:21'),
(354, 7, 'download', 'Desconhecido', 'Desconhecido', '66.249.73.68', '2026-12-06 00:49:25', '2026-12-06 00:49:25'),
(355, 3, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.192', '2026-12-06 00:51:29', '2026-12-06 00:51:29'),
(356, 6, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.192', '2026-12-06 00:57:23', '2026-12-06 00:57:23'),
(357, 7, 'view', 'Desconhecido', 'Desconhecido', '185.191.171.11', '2026-12-06 00:58:07', '2026-12-06 00:58:07'),
(358, 2, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 01:00:17', '2026-12-06 01:00:17'),
(359, 4, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 01:03:15', '2026-12-06 01:03:15'),
(360, 6, 'view', 'United States', 'Washington', '185.191.171.3', '2026-12-06 01:04:35', '2026-12-06 01:04:35'),
(361, 7, 'view', 'Desconhecido', 'Desconhecido', '66.249.74.192', '2026-12-06 01:06:17', '2026-12-06 01:06:17'),
(362, 7, 'view', 'United States', 'Ashburn', '85.208.96.198', '2026-12-06 01:07:07', '2026-12-06 01:07:07'),
(363, 7, 'view', 'Desconhecido', 'Desconhecido', '185.191.171.9', '2026-12-06 01:20:14', '2026-12-06 01:20:14'),
(364, 4, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-06 01:24:02', '2026-12-06 01:24:02'),
(365, 7, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-06 01:27:09', '2026-12-06 01:27:09'),
(366, 4, 'view', 'Desconhecido', 'Desconhecido', '85.208.96.210', '2026-12-06 01:38:37', '2026-12-06 01:38:37'),
(367, 3, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-06 01:39:05', '2026-12-06 01:39:05'),
(368, 1, 'view', 'Desconhecido', 'Desconhecido', '85.208.96.194', '2026-12-06 02:01:36', '2026-12-06 02:01:36'),
(369, 1, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 02:05:18', '2026-12-06 02:05:18'),
(370, 2, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 02:05:22', '2026-12-06 02:05:22'),
(371, 3, 'view', 'United States', 'Washington', '185.191.171.17', '2026-12-06 02:05:40', '2026-12-06 02:05:40'),
(372, 1, 'view', 'Desconhecido', 'Desconhecido', '85.208.96.206', '2026-12-06 02:38:40', '2026-12-06 02:38:40'),
(373, 3, 'download', 'Desconhecido', 'Desconhecido', '66.249.73.70', '2026-12-06 03:03:47', '2026-12-06 03:03:47'),
(374, 4, 'download', 'Desconhecido', 'Desconhecido', '66.249.73.70', '2026-12-06 03:12:52', '2026-12-06 03:12:52'),
(375, 2, 'download', 'Desconhecido', 'Desconhecido', '66.249.73.70', '2026-12-06 03:17:24', '2026-12-06 03:17:24'),
(376, 1, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.192', '2026-12-06 04:12:02', '2026-12-06 04:12:02'),
(377, 1, 'view', 'United States', 'Boydton', '40.77.167.72', '2026-12-06 16:38:32', '2026-12-06 16:38:32'),
(378, 2, 'view', 'United States', 'Quincy', '207.46.13.107', '2026-12-06 16:38:38', '2026-12-06 16:38:38'),
(379, 4, 'view', 'United States', 'Quincy', '207.46.13.107', '2026-12-06 16:38:38', '2026-12-06 16:38:38'),
(380, 6, 'view', 'United States', 'Quincy', '207.46.13.107', '2026-12-06 16:38:38', '2026-12-06 16:38:38'),
(381, 4, 'view', 'United States', 'Quincy', '207.46.13.14', '2026-12-06 16:38:49', '2026-12-06 16:38:49'),
(382, 2, 'view', 'United States', 'Quincy', '207.46.13.14', '2026-12-06 16:38:50', '2026-12-06 16:38:50'),
(383, 2, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 19:13:02', '2026-12-06 19:13:02'),
(384, 4, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-06 19:50:34', '2026-12-06 19:50:34'),
(385, 6, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 20:13:01', '2026-12-06 20:13:01'),
(386, 7, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.198', '2026-12-06 20:28:01', '2026-12-06 20:28:01'),
(387, 3, 'download', 'Desconhecido', 'Desconhecido', '66.249.74.197', '2026-12-06 20:58:51', '2026-12-06 20:58:51'),
(388, 1, 'view', 'United States', 'Mountain View', '66.249.65.43', '2026-12-06 22:41:27', '2026-12-06 22:41:27'),
(389, 7, 'view', 'United States', 'Boydton', '52.167.144.173', '2026-12-06 22:47:33', '2026-12-06 22:47:33'),
(390, 2, 'view', 'United States', 'Quincy', '157.55.39.201', '2026-12-07 05:22:52', '2026-12-07 05:22:52'),
(391, 4, 'view', 'United States', 'Quincy', '207.46.13.36', '2026-12-07 06:53:35', '2026-12-07 06:53:35'),
(392, 1, 'view', 'United States', 'Quincy', '157.55.39.192', '2026-12-07 07:23:42', '2026-12-07 07:23:42'),
(393, 2, 'view', 'United States', 'Mountain View', '66.249.65.42', '2026-12-07 18:27:39', '2026-12-07 18:27:39'),
(394, 6, 'download', 'United States', 'Ashburn', '85.208.96.207', '2026-12-07 22:28:26', '2026-12-07 22:28:26'),
(395, 2, 'download', 'United States', 'Ashburn', '85.208.96.201', '2026-12-07 22:39:34', '2026-12-07 22:39:34'),
(396, 4, 'download', 'United States', 'Washington', '185.191.171.3', '2026-12-07 23:05:48', '2026-12-07 23:05:48'),
(397, 7, 'view', 'United States', 'Ashburn', '85.208.96.206', '2026-12-07 23:20:58', '2026-12-07 23:20:58'),
(398, 1, 'download', 'United States', 'Ashburn', '85.208.96.199', '2026-12-07 23:50:09', '2026-12-07 23:50:09'),
(399, 1, 'view', 'United States', 'Washington', '185.191.171.5', '2026-12-07 23:57:09', '2026-12-07 23:57:09'),
(400, 3, 'download', 'United States', 'Ashburn', '85.208.96.193', '2026-12-08 00:00:51', '2026-12-08 00:00:51'),
(401, 3, 'download', 'United States', 'Washington', '185.191.171.18', '2026-12-08 00:04:36', '2026-12-08 00:04:36'),
(402, 2, 'view', 'United States', 'Ashburn', '85.208.96.196', '2026-12-08 00:29:22', '2026-12-08 00:29:22'),
(403, 4, 'download', 'United States', 'Ashburn', '85.208.96.200', '2026-12-08 00:30:52', '2026-12-08 00:30:52'),
(404, 3, 'view', 'United States', 'Washington', '185.191.171.13', '2026-12-08 00:36:56', '2026-12-08 00:36:56'),
(405, 1, 'view', 'United States', 'Washington', '185.191.171.9', '2026-12-08 00:45:01', '2026-12-08 00:45:01'),
(406, 4, 'download', 'United States', 'Washington', '185.191.171.11', '2026-12-08 01:08:09', '2026-12-08 01:08:09'),
(407, 6, 'view', 'United States', 'Washington', '185.191.171.12', '2026-12-08 01:13:13', '2026-12-08 01:13:13'),
(408, 4, 'view', 'United States', 'Mountain View', '66.249.65.42', '2026-12-08 01:15:04', '2026-12-08 01:15:04'),
(409, 3, 'download', 'United States', 'Ashburn', '85.208.96.207', '2026-12-08 01:27:14', '2026-12-08 01:27:14'),
(410, 3, 'view', 'United States', 'Ashburn', '85.208.96.195', '2026-12-08 01:42:42', '2026-12-08 01:42:42'),
(411, 2, 'view', 'United States', 'Washington', '185.191.171.13', '2026-12-08 01:42:48', '2026-12-08 01:42:48'),
(412, 1, 'view', 'United States', 'Ashburn', '85.208.96.208', '2026-12-08 01:44:01', '2026-12-08 01:44:01'),
(413, 3, 'view', 'United States', 'Ashburn', '85.208.96.207', '2026-12-08 01:45:27', '2026-12-08 01:45:27'),
(414, 6, 'view', 'United States', 'Washington', '185.191.171.16', '2026-12-08 01:58:01', '2026-12-08 01:58:01'),
(415, 3, 'download', 'United States', 'Ashburn', '85.208.96.204', '2026-12-08 01:59:46', '2026-12-08 01:59:46'),
(416, 6, 'download', 'United States', 'Ashburn', '85.208.96.202', '2026-12-08 02:07:19', '2026-12-08 02:07:19'),
(417, 1, 'view', 'United States', 'Ashburn', '85.208.96.193', '2026-12-08 02:08:53', '2026-12-08 02:08:53'),
(418, 6, 'download', 'United States', 'Ashburn', '85.208.96.194', '2026-12-08 02:11:09', '2026-12-08 02:11:09'),
(419, 7, 'download', 'United States', 'Ashburn', '85.208.96.196', '2026-12-08 02:13:46', '2026-12-08 02:13:46'),
(420, 2, 'view', 'United States', 'Washington', '185.191.171.8', '2026-12-08 02:15:14', '2026-12-08 02:15:14'),
(421, 2, 'download', 'United States', 'Washington', '185.191.171.7', '2026-12-08 02:15:41', '2026-12-08 02:15:41'),
(422, 4, 'download', 'United States', 'Washington', '185.191.171.13', '2026-12-08 02:31:30', '2026-12-08 02:31:30'),
(423, 4, 'view', 'United States', 'Ashburn', '85.208.96.206', '2026-12-08 02:34:21', '2026-12-08 02:34:21'),
(424, 4, 'view', 'United States', 'Quincy', '207.46.13.14', '2026-12-08 02:43:26', '2026-12-08 02:43:26'),
(425, 3, 'download', 'United States', 'Ashburn', '85.208.96.200', '2026-12-08 02:46:26', '2026-12-08 02:46:26'),
(426, 3, 'view', 'United States', 'Washington', '185.191.171.2', '2026-12-08 02:51:30', '2026-12-08 02:51:30'),
(427, 3, 'download', 'United States', 'Washington', '185.191.171.3', '2026-12-08 02:57:31', '2026-12-08 02:57:31'),
(428, 4, 'view', 'United States', 'Ashburn', '85.208.96.211', '2026-12-08 02:58:14', '2026-12-08 02:58:14'),
(429, 2, 'view', 'Pakistan', 'Fatehjang', '103.147.87.27', '2026-12-08 03:06:24', '2026-12-08 03:06:24'),
(430, 6, 'view', 'United States', 'Washington', '185.191.171.16', '2026-12-08 03:09:12', '2026-12-08 03:09:12'),
(431, 3, 'download', 'United States', 'Washington', '185.191.171.1', '2026-12-08 03:11:20', '2026-12-08 03:11:20'),
(432, 2, 'view', 'United States', 'Ashburn', '85.208.96.198', '2026-12-08 03:11:47', '2026-12-08 03:11:47'),
(433, 1, 'download', 'United States', 'Washington', '185.191.171.8', '2026-12-08 03:25:20', '2026-12-08 03:25:20'),
(434, 3, 'download', 'United States', 'Ashburn', '85.208.96.208', '2026-12-08 03:36:33', '2026-12-08 03:36:33'),
(435, 6, 'view', 'United States', 'Ashburn', '85.208.96.194', '2026-12-08 03:41:56', '2026-12-08 03:41:56'),
(436, 2, 'view', 'United States', 'Ashburn', '85.208.96.197', '2026-12-08 03:43:57', '2026-12-08 03:43:57'),
(437, 4, 'view', 'United States', 'Ashburn', '85.208.96.202', '2026-12-08 03:46:17', '2026-12-08 03:46:17'),
(438, 4, 'view', 'United States', 'Washington', '185.191.171.8', '2026-12-08 03:47:46', '2026-12-08 03:47:46'),
(439, 2, 'download', 'United States', 'Ashburn', '85.208.96.196', '2026-12-08 03:55:23', '2026-12-08 03:55:23'),
(440, 7, 'view', 'United States', 'Ashburn', '85.208.96.203', '2026-12-08 03:59:31', '2026-12-08 03:59:31'),
(441, 4, 'view', 'United States', 'Ashburn', '85.208.96.208', '2026-12-08 04:04:31', '2026-12-08 04:04:31'),
(442, 6, 'download', 'United States', 'Washington', '185.191.171.9', '2026-12-08 04:07:19', '2026-12-08 04:07:19'),
(443, 4, 'download', 'United States', 'Washington', '185.191.171.12', '2026-12-08 04:11:18', '2026-12-08 04:11:18'),
(444, 6, 'view', 'United States', 'Quincy', '207.46.13.7', '2026-12-08 04:12:34', '2026-12-08 04:12:34'),
(445, 7, 'view', 'United States', 'Ashburn', '85.208.96.206', '2026-12-08 04:14:24', '2026-12-08 04:14:24'),
(446, 2, 'download', 'United States', 'Washington', '185.191.171.6', '2026-12-08 04:27:41', '2026-12-08 04:27:41'),
(447, 7, 'download', 'United States', 'Ashburn', '85.208.96.199', '2026-12-08 04:28:32', '2026-12-08 04:28:32'),
(448, 3, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:17', '2026-12-08 04:29:17'),
(449, 4, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:17', '2026-12-08 04:29:17'),
(450, 2, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:18', '2026-12-08 04:29:18'),
(451, 2, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:19', '2026-12-08 04:29:19'),
(452, 3, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:23', '2026-12-08 04:29:23'),
(453, 4, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:24', '2026-12-08 04:29:24'),
(454, 2, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:25', '2026-12-08 04:29:25'),
(455, 2, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:25', '2026-12-08 04:29:25'),
(456, 1, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:28', '2026-12-08 04:29:28'),
(457, 7, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:28', '2026-12-08 04:29:28'),
(458, 1, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:33', '2026-12-08 04:29:33'),
(459, 6, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:38', '2026-12-08 04:29:38');
INSERT INTO `publication_access_logs` (`id`, `publication_id`, `type`, `country`, `city`, `ip_address`, `created_at`, `updated_at`) VALUES
(460, 7, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:39', '2026-12-08 04:29:39'),
(461, 1, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:40', '2026-12-08 04:29:40'),
(462, 4, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:42', '2026-12-08 04:29:42'),
(463, 3, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:42', '2026-12-08 04:29:42'),
(464, 7, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:43', '2026-12-08 04:29:43'),
(465, 7, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:45', '2026-12-08 04:29:45'),
(466, 6, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:45', '2026-12-08 04:29:45'),
(467, 1, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:47', '2026-12-08 04:29:47'),
(468, 4, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:53', '2026-12-08 04:29:53'),
(469, 6, 'view', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:29:59', '2026-12-08 04:29:59'),
(470, 3, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:30:00', '2026-12-08 04:30:00'),
(471, 6, 'download', 'United States', 'Atlanta', '74.7.243.237', '2026-12-08 04:30:02', '2026-12-08 04:30:02'),
(472, 3, 'view', 'United States', 'Washington', '185.191.171.6', '2026-12-08 04:36:14', '2026-12-08 04:36:14'),
(473, 7, 'download', 'United States', 'Ashburn', '85.208.96.206', '2026-12-08 04:46:09', '2026-12-08 04:46:09'),
(474, 7, 'view', 'United States', 'Ashburn', '85.208.96.198', '2026-12-08 04:50:35', '2026-12-08 04:50:35'),
(475, 4, 'view', 'United States', 'Ashburn', '85.208.96.204', '2026-12-08 04:56:04', '2026-12-08 04:56:04'),
(476, 6, 'download', 'Mozambique', 'Maputo', '98.97.151.251', '2026-12-08 05:01:03', '2026-12-08 05:01:03'),
(477, 4, 'view', 'United States', 'Ashburn', '85.208.96.200', '2026-12-08 05:03:01', '2026-12-08 05:03:01'),
(478, 6, 'download', 'United States', 'Ashburn', '85.208.96.198', '2026-12-08 05:04:08', '2026-12-08 05:04:08'),
(479, 3, 'view', 'United States', 'Ashburn', '85.208.96.199', '2026-12-08 05:08:49', '2026-12-08 05:08:49'),
(480, 1, 'view', 'United States', 'Washington', '185.191.171.7', '2026-12-08 05:14:46', '2026-12-08 05:14:46'),
(481, 1, 'download', 'United States', 'Washington', '185.191.171.15', '2026-12-08 05:15:22', '2026-12-08 05:15:22'),
(482, 1, 'download', 'United States', 'Ashburn', '85.208.96.199', '2026-12-08 05:31:53', '2026-12-08 05:31:53'),
(483, 7, 'view', 'United States', 'Washington', '185.191.171.12', '2026-12-08 05:32:26', '2026-12-08 05:32:26'),
(484, 7, 'view', 'United States', 'Ashburn', '85.208.96.195', '2026-12-08 05:34:38', '2026-12-08 05:34:38'),
(485, 1, 'view', 'United States', 'Ashburn', '85.208.96.212', '2026-12-08 05:38:36', '2026-12-08 05:38:36'),
(486, 1, 'view', 'United States', 'Ashburn', '85.208.96.197', '2026-12-08 05:42:05', '2026-12-08 05:42:05'),
(487, 4, 'download', 'United States', 'Washington', '185.191.171.8', '2026-12-08 05:44:43', '2026-12-08 05:44:43'),
(488, 3, 'view', 'United States', 'Ashburn', '85.208.96.204', '2026-12-08 05:52:31', '2026-12-08 05:52:31'),
(489, 2, 'view', 'United States', 'Washington', '185.191.171.1', '2026-12-08 05:52:31', '2026-12-08 05:52:31'),
(490, 4, 'view', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:24', '2026-12-08 05:54:24'),
(491, 3, 'view', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:25', '2026-12-08 05:54:25'),
(492, 1, 'view', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:25', '2026-12-08 05:54:25'),
(493, 6, 'view', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:26', '2026-12-08 05:54:26'),
(494, 2, 'view', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:26', '2026-12-08 05:54:26'),
(495, 7, 'view', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:27', '2026-12-08 05:54:27'),
(496, 4, 'download', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:28', '2026-12-08 05:54:28'),
(497, 3, 'download', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:29', '2026-12-08 05:54:29'),
(498, 1, 'download', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:31', '2026-12-08 05:54:31'),
(499, 6, 'download', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:33', '2026-12-08 05:54:33'),
(500, 2, 'download', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:35', '2026-12-08 05:54:35'),
(501, 7, 'download', 'United States', 'Atlanta', '74.7.227.19', '2026-12-08 05:54:35', '2026-12-08 05:54:35'),
(502, 2, 'download', 'United States', 'Washington', '185.191.171.11', '2026-12-08 05:56:44', '2026-12-08 05:56:44'),
(503, 7, 'view', 'United States', 'Washington', '185.191.171.18', '2026-12-08 06:23:13', '2026-12-08 06:23:13'),
(504, 1, 'view', 'United States', 'Washington', '185.191.171.9', '2026-12-08 06:25:53', '2026-12-08 06:25:53'),
(505, 3, 'view', 'United States', 'Washington', '185.191.171.16', '2026-12-08 06:26:15', '2026-12-08 06:26:15'),
(506, 7, 'view', 'United States', 'Ashburn', '85.208.96.201', '2026-12-08 06:46:54', '2026-12-08 06:46:54'),
(507, 6, 'view', 'United States', 'Ashburn', '85.208.96.211', '2026-12-08 06:49:14', '2026-12-08 06:49:14'),
(508, 6, 'view', 'United States', 'Washington', '185.191.171.17', '2026-12-08 07:18:49', '2026-12-08 07:18:49'),
(509, 7, 'view', 'United States', 'Washington', '185.191.171.4', '2026-12-08 07:27:37', '2026-12-08 07:27:37'),
(510, 2, 'view', 'United States', 'Washington', '185.191.171.2', '2026-12-08 07:28:11', '2026-12-08 07:28:11'),
(511, 7, 'view', 'United States', 'Washington', '185.191.171.4', '2026-12-08 07:35:40', '2026-12-08 07:35:40'),
(512, 4, 'view', 'United States', 'Washington', '185.191.171.4', '2026-12-08 07:36:31', '2026-12-08 07:36:31'),
(513, 2, 'view', 'United States', 'Ashburn', '85.208.96.206', '2026-12-08 07:36:50', '2026-12-08 07:36:50'),
(514, 4, 'view', 'United States', 'Washington', '185.191.171.6', '2026-12-08 07:48:01', '2026-12-08 07:48:01'),
(515, 6, 'view', 'United States', 'Washington', '185.191.171.17', '2026-12-08 07:51:19', '2026-12-08 07:51:19'),
(516, 4, 'view', 'Ukraine', 'Mykolayiv', '185.147.196.33', '2026-12-08 08:01:01', '2026-12-08 08:01:01'),
(517, 3, 'view', 'Ecuador', 'Guayaquil', '157.100.199.182', '2026-12-08 08:01:08', '2026-12-08 08:01:08'),
(518, 1, 'download', 'United States', 'Washington', '185.191.171.19', '2026-12-08 08:20:28', '2026-12-08 08:20:28'),
(519, 7, 'download', 'United States', 'Ashburn', '85.208.96.193', '2026-12-08 08:41:23', '2026-12-08 08:41:23'),
(520, 3, 'view', 'United States', 'Washington', '185.191.171.6', '2026-12-08 08:44:55', '2026-12-08 08:44:55'),
(521, 1, 'download', 'United States', 'Washington', '185.191.171.4', '2026-12-08 08:45:40', '2026-12-08 08:45:40'),
(522, 6, 'download', 'United States', 'Washington', '185.191.171.6', '2026-12-08 08:53:55', '2026-12-08 08:53:55'),
(523, 7, 'download', 'United States', 'Washington', '185.191.171.16', '2026-12-08 09:04:02', '2026-12-08 09:04:02'),
(524, 1, 'view', 'United States', 'Ashburn', '85.208.96.196', '2026-12-08 09:20:08', '2026-12-08 09:20:08'),
(525, 7, 'view', 'United States', 'Washington', '185.191.171.10', '2026-12-08 09:26:47', '2026-12-08 09:26:47'),
(526, 6, 'view', 'United States', 'Washington', '185.191.171.12', '2026-12-08 09:30:35', '2026-12-08 09:30:35'),
(527, 6, 'download', 'United States', 'Washington', '185.191.171.7', '2026-12-08 09:36:50', '2026-12-08 09:36:50'),
(528, 4, 'view', 'United States', 'Washington', '185.191.171.17', '2026-12-08 09:40:33', '2026-12-08 09:40:33'),
(529, 7, 'view', 'United States', 'New York', '72.63.235.179', '2026-12-08 10:00:35', '2026-12-08 10:00:35'),
(530, 1, 'view', 'United States', 'Washington', '185.191.171.15', '2026-12-08 10:45:54', '2026-12-08 10:45:54'),
(531, 7, 'download', 'United States', 'Washington', '185.191.171.3', '2026-12-08 11:11:14', '2026-12-08 11:11:14'),
(532, 7, 'view', 'United States', 'Ashburn', '85.208.96.194', '2026-12-08 11:27:42', '2026-12-08 11:27:42'),
(533, 1, 'view', 'United States', 'Santa Clara', '172.252.239.74', '2026-12-08 17:05:30', '2026-12-08 17:05:30'),
(534, 7, 'view', 'United States', 'Santa Clara', '172.252.239.74', '2026-12-08 17:05:30', '2026-12-08 17:05:30'),
(535, 7, 'download', 'United States', 'Santa Clara', '172.252.239.74', '2026-12-08 17:05:39', '2026-12-08 17:05:39'),
(536, 1, 'download', 'United States', 'Santa Clara', '172.252.239.74', '2026-12-08 17:05:49', '2026-12-08 17:05:49'),
(537, 1, 'view', 'Saudi Arabia', 'Jeddah', '37.56.0.109', '2026-12-08 23:01:43', '2026-12-08 23:01:43'),
(538, 1, 'view', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:05', '2026-12-09 03:47:05'),
(539, 7, 'view', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:13', '2026-12-09 03:47:13'),
(540, 1, 'view', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:15', '2026-12-09 03:47:15'),
(541, 7, 'view', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:21', '2026-12-09 03:47:21'),
(542, 1, 'download', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:23', '2026-12-09 03:47:23'),
(543, 1, 'download', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:32', '2026-12-09 03:47:32'),
(544, 7, 'download', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:35', '2026-12-09 03:47:35'),
(545, 7, 'download', 'United States', 'Atlanta', '74.7.227.134', '2026-12-09 03:47:46', '2026-12-09 03:47:46'),
(546, 7, 'view', 'United States', 'Atlanta', '74.7.243.222', '2026-12-09 03:52:05', '2026-12-09 03:52:05'),
(547, 1, 'view', 'United States', 'Atlanta', '74.7.243.222', '2026-12-09 03:52:05', '2026-12-09 03:52:05'),
(548, 1, 'view', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:06', '2026-12-09 03:52:06'),
(549, 7, 'view', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:11', '2026-12-09 03:52:11'),
(550, 1, 'download', 'United States', 'Atlanta', '74.7.243.222', '2026-12-09 03:52:11', '2026-12-09 03:52:11'),
(551, 7, 'view', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:12', '2026-12-09 03:52:12'),
(552, 1, 'view', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:14', '2026-12-09 03:52:14'),
(553, 7, 'download', 'United States', 'Atlanta', '74.7.243.222', '2026-12-09 03:52:15', '2026-12-09 03:52:15'),
(554, 1, 'download', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:18', '2026-12-09 03:52:18'),
(555, 7, 'download', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:23', '2026-12-09 03:52:23'),
(556, 1, 'download', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:23', '2026-12-09 03:52:23'),
(557, 7, 'download', 'United States', 'Atlanta', '74.7.241.57', '2026-12-09 03:52:39', '2026-12-09 03:52:39'),
(558, 7, 'view', 'Türkiye', 'Bursa', '95.10.27.235', '2026-12-09 05:23:35', '2026-12-09 05:23:35'),
(559, 7, 'view', 'Mozambique', 'Maputo', '197.235.13.34', '2026-12-09 07:44:23', '2026-12-09 07:44:23'),
(560, 7, 'download', 'Mozambique', 'Maputo', '197.235.13.34', '2026-12-09 07:44:29', '2026-12-09 07:44:29'),
(561, 7, 'download', 'Mozambique', 'Maputo', '197.235.13.34', '2026-12-09 07:44:40', '2026-12-09 07:44:40'),
(562, 7, 'download', 'Mozambique', 'Maputo', '197.235.13.34', '2026-12-09 07:44:59', '2026-12-09 07:44:59'),
(563, 7, 'view', 'United States', 'Atlanta', '74.7.242.165', '2026-12-09 11:57:35', '2026-12-09 11:57:35'),
(564, 1, 'view', 'Czechia', 'Ústí nad Labem', '78.45.8.132', '2026-12-09 13:05:26', '2026-12-09 13:05:26'),
(565, 1, 'view', 'United States', 'Atlanta', '74.7.243.57', '2026-12-09 16:00:14', '2026-12-09 16:00:14'),
(566, 7, 'view', 'United States', 'Atlanta', '74.7.228.255', '2026-12-09 16:00:29', '2026-12-09 16:00:29'),
(567, 7, 'view', 'Mozambique', 'Maputo', '197.235.13.34', '2026-12-10 04:01:46', '2026-12-10 04:01:46'),
(568, 7, 'view', 'Desconhecido', 'Desconhecido', '66.249.65.35', '2026-12-10 10:41:34', '2026-12-10 10:41:34'),
(569, 7, 'view', 'Desconhecido', 'Desconhecido', '43.155.27.244', '2026-12-10 12:03:07', '2026-12-10 12:03:07'),
(570, 1, 'download', 'Desconhecido', 'Desconhecido', '40.77.167.48', '2026-12-10 13:36:04', '2026-12-10 13:36:04'),
(571, 7, 'view', 'Desconhecido', 'Desconhecido', '64.40.17.141', '2026-12-10 17:45:23', '2026-12-10 17:45:23'),
(572, 1, 'view', 'Desconhecido', 'Desconhecido', '172.121.254.80', '2026-12-10 17:45:29', '2026-12-10 17:45:29'),
(573, 7, 'download', 'Desconhecido', 'Desconhecido', '50.27.180.206', '2026-12-10 19:33:26', '2026-12-10 19:33:26'),
(574, 7, 'view', 'Desconhecido', 'Desconhecido', '178.105.9.229', '2026-12-11 01:51:39', '2026-12-11 01:51:39'),
(575, 1, 'view', 'Desconhecido', 'Desconhecido', '178.105.9.229', '2026-12-11 01:54:23', '2026-12-11 01:54:23'),
(576, 7, 'download', 'Desconhecido', 'Desconhecido', '138.201.157.96', '2026-12-11 01:54:41', '2026-12-11 01:54:41'),
(577, 1, 'download', 'Desconhecido', 'Desconhecido', '178.105.9.229', '2026-12-11 01:55:18', '2026-12-11 01:55:18'),
(578, 7, 'view', 'Desconhecido', 'Desconhecido', '41.210.144.55', '2026-12-11 04:04:24', '2026-12-11 04:04:24'),
(579, 7, 'view', 'Desconhecido', 'Desconhecido', '104.197.111.254', '2026-12-11 10:29:49', '2026-12-11 10:29:49'),
(580, 7, 'download', 'Desconhecido', 'Desconhecido', '66.249.65.37', '2026-12-11 13:22:42', '2026-12-11 13:22:42'),
(581, 1, 'view', 'Desconhecido', 'Desconhecido', '104.197.111.254', '2026-12-11 16:15:21', '2026-12-11 16:15:21'),
(582, 1, 'view', 'Desconhecido', 'Desconhecido', '184.83.113.18', '2026-12-11 23:03:32', '2026-12-11 23:03:32'),
(583, 7, 'view', 'Desconhecido', 'Desconhecido', '9.129.50.29', '2026-12-12 05:18:15', '2026-12-12 05:18:15'),
(584, 7, 'download', 'Desconhecido', 'Desconhecido', '9.129.50.26', '2026-12-12 05:18:21', '2026-12-12 05:18:21'),
(585, 1, 'view', 'Desconhecido', 'Desconhecido', '9.129.50.26', '2026-12-12 05:21:13', '2026-12-12 05:21:13'),
(586, 7, 'view', 'Singapore', 'Singapore', '47.79.13.8', '2026-12-13 04:10:39', '2026-12-13 04:10:39'),
(587, 1, 'view', 'United States', 'Council Bluffs', '35.209.224.217', '2026-12-13 23:06:04', '2026-12-13 23:06:04'),
(588, 7, 'view', 'United States', 'Council Bluffs', '35.209.224.217', '2026-12-13 23:06:31', '2026-12-13 23:06:31'),
(589, 1, 'download', 'United States', 'Council Bluffs', '35.209.224.217', '2026-12-13 23:06:33', '2026-12-13 23:06:33'),
(590, 7, 'download', 'United States', 'Council Bluffs', '35.209.224.217', '2026-12-13 23:06:43', '2026-12-13 23:06:43'),
(591, 1, 'view', 'Brazil', 'Varginha', '177.10.23.145', '2026-12-13 23:10:02', '2026-12-13 23:10:02'),
(592, 1, 'view', 'United States', 'Mountain View', '66.249.65.36', '2026-12-14 03:02:40', '2026-12-14 03:02:40'),
(593, 7, 'download', 'Philippines', 'Tantangan', '49.146.58.147', '2026-12-14 06:09:32', '2026-12-14 06:09:32'),
(594, 1, 'view', 'United States', 'Council Bluffs', '34.56.228.200', '2026-12-14 10:47:53', '2026-12-14 10:47:53'),
(595, 7, 'view', 'United States', 'Council Bluffs', '136.113.235.86', '2026-12-14 11:54:18', '2026-12-14 11:54:18'),
(596, 7, 'download', 'Singapore', 'Singapore', '47.79.13.91', '2026-12-14 14:17:15', '2026-12-14 14:17:15'),
(597, 1, 'view', 'Germany', 'Falkenstein', '136.243.228.178', '2026-12-14 18:05:27', '2026-12-14 18:05:27'),
(598, 7, 'view', 'Germany', 'Falkenstein', '136.243.228.178', '2026-12-14 18:05:31', '2026-12-14 18:05:31'),
(599, 7, 'download', 'Germany', 'Falkenstein', '136.243.228.178', '2026-12-14 18:06:10', '2026-12-14 18:06:10'),
(600, 1, 'download', 'Germany', 'Falkenstein', '136.243.228.178', '2026-12-14 18:06:42', '2026-12-14 18:06:42'),
(601, 1, 'view', 'United States', 'Council Bluffs', '35.208.86.109', '2026-12-15 03:43:54', '2026-12-15 03:43:54'),
(602, 7, 'view', 'United States', 'Council Bluffs', '35.208.86.109', '2026-12-15 03:43:56', '2026-12-15 03:43:56'),
(603, 1, 'download', 'United States', 'Council Bluffs', '35.208.86.109', '2026-12-15 03:44:06', '2026-12-15 03:44:06'),
(604, 7, 'download', 'Singapore', 'Singapore', '154.196.140.231', '2026-12-15 08:08:21', '2026-12-15 08:08:21'),
(605, 7, 'download', 'Desconhecido', 'Desconhecido', '200.50.206.13', '2026-12-16 04:53:46', '2026-12-16 04:53:46'),
(606, 1, 'view', 'Desconhecido', 'Desconhecido', '196.210.65.35', '2026-12-17 01:31:55', '2026-12-17 01:31:55'),
(607, 1, 'view', 'Desconhecido', 'Desconhecido', '197.249.132.114', '2026-12-17 05:38:40', '2026-12-17 05:38:40'),
(608, 1, 'download', 'Desconhecido', 'Desconhecido', '197.249.132.114', '2026-12-17 05:38:51', '2026-12-17 05:38:51'),
(609, 7, 'view', 'Desconhecido', 'Desconhecido', '197.249.132.114', '2026-12-17 05:39:16', '2026-12-17 05:39:16'),
(610, 7, 'download', 'Desconhecido', 'Desconhecido', '197.249.132.114', '2026-12-17 05:39:23', '2026-12-17 05:39:23'),
(611, 7, 'download', 'Desconhecido', 'Desconhecido', '197.249.132.114', '2026-12-17 05:39:27', '2026-12-17 05:39:27'),
(612, 1, 'view', 'Desconhecido', 'Desconhecido', '35.209.155.217', '2026-12-17 18:26:14', '2026-12-17 18:26:14'),
(613, 7, 'view', 'Desconhecido', 'Desconhecido', '35.209.155.217', '2026-12-17 18:26:18', '2026-12-17 18:26:18'),
(614, 7, 'download', 'Desconhecido', 'Desconhecido', '35.209.155.217', '2026-12-17 18:26:48', '2026-12-17 18:26:48'),
(615, 7, 'download', 'Desconhecido', 'Desconhecido', '196.200.41.135', '2026-12-18 16:53:32', '2026-12-18 16:53:32'),
(616, 1, 'download', 'Desconhecido', 'Desconhecido', '47.79.13.109', '2026-12-18 23:11:53', '2026-12-18 23:11:53'),
(617, 1, 'download', 'Desconhecido', 'Desconhecido', '47.82.11.43', '2026-12-19 03:04:58', '2026-12-19 03:04:58'),
(618, 7, 'view', 'Desconhecido', 'Desconhecido', '35.209.41.169', '2026-12-19 13:53:38', '2026-12-19 13:53:38'),
(619, 1, 'view', 'Desconhecido', 'Desconhecido', '35.209.89.12', '2026-12-19 15:04:41', '2026-12-19 15:04:41'),
(620, 1, 'download', 'Desconhecido', 'Desconhecido', '35.209.107.131', '2026-12-19 15:04:55', '2026-12-19 15:04:55'),
(621, 7, 'download', 'Desconhecido', 'Desconhecido', '35.209.13.83', '2026-12-19 15:05:06', '2026-12-19 15:05:06'),
(622, 7, 'view', 'Desconhecido', 'Desconhecido', '192.236.170.52', '2026-12-19 15:06:51', '2026-12-19 15:06:51'),
(623, 1, 'view', 'Desconhecido', 'Desconhecido', '192.236.170.52', '2026-12-19 15:06:51', '2026-12-19 15:06:51'),
(624, 1, 'download', 'Desconhecido', 'Desconhecido', '197.218.107.211', '2026-12-19 15:08:29', '2026-12-19 15:08:29'),
(625, 7, 'download', 'Desconhecido', 'Desconhecido', '81.188.100.141', '2026-12-19 16:04:21', '2026-12-19 16:04:21'),
(626, 1, 'download', 'Desconhecido', 'Desconhecido', '192.236.169.26', '2026-12-19 16:18:19', '2026-12-19 16:18:19'),
(627, 7, 'view', 'Desconhecido', 'Desconhecido', '161.114.102.195', '2026-12-19 17:05:17', '2026-12-19 17:05:17'),
(628, 1, 'download', 'Desconhecido', 'Desconhecido', '47.82.11.12', '2026-12-19 21:58:34', '2026-12-19 21:58:34'),
(629, 7, 'view', 'Desconhecido', 'Desconhecido', '66.249.65.37', '2026-12-20 03:29:40', '2026-12-20 03:29:40'),
(630, 7, 'view', 'Desconhecido', 'Desconhecido', '35.209.89.12', '2026-12-20 13:48:35', '2026-12-20 13:48:35'),
(631, 7, 'download', 'Desconhecido', 'Desconhecido', '35.208.214.72', '2026-12-20 13:48:47', '2026-12-20 13:48:47'),
(632, 1, 'view', 'Desconhecido', 'Desconhecido', '35.208.179.253', '2026-12-20 13:48:59', '2026-12-20 13:48:59'),
(633, 1, 'download', 'Desconhecido', 'Desconhecido', '35.209.166.210', '2026-12-20 13:49:07', '2026-12-20 13:49:07'),
(634, 7, 'download', 'Desconhecido', 'Desconhecido', '66.249.65.35', '2026-12-20 20:58:24', '2026-12-20 20:58:24'),
(635, 1, 'download', 'Desconhecido', 'Desconhecido', '66.249.65.35', '2026-12-21 00:08:46', '2026-12-21 00:08:46');

-- --------------------------------------------------------

--
-- Table structure for table `publication_policies`
--

CREATE TABLE `publication_policies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `document_file_path` varchar(255) NOT NULL,
  `version_year` int(11) NOT NULL DEFAULT 2026,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `publication_policies`
--

INSERT INTO `publication_policies` (`id`, `title`, `category`, `description`, `document_file_path`, `version_year`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Desenvolimento de um sistema informatizado', 'revistas_cientificas', 'yghghghgh\nsdjfjdshfhksfd\ndsfjkdfshkn sdfdsfhjhfds dsfjhjhfsdjh', 'publication-policies/01M6BTA6V37ND22V6F56FHGDY6.pdf', 2026, 1, '2026-11-01 13:05:42', '2026-11-01 13:05:42');

-- --------------------------------------------------------

--
-- Table structure for table `published_books`
--

CREATE TABLE `published_books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_name` varchar(255) NOT NULL,
  `author_qualification` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `isbn_doi` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'Moçambique',
  `publication_year` year(4) NOT NULL DEFAULT 2025,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `published_books`
--

INSERT INTO `published_books` (`id`, `user_id`, `author_name`, `author_qualification`, `title`, `isbn_doi`, `link`, `country`, `publication_year`, `created_at`, `updated_at`, `file_path`) VALUES
(1, NULL, 'Abdul Noor Ali', 'Doutor', ' a pesquisa no mundo digital', '23nj33', NULL, 'Moçambique', '2025', '2026-09-29 06:34:37', '2026-09-29 06:34:37', 'published-books/01M3P4TCB7K0WATB40HMTDEPHQ.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `relatorios_progresso`
--

CREATE TABLE `relatorios_progresso` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `docente_em_formacao_id` bigint(20) UNSIGNED NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fim` date NOT NULL,
  `numero_sequencial` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `bi_passaporte` varchar(255) DEFAULT NULL,
  `provincia_estado` varchar(255) DEFAULT NULL,
  `bolsa_inicio` date DEFAULT NULL,
  `bolsa_fim` date DEFAULT NULL,
  `disciplinas_previstas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `disciplinas_realizadas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `andamento_dissertacao` longtext DEFAULT NULL,
  `exames_realizados` longtext DEFAULT NULL,
  `outras_actividades` longtext DEFAULT NULL,
  `constrangimentos` longtext DEFAULT NULL,
  `anexos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `local_assinatura` varchar(255) DEFAULT NULL,
  `status` enum('rascunho','submetido','aprovado','devolvido') NOT NULL DEFAULT 'rascunho',
  `parecer_direccao` text DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `researchers`
--

CREATE TABLE `researchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `academic_title` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `thesis_defense_date` varchar(255) DEFAULT NULL,
  `training_university` varchar(255) DEFAULT NULL,
  `course` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'approved',
  `submitted_via_link` tinyint(1) NOT NULL DEFAULT 0,
  `training_country` varchar(255) DEFAULT NULL,
  `orcid` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `researchers`
--

INSERT INTO `researchers` (`id`, `name`, `academic_title`, `email`, `phone`, `photo`, `created_at`, `updated_at`, `organic_unit_id`, `thesis_defense_date`, `training_university`, `course`, `status`, `submitted_via_link`, `training_country`, `orcid`) VALUES
(2, 'Vanito Viriato Marcelino Frei', 'Prof. Doutor', 'vfrei@unirovuma.ac.mz', '847053827', 'researchers-photos/01M8VJDB3W6CZKCEKBR297VVAT.jpg', '2026-12-02 12:25:16', '2026-12-02 12:26:51', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(3, 'Lucas Mangrasse', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:02:47', '2026-12-02 13:02:47', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(4, 'João Alberto de Sã e Bonnet', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:07:06', '2026-12-02 13:07:06', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(5, 'Mário Jorge Caetano Brito dos Santos', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:10:41', '2026-12-02 13:10:41', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(6, 'José dos Santos Baptista', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:11:37', '2026-12-02 13:11:37', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(7, 'Laurindo das Dores Caetano', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:14:08', '2026-12-02 13:14:08', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(8, 'Júlio Pedro', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:14:40', '2026-12-02 13:14:40', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(9, 'Pompílio Armando Vintuar', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:16:00', '2026-12-02 13:16:00', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(10, 'Alice Castigo Binda Freia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:17:17', '2026-12-02 13:17:17', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(11, 'Melquisedec Graciano Muapala', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:18:55', '2026-12-02 13:18:55', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(12, 'Geraldo Luís Macalane', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:20:02', '2026-12-02 13:20:02', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(13, 'Ibraimo Hassane Mussagy', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:20:46', '2026-12-02 13:20:46', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(14, 'Mohamed Nazir Ibraimo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:21:10', '2026-12-02 13:21:10', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(15, 'Cristóvão Anselmo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:21:36', '2026-12-02 13:21:36', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(16, 'Sidónio Turra', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:22:00', '2026-12-02 13:22:00', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(17, 'Jaime Benedito Murambire', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:22:22', '2026-12-02 13:22:22', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(18, 'António Alone Maia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:23:09', '2026-12-02 13:23:09', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(19, 'Arlindo Tomás ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:24:34', '2026-12-02 13:24:34', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(20, 'Mussa Abacar', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:24:54', '2026-12-02 13:24:54', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(21, 'Joaquim Miranda Maloa', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:25:21', '2026-12-02 13:25:21', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(22, 'César Manuel Paulo Camões Faria', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:25:39', '2026-12-02 13:25:39', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(23, 'Maria Luísa Chicote Agibo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:26:07', '2026-12-02 13:26:07', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(25, 'André Victorino Mindoso ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:46:59', '2026-12-02 13:46:59', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(26, 'Nicolau Atanásio', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:47:55', '2026-12-02 13:47:55', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(27, 'Julião Mussa ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:48:26', '2026-12-02 13:48:26', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(28, 'Saidilamine Abibe Mahadal', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:49:34', '2026-12-02 13:49:34', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(29, 'Adelino Inácio Assane ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:50:21', '2026-12-02 13:50:21', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(30, 'Arlindo Cornélio Ntunduatha', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:51:43', '2026-12-02 13:51:43', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(31, 'David Paulo António Caomba', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:52:06', '2026-12-02 13:52:06', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(32, 'Isaías Mutombo Mafavisse', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:53:10', '2026-12-02 13:53:10', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(33, 'Domingos Lusitâneo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:53:52', '2026-12-02 13:53:52', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(34, 'Júlio Ambrósio Masquete', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:54:36', '2026-12-02 13:54:36', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(35, 'Eduardo Jaime Bata', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:55:15', '2026-12-02 13:55:15', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(36, 'Guedes António Caetano', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:55:39', '2026-12-02 13:55:39', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(37, 'Feliciano Pedro', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:56:02', '2026-12-02 13:56:02', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(38, 'Lázaro Gonçalves Cuinica', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:56:38', '2026-12-02 13:56:38', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(39, 'Sérgio Niuaia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:57:13', '2026-12-02 13:57:13', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(40, 'Albino Massimaculo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:57:50', '2026-12-02 13:57:50', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(41, 'Saide Issufo Momade', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:58:28', '2026-12-02 13:58:28', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(42, 'Fernando João Tanleque Alberbo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:58:55', '2026-12-02 13:58:55', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(43, 'Reginaldo Rodrigues Moreno Muacuveia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:59:21', '2026-12-02 13:59:21', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(44, 'Elias Luís Maxombe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:59:47', '2026-12-02 13:59:47', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(45, 'Eusébio André Pedro Gwembe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:08:40', '2026-12-02 14:08:40', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(46, 'Felizardo António Pedro', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:09:47', '2026-12-02 14:09:47', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(47, 'António dos Santos', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:11:02', '2026-12-02 14:11:02', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(48, 'Barbosa Alberto Morais', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:11:22', '2026-12-02 14:11:22', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(49, 'Cachimo Raúl', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:12:36', '2026-12-02 14:12:36', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(50, 'Almeida Meque Gomundanhe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:12:55', '2026-12-02 14:12:55', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(51, 'Manecas Cândido Azevedo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:13:15', '2026-12-02 14:13:15', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(52, 'Jafar Silvestre Jafar', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:13:37', '2026-12-02 14:13:37', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(53, 'Armando Agostinho Tomás', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:14:03', '2026-12-02 14:14:03', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(54, 'Amarildo Taquidir Gussule', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:14:22', '2026-12-02 14:14:22', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(55, 'Dércio dos Santos T. Abreu', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:14:41', '2026-12-02 14:14:41', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(56, 'Growene Will Queirós Mugas', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:15:28', '2026-12-02 14:15:28', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(57, 'Elisa da Conceição José Maria', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:16:20', '2026-12-02 14:16:20', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(58, 'Caísse Amisse', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:16:43', '2026-12-02 14:16:43', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(59, 'António de Abreu Pereira', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:17:11', '2026-12-02 14:17:11', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(60, 'Zacarias Milisse Chambe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:17:51', '2026-12-02 14:17:51', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(61, 'Artur Afonso', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:18:21', '2026-12-02 14:18:21', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(62, 'Roberto Chaua', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:19:22', '2026-12-02 14:19:22', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(63, 'Eduardo Hélder Horácio', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:19:47', '2026-12-02 14:19:47', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(64, 'Calawia Salimo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:20:06', '2026-12-02 14:20:06', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(65, 'Francisco Gonçalves Nhachungue', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:20:43', '2026-12-02 14:20:43', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(66, 'Geraldo Alfredo Gueze', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:21:05', '2026-12-02 14:21:05', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(67, 'Helena Armando Pequenino Muando', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:21:27', '2026-12-02 14:21:27', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(68, 'Jorge João Muchacona', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:21:44', '2026-12-02 14:21:44', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(69, 'Óscar Morais Namuholopa', 'Prof. Doutor', 'onamuholopa@unirovuma.ac.mz', '+258861786607', NULL, '2026-12-02 14:24:15', '2026-12-02 14:24:15', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(70, 'Calisto Adelino Silvestre', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:24:44', '2026-12-02 14:24:44', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(71, 'Ana Luísa Filipe Chiluvane', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:27:01', '2026-12-12 09:39:06', NULL, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(72, 'Castigo José Castigo', 'Doutor', NULL, NULL, NULL, '2026-12-07 07:13:18', '2026-12-12 09:32:55', 8, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(73, 'Denisse Kátia Soares Omar', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:41:10', '2026-12-12 09:41:10', 3, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(74, 'Dulce Langa', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:41:50', '2026-12-12 09:41:50', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(75, 'Flora Gonçalves Chele', 'Doutora', NULL, NULL, NULL, '2026-12-12 09:42:42', '2026-12-12 09:42:42', 6, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(76, 'Guivi Cherene', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:43:30', '2026-12-12 09:43:30', 7, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(77, 'Rosário Martinho Sunde', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:44:10', '2026-12-12 09:44:10', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(78, 'Silvestre Ramos Ibo', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:44:43', '2026-12-12 09:44:43', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(79, 'Amisse Alberto', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:46:01', '2026-12-12 09:46:01', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(80, 'Ricardo Acácio Xavier', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:46:35', '2026-12-12 09:46:35', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(81, 'Gabriel Mulalia Maulana', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:47:19', '2026-12-12 09:47:19', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(82, 'Ancha Quimuenhe', 'Doutora', NULL, NULL, NULL, '2026-12-12 09:47:49', '2026-12-12 09:47:49', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(83, 'Cremildo José Yotamo', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:48:22', '2026-12-12 09:48:22', 8, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(84, 'Jonas António Francisco', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:48:50', '2026-12-12 09:48:50', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(85, 'Félix Alexandre Nhambe', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:49:13', '2026-12-12 09:49:13', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(86, 'Sábado Saide Muhassua', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:50:04', '2026-12-12 09:50:04', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(87, 'Alfredo Munquela', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:50:48', '2026-12-12 09:50:48', 3, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(88, 'Cardoso Armando', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:51:22', '2026-12-12 09:51:22', 6, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(89, 'Zacarias Rosalina João da Silva', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:51:47', '2026-12-12 09:51:47', 7, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(90, 'Januário Tomás Ernesto', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:52:17', '2026-12-12 09:52:17', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(91, 'Celina Bahule', 'Doutora', NULL, NULL, NULL, '2026-12-12 09:52:55', '2026-12-12 09:52:55', 7, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(92, 'Domingos Azarias Mindú', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:53:27', '2026-12-12 09:53:27', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(93, 'Zeferino Barros', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:54:07', '2026-12-12 09:54:07', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(94, 'Tito Paulo da Costa Leveque', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:54:45', '2026-12-12 09:54:45', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(95, 'Carlino André Alpaca', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:55:19', '2026-12-12 09:55:19', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(96, 'Jeremias António Chindia', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:58:05', '2026-12-12 09:58:05', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(97, 'Óscar Rosário Jorge Daniel', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:58:40', '2026-12-12 09:58:40', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(98, 'Beni Jequicene Mussengue Chaúque', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:59:16', '2026-12-12 09:59:16', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(99, 'Arlindo Nkadibuala', 'Doutor', NULL, NULL, NULL, '2026-12-12 09:59:44', '2026-12-12 09:59:44', 3, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(100, 'Afonso Valentim Sefo', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:00:15', '2026-12-12 10:00:15', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(101, 'Sérgio Taibo', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:00:35', '2026-12-12 10:00:35', 3, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(102, 'Belém Jurcia Violeta Macie', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:01:08', '2026-12-12 10:01:08', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(103, 'Geraldo Jamisse Hodela', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:01:33', '2026-12-12 10:01:33', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(104, 'Mouzinho Mariano Lopes', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:02:12', '2026-12-12 10:02:12', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(105, 'Chiosa Luís', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:02:43', '2026-12-12 10:02:43', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(106, 'Rosalino Subtil Chicote', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:03:33', '2026-12-12 10:03:33', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(107, 'Sunera Zulficar', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:04:08', '2026-12-12 10:04:08', 16, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(108, 'Momade Cefo', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:04:32', '2026-12-12 10:04:32', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(109, 'Felismina João Baptista Vantitia', 'Doutora', NULL, NULL, NULL, '2026-12-12 10:05:16', '2026-12-12 10:05:16', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(110, 'Agostinho Molesse', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:05:46', '2026-12-12 10:05:46', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(111, 'Samuel Carlos Canda', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:06:29', '2026-12-12 10:06:29', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(112, 'Elsa Marisa Eduardo Sandifolo Changa Macia', 'Doutora', NULL, NULL, NULL, '2026-12-12 10:07:01', '2026-12-12 10:07:01', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(113, 'Ivenso da Silva V. Sualehe', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:07:23', '2026-12-12 10:07:23', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(114, 'Sónia Sara Cumbe', 'Doutora', NULL, NULL, NULL, '2026-12-12 10:07:49', '2026-12-12 10:07:49', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(115, 'Mário Miguel Fernando Ali', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:08:15', '2026-12-12 10:08:15', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(116, 'Rosita Ana Paulo Ruco', 'Doutora', NULL, NULL, NULL, '2026-12-12 10:08:51', '2026-12-12 10:08:51', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(117, 'Amony da Flora Bonifácio Saulosse', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:09:16', '2026-12-12 10:09:16', 6, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(118, 'José Fernando Saide Jambe', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:09:42', '2026-12-12 10:09:42', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(119, 'Nelson Daniel', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:10:17', '2026-12-12 10:10:17', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(120, 'Eni Liudmila Leite Buma', 'Doutora', NULL, NULL, NULL, '2026-12-12 10:10:40', '2026-12-12 10:10:40', 7, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(121, 'Roberto Momade Preto', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:11:05', '2026-12-12 10:11:05', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(122, 'Perlo Miquidade António Rabeca', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:11:33', '2026-12-12 10:11:33', 5, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(123, 'Alexandre Albino', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:11:58', '2026-12-12 10:11:58', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(124, 'António Miguel Armando', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:12:28', '2026-12-12 10:12:28', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(125, 'Geraldina Paia Gueze', 'Doutora', NULL, NULL, NULL, '2026-12-12 10:13:09', '2026-12-12 10:13:09', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(126, 'Balduino Milton Mastade Aleixo', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:13:30', '2026-12-12 10:13:30', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(127, 'Leonildo dos Anjo Viagem', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:13:52', '2026-12-12 10:13:52', 12, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(128, 'Norberto José Palange', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:14:13', '2026-12-12 10:14:13', 7, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(129, 'Hermenegildo da Helena Nicolau', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:14:40', '2026-12-12 10:14:40', 10, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(130, 'Damasco Rocha Mateus Chalenga', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:15:12', '2026-12-12 10:15:12', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL),
(131, 'Vital de Mêlo Lopes Napapacha', 'Doutor', NULL, NULL, NULL, '2026-12-12 10:15:40', '2026-12-12 10:15:40', 2, NULL, NULL, NULL, 'approved', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `research_lines`
--

CREATE TABLE `research_lines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `research_lines`
--

INSERT INTO `research_lines` (`id`, `title`, `slug`, `description`, `organic_unit_id`, `course_id`, `knowledge_area_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '1. Análise e Gestão Ambiental', '1-analise-e-gestao-ambiental', 'Esta linha de pesquisa se desenvolve por meio dos seguintes eixos temáticas: (i) avaliação, prognóstico e diagnóstico ambiental; (ii) monitoramento ambiental e controlo; e (iii) remediação Ambiental. A avaliação, prognóstico e diagnóstico ambiental está voltada a abordagens de métodos e técnicas interdisciplinares para identificar e caracterizar padrões e comportamentos dos componentes naturais e antrópicos, bem como os seus respectivos efeitos no meio ambiente, a fim de explicitar os processos que regem as interacções entre esses componentes contextualizando-os numa perspectiva de impactos e alterações ambientais. Para tanto, serão adoptadas as escalas temporal e espacial adequadas e associadas às condições históricas, \ncontemporâneas e futuras do estado de qualidade ambiental. O monitoramento ambiental objectiva desenvolver e aperfeiçoar técnicas e indicadores (proxies) de monitoramento de processos ambientais em micro e macro escala, contribuindo para gerar modelos conceituais, matemáticos, estatísticos e geográficos que devem subsidiar a tomada de decisões na correcção de impactos ambientais existentes e/ou potenciais. O eixo temático de controle e remediação ambiental visa desenvolver e aperfeiçoar ferramentas, tecnologias e protocolos de remediação e de controle do estado dos componentes e processos ambientais relacionados às bacias hidrográficas e zonas costeiras, contribuindo para o manejo ambiental de áreas impactadas. Neste contexto, estão considerados desde o planeamento e articulação de políticas, atores sociais e acções de gestão que contribuam para o controle de impactos ambientais até o desenvolvimento, aperfeiçoamento e adopção de novas tecnologias para solucionar problemas ambientais complexos.\n', 12, 4, NULL, 1, '2026-09-03 07:47:23', '2026-12-02 11:53:06'),
(2, 'Energia e Sustentabilidade', 'energia-e-sustentabilidade', '<p>&nbsp;Geração, transmissão, distribuição de energia e fontes renováveis.&nbsp;&nbsp;</p>', 1, NULL, NULL, 1, '2026-09-03 07:49:42', '2026-09-03 07:49:42'),
(3, 'Telecomunicações e Telemática', 'telecomunicacoes-e-telematica', '<p>Redes de computadores, transmissão de dados e sistemas ópticos</p>', 1, NULL, NULL, 1, '2026-09-03 07:50:13', '2026-09-03 07:50:13'),
(4, 'Planeamento e Dinâmica Territorial', 'planeamento-e-dinamica-territorial', 'Um dos principais desafios que a sociedade humana actual enfrenta é o de desenvolvimento sustentável. Este, só pode ser alcançado através da exploração equilibrada dos recursos. Neste sentido, o planeamento e ordenamento territorial constitui ferramenta essencial para dinamizar a ocupação do espaço geográfico tendo em consideração a relação entre o urbano e rural, o crescimento e desenvolvimento económico. Esta linha de pesquisa propõe-se a (i) investigar as novas dinâmicas territoriais resultantes da ocupação dos espaços rurais e exploração dos recursos naturais; (ii) monitorar a implementação das políticas de desenvolvimento em relação a forma de ocupação dos espaços rurais e urbanos; (iii) pesquisar as causas e consequências de assentamentos informais nos grandes centros urbanos; e (iv) propor medidas para ocupação ordenada dos espaços tanto no meio urbano assim como rural.', 12, 4, NULL, 1, '2026-12-02 12:01:09', '2026-12-02 12:01:09'),
(5, '1. Ciências Tecnológicas', '1-ciencias-tecnologicas', '1. Ciências Tecnológicas - abarca vários campos da engenharia (eléctrica, electrónica, informática, ciência e engenharia de computação, e áreas correlatas.  \n2. Ciências Naturais e Matemática - compreende várias temáticas das áreas de ciências naturais e matemática. \n3. Ciências Ambientais Aplicadas e Sustentabilidade - área de natureza multidisciplinar com enfoque em mudanças climáticas e deterioração dos recursos.   ', 12, 5, NULL, 1, '2026-12-02 12:16:50', '2026-12-08 09:06:04'),
(6, 'Ciências Naturais e Matemática', 'ciencias-naturais-e-matematica', '<p>.</p>', 12, 5, NULL, 1, '2026-12-08 09:07:03', '2026-12-08 09:07:03'),
(7, 'Ciências Ambientais Aplicadas e Sustentabilidade ', 'ciencias-ambientais-aplicadas-e-sustentabilidade', '<p>.</p>', 12, 5, NULL, 1, '2026-12-08 09:07:29', '2026-12-08 09:07:29'),
(8, 'Avaliação da Aprendizagem e Qualidade de Ensino ', 'avaliacao-da-aprendizagem-e-qualidade-de-ensino', '<p>Linha de Pesquisa debruça-se sobre políticas avaliativas em Moçambique, sua implementação e relação com a qualidade, analisando a cultura avaliativa escolar. &nbsp;</p>', 2, 7, NULL, 1, '2026-12-08 17:26:00', '2026-12-08 17:26:00'),
(9, 'Avaliação das Reformas e Inovações Curriculares ', 'avaliacao-das-reformas-e-inovacoes-curriculares', '<p>No centro das considerações desta Linha de Pesquisa estarão as diferentes reformas e inovações curriculares nos diferentes subsistemas do Sistema Nacional de Educação em Moçambique (como Formação de Professores, Ensino Básico, Ensino Secundário) com enfoque especial nas respectivos procedimentos e estratégias de avaliação para avaliar o alcance e as lições das reformas e inovações empreendidas, desde a independência até ao momento. &nbsp;</p>', 2, 7, NULL, 1, '2026-12-08 17:27:35', '2026-12-08 17:27:35'),
(10, 'Avaliação das Instituições e Sistemas Educativos ', 'avaliacao-das-instituicoes-e-sistemas-educativos', '<p>Nesta Linha de Pesquisa serão discutidos vários modelos de avaliação do sistema de educação e de instituições educativas em Moçambique, partindo de indicadores e critérios de qualidade, considerando várias dimensões de análise, tais como, pedagógica, sociológica, política e filosófica.</p>', 2, 7, NULL, 1, '2026-12-08 17:28:39', '2026-12-08 17:28:39'),
(11, 'Administração e Gestão de Instituições Educativas', 'administracao-e-gestao-de-instituicoes-educativas', '<p>Esta linha de pesquisa centra-se no estudo dos processos de administração e gestão das instituições educativas, abrangendo a planificação, organização, direcção, coordenação e controlo das actividades escolares. Procura analisar os modelos e as práticas de gestão, bem como os factores que influenciam a eficácia e a eficiência das instituições de ensino.</p>', 16, 8, NULL, 1, '2026-12-08 17:34:26', '2026-12-08 17:34:26'),
(12, 'Liderança e Desenvolvimento Organizacional em Educação', 'lideranca-e-desenvolvimento-organizacional-em-educacao', '<p>Dedica-se ao estudo dos estilos, modelos e práticas de liderança nos contextos educativos, com particular atenção à liderança transformacional, participativa e democrática. Analisa o papel dos gestores na motivação dos profissionais, na gestão de equipas, na resolução de conflitos e na promoção de mudanças e inovação nas instituições educativas.</p>', 16, 8, NULL, 1, '2026-12-08 17:35:43', '2026-12-08 17:35:43'),
(13, 'Políticas Públicas e Governação da Educação', 'politicas-publicas-e-governacao-da-educacao', '<p>Esta linha aborda a formulação, implementação, monitoria e avaliação das políticas públicas de educação. Procura compreender os mecanismos de governação do sistema educativo, a descentralização da gestão, a participação dos diferentes actores e os desafios da implementação das reformas educativas.</p>', 16, 8, NULL, 1, '2026-12-08 17:37:06', '2026-12-08 17:40:55'),
(14, 'Gestão Sustentável dos Recursos Naturais', 'gestao-sustentavel-dos-recursos-naturais', '<p>Esta linha de pesquisa dedica-se ao estudo das estratégias e práticas de gestão sustentável dos recursos naturais, incluindo água, solo, florestas, fauna e recursos minerais. Procura investigar os modelos de utilização, conservação e aproveitamento racional dos recursos naturais, considerando as necessidades das gerações actuais e futuras.</p>', 2, 9, NULL, 1, '2026-12-08 17:42:10', '2026-12-08 17:42:10'),
(15, 'Mudanças Climáticas e Adaptação Ambiental', 'mudancas-climaticas-e-adaptacao-ambiental', '<p>Centra-se na investigação dos impactos das mudanças climáticas sobre os ecossistemas, as comunidades e as actividades socioeconómicas. Analisa estratégias de mitigação, adaptação e resiliência climática, com particular atenção à vulnerabilidade das comunidades, à gestão de riscos climáticos e à construção de soluções sustentáveis.</p>', 2, 9, NULL, 1, '2026-12-08 17:43:32', '2026-12-08 17:43:32'),
(16, 'Avaliação de Impacto Ambiental e Gestão de Riscos Ambientais', 'avaliacao-de-impacto-ambiental-e-gestao-de-riscos-ambientais', '<p>Esta linha aborda os métodos e instrumentos de identificação, previsão, avaliação e mitigação dos impactos ambientais resultantes de actividades humanas e projectos de desenvolvimento. Investiga os processos de avaliação de impacto ambiental, auditoria ambiental, licenciamento e monitoria dos riscos ambientais.</p>', 2, 9, NULL, 1, '2026-12-08 17:44:36', '2026-12-08 17:44:36'),
(17, 'Conservação da Biodiversidade e Gestão dos Ecossistemas', 'conservacao-da-biodiversidade-e-gestao-dos-ecossistemas', '<p>Dedica-se ao estudo da conservação da biodiversidade, protecção dos habitats naturais e gestão sustentável dos ecossistemas terrestres e aquáticos. Procura investigar as ameaças à diversidade biológica, a degradação dos habitats, a restauração ecológica e as estratégias de conservação das espécies.</p>', 2, 9, NULL, 1, '2026-12-08 17:45:35', '2026-12-08 17:45:35'),
(18, 'Gestão de Resíduos Sólidos e Economia Circular', 'gestao-de-residuos-solidos-e-economia-circular', '<p>Esta linha concentra-se na investigação dos sistemas de gestão de resíduos sólidos urbanos, industriais e hospitalares, abrangendo a recolha, separação, tratamento, reciclagem e deposição final. Promove estudos sobre economia circular, valorização de resíduos, redução da poluição e desenvolvimento de modelos sustentáveis de produção e consumo.</p>', 2, 9, NULL, 1, '2026-12-08 17:46:44', '2026-12-08 17:46:44'),
(19, 'Estado, Governação e Administração Pública', 'estado-governacao-e-administracao-publica', '<ul><li>Governação democrática e participação cidadã.</li><li>Reforma do Estado e modernização da administração pública.</li><li>Descentralização e governação local.</li><li>Transparência, prestação de contas e combate à corrupção.</li></ul><p><br></p>', 3, 3, NULL, 1, '2026-12-15 05:49:45', '2026-12-15 05:49:45'),
(20, 'Políticas Públicas, Planeamento e Avaliação', 'politicas-publicas-planeamento-e-avaliacao', '<ul><li>Formulação, implementação e avaliação de políticas públicas.</li><li>Monitoria de programas e projetos de desenvolvimento.</li><li>Planeamento estratégico e gestão pública.</li><li>Evidências científicas na tomada de decisões públicas.</li></ul><p><br></p>', 3, 3, NULL, 1, '2026-12-15 05:50:53', '2026-12-15 05:50:53'),
(21, 'Políticas Sociais e Desenvolvimento Humano', 'politicas-sociais-e-desenvolvimento-humano', '<ul><li>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Políticas de educação, saúde e proteção social.<br>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Pobreza, desigualdades sociais e inclusão.<br>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Género, juventude e desenvolvimento.<br>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Direitos humanos e justiça social.</li></ul><p><br></p>', 3, 3, NULL, 1, '2026-12-15 05:53:44', '2026-12-15 05:53:44'),
(22, 'Psicologia da Educação e Desenvolvimento Humano', 'psicologia-da-educacao-e-desenvolvimento-humano', '<ul><li>Processos psicológicos envolvidos no ensino e na aprendizagem.</li><li>Desenvolvimento cognitivo, emocional e social do indivíduo.</li><li>Dificuldades de aprendizagem e necessidades educativas.</li><li>Motivação, comportamento e desempenho académico.</li><li>Influência da família e da escola no desenvolvimento humano.</li><li>Saúde mental e bem-estar no contexto educativo.</li></ul><p><br></p>', 5, 10, NULL, 1, '2026-12-16 06:19:34', '2026-12-16 06:19:34'),
(23, 'Psicologia Social, das Organizações e dos Recursos Humanos', 'psicologia-social-das-organizacoes-e-dos-recursos-humanos', '<ul><li>Comportamento humano nos contextos sociais e organizacionais.</li><li>Liderança, motivação e satisfação profissional.</li><li>Clima e cultura organizacional.</li><li>Relações interpessoais e gestão de conflitos.</li><li>Gestão e desenvolvimento de recursos humanos.</li><li>Stress ocupacional, produtividade e qualidade de vida no trabalho.</li><li>Inclusão, diversidade e relações sociais.</li></ul><p><br></p>', 5, 10, NULL, 1, '2026-12-16 06:20:59', '2026-12-16 06:20:59'),
(24, 'Psicologia da Saúde e Bem-estar', 'psicologia-da-saude-e-bem-estar', '<ul><li>Saúde mental e equilíbrio psicológico.</li><li>Prevenção e intervenção em problemas psicológicos.</li><li>Stress, ansiedade e depressão.</li><li>Promoção da saúde e qualidade de vida.</li><li>Comportamentos de risco e estilos de vida saudáveis.</li><li>Psicologia clínica e comunitária.</li><li>Resiliência e estratégias de enfrentamento de situações difíceis.</li></ul><p><br></p>', 5, 2, NULL, 1, '2026-12-16 06:22:37', '2026-12-16 06:22:37');

-- --------------------------------------------------------

--
-- Table structure for table `research_line_researcher`
--

CREATE TABLE `research_line_researcher` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_line_id` bigint(20) UNSIGNED NOT NULL,
  `researcher_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `research_line_researcher`
--

INSERT INTO `research_line_researcher` (`id`, `research_line_id`, `researcher_id`, `created_at`, `updated_at`) VALUES
(2, 1, 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `research_policies`
--

CREATE TABLE `research_policies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `document_file_path` varchar(255) NOT NULL,
  `version_year` int(11) NOT NULL DEFAULT 2026,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `research_policies`
--

INSERT INTO `research_policies` (`id`, `title`, `category`, `description`, `document_file_path`, `version_year`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Desenvolimento de um sistema informatizado', 'regulamento_geral', 'sdhjhsdfjhjsdf\nsafdjhhafsj\n', 'policies/01M6BTDZBHKTW6K246P4GNV7VP.pdf', 2026, 1, '2026-11-01 13:07:45', '2026-11-01 13:07:45');

-- --------------------------------------------------------

--
-- Table structure for table `research_projects`
--

CREATE TABLE `research_projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `abstract` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `status` enum('pending_validation','searching_funds','portfolio','funded','in_execution','completed','rejected') NOT NULL DEFAULT 'pending_validation',
  `requested_budget` decimal(15,2) DEFAULT 0.00,
  `approved_budget` decimal(15,2) DEFAULT 0.00,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_funded` tinyint(1) NOT NULL DEFAULT 0,
  `project_file_path` varchar(255) DEFAULT NULL,
  `coordinator_id` bigint(20) UNSIGNED DEFAULT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `funding_agency` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `external_proponent_name` varchar(255) DEFAULT NULL,
  `external_proponent_email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `research_projects`
--

INSERT INTO `research_projects` (`id`, `title`, `abstract`, `description`, `status`, `requested_budget`, `approved_budget`, `start_date`, `end_date`, `is_funded`, `project_file_path`, `coordinator_id`, `knowledge_area_id`, `organic_unit_id`, `funding_agency`, `created_at`, `updated_at`, `deleted_at`, `is_public`, `external_proponent_name`, `external_proponent_email`) VALUES
(1, 'congresso internacional', 'O Congresso Internacional de Ciência, Tecnologia e Desenvolvimento refere-se a um evento de destaque no cenário académico global em 2026, dependendo da instituição organizadora. O principal destaque em Moçambique é a edição organizada pela Universidade Rovuma (UniRovuma) na província de Nampula', NULL, 'in_execution', 100000.00, 0.00, '2026-08-04', '2026-08-04', 1, 'projects/docs/01KZQRKBF54Y6Q9X3XQ2XJXMQ9.pdf', NULL, 1, NULL, 'Uniao Europeia', '2026-08-11 04:36:45', '2026-11-01 13:08:19', NULL, 1, NULL, NULL),
(2, 'fcgvhbjn dsbfhguaweygdewgUDYUGD Fd', 'cggvgvgb ggggggggggggggcgzf\nsffdfdfdfd vdsguyfdhs cdhfbygc f\nsdhyhgfyhgbdv sd d sdh shdfhbhsd\ndfsjndsjhfjmsjdf dfshbjsdf', NULL, 'portfolio', 0.00, 0.00, NULL, NULL, 0, 'projects/lZ1A6vFnHTX4hRtcl4YY3wc4PuusbV2Fyj69Wrfg.pdf', NULL, 1, 1, NULL, '2026-09-03 10:11:51', '2026-09-03 10:21:58', NULL, 0, 'Ntwali Chance Filme', 'ntwalichancefilme@gmail.com'),
(3, 'AGRONEGOCIO', 'SUISSE CONTACT\n', NULL, 'completed', 1.00, 0.00, '2019-06-01', '2020-08-28', 1, NULL, NULL, 1, NULL, 'SUISSE CONTACT', '2026-12-15 10:30:34', '2026-12-15 10:30:34', NULL, 0, NULL, NULL),
(4, 'Universidade Rovuma - Faculdade de Direito', NULL, NULL, 'pending_validation', 29.22, 1869.98, '2023-05-20', '2025-12-30', 1, NULL, NULL, 1, NULL, 'FNI', '2026-12-15 10:48:53', '2026-12-15 10:48:53', NULL, 0, NULL, NULL),
(5, 'Universidade Rovuma - Faculdade de Direito', NULL, NULL, 'completed', 200000.00, 12600000.00, '2023-05-30', '2025-09-30', 1, NULL, NULL, 1, NULL, 'FDI', '2026-12-15 10:54:15', '2026-12-15 10:54:15', NULL, 0, NULL, NULL),
(6, 'FARMACOLOGIA', NULL, NULL, 'completed', 275.00, 0.00, '2024-09-01', '2025-09-30', 1, NULL, NULL, 1, NULL, 'CNPq - Brasil', '2026-12-15 11:05:19', '2026-12-15 11:05:19', NULL, 1, NULL, NULL),
(7, 'Agricultura', NULL, NULL, 'in_execution', 10604800.00, 0.00, '2023-03-31', '2027-03-31', 1, NULL, NULL, 1, NULL, 'BAD', '2026-12-15 11:13:47', '2026-12-15 11:13:47', NULL, 0, NULL, NULL),
(8, 'Agricultura e Seguranca Alimentar', NULL, NULL, 'completed', 1614600.00, 0.00, '2022-01-02', '2023-01-02', 1, NULL, NULL, 1, NULL, 'Governo Alemão', '2026-12-15 11:20:02', '2026-12-15 11:20:02', NULL, 0, NULL, NULL),
(9, 'Segurança Alimentar', NULL, NULL, 'completed', 138000.00, 0.00, '2023-01-01', '2023-12-31', 1, NULL, NULL, 1, NULL, 'Governo Alemão', '2026-12-15 11:26:48', '2026-12-15 11:26:48', NULL, 0, NULL, NULL),
(10, 'Fertilidade dos Solos', NULL, NULL, 'completed', 7000000.00, 0.00, '2024-01-01', '2025-12-31', 1, NULL, NULL, 1, NULL, 'FDI', '2026-12-15 11:33:18', '2026-12-15 11:33:18', NULL, 0, NULL, NULL),
(11, 'Etnobotânica', NULL, NULL, 'completed', 5.87, 0.00, '2022-11-15', '2025-09-12', 1, NULL, NULL, 1, NULL, 'Montepuez Ruby Mining Limitada (Ruby)			', '2026-12-15 11:52:09', '2026-12-15 11:52:09', NULL, 0, NULL, NULL),
(12, 'Educação e Tecnologias', NULL, NULL, 'completed', 5000.00, 5.00, '2024-01-06', '2025-01-11', 1, NULL, NULL, 1, NULL, 'FDI', '2026-12-18 09:27:32', '2026-12-18 09:27:32', NULL, 0, NULL, NULL),
(13, 'Cultura', NULL, NULL, 'completed', 3.00, 3000000.00, '2023-08-23', '2025-12-03', 1, NULL, NULL, 1, NULL, 'Governo Brasileiro ', '2026-12-18 09:51:34', '2026-12-18 09:51:34', NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `research_project_coordinator`
--

CREATE TABLE `research_project_coordinator` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_project_id` bigint(20) UNSIGNED NOT NULL,
  `researcher_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `research_project_coordinator`
--

INSERT INTO `research_project_coordinator` (`id`, `research_project_id`, `researcher_id`, `created_at`, `updated_at`) VALUES
(1, 3, 72, '2026-12-15 10:30:35', '2026-12-15 10:30:35'),
(2, 4, 48, '2026-12-15 10:48:53', '2026-12-15 10:48:53'),
(3, 5, 48, '2026-12-15 10:54:15', '2026-12-15 10:54:15'),
(4, 6, 38, '2026-12-15 11:05:19', '2026-12-15 11:05:19'),
(5, 7, 9, '2026-12-15 11:13:47', '2026-12-15 11:13:47'),
(6, 8, 9, '2026-12-15 11:20:02', '2026-12-15 11:20:02'),
(7, 9, 9, '2026-12-15 11:26:48', '2026-12-15 11:26:48'),
(8, 10, 9, '2026-12-15 11:33:18', '2026-12-15 11:33:18'),
(9, 11, 67, '2026-12-15 11:52:09', '2026-12-15 11:52:09'),
(10, 12, 7, '2026-12-18 09:27:32', '2026-12-18 09:27:32'),
(11, 13, 45, '2026-12-18 09:51:34', '2026-12-18 09:51:34');

-- --------------------------------------------------------

--
-- Table structure for table `research_project_organic_unit`
--

CREATE TABLE `research_project_organic_unit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_project_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `research_project_organic_unit`
--

INSERT INTO `research_project_organic_unit` (`id`, `research_project_id`, `organic_unit_id`, `created_at`, `updated_at`) VALUES
(1, 2, 1, '2026-12-08 13:23:10', '2026-12-08 13:23:10'),
(2, 3, 8, '2026-12-15 10:30:35', '2026-12-15 10:30:35'),
(3, 4, 11, '2026-12-15 10:48:53', '2026-12-15 10:48:53'),
(4, 5, 11, '2026-12-15 10:54:15', '2026-12-15 10:54:15'),
(5, 6, 12, '2026-12-15 11:05:19', '2026-12-15 11:05:19'),
(6, 7, 7, '2026-12-15 11:13:47', '2026-12-15 11:13:47'),
(7, 8, 7, '2026-12-15 11:20:02', '2026-12-15 11:20:02'),
(8, 9, 7, '2026-12-15 11:26:48', '2026-12-15 11:26:48'),
(9, 10, 7, '2026-12-15 11:33:18', '2026-12-15 11:33:18'),
(10, 11, 16, '2026-12-15 11:52:09', '2026-12-15 11:52:09'),
(11, 12, 5, '2026-12-18 09:27:32', '2026-12-18 09:27:32'),
(12, 13, 17, '2026-12-18 09:51:34', '2026-12-18 09:51:34');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2026-08-06 17:03:53', '2026-11-30 06:31:09'),
(2, 'Gestor', 'web', '2026-10-27 06:32:21', '2026-10-27 06:32:21'),
(3, 'gestor_fae', 'web', '2026-11-30 06:43:07', '2026-11-30 06:43:07'),
(4, 'super_admin', 'web', '2026-11-30 17:33:35', '2026-11-30 17:33:35'),
(5, 'docente_formacao', 'web', '2026-11-30 17:52:33', '2026-11-30 17:52:33');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 4),
(2, 1),
(2, 4),
(3, 1),
(3, 4),
(4, 1),
(4, 4),
(5, 1),
(5, 4),
(6, 1),
(6, 4),
(7, 1),
(7, 2),
(7, 4),
(8, 1),
(8, 2),
(8, 4),
(9, 1),
(9, 2),
(9, 4),
(10, 1),
(10, 2),
(10, 4),
(11, 1),
(11, 2),
(11, 4),
(12, 1),
(12, 2),
(12, 4),
(13, 1),
(13, 2),
(13, 4),
(14, 1),
(14, 2),
(14, 4),
(15, 1),
(15, 2),
(15, 4),
(16, 1),
(16, 2),
(16, 4),
(17, 1),
(17, 2),
(17, 4),
(18, 1),
(18, 2),
(18, 4),
(19, 1),
(19, 3),
(19, 4),
(20, 1),
(20, 3),
(20, 4),
(21, 1),
(21, 3),
(21, 4),
(22, 1),
(22, 3),
(22, 4),
(23, 1),
(23, 3),
(23, 4),
(24, 1),
(24, 3),
(24, 4),
(25, 1),
(25, 3),
(25, 4),
(26, 1),
(26, 3),
(26, 4),
(27, 1),
(27, 3),
(27, 4),
(28, 1),
(28, 3),
(28, 4),
(29, 1),
(29, 3),
(29, 4),
(30, 1),
(30, 3),
(30, 4),
(31, 1),
(31, 4),
(32, 1),
(32, 4),
(33, 1),
(33, 4),
(34, 1),
(34, 4),
(35, 1),
(35, 4),
(36, 1),
(36, 4),
(37, 1),
(37, 4),
(38, 1),
(38, 4),
(39, 1),
(39, 4),
(40, 1),
(40, 4),
(41, 1),
(41, 4),
(42, 1),
(42, 4),
(43, 1),
(43, 4),
(44, 1),
(44, 4),
(45, 1),
(45, 4),
(46, 1),
(46, 4),
(47, 1),
(47, 4),
(48, 1),
(48, 4),
(49, 1),
(49, 4),
(50, 1),
(50, 4),
(51, 1),
(51, 4),
(52, 1),
(52, 4),
(53, 1),
(53, 4),
(54, 1),
(54, 4),
(55, 1),
(55, 4),
(56, 1),
(56, 4),
(57, 1),
(57, 4),
(58, 1),
(58, 4),
(59, 1),
(59, 4),
(60, 1),
(60, 4),
(61, 1),
(61, 4),
(62, 1),
(62, 4),
(63, 1),
(63, 4),
(64, 1),
(64, 4),
(65, 1),
(65, 4),
(66, 1),
(66, 4),
(67, 4),
(68, 4),
(69, 4),
(70, 4),
(71, 4),
(72, 4),
(73, 4),
(74, 4),
(75, 4),
(76, 4),
(77, 4),
(78, 4),
(79, 1),
(79, 4),
(80, 1),
(80, 4),
(81, 1),
(81, 4),
(82, 1),
(82, 4),
(83, 1),
(83, 4),
(84, 1),
(84, 4),
(85, 1),
(85, 4),
(86, 1),
(86, 4),
(87, 1),
(87, 4),
(88, 1),
(88, 4),
(89, 1),
(89, 4),
(90, 1),
(90, 4),
(91, 4),
(92, 4),
(93, 4),
(94, 4),
(95, 4),
(96, 4),
(97, 4),
(98, 4),
(99, 4),
(100, 4),
(101, 4),
(102, 4),
(103, 1),
(103, 4),
(104, 1),
(104, 4),
(105, 1),
(105, 4),
(106, 1),
(106, 4),
(107, 1),
(107, 4),
(108, 1),
(108, 4),
(109, 1),
(109, 4),
(110, 1),
(110, 4),
(111, 1),
(111, 4),
(112, 1),
(112, 4),
(113, 1),
(113, 4),
(114, 1),
(114, 4),
(115, 4),
(116, 4),
(117, 4),
(118, 4),
(119, 4),
(120, 4),
(121, 4),
(122, 4),
(123, 4),
(124, 4),
(125, 4),
(126, 4),
(127, 1),
(127, 4),
(128, 1),
(128, 4),
(129, 1),
(129, 4),
(130, 1),
(130, 4),
(131, 1),
(131, 4),
(132, 1),
(132, 4),
(133, 1),
(133, 4),
(134, 1),
(134, 4),
(135, 1),
(135, 4),
(136, 1),
(136, 4),
(137, 1),
(137, 4),
(138, 1),
(138, 4),
(139, 1),
(139, 4),
(140, 1),
(140, 4),
(141, 1),
(141, 4),
(142, 1),
(142, 4),
(143, 1),
(143, 4),
(144, 1),
(144, 4),
(145, 1),
(145, 4),
(146, 1),
(146, 4),
(147, 1),
(147, 4),
(148, 1),
(148, 4),
(149, 1),
(149, 4),
(150, 1),
(150, 4),
(151, 1),
(151, 4),
(152, 1),
(152, 4),
(153, 1),
(153, 4),
(154, 1),
(154, 4),
(155, 1),
(155, 4),
(156, 1),
(156, 4),
(157, 1),
(157, 4),
(158, 1),
(158, 4),
(159, 1),
(159, 4),
(160, 1),
(160, 4),
(161, 1),
(161, 4),
(162, 1),
(162, 4),
(163, 1),
(163, 4),
(164, 1),
(164, 4),
(165, 1),
(165, 4),
(166, 1),
(166, 2),
(166, 4),
(167, 1),
(167, 2),
(167, 4),
(168, 1),
(168, 2),
(168, 4),
(169, 1),
(169, 2),
(169, 4),
(170, 1),
(170, 2),
(170, 4),
(171, 1),
(171, 2),
(171, 4),
(172, 1),
(172, 2),
(172, 4),
(173, 1),
(173, 2),
(173, 4),
(174, 1),
(174, 2),
(174, 4),
(175, 1),
(175, 2),
(175, 4),
(176, 1),
(176, 2),
(176, 4),
(177, 1),
(177, 2),
(177, 4),
(178, 1),
(178, 2),
(178, 4),
(179, 1),
(179, 2),
(179, 4),
(180, 1),
(180, 2),
(180, 4),
(181, 1),
(181, 2),
(181, 4),
(182, 1),
(182, 2),
(182, 4),
(183, 1),
(183, 2),
(183, 4),
(184, 1),
(184, 2),
(184, 4),
(185, 1),
(185, 2),
(185, 4),
(186, 1),
(186, 2),
(186, 4),
(187, 1),
(187, 2),
(187, 4),
(188, 1),
(188, 2),
(188, 4),
(189, 1),
(189, 2),
(189, 4),
(190, 1),
(190, 4),
(191, 1),
(191, 4),
(192, 1),
(192, 4),
(193, 1),
(193, 4),
(194, 1),
(194, 4),
(195, 1),
(195, 4),
(196, 1),
(196, 4),
(197, 1),
(197, 4),
(198, 1),
(198, 4),
(199, 1),
(199, 4),
(200, 1),
(200, 4),
(201, 1),
(201, 4),
(202, 1),
(202, 4),
(203, 1),
(203, 4),
(204, 1),
(204, 4),
(205, 1),
(205, 4),
(206, 1),
(206, 4),
(207, 1),
(207, 4),
(208, 1),
(208, 4),
(209, 1),
(209, 4),
(210, 1),
(210, 4),
(211, 1),
(211, 4),
(212, 1),
(212, 4),
(213, 1),
(213, 4),
(214, 1),
(214, 4),
(215, 1),
(215, 4),
(216, 1),
(216, 4),
(217, 1),
(217, 4),
(218, 1),
(218, 4),
(219, 1),
(219, 4),
(220, 1),
(220, 4),
(221, 1),
(221, 4),
(222, 1),
(222, 4),
(223, 1),
(223, 4),
(224, 1),
(224, 4),
(225, 1),
(225, 4),
(226, 1),
(226, 4),
(227, 1),
(227, 4),
(228, 1),
(228, 4),
(229, 1),
(229, 4),
(230, 1),
(230, 4),
(231, 1),
(231, 4),
(232, 1),
(232, 4),
(233, 1),
(233, 4),
(234, 1),
(234, 4),
(235, 1),
(235, 4),
(236, 1),
(236, 4),
(237, 1),
(237, 4),
(238, 1),
(238, 2),
(238, 4),
(239, 1),
(239, 2),
(239, 4),
(240, 1),
(240, 2),
(240, 4),
(241, 1),
(241, 2),
(241, 4),
(242, 1),
(242, 2),
(242, 4),
(243, 1),
(243, 2),
(243, 4),
(244, 1),
(244, 2),
(244, 4),
(245, 1),
(245, 2),
(245, 4),
(246, 1),
(246, 2),
(246, 4),
(247, 1),
(247, 2),
(247, 4),
(248, 1),
(248, 2),
(248, 4),
(249, 1),
(249, 2),
(249, 4),
(262, 1),
(262, 4),
(263, 1),
(263, 4),
(264, 1),
(264, 4),
(265, 1),
(265, 4),
(266, 1),
(266, 4),
(267, 1),
(267, 4),
(268, 1),
(268, 4),
(269, 1),
(269, 4),
(270, 1),
(270, 4),
(271, 1),
(271, 4),
(272, 1),
(272, 4),
(273, 1),
(273, 4),
(274, 4),
(274, 5),
(275, 4),
(275, 5),
(276, 4),
(276, 5),
(277, 4),
(277, 5),
(278, 4),
(278, 5),
(279, 4),
(279, 5),
(280, 4),
(280, 5),
(281, 4),
(281, 5),
(282, 4),
(282, 5),
(283, 4),
(283, 5),
(284, 4),
(284, 5),
(285, 4),
(285, 5),
(286, 1),
(286, 4),
(287, 1),
(287, 4),
(288, 1),
(288, 4),
(289, 1),
(289, 4),
(290, 1),
(290, 4),
(291, 1),
(291, 4),
(292, 1),
(292, 4),
(293, 1),
(293, 4),
(294, 1),
(294, 4),
(295, 1),
(295, 4),
(296, 1),
(296, 4),
(297, 1),
(297, 4),
(298, 4),
(299, 4),
(300, 4),
(301, 4),
(302, 4),
(303, 4),
(304, 4),
(305, 4),
(306, 1),
(306, 4),
(307, 1),
(307, 4),
(308, 1),
(308, 4),
(309, 1),
(309, 4),
(310, 1),
(310, 4),
(311, 1),
(311, 4),
(312, 1),
(312, 4),
(313, 1),
(313, 4),
(314, 1),
(314, 4),
(315, 1),
(315, 4),
(316, 1),
(316, 4),
(317, 1),
(317, 4),
(318, 1),
(318, 4);

-- --------------------------------------------------------

--
-- Table structure for table `scientific_articles`
--

CREATE TABLE `scientific_articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_name` varchar(255) NOT NULL,
  `author_qualification` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `journal_name` varchar(255) NOT NULL,
  `edition_and_year` varchar(255) NOT NULL,
  `issn_doi` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'Moçambique',
  `publication_year` year(4) NOT NULL DEFAULT 2025,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('b675dkT2EIrUkep6zqauqsiRIPV3ZyQ94LLe4nVC', NULL, '148.251.126.195', 'Mozilla/5.0 (compatible; SERankingBacklinksBot/1.0; +https://seranking.com/backlinks-crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTVnRXJnWkcwY3hrV1JRM0dDa2dic2puT0tPRFp6MkMxcXRESVl3USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L2FnZW5kYSI7czo1OiJyb3V0ZSI7czo2OiJhZ2VuZGEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797837651),
('MDIJvxeV0xqfUnhUu20nfaXM73rSOMjM52cKjyaK', NULL, '148.251.126.195', 'Mozilla/5.0 (compatible; SERankingBacklinksBot/1.0; +https://seranking.com/backlinks-crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVno2MzZ4OW9VZlk1MTcwZE1GZkl4eWl3SHRicWVVY3hENnlmc0RXTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L2N1cnNvcyI7czo1OiJyb3V0ZSI7czo2OiJjdXJzb3MiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797837759),
('oWsTv8GTfCUgDIySg6FOE9DWQvZCw9bz0vT00jOk', NULL, '103.47.145.224', 'Mozilla/5.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXhjbG4ybnlnRGljNUVaS3ZlZFpjcGJITHp3RnJvMTc2alNva1REcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTAyLjIwNy43OC45OSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797837697),
('pk3gWBIJI6infDX3I8ctsr2kPGpjTRK4rHsRJril', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWxTR3hUaWtaSnZkamg5SDhZbUc2bEtoNHJMVEZzWE0yMzZvb3dMayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZXBvc2l0b3JpbyI7czo1OiJyb3V0ZSI7czoxMToicmVwb3NpdG9yaW8iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797840276),
('pULb97xmqroUt8PDuen2Tvg5aYT9iYaVJdTQQcjW', NULL, '197.218.113.22', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZTBoNG1RdWR2Zlh0b3IyVWhqRGdQTVMwUVhHR01RaU56bTBlcGxWMyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797838779),
('uUtghcQWAZGLgvcruYvHisSua8GDPhTtyVykxUhJ', 5, '216.234.211.199', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoid09JOXdiMHRDQ3lId1RTRE9CUlp3TGJEaEVuM21UN1Q5aG1sa3dWUyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjU4OiJodHRwczovL2RjLnVuaXJvdnVtYS5hYy5tei9hZG1pbi9leHRlbnNpb24tcHJvamVjdHMvY3JlYXRlIjtzOjU6InJvdXRlIjtzOjUwOiJmaWxhbWVudC5hZG1pbi5yZXNvdXJjZXMuZXh0ZW5zaW9uLXByb2plY3RzLmNyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjU7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjhmNmY0M2RkMjdmYzI2Y2MwYTM5OGMwMDg0ZjRiNWQ2MTM2ODA4NDMxMzczNTc0MjQ4ZjBkZTZmM2Y2ZmQwMzMiO3M6ODoiZmlsYW1lbnQiO2E6MDp7fX0=', 1797839603),
('VmoU2LJrERAxosWt8DHjCit86TxKidGortGTUg1z', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaHhvUThzUUNnbWtqcldTaEp4bFhsVkkyemxLbERyRXZReTdVbjlNaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTQxOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvaW52ZXN0aWdhZG9yL2FjdHVhbGl6YXIvMj9leHBpcmVzPTE3OTkxMzk3MzUmc2lnbmF0dXJlPTNmNWEzY2U4ZWE0OWYyMTlkMDJkN2I5M2E4NjAxODA0OGQ4M2RhNTFiYjdlMzgzZDI1ZjNmN2QzMTI5NGI5ZjkiO3M6NToicm91dGUiO3M6MjM6InJlc2VhcmNoZXJzLnB1YmxpYy1lZGl0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiY2NkOGMyODIyNDFjOWNkZjNlMDI3NmFmZjk2OGVhMmU0NWNjODMyNzI0YWI2YmU1YzI2MmE3YzMwNzQzZDg3ZCI7fQ==', 1797843851),
('wu86RntAkYgHEbQl10cwmk4TIsKDyWbwhDIDK6bG', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnpyclR3MlhHaEdWWlY5MzhSdU1DVHdVWk1mdmZ0Q09mVHVzRk9ZOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZXBvc2l0b3JpbyI7czo1OiJyb3V0ZSI7czoxMToicmVwb3NpdG9yaW8iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797840244),
('Zy5UznjXjGcg5kzO0VWe8SDteXQ1HiMyHj34YOUL', NULL, '66.249.65.36', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.8127.107 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEIwcXdQU2RCblk2UUd6Wm9jTU5HeTZJemppTTVDS2dpNjVzZUQ4aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvL2EtcGVzcXVpc2Etbm8tbXVuZG8tZGlnaXRhbCI7czo1OiJyb3V0ZSI7czoxNjoicHVibGljYXRpb24uc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797835667);

-- --------------------------------------------------------

--
-- Table structure for table `sub_communities`
--

CREATE TABLE `sub_communities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `community_id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(10) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_communities`
--

INSERT INTO `sub_communities` (`id`, `community_id`, `code`, `name`, `slug`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 2, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(2, 2, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(3, 2, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(4, 2, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(5, 3, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(6, 3, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(7, 3, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(8, 3, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(9, 4, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(10, 4, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(11, 4, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(12, 4, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(13, 5, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(14, 5, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(15, 5, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(16, 5, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(17, 6, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(18, 6, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(19, 6, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(20, 6, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(21, 7, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(22, 7, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(23, 7, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(24, 7, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(25, 8, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(26, 8, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(27, 8, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(28, 8, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(29, 9, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(30, 9, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(31, 9, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(32, 9, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(33, 10, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(34, 10, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(35, 10, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(36, 10, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(37, 11, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(38, 11, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(39, 11, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(40, 11, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(41, 12, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(42, 12, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(43, 12, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(44, 12, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(45, 13, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(46, 13, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(47, 13, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(48, 13, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(49, 14, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(50, 14, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(51, 14, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(52, 14, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(53, 15, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(54, 15, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(55, 15, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:23', '2026-11-30 07:38:23'),
(56, 15, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(57, 16, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(58, 16, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(59, 16, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(60, 16, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(61, 17, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(62, 17, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(63, 17, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(64, 17, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(65, 18, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(66, 18, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(67, 18, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(68, 18, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(69, 19, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(70, 19, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(71, 19, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(72, 19, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(73, 20, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(74, 20, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(75, 20, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(76, 20, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(77, 21, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(78, 21, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(79, 21, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(80, 21, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(81, 22, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(82, 22, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(83, 22, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(84, 22, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(85, 23, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(86, 23, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(87, 23, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(88, 23, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(89, 24, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(90, 24, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(91, 24, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(92, 24, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(93, 25, '1', 'Publicações', 'publicacoes', 1, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(94, 25, '2', 'Trabalhos de conclusão de curso', 'trabalhos-de-conclusao-de-curso', 2, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(95, 25, '3', 'Comunicações orais', 'comunicacoes-orais', 3, '2026-11-30 07:38:24', '2026-11-30 07:38:24'),
(96, 25, '4', 'Linhas de pesquisa', 'linhas-de-pesquisa', 4, '2026-11-30 07:38:24', '2026-11-30 07:38:24');

-- --------------------------------------------------------

--
-- Table structure for table `thesis_defenses_stats`
--

CREATE TABLE `thesis_defenses_stats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `dissertations_count` int(11) NOT NULL DEFAULT 0,
  `theses_count` int(11) NOT NULL DEFAULT 0,
  `reference_year` year(4) NOT NULL DEFAULT 2025,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `orcid` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_type` enum('estudante','docente','investigador','admin','parecerista') NOT NULL DEFAULT 'estudante',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `orcid`, `phone`, `organic_unit_id`, `user_type`, `email_verified_at`, `password`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Ze Ninguem', 'admin@exemplo.com', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$SGMw15L3aWuYN3T1eQsGMekmH1kcu5t65uKZOYGu8C8v3H.IOjdja', 1, NULL, '2026-08-06 17:00:45', '2026-12-08 12:49:44'),
(2, 'Alberto Sabonete', 'sabonete@exemplo.com', NULL, NULL, 1, 'docente', NULL, '$2y$12$RG9SXKntubBKFarzbr8nReynrwqP5AQCcUMeJolfP/PVHeRoPPSUe', 1, NULL, '2026-08-11 04:47:55', '2026-11-30 06:43:36'),
(3, 'Vanito Viriato Frei', 'vfrei@unirovuma.ac.mz', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$p7KqXslBkGtXlHx/Z8scne7KlTP70cPqxt9OLG1WzL2V2r74q7Qbu', 1, 'IeZvj2RY5t5A6dEhlNyh5s2fZYxOg1q34Yzx8ZYOUQJcoGkprrJYS4RdNi7X', '2026-11-26 07:15:42', '2026-11-26 07:15:42'),
(4, 'Crissantos Reveque', 'creveque@unirovuma.ac.mz', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$rvLViGCE8e9HAiguyU0RCeKRZcsgoBEYBhn/R7C5OvbiaG/ITQeXS', 1, NULL, '2026-11-26 07:16:23', '2026-11-26 07:16:23'),
(5, 'Jenete Azizi ', 'jazizi@unirovuma.ac.mz', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$sMP7axtTny9ibGvq8kUiiubETDT00lPfgLYXCLnw.VEDpEeMBzKfa', 1, NULL, '2026-11-26 07:20:23', '2026-11-26 07:20:23'),
(6, 'Alberto Corajoso', 'ntwalichancefilme@gmail.com', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$RDmT/4X7x1u5nkc30YBZfO9f5CCC48b335HY.qnczPDG7az7MUKAK', 1, NULL, '2026-11-30 16:23:20', '2026-11-30 17:52:50'),
(7, 'Calisto Adelino Silvestre', 'silvestremona2008@gmail.com', NULL, NULL, 4, 'estudante', NULL, '$2y$12$MBnAugqizutrtAXMavf9yu/V9FG5qprgDBW1sqCnm5Wh7h/5LY4sO', 1, 'ZASBrtX34r5dTZ4c7fe9Th3CutC8kZXXM9Fxlx90Oc2ixtDZribuQS9s0MI8', '2026-12-08 08:10:27', '2026-12-08 12:49:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `book_chapters`
--
ALTER TABLE `book_chapters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `book_chapters_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `collections_sub_community_id_foreign` (`sub_community_id`),
  ADD KEY `collections_document_type_id_foreign` (`document_type_id`),
  ADD KEY `collections_community_id_sub_community_id_index` (`community_id`,`sub_community_id`);

--
-- Indexes for table `communities`
--
ALTER TABLE `communities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `communities_number_unique` (`number`),
  ADD UNIQUE KEY `communities_slug_unique` (`slug`),
  ADD KEY `communities_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `cooperation_agreements`
--
ALTER TABLE `cooperation_agreements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cooperation_agreements_agreement_number_unique` (`agreement_number`),
  ADD KEY `cooperation_agreements_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `cooperation_agreements_focal_point_id_foreign` (`focal_point_id`);

--
-- Indexes for table `cooperation_projects`
--
ALTER TABLE `cooperation_projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cooperation_projects_coordinator_id_foreign` (`coordinator_id`),
  ADD KEY `cooperation_projects_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `cooperation_projects_knowledge_area_id_foreign` (`knowledge_area_id`);

--
-- Indexes for table `cooperation_project_organic_unit`
--
ALTER TABLE `cooperation_project_organic_unit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coop_proj_unit_unique` (`cooperation_project_id`,`organic_unit_id`),
  ADD KEY `cooperation_project_organic_unit_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `cooperation_project_researcher`
--
ALTER TABLE `cooperation_project_researcher`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coop_proj_researcher_unique` (`cooperation_project_id`,`researcher_id`),
  ADD KEY `cooperation_project_researcher_researcher_id_foreign` (`researcher_id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `courses_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `docentes_em_formacao`
--
ALTER TABLE `docentes_em_formacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `docentes_em_formacao_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `docentes_em_formacao_user_id_foreign` (`user_id`);

--
-- Indexes for table `document_types`
--
ALTER TABLE `document_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `document_types_name_unique` (`name`),
  ADD UNIQUE KEY `document_types_slug_unique` (`slug`);

--
-- Indexes for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evaluations_evaluable_type_evaluable_id_index` (`evaluable_type`,`evaluable_id`),
  ADD KEY `evaluations_reviewer_id_foreign` (`reviewer_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `events_slug_unique` (`slug`),
  ADD KEY `events_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `events_user_id_foreign` (`user_id`);

--
-- Indexes for table `extension_projects`
--
ALTER TABLE `extension_projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `extension_projects_coordinator_id_foreign` (`coordinator_id`),
  ADD KEY `extension_projects_knowledge_area_id_foreign` (`knowledge_area_id`);

--
-- Indexes for table `extension_project_coordinator`
--
ALTER TABLE `extension_project_coordinator`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ext_proj_coord_unique` (`extension_project_id`,`researcher_id`),
  ADD KEY `extension_project_coordinator_researcher_id_foreign` (`researcher_id`);

--
-- Indexes for table `extension_project_organic_unit`
--
ALTER TABLE `extension_project_organic_unit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ext_proj_unit_unique` (`extension_project_id`,`organic_unit_id`),
  ADD KEY `extension_project_organic_unit_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `innovation_projects`
--
ALTER TABLE `innovation_projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `innovation_projects_inventor_id_foreign` (`inventor_id`),
  ADD KEY `innovation_projects_knowledge_area_id_foreign` (`knowledge_area_id`);

--
-- Indexes for table `innovation_project_organic_unit`
--
ALTER TABLE `innovation_project_organic_unit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `innov_proj_unit_unique` (`innovation_project_id`,`organic_unit_id`),
  ADD KEY `innovation_project_organic_unit_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `innovation_project_researcher`
--
ALTER TABLE `innovation_project_researcher`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `innov_proj_researcher_unique` (`innovation_project_id`,`researcher_id`),
  ADD KEY `innovation_project_researcher_researcher_id_foreign` (`researcher_id`);

--
-- Indexes for table `institutional_infos`
--
ALTER TABLE `institutional_infos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `institutional_infos_type_unique` (`type`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `knowledge_areas`
--
ALTER TABLE `knowledge_areas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `knowledge_areas_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menus_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `officials`
--
ALTER TABLE `officials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `officials_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `official_documents`
--
ALTER TABLE `official_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `official_documents_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `organic_units`
--
ALTER TABLE `organic_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `organic_units_sigla_unique` (`sigla`),
  ADD UNIQUE KEY `organic_units_slug_unique` (`slug`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_slug_unique` (`slug`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `posts_user_id_foreign` (`user_id`),
  ADD KEY `posts_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `project_user`
--
ALTER TABLE `project_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_user_research_project_id_foreign` (`research_project_id`),
  ADD KEY `project_user_user_id_foreign` (`user_id`);

--
-- Indexes for table `publications`
--
ALTER TABLE `publications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `publications_slug_unique` (`slug`),
  ADD KEY `publications_user_id_foreign` (`user_id`),
  ADD KEY `publications_document_type_id_foreign` (`document_type_id`),
  ADD KEY `publications_knowledge_area_id_foreign` (`knowledge_area_id`),
  ADD KEY `publications_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `publications_course_id_foreign` (`course_id`),
  ADD KEY `publications_community_id_foreign` (`community_id`),
  ADD KEY `publications_sub_community_id_foreign` (`sub_community_id`),
  ADD KEY `publications_collection_id_foreign` (`collection_id`);

--
-- Indexes for table `publication_access_logs`
--
ALTER TABLE `publication_access_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `publication_access_logs_publication_id_foreign` (`publication_id`);

--
-- Indexes for table `publication_policies`
--
ALTER TABLE `publication_policies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `published_books`
--
ALTER TABLE `published_books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `published_books_user_id_foreign` (`user_id`);

--
-- Indexes for table `relatorios_progresso`
--
ALTER TABLE `relatorios_progresso`
  ADD PRIMARY KEY (`id`),
  ADD KEY `relatorios_progresso_docente_em_formacao_id_foreign` (`docente_em_formacao_id`),
  ADD KEY `relatorios_progresso_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `researchers`
--
ALTER TABLE `researchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `researchers_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `research_lines`
--
ALTER TABLE `research_lines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `research_lines_slug_unique` (`slug`),
  ADD KEY `research_lines_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `research_lines_knowledge_area_id_foreign` (`knowledge_area_id`),
  ADD KEY `research_lines_course_id_foreign` (`course_id`);

--
-- Indexes for table `research_line_researcher`
--
ALTER TABLE `research_line_researcher`
  ADD PRIMARY KEY (`id`),
  ADD KEY `research_line_researcher_research_line_id_foreign` (`research_line_id`),
  ADD KEY `research_line_researcher_researcher_id_foreign` (`researcher_id`);

--
-- Indexes for table `research_policies`
--
ALTER TABLE `research_policies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `research_projects`
--
ALTER TABLE `research_projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `research_projects_coordinator_id_foreign` (`coordinator_id`),
  ADD KEY `research_projects_knowledge_area_id_foreign` (`knowledge_area_id`),
  ADD KEY `research_projects_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `research_project_coordinator`
--
ALTER TABLE `research_project_coordinator`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `res_proj_coord_unique` (`research_project_id`,`researcher_id`),
  ADD KEY `research_project_coordinator_researcher_id_foreign` (`researcher_id`);

--
-- Indexes for table `research_project_organic_unit`
--
ALTER TABLE `research_project_organic_unit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `res_proj_unit_unique` (`research_project_id`,`organic_unit_id`),
  ADD KEY `research_project_organic_unit_organic_unit_id_foreign` (`organic_unit_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `scientific_articles`
--
ALTER TABLE `scientific_articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scientific_articles_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sub_communities`
--
ALTER TABLE `sub_communities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sub_communities_community_id_slug_unique` (`community_id`,`slug`);

--
-- Indexes for table `thesis_defenses_stats`
--
ALTER TABLE `thesis_defenses_stats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `thesis_defenses_stats_organic_unit_id_foreign` (`organic_unit_id`),
  ADD KEY `thesis_defenses_stats_course_id_foreign` (`course_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_orcid_unique` (`orcid`),
  ADD KEY `users_organic_unit_id_foreign` (`organic_unit_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `book_chapters`
--
ALTER TABLE `book_chapters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=461;

--
-- AUTO_INCREMENT for table `communities`
--
ALTER TABLE `communities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `cooperation_agreements`
--
ALTER TABLE `cooperation_agreements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cooperation_projects`
--
ALTER TABLE `cooperation_projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `cooperation_project_organic_unit`
--
ALTER TABLE `cooperation_project_organic_unit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `cooperation_project_researcher`
--
ALTER TABLE `cooperation_project_researcher`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `docentes_em_formacao`
--
ALTER TABLE `docentes_em_formacao`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `document_types`
--
ALTER TABLE `document_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `evaluations`
--
ALTER TABLE `evaluations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `extension_projects`
--
ALTER TABLE `extension_projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `extension_project_coordinator`
--
ALTER TABLE `extension_project_coordinator`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `extension_project_organic_unit`
--
ALTER TABLE `extension_project_organic_unit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `innovation_projects`
--
ALTER TABLE `innovation_projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `innovation_project_organic_unit`
--
ALTER TABLE `innovation_project_organic_unit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `innovation_project_researcher`
--
ALTER TABLE `innovation_project_researcher`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `institutional_infos`
--
ALTER TABLE `institutional_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `knowledge_areas`
--
ALTER TABLE `knowledge_areas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `officials`
--
ALTER TABLE `officials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `official_documents`
--
ALTER TABLE `official_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organic_units`
--
ALTER TABLE `organic_units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=319;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `project_user`
--
ALTER TABLE `project_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `publications`
--
ALTER TABLE `publications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `publication_access_logs`
--
ALTER TABLE `publication_access_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=636;

--
-- AUTO_INCREMENT for table `publication_policies`
--
ALTER TABLE `publication_policies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `published_books`
--
ALTER TABLE `published_books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `relatorios_progresso`
--
ALTER TABLE `relatorios_progresso`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `researchers`
--
ALTER TABLE `researchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `research_lines`
--
ALTER TABLE `research_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `research_line_researcher`
--
ALTER TABLE `research_line_researcher`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `research_policies`
--
ALTER TABLE `research_policies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `research_projects`
--
ALTER TABLE `research_projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `research_project_coordinator`
--
ALTER TABLE `research_project_coordinator`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `research_project_organic_unit`
--
ALTER TABLE `research_project_organic_unit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `scientific_articles`
--
ALTER TABLE `scientific_articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sub_communities`
--
ALTER TABLE `sub_communities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT for table `thesis_defenses_stats`
--
ALTER TABLE `thesis_defenses_stats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `book_chapters`
--
ALTER TABLE `book_chapters`
  ADD CONSTRAINT `book_chapters_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `collections`
--
ALTER TABLE `collections`
  ADD CONSTRAINT `collections_community_id_foreign` FOREIGN KEY (`community_id`) REFERENCES `communities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `collections_document_type_id_foreign` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `collections_sub_community_id_foreign` FOREIGN KEY (`sub_community_id`) REFERENCES `sub_communities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `communities`
--
ALTER TABLE `communities`
  ADD CONSTRAINT `communities_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cooperation_agreements`
--
ALTER TABLE `cooperation_agreements`
  ADD CONSTRAINT `cooperation_agreements_focal_point_id_foreign` FOREIGN KEY (`focal_point_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `cooperation_agreements_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cooperation_projects`
--
ALTER TABLE `cooperation_projects`
  ADD CONSTRAINT `cooperation_projects_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `researchers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cooperation_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `cooperation_projects_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cooperation_project_organic_unit`
--
ALTER TABLE `cooperation_project_organic_unit`
  ADD CONSTRAINT `cooperation_project_organic_unit_cooperation_project_id_foreign` FOREIGN KEY (`cooperation_project_id`) REFERENCES `cooperation_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cooperation_project_organic_unit_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cooperation_project_researcher`
--
ALTER TABLE `cooperation_project_researcher`
  ADD CONSTRAINT `cooperation_project_researcher_cooperation_project_id_foreign` FOREIGN KEY (`cooperation_project_id`) REFERENCES `cooperation_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cooperation_project_researcher_researcher_id_foreign` FOREIGN KEY (`researcher_id`) REFERENCES `researchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`);

--
-- Constraints for table `docentes_em_formacao`
--
ALTER TABLE `docentes_em_formacao`
  ADD CONSTRAINT `docentes_em_formacao_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `docentes_em_formacao_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD CONSTRAINT `evaluations_reviewer_id_foreign` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `events_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `extension_projects`
--
ALTER TABLE `extension_projects`
  ADD CONSTRAINT `extension_projects_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `researchers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `extension_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `extension_project_coordinator`
--
ALTER TABLE `extension_project_coordinator`
  ADD CONSTRAINT `extension_project_coordinator_extension_project_id_foreign` FOREIGN KEY (`extension_project_id`) REFERENCES `extension_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `extension_project_coordinator_researcher_id_foreign` FOREIGN KEY (`researcher_id`) REFERENCES `researchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `extension_project_organic_unit`
--
ALTER TABLE `extension_project_organic_unit`
  ADD CONSTRAINT `extension_project_organic_unit_extension_project_id_foreign` FOREIGN KEY (`extension_project_id`) REFERENCES `extension_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `extension_project_organic_unit_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `innovation_projects`
--
ALTER TABLE `innovation_projects`
  ADD CONSTRAINT `innovation_projects_inventor_id_foreign` FOREIGN KEY (`inventor_id`) REFERENCES `researchers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `innovation_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `innovation_project_organic_unit`
--
ALTER TABLE `innovation_project_organic_unit`
  ADD CONSTRAINT `innovation_project_organic_unit_innovation_project_id_foreign` FOREIGN KEY (`innovation_project_id`) REFERENCES `innovation_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `innovation_project_organic_unit_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `innovation_project_researcher`
--
ALTER TABLE `innovation_project_researcher`
  ADD CONSTRAINT `innovation_project_researcher_innovation_project_id_foreign` FOREIGN KEY (`innovation_project_id`) REFERENCES `innovation_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `innovation_project_researcher_researcher_id_foreign` FOREIGN KEY (`researcher_id`) REFERENCES `researchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `knowledge_areas`
--
ALTER TABLE `knowledge_areas`
  ADD CONSTRAINT `knowledge_areas_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `menus_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `officials`
--
ALTER TABLE `officials`
  ADD CONSTRAINT `officials_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `official_documents`
--
ALTER TABLE `official_documents`
  ADD CONSTRAINT `official_documents_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `project_user`
--
ALTER TABLE `project_user`
  ADD CONSTRAINT `project_user_research_project_id_foreign` FOREIGN KEY (`research_project_id`) REFERENCES `research_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `publications`
--
ALTER TABLE `publications`
  ADD CONSTRAINT `publications_collection_id_foreign` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `publications_community_id_foreign` FOREIGN KEY (`community_id`) REFERENCES `communities` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `publications_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  ADD CONSTRAINT `publications_document_type_id_foreign` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`),
  ADD CONSTRAINT `publications_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`),
  ADD CONSTRAINT `publications_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`),
  ADD CONSTRAINT `publications_sub_community_id_foreign` FOREIGN KEY (`sub_community_id`) REFERENCES `sub_communities` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `publications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `publication_access_logs`
--
ALTER TABLE `publication_access_logs`
  ADD CONSTRAINT `publication_access_logs_publication_id_foreign` FOREIGN KEY (`publication_id`) REFERENCES `publications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `published_books`
--
ALTER TABLE `published_books`
  ADD CONSTRAINT `published_books_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `relatorios_progresso`
--
ALTER TABLE `relatorios_progresso`
  ADD CONSTRAINT `relatorios_progresso_docente_em_formacao_id_foreign` FOREIGN KEY (`docente_em_formacao_id`) REFERENCES `docentes_em_formacao` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `relatorios_progresso_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `researchers`
--
ALTER TABLE `researchers`
  ADD CONSTRAINT `researchers_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `research_lines`
--
ALTER TABLE `research_lines`
  ADD CONSTRAINT `research_lines_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_lines_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`),
  ADD CONSTRAINT `research_lines_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_line_researcher`
--
ALTER TABLE `research_line_researcher`
  ADD CONSTRAINT `research_line_researcher_research_line_id_foreign` FOREIGN KEY (`research_line_id`) REFERENCES `research_lines` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_line_researcher_researcher_id_foreign` FOREIGN KEY (`researcher_id`) REFERENCES `researchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_projects`
--
ALTER TABLE `research_projects`
  ADD CONSTRAINT `research_projects_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `researchers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `research_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`),
  ADD CONSTRAINT `research_projects_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`);

--
-- Constraints for table `research_project_coordinator`
--
ALTER TABLE `research_project_coordinator`
  ADD CONSTRAINT `research_project_coordinator_research_project_id_foreign` FOREIGN KEY (`research_project_id`) REFERENCES `research_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_project_coordinator_researcher_id_foreign` FOREIGN KEY (`researcher_id`) REFERENCES `researchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_project_organic_unit`
--
ALTER TABLE `research_project_organic_unit`
  ADD CONSTRAINT `research_project_organic_unit_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_project_organic_unit_research_project_id_foreign` FOREIGN KEY (`research_project_id`) REFERENCES `research_projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scientific_articles`
--
ALTER TABLE `scientific_articles`
  ADD CONSTRAINT `scientific_articles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sub_communities`
--
ALTER TABLE `sub_communities`
  ADD CONSTRAINT `sub_communities_community_id_foreign` FOREIGN KEY (`community_id`) REFERENCES `communities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `thesis_defenses_stats`
--
ALTER TABLE `thesis_defenses_stats`
  ADD CONSTRAINT `thesis_defenses_stats_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `thesis_defenses_stats_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
