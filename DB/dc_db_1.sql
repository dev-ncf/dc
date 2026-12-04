-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 10:50 AM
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
('direccao-cientifica-unirovuma-cache-77de68daecd823babbb58edb1c8e14d7106e83bb', 'i:1;', 1796221659),
('direccao-cientifica-unirovuma-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer', 'i:1796221659;', 1796221659),
('direccao-cientifica-unirovuma-cache-ip_geo_157.55.39.16', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796392092),
('direccao-cientifica-unirovuma-cache-ip_geo_157.55.39.52', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796392352),
('direccao-cientifica-unirovuma-cache-ip_geo_157.55.39.53', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796393915),
('direccao-cientifica-unirovuma-cache-ip_geo_157.55.39.56', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796394534),
('direccao-cientifica-unirovuma-cache-ip_geo_157.55.39.58', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796349600),
('direccao-cientifica-unirovuma-cache-ip_geo_158.69.117.45', 'a:2:{s:7:\"country\";s:6:\"Canada\";s:4:\"city\";s:8:\"Montreal\";}', 1796228482),
('direccao-cientifica-unirovuma-cache-ip_geo_158.69.55.148', 'a:2:{s:7:\"country\";s:6:\"Canada\";s:4:\"city\";s:8:\"Montreal\";}', 1796224152),
('direccao-cientifica-unirovuma-cache-ip_geo_207.46.13.107', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796285459),
('direccao-cientifica-unirovuma-cache-ip_geo_207.46.13.7', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:6:\"Quincy\";}', 1796350736),
('direccao-cientifica-unirovuma-cache-ip_geo_216.73.216.176', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:8:\"Columbus\";}', 1796225046),
('direccao-cientifica-unirovuma-cache-ip_geo_40.77.167.241', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Boydton\";}', 1796397743),
('direccao-cientifica-unirovuma-cache-ip_geo_40.77.167.68', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1796457444),
('direccao-cientifica-unirovuma-cache-ip_geo_52.167.144.161', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1796456651),
('direccao-cientifica-unirovuma-cache-ip_geo_52.167.144.189', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1796456603),
('direccao-cientifica-unirovuma-cache-ip_geo_52.167.144.197', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Boydton\";}', 1796392096),
('direccao-cientifica-unirovuma-cache-ip_geo_52.167.144.204', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Boydton\";}', 1796346925),
('direccao-cientifica-unirovuma-cache-ip_geo_52.167.144.212', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1796457403),
('direccao-cientifica-unirovuma-cache-ip_geo_52.167.144.228', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Boydton\";}', 1796285454),
('direccao-cientifica-unirovuma-cache-ip_geo_66.249.65.42', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:13:\"Mountain View\";}', 1796315792),
('direccao-cientifica-unirovuma-cache-ip_geo_66.249.65.43', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:13:\"Mountain View\";}', 1796317839),
('direccao-cientifica-unirovuma-cache-ip_geo_66.249.65.44', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:13:\"Mountain View\";}', 1796429627),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.227.147', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796391710),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.242.19', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796225861),
('direccao-cientifica-unirovuma-cache-ip_geo_74.7.242.21', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:7:\"Atlanta\";}', 1796303933),
('direccao-cientifica-unirovuma-cache-ip_geo_79.137.67.90', 'a:2:{s:7:\"country\";s:6:\"France\";s:4:\"city\";s:7:\"Roubaix\";}', 1796424346),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:153e6d6545f380f71f3253e312fb1efa77c8f9bb', 'i:1;', 1796368460),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:153e6d6545f380f71f3253e312fb1efa77c8f9bb:timer', 'i:1796368460;', 1796368460),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:3a5ccfdeb715e8711f33b4f4070c65afab102a2a', 'i:1;', 1796296317),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:3a5ccfdeb715e8711f33b4f4070c65afab102a2a:timer', 'i:1796296317;', 1796296317),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:585ac270ea4f784491fac26a529ec1097b90ffa8', 'i:1;', 1796226108),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:585ac270ea4f784491fac26a529ec1097b90ffa8:timer', 'i:1796226108;', 1796226108),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:6e8f2303c320377dd8467e3f5cbacca1cbe69adb', 'i:1;', 1796195733),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:6e8f2303c320377dd8467e3f5cbacca1cbe69adb:timer', 'i:1796195733;', 1796195733),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:7f41bf843de15fdb986a731d7d32e854417e0f6d', 'i:1;', 1796373201),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:7f41bf843de15fdb986a731d7d32e854417e0f6d:timer', 'i:1796373201;', 1796373201),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:9874b88b170d25b2aa55d7e1b1f52626aa4ea141', 'i:1;', 1796252465),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:9874b88b170d25b2aa55d7e1b1f52626aa4ea141:timer', 'i:1796252465;', 1796252465),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:1;', 1796376733),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1796376733;', 1796376733),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:d28555fe1b99a4c74401dfe329df3ec4fa5005fe', 'i:1;', 1796212139),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:d28555fe1b99a4c74401dfe329df3ec4fa5005fe:timer', 'i:1796212139;', 1796212139),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:f940f3b065d4c95042d6404a503719d9e54f2434', 'i:1;', 1796138278),
('direccao-cientifica-unirovuma-cache-livewire-rate-limiter:f940f3b065d4c95042d6404a503719d9e54f2434:timer', 'i:1796138278;', 1796138278),
('direccao-cientifica-unirovuma-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:306:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:9:\"view_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:13:\"view_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:11:\"create_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"update_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:11:\"delete_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:15:\"delete_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:15:\"view_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:13:\"create_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:13:\"update_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:14:\"restore_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:18:\"restore_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:16:\"replicate_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:14:\"reorder_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:13:\"delete_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:17:\"delete_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:19:\"force_delete_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:23:\"force_delete_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:10:\"view_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:12:\"create_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:12:\"update_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:13:\"restore_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:17:\"restore_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:15:\"replicate_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:13:\"reorder_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:12:\"delete_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:16:\"delete_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:18:\"force_delete_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:22:\"force_delete_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:23:\"view_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:27:\"view_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:25:\"create_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:25:\"update_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:26:\"restore_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:30:\"restore_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:28:\"replicate_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:26:\"reorder_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:25:\"delete_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:29:\"delete_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:31:\"force_delete_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:35:\"force_delete_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:24:\"view_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:28:\"view_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:26:\"create_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:26:\"update_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:27:\"restore_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:31:\"restore_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:29:\"replicate_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:27:\"reorder_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:26:\"delete_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:30:\"delete_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:32:\"force_delete_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:36:\"force_delete_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:18:\"view_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:20:\"create_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:20:\"update_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:21:\"restore_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:25:\"restore_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"replicate_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:21:\"reorder_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:20:\"delete_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:24:\"delete_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:26:\"force_delete_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:30:\"force_delete_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:9:\"view_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:13:\"view_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:11:\"create_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:11:\"update_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:12:\"restore_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:16:\"restore_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:14:\"replicate_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:12:\"reorder_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:11:\"delete_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:15:\"delete_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:17:\"force_delete_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:21:\"force_delete_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:9:\"view_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:13:\"view_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:11:\"create_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:11:\"update_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:12:\"restore_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:16:\"restore_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:14:\"replicate_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:12:\"reorder_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:11:\"delete_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"delete_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"force_delete_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:21:\"force_delete_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:24:\"view_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:28:\"view_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:26:\"create_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:26:\"update_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:27:\"restore_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:31:\"restore_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:29:\"replicate_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:27:\"reorder_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:26:\"delete_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:30:\"delete_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:32:\"force_delete_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:36:\"force_delete_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:19:\"view_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:23:\"view_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:21:\"create_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:21:\"update_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:22:\"restore_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:26:\"restore_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:24:\"replicate_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:22:\"reorder_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:21:\"delete_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:25:\"delete_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:27:\"force_delete_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:31:\"force_delete_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:21:\"view_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:25:\"view_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:23:\"create_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:23:\"update_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:24:\"restore_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:28:\"restore_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:26:\"replicate_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:24:\"reorder_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:23:\"delete_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:27:\"delete_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:29:\"force_delete_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:33:\"force_delete_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:22:\"view_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:26:\"view_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:24:\"create_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:24:\"update_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:25:\"restore_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:29:\"restore_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:27:\"replicate_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:133;a:4:{s:1:\"a\";i:134;s:1:\"b\";s:25:\"reorder_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:134;a:4:{s:1:\"a\";i:135;s:1:\"b\";s:24:\"delete_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:135;a:4:{s:1:\"a\";i:136;s:1:\"b\";s:28:\"delete_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:136;a:4:{s:1:\"a\";i:137;s:1:\"b\";s:30:\"force_delete_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:137;a:4:{s:1:\"a\";i:138;s:1:\"b\";s:34:\"force_delete_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:138;a:4:{s:1:\"a\";i:139;s:1:\"b\";s:15:\"view_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:139;a:4:{s:1:\"a\";i:140;s:1:\"b\";s:19:\"view_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:140;a:4:{s:1:\"a\";i:141;s:1:\"b\";s:17:\"create_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:141;a:4:{s:1:\"a\";i:142;s:1:\"b\";s:17:\"update_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:142;a:4:{s:1:\"a\";i:143;s:1:\"b\";s:18:\"restore_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:143;a:4:{s:1:\"a\";i:144;s:1:\"b\";s:22:\"restore_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:144;a:4:{s:1:\"a\";i:145;s:1:\"b\";s:20:\"replicate_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:145;a:4:{s:1:\"a\";i:146;s:1:\"b\";s:18:\"reorder_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:146;a:4:{s:1:\"a\";i:147;s:1:\"b\";s:17:\"delete_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:147;a:4:{s:1:\"a\";i:148;s:1:\"b\";s:21:\"delete_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:148;a:4:{s:1:\"a\";i:149;s:1:\"b\";s:23:\"force_delete_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:149;a:4:{s:1:\"a\";i:150;s:1:\"b\";s:27:\"force_delete_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:150;a:4:{s:1:\"a\";i:151;s:1:\"b\";s:9:\"view_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:151;a:4:{s:1:\"a\";i:152;s:1:\"b\";s:13:\"view_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:152;a:4:{s:1:\"a\";i:153;s:1:\"b\";s:11:\"create_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:153;a:4:{s:1:\"a\";i:154;s:1:\"b\";s:11:\"update_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:154;a:4:{s:1:\"a\";i:155;s:1:\"b\";s:12:\"restore_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:155;a:4:{s:1:\"a\";i:156;s:1:\"b\";s:16:\"restore_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:156;a:4:{s:1:\"a\";i:157;s:1:\"b\";s:14:\"replicate_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:157;a:4:{s:1:\"a\";i:158;s:1:\"b\";s:12:\"reorder_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:158;a:4:{s:1:\"a\";i:159;s:1:\"b\";s:11:\"delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:159;a:4:{s:1:\"a\";i:160;s:1:\"b\";s:15:\"delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:160;a:4:{s:1:\"a\";i:161;s:1:\"b\";s:17:\"force_delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:161;a:4:{s:1:\"a\";i:162;s:1:\"b\";s:21:\"force_delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:162;a:4:{s:1:\"a\";i:163;s:1:\"b\";s:20:\"widget_ProjectsChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:163;a:4:{s:1:\"a\";i:164;s:1:\"b\";s:20:\"widget_StatsOverview\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:164;a:4:{s:1:\"a\";i:165;s:1:\"b\";s:21:\"widget_LatestProjects\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:165;a:4:{s:1:\"a\";i:166;s:1:\"b\";s:26:\"view_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:166;a:4:{s:1:\"a\";i:167;s:1:\"b\";s:30:\"view_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:167;a:4:{s:1:\"a\";i:168;s:1:\"b\";s:28:\"create_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:168;a:4:{s:1:\"a\";i:169;s:1:\"b\";s:28:\"update_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:169;a:4:{s:1:\"a\";i:170;s:1:\"b\";s:29:\"restore_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:170;a:4:{s:1:\"a\";i:171;s:1:\"b\";s:33:\"restore_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:171;a:4:{s:1:\"a\";i:172;s:1:\"b\";s:31:\"replicate_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:172;a:4:{s:1:\"a\";i:173;s:1:\"b\";s:29:\"reorder_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:173;a:4:{s:1:\"a\";i:174;s:1:\"b\";s:28:\"delete_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:174;a:4:{s:1:\"a\";i:175;s:1:\"b\";s:32:\"delete_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:175;a:4:{s:1:\"a\";i:176;s:1:\"b\";s:34:\"force_delete_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:176;a:4:{s:1:\"a\";i:177;s:1:\"b\";s:38:\"force_delete_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:177;a:4:{s:1:\"a\";i:178;s:1:\"b\";s:19:\"view_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:178;a:4:{s:1:\"a\";i:179;s:1:\"b\";s:23:\"view_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:179;a:4:{s:1:\"a\";i:180;s:1:\"b\";s:21:\"create_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:180;a:4:{s:1:\"a\";i:181;s:1:\"b\";s:21:\"update_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:181;a:4:{s:1:\"a\";i:182;s:1:\"b\";s:22:\"restore_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:182;a:4:{s:1:\"a\";i:183;s:1:\"b\";s:26:\"restore_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:183;a:4:{s:1:\"a\";i:184;s:1:\"b\";s:24:\"replicate_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:184;a:4:{s:1:\"a\";i:185;s:1:\"b\";s:22:\"reorder_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:185;a:4:{s:1:\"a\";i:186;s:1:\"b\";s:21:\"delete_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:186;a:4:{s:1:\"a\";i:187;s:1:\"b\";s:25:\"delete_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:187;a:4:{s:1:\"a\";i:188;s:1:\"b\";s:27:\"force_delete_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:188;a:4:{s:1:\"a\";i:189;s:1:\"b\";s:31:\"force_delete_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:189;a:4:{s:1:\"a\";i:190;s:1:\"b\";s:24:\"view_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:190;a:4:{s:1:\"a\";i:191;s:1:\"b\";s:28:\"view_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:191;a:4:{s:1:\"a\";i:192;s:1:\"b\";s:26:\"create_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:192;a:4:{s:1:\"a\";i:193;s:1:\"b\";s:26:\"update_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:193;a:4:{s:1:\"a\";i:194;s:1:\"b\";s:27:\"restore_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:194;a:4:{s:1:\"a\";i:195;s:1:\"b\";s:31:\"restore_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:195;a:4:{s:1:\"a\";i:196;s:1:\"b\";s:29:\"replicate_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:196;a:4:{s:1:\"a\";i:197;s:1:\"b\";s:27:\"reorder_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:197;a:4:{s:1:\"a\";i:198;s:1:\"b\";s:26:\"delete_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:198;a:4:{s:1:\"a\";i:199;s:1:\"b\";s:30:\"delete_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:199;a:4:{s:1:\"a\";i:200;s:1:\"b\";s:32:\"force_delete_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:200;a:4:{s:1:\"a\";i:201;s:1:\"b\";s:36:\"force_delete_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:201;a:4:{s:1:\"a\";i:202;s:1:\"b\";s:20:\"view_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:202;a:4:{s:1:\"a\";i:203;s:1:\"b\";s:24:\"view_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:203;a:4:{s:1:\"a\";i:204;s:1:\"b\";s:22:\"create_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:204;a:4:{s:1:\"a\";i:205;s:1:\"b\";s:22:\"update_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:205;a:4:{s:1:\"a\";i:206;s:1:\"b\";s:23:\"restore_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:206;a:4:{s:1:\"a\";i:207;s:1:\"b\";s:27:\"restore_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:207;a:4:{s:1:\"a\";i:208;s:1:\"b\";s:25:\"replicate_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:208;a:4:{s:1:\"a\";i:209;s:1:\"b\";s:23:\"reorder_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:209;a:4:{s:1:\"a\";i:210;s:1:\"b\";s:22:\"delete_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:210;a:4:{s:1:\"a\";i:211;s:1:\"b\";s:26:\"delete_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:211;a:4:{s:1:\"a\";i:212;s:1:\"b\";s:28:\"force_delete_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:212;a:4:{s:1:\"a\";i:213;s:1:\"b\";s:32:\"force_delete_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:213;a:4:{s:1:\"a\";i:214;s:1:\"b\";s:9:\"view_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:214;a:4:{s:1:\"a\";i:215;s:1:\"b\";s:13:\"view_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:215;a:4:{s:1:\"a\";i:216;s:1:\"b\";s:11:\"create_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:216;a:4:{s:1:\"a\";i:217;s:1:\"b\";s:11:\"update_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:217;a:4:{s:1:\"a\";i:218;s:1:\"b\";s:12:\"restore_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:218;a:4:{s:1:\"a\";i:219;s:1:\"b\";s:16:\"restore_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:219;a:4:{s:1:\"a\";i:220;s:1:\"b\";s:14:\"replicate_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:220;a:4:{s:1:\"a\";i:221;s:1:\"b\";s:12:\"reorder_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:221;a:4:{s:1:\"a\";i:222;s:1:\"b\";s:11:\"delete_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:222;a:4:{s:1:\"a\";i:223;s:1:\"b\";s:15:\"delete_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:223;a:4:{s:1:\"a\";i:224;s:1:\"b\";s:17:\"force_delete_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:224;a:4:{s:1:\"a\";i:225;s:1:\"b\";s:21:\"force_delete_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:225;a:4:{s:1:\"a\";i:226;s:1:\"b\";s:13:\"view_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:226;a:4:{s:1:\"a\";i:227;s:1:\"b\";s:17:\"view_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:227;a:4:{s:1:\"a\";i:228;s:1:\"b\";s:15:\"create_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:228;a:4:{s:1:\"a\";i:229;s:1:\"b\";s:15:\"update_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:229;a:4:{s:1:\"a\";i:230;s:1:\"b\";s:16:\"restore_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:230;a:4:{s:1:\"a\";i:231;s:1:\"b\";s:20:\"restore_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:231;a:4:{s:1:\"a\";i:232;s:1:\"b\";s:18:\"replicate_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:232;a:4:{s:1:\"a\";i:233;s:1:\"b\";s:16:\"reorder_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:233;a:4:{s:1:\"a\";i:234;s:1:\"b\";s:15:\"delete_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:234;a:4:{s:1:\"a\";i:235;s:1:\"b\";s:19:\"delete_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:235;a:4:{s:1:\"a\";i:236;s:1:\"b\";s:21:\"force_delete_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:236;a:4:{s:1:\"a\";i:237;s:1:\"b\";s:25:\"force_delete_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:237;a:4:{s:1:\"a\";i:238;s:1:\"b\";s:16:\"view_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:238;a:4:{s:1:\"a\";i:239;s:1:\"b\";s:20:\"view_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:239;a:4:{s:1:\"a\";i:240;s:1:\"b\";s:18:\"create_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:240;a:4:{s:1:\"a\";i:241;s:1:\"b\";s:18:\"update_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:241;a:4:{s:1:\"a\";i:242;s:1:\"b\";s:19:\"restore_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:242;a:4:{s:1:\"a\";i:243;s:1:\"b\";s:23:\"restore_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:243;a:4:{s:1:\"a\";i:244;s:1:\"b\";s:21:\"replicate_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:244;a:4:{s:1:\"a\";i:245;s:1:\"b\";s:19:\"reorder_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:245;a:4:{s:1:\"a\";i:246;s:1:\"b\";s:18:\"delete_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:246;a:4:{s:1:\"a\";i:247;s:1:\"b\";s:22:\"delete_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:247;a:4:{s:1:\"a\";i:248;s:1:\"b\";s:24:\"force_delete_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:248;a:4:{s:1:\"a\";i:249;s:1:\"b\";s:28:\"force_delete_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:249;a:3:{s:1:\"a\";i:250;s:1:\"b\";s:27:\"view_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:250;a:3:{s:1:\"a\";i:251;s:1:\"b\";s:31:\"view_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:251;a:3:{s:1:\"a\";i:252;s:1:\"b\";s:29:\"create_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:252;a:3:{s:1:\"a\";i:253;s:1:\"b\";s:29:\"update_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:253;a:3:{s:1:\"a\";i:254;s:1:\"b\";s:30:\"restore_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:254;a:3:{s:1:\"a\";i:255;s:1:\"b\";s:34:\"restore_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:255;a:3:{s:1:\"a\";i:256;s:1:\"b\";s:32:\"replicate_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:256;a:3:{s:1:\"a\";i:257;s:1:\"b\";s:30:\"reorder_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:257;a:3:{s:1:\"a\";i:258;s:1:\"b\";s:29:\"delete_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:258;a:3:{s:1:\"a\";i:259;s:1:\"b\";s:33:\"delete_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:259;a:3:{s:1:\"a\";i:260;s:1:\"b\";s:35:\"force_delete_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:260;a:3:{s:1:\"a\";i:261;s:1:\"b\";s:39:\"force_delete_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:261;a:4:{s:1:\"a\";i:262;s:1:\"b\";s:25:\"view_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:262;a:4:{s:1:\"a\";i:263;s:1:\"b\";s:29:\"view_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:263;a:4:{s:1:\"a\";i:264;s:1:\"b\";s:27:\"create_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:264;a:4:{s:1:\"a\";i:265;s:1:\"b\";s:27:\"update_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:265;a:4:{s:1:\"a\";i:266;s:1:\"b\";s:28:\"restore_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:266;a:4:{s:1:\"a\";i:267;s:1:\"b\";s:32:\"restore_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:267;a:4:{s:1:\"a\";i:268;s:1:\"b\";s:30:\"replicate_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:268;a:4:{s:1:\"a\";i:269;s:1:\"b\";s:28:\"reorder_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:269;a:4:{s:1:\"a\";i:270;s:1:\"b\";s:27:\"delete_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:270;a:4:{s:1:\"a\";i:271;s:1:\"b\";s:31:\"delete_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:271;a:4:{s:1:\"a\";i:272;s:1:\"b\";s:33:\"force_delete_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:272;a:4:{s:1:\"a\";i:273;s:1:\"b\";s:37:\"force_delete_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:273;a:4:{s:1:\"a\";i:274;s:1:\"b\";s:30:\"view_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:274;a:4:{s:1:\"a\";i:275;s:1:\"b\";s:34:\"view_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:275;a:4:{s:1:\"a\";i:276;s:1:\"b\";s:32:\"create_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:276;a:4:{s:1:\"a\";i:277;s:1:\"b\";s:32:\"update_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:277;a:4:{s:1:\"a\";i:278;s:1:\"b\";s:33:\"restore_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:278;a:4:{s:1:\"a\";i:279;s:1:\"b\";s:37:\"restore_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:279;a:4:{s:1:\"a\";i:280;s:1:\"b\";s:35:\"replicate_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:280;a:4:{s:1:\"a\";i:281;s:1:\"b\";s:33:\"reorder_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:281;a:4:{s:1:\"a\";i:282;s:1:\"b\";s:32:\"delete_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:282;a:4:{s:1:\"a\";i:283;s:1:\"b\";s:36:\"delete_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:283;a:4:{s:1:\"a\";i:284;s:1:\"b\";s:38:\"force_delete_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:284;a:4:{s:1:\"a\";i:285;s:1:\"b\";s:42:\"force_delete_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:285;a:4:{s:1:\"a\";i:286;s:1:\"b\";s:25:\"view_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:286;a:4:{s:1:\"a\";i:287;s:1:\"b\";s:29:\"view_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:287;a:4:{s:1:\"a\";i:288;s:1:\"b\";s:27:\"create_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:288;a:4:{s:1:\"a\";i:289;s:1:\"b\";s:27:\"update_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:289;a:4:{s:1:\"a\";i:290;s:1:\"b\";s:28:\"restore_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:290;a:4:{s:1:\"a\";i:291;s:1:\"b\";s:32:\"restore_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:291;a:4:{s:1:\"a\";i:292;s:1:\"b\";s:30:\"replicate_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:292;a:4:{s:1:\"a\";i:293;s:1:\"b\";s:28:\"reorder_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:293;a:4:{s:1:\"a\";i:294;s:1:\"b\";s:27:\"delete_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:294;a:4:{s:1:\"a\";i:295;s:1:\"b\";s:31:\"delete_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:295;a:4:{s:1:\"a\";i:296;s:1:\"b\";s:33:\"force_delete_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:296;a:4:{s:1:\"a\";i:297;s:1:\"b\";s:37:\"force_delete_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:297;a:4:{s:1:\"a\";i:298;s:1:\"b\";s:28:\"widget_DireccaoStatsOverview\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:298;a:4:{s:1:\"a\";i:299;s:1:\"b\";s:28:\"widget_DocentesFormacaoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:299;a:4:{s:1:\"a\";i:300;s:1:\"b\";s:25:\"widget_EventosGeneroChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:300;a:4:{s:1:\"a\";i:301;s:1:\"b\";s:31:\"widget_PendenciasRecentesWidget\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:301;a:4:{s:1:\"a\";i:302;s:1:\"b\";s:30:\"widget_ProducaoPorUnidadeChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:302;a:4:{s:1:\"a\";i:303;s:1:\"b\";s:31:\"widget_PublicacoesEvolucaoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:303;a:4:{s:1:\"a\";i:304;s:1:\"b\";s:30:\"widget_PublicacoesPorTipoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:304;a:4:{s:1:\"a\";i:305;s:1:\"b\";s:31:\"widget_RelatoriosProgressoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:305;a:4:{s:1:\"a\";i:306;s:1:\"b\";s:14:\"page_Dashboard\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"super_admin\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:6:\"Gestor\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:10:\"gestor_fae\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:16:\"docente_formacao\";s:1:\"c\";s:3:\"web\";}}}', 1796402209),
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1796136527),
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1796136527;', 1796136527),
('laravel-cache-77de68daecd823babbb58edb1c8e14d7106e83bb', 'i:1;', 1795680235),
('laravel-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer', 'i:1795680235;', 1795680235),
('laravel-cache-c1dfd96eea8cc2b62785275bca38ac261256e278', 'i:1;', 1796066080),
('laravel-cache-c1dfd96eea8cc2b62785275bca38ac261256e278:timer', 'i:1796066080;', 1796066080),
('laravel-cache-ip_geo_138.117.42.40', 'a:2:{s:7:\"country\";s:8:\"Colombia\";s:4:\"city\";s:11:\"Piedecuesta\";}', 1795832949),
('laravel-cache-ip_geo_139.99.237.35', 'a:2:{s:7:\"country\";s:9:\"Australia\";s:4:\"city\";s:6:\"Sydney\";}', 1794110098),
('laravel-cache-ip_geo_169.0.155.227', 'a:2:{s:7:\"country\";s:12:\"South Africa\";s:4:\"city\";s:12:\"Johannesburg\";}', 1795832957),
('laravel-cache-ip_geo_17.166.150.168', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794776247),
('laravel-cache-ip_geo_17.166.150.79', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795033704),
('laravel-cache-ip_geo_17.166.151.109', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795083666),
('laravel-cache-ip_geo_17.166.151.114', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795025132),
('laravel-cache-ip_geo_17.166.151.139', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795281172),
('laravel-cache-ip_geo_17.166.151.228', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794709330),
('laravel-cache-ip_geo_17.166.152.186', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794807490),
('laravel-cache-ip_geo_17.166.152.219', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794881120),
('laravel-cache-ip_geo_17.166.152.74', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794810821),
('laravel-cache-ip_geo_17.166.153.180', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795128334),
('laravel-cache-ip_geo_17.166.153.192', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794706185),
('laravel-cache-ip_geo_17.166.153.229', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794848498),
('laravel-cache-ip_geo_17.166.154.138', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794882238),
('laravel-cache-ip_geo_17.166.154.196', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795087793),
('laravel-cache-ip_geo_17.166.154.252', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795026893),
('laravel-cache-ip_geo_17.166.154.68', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794686406),
('laravel-cache-ip_geo_17.166.155.177', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795063621),
('laravel-cache-ip_geo_17.166.155.206', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794913311),
('laravel-cache-ip_geo_17.166.155.223', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795089291),
('laravel-cache-ip_geo_17.166.155.52', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794987807),
('laravel-cache-ip_geo_17.166.155.75', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794795405),
('laravel-cache-ip_geo_17.166.20.241', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794823998),
('laravel-cache-ip_geo_17.166.21.199', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794776118),
('laravel-cache-ip_geo_17.166.21.229', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795008380),
('laravel-cache-ip_geo_17.166.21.243', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795315193),
('laravel-cache-ip_geo_17.166.23.104', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794681361),
('laravel-cache-ip_geo_17.166.23.105', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795083714),
('laravel-cache-ip_geo_17.166.23.136', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794781921),
('laravel-cache-ip_geo_17.166.23.96', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794949187),
('laravel-cache-ip_geo_17.166.232.137', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795077294),
('laravel-cache-ip_geo_17.166.232.145', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795100296);
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-ip_geo_17.166.232.17', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795064302),
('laravel-cache-ip_geo_17.166.233.134', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794839331),
('laravel-cache-ip_geo_17.166.233.151', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795248194),
('laravel-cache-ip_geo_17.166.233.219', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795268220),
('laravel-cache-ip_geo_17.166.233.42', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795032310),
('laravel-cache-ip_geo_17.166.234.131', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794994801),
('laravel-cache-ip_geo_17.166.234.248', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794892859),
('laravel-cache-ip_geo_17.166.235.204', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794830305),
('laravel-cache-ip_geo_17.166.235.70', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795138709),
('laravel-cache-ip_geo_17.166.236.146', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795022365),
('laravel-cache-ip_geo_17.166.236.82', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794949387),
('laravel-cache-ip_geo_17.166.237.63', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795100012),
('laravel-cache-ip_geo_17.166.24.104', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794988195),
('laravel-cache-ip_geo_17.166.24.14', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1794826058),
('laravel-cache-ip_geo_17.166.24.162', 'a:2:{s:7:\"country\";s:12:\"Desconhecido\";s:4:\"city\";s:12:\"Desconhecido\";}', 1794685636),
('laravel-cache-ip_geo_17.166.24.226', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795230989),
('laravel-cache-ip_geo_17.166.25.31', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795139932),
('laravel-cache-ip_geo_17.166.25.33', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:9:\"Cupertino\";}', 1795216620),
('laravel-cache-ip_geo_197.218.107.247', 'a:2:{s:7:\"country\";s:10:\"Mozambique\";s:4:\"city\";s:7:\"Nampula\";}', 1795763514),
('laravel-cache-ip_geo_197.218.112.148', 'a:2:{s:7:\"country\";s:10:\"Mozambique\";s:4:\"city\";s:7:\"Nampula\";}', 1794066855),
('laravel-cache-ip_geo_197.218.46.149', 'a:2:{s:7:\"country\";s:10:\"Mozambique\";s:4:\"city\";s:5:\"Pemba\";}', 1795760687),
('laravel-cache-ip_geo_31.94.4.220', 'a:2:{s:7:\"country\";s:14:\"United Kingdom\";s:4:\"city\";s:7:\"Romford\";}', 1795832891),
('laravel-cache-ip_geo_41.251.87.171', 'a:2:{s:7:\"country\";s:7:\"Morocco\";s:4:\"city\";s:10:\"Casablanca\";}', 1795832965),
('laravel-cache-ip_geo_66.249.66.4', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:13:\"Mountain View\";}', 1794356062),
('laravel-cache-ip_geo_66.249.66.6', 'a:2:{s:7:\"country\";s:13:\"United States\";s:4:\"city\";s:13:\"Mountain View\";}', 1794357816),
('laravel-cache-ip_geo_79.117.157.236', 'a:2:{s:7:\"country\";s:5:\"Spain\";s:4:\"city\";s:5:\"Cadiz\";}', 1795832978),
('laravel-cache-ip_geo_localhost_dev', 'a:2:{s:7:\"country\";s:10:\"Mozambique\";s:4:\"city\";s:7:\"Nampula\";}', 1796118450),
('laravel-cache-ip_location_102.214.36.0', 'a:2:{s:7:\"country\";s:6:\"Angola\";s:4:\"city\";s:6:\"Luanda\";}', 1793264105),
('laravel-cache-livewire-rate-limiter:16dc6d726d1dedfa28f130a8a5fd716d0e70f874', 'i:1;', 1795677313),
('laravel-cache-livewire-rate-limiter:16dc6d726d1dedfa28f130a8a5fd716d0e70f874:timer', 'i:1795677313;', 1795677313),
('laravel-cache-livewire-rate-limiter:2fecaa4326d9129234b8a2cdeb6db7317b0d0275', 'i:1;', 1795674309),
('laravel-cache-livewire-rate-limiter:2fecaa4326d9129234b8a2cdeb6db7317b0d0275:timer', 'i:1795674309;', 1795674309),
('laravel-cache-livewire-rate-limiter:4d9d53a98afe08a29420bd06d46669276376b698', 'i:2;', 1793982210),
('laravel-cache-livewire-rate-limiter:4d9d53a98afe08a29420bd06d46669276376b698:timer', 'i:1793982210;', 1793982210),
('laravel-cache-livewire-rate-limiter:5d48ec07b5603e0b412bee0348a8f0cdd8e21020', 'i:1;', 1795678068),
('laravel-cache-livewire-rate-limiter:5d48ec07b5603e0b412bee0348a8f0cdd8e21020:timer', 'i:1795678068;', 1795678068),
('laravel-cache-livewire-rate-limiter:6109f8b14829a296f6fd2a318dabed22e646c688', 'i:1;', 1795677850),
('laravel-cache-livewire-rate-limiter:6109f8b14829a296f6fd2a318dabed22e646c688:timer', 'i:1795677850;', 1795677850),
('laravel-cache-livewire-rate-limiter:8c4f426f10cbc605f6884c264a35864046bb0496', 'i:1;', 1795677600),
('laravel-cache-livewire-rate-limiter:8c4f426f10cbc605f6884c264a35864046bb0496:timer', 'i:1795677600;', 1795677600),
('laravel-cache-livewire-rate-limiter:9de9f7dcadc0fd668685e27b90e232537f0fbb1f', 'i:1;', 1794917707),
('laravel-cache-livewire-rate-limiter:9de9f7dcadc0fd668685e27b90e232537f0fbb1f:timer', 'i:1794917707;', 1794917707),
('laravel-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:1;', 1796131457),
('laravel-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1796131457;', 1796131457),
('laravel-cache-livewire-rate-limiter:a9d5b53d371856568e1ce8afc924c6d19cee730d', 'i:1;', 1795716892),
('laravel-cache-livewire-rate-limiter:a9d5b53d371856568e1ce8afc924c6d19cee730d:timer', 'i:1795716892;', 1795716892),
('laravel-cache-livewire-rate-limiter:c0c049099cc3847ed66a411e444dad50716b1016', 'i:1;', 1795674188),
('laravel-cache-livewire-rate-limiter:c0c049099cc3847ed66a411e444dad50716b1016:timer', 'i:1795674188;', 1795674188),
('laravel-cache-livewire-rate-limiter:cb8b8c126f67353daeb345861ef6f809c5bac167', 'i:2;', 1793976403),
('laravel-cache-livewire-rate-limiter:cb8b8c126f67353daeb345861ef6f809c5bac167:timer', 'i:1793976403;', 1793976403),
('laravel-cache-livewire-rate-limiter:f940f3b065d4c95042d6404a503719d9e54f2434', 'i:1;', 1796136222),
('laravel-cache-livewire-rate-limiter:f940f3b065d4c95042d6404a503719d9e54f2434:timer', 'i:1796136222;', 1796136222),
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:306:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:9:\"view_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:13:\"view_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:11:\"create_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"update_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:11:\"delete_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:15:\"delete_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:15:\"view_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:13:\"create_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:13:\"update_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:14:\"restore_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:18:\"restore_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:16:\"replicate_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:14:\"reorder_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:13:\"delete_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:17:\"delete_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:19:\"force_delete_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:23:\"force_delete_any_course\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:10:\"view_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:12:\"create_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:12:\"update_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:13:\"restore_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:17:\"restore_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:15:\"replicate_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:13:\"reorder_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:12:\"delete_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:16:\"delete_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:18:\"force_delete_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:22:\"force_delete_any_event\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:23:\"view_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:27:\"view_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:25:\"create_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:25:\"update_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:26:\"restore_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:30:\"restore_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:28:\"replicate_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:26:\"reorder_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:25:\"delete_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:29:\"delete_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:31:\"force_delete_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:35:\"force_delete_any_extension::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:24:\"view_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:28:\"view_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:26:\"create_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:26:\"update_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:27:\"restore_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:31:\"restore_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:29:\"replicate_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:27:\"reorder_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:26:\"delete_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:30:\"delete_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:32:\"force_delete_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:36:\"force_delete_any_innovation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:18:\"view_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:20:\"create_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:20:\"update_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:21:\"restore_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:25:\"restore_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"replicate_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:21:\"reorder_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:20:\"delete_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:24:\"delete_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:26:\"force_delete_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:30:\"force_delete_any_organic::unit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:9:\"view_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:13:\"view_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:11:\"create_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:11:\"update_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:12:\"restore_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:16:\"restore_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:14:\"replicate_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:12:\"reorder_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:11:\"delete_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:15:\"delete_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:17:\"force_delete_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:21:\"force_delete_any_page\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:9:\"view_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:13:\"view_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:11:\"create_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:11:\"update_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:12:\"restore_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:16:\"restore_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:14:\"replicate_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:12:\"reorder_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:11:\"delete_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"delete_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"force_delete_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:21:\"force_delete_any_post\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:24:\"view_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:28:\"view_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:26:\"create_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:26:\"update_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:27:\"restore_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:31:\"restore_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:29:\"replicate_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:27:\"reorder_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:26:\"delete_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:30:\"delete_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:32:\"force_delete_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:36:\"force_delete_any_publication::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:19:\"view_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:23:\"view_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:21:\"create_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:21:\"update_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:22:\"restore_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:26:\"restore_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:24:\"replicate_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:22:\"reorder_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:21:\"delete_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:25:\"delete_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:27:\"force_delete_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:31:\"force_delete_any_research::line\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:21:\"view_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:25:\"view_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:23:\"create_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:23:\"update_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:24:\"restore_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:28:\"restore_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:26:\"replicate_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:24:\"reorder_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:23:\"delete_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:27:\"delete_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:29:\"force_delete_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:33:\"force_delete_any_research::policy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:22:\"view_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:26:\"view_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:24:\"create_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:24:\"update_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:25:\"restore_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:29:\"restore_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:27:\"replicate_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:133;a:4:{s:1:\"a\";i:134;s:1:\"b\";s:25:\"reorder_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:134;a:4:{s:1:\"a\";i:135;s:1:\"b\";s:24:\"delete_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:135;a:4:{s:1:\"a\";i:136;s:1:\"b\";s:28:\"delete_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:136;a:4:{s:1:\"a\";i:137;s:1:\"b\";s:30:\"force_delete_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:137;a:4:{s:1:\"a\";i:138;s:1:\"b\";s:34:\"force_delete_any_research::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:138;a:4:{s:1:\"a\";i:139;s:1:\"b\";s:15:\"view_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:139;a:4:{s:1:\"a\";i:140;s:1:\"b\";s:19:\"view_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:140;a:4:{s:1:\"a\";i:141;s:1:\"b\";s:17:\"create_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:141;a:4:{s:1:\"a\";i:142;s:1:\"b\";s:17:\"update_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:142;a:4:{s:1:\"a\";i:143;s:1:\"b\";s:18:\"restore_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:143;a:4:{s:1:\"a\";i:144;s:1:\"b\";s:22:\"restore_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:144;a:4:{s:1:\"a\";i:145;s:1:\"b\";s:20:\"replicate_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:145;a:4:{s:1:\"a\";i:146;s:1:\"b\";s:18:\"reorder_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:146;a:4:{s:1:\"a\";i:147;s:1:\"b\";s:17:\"delete_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:147;a:4:{s:1:\"a\";i:148;s:1:\"b\";s:21:\"delete_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:148;a:4:{s:1:\"a\";i:149;s:1:\"b\";s:23:\"force_delete_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:149;a:4:{s:1:\"a\";i:150;s:1:\"b\";s:27:\"force_delete_any_researcher\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:150;a:4:{s:1:\"a\";i:151;s:1:\"b\";s:9:\"view_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:151;a:4:{s:1:\"a\";i:152;s:1:\"b\";s:13:\"view_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:152;a:4:{s:1:\"a\";i:153;s:1:\"b\";s:11:\"create_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:153;a:4:{s:1:\"a\";i:154;s:1:\"b\";s:11:\"update_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:154;a:4:{s:1:\"a\";i:155;s:1:\"b\";s:12:\"restore_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:155;a:4:{s:1:\"a\";i:156;s:1:\"b\";s:16:\"restore_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:156;a:4:{s:1:\"a\";i:157;s:1:\"b\";s:14:\"replicate_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:157;a:4:{s:1:\"a\";i:158;s:1:\"b\";s:12:\"reorder_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:158;a:4:{s:1:\"a\";i:159;s:1:\"b\";s:11:\"delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:159;a:4:{s:1:\"a\";i:160;s:1:\"b\";s:15:\"delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:160;a:4:{s:1:\"a\";i:161;s:1:\"b\";s:17:\"force_delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:161;a:4:{s:1:\"a\";i:162;s:1:\"b\";s:21:\"force_delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:162;a:4:{s:1:\"a\";i:163;s:1:\"b\";s:20:\"widget_ProjectsChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:163;a:4:{s:1:\"a\";i:164;s:1:\"b\";s:20:\"widget_StatsOverview\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:164;a:4:{s:1:\"a\";i:165;s:1:\"b\";s:21:\"widget_LatestProjects\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:165;a:4:{s:1:\"a\";i:166;s:1:\"b\";s:26:\"view_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:166;a:4:{s:1:\"a\";i:167;s:1:\"b\";s:30:\"view_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:167;a:4:{s:1:\"a\";i:168;s:1:\"b\";s:28:\"create_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:168;a:4:{s:1:\"a\";i:169;s:1:\"b\";s:28:\"update_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:169;a:4:{s:1:\"a\";i:170;s:1:\"b\";s:29:\"restore_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:170;a:4:{s:1:\"a\";i:171;s:1:\"b\";s:33:\"restore_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:171;a:4:{s:1:\"a\";i:172;s:1:\"b\";s:31:\"replicate_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:172;a:4:{s:1:\"a\";i:173;s:1:\"b\";s:29:\"reorder_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:173;a:4:{s:1:\"a\";i:174;s:1:\"b\";s:28:\"delete_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:174;a:4:{s:1:\"a\";i:175;s:1:\"b\";s:32:\"delete_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:175;a:4:{s:1:\"a\";i:176;s:1:\"b\";s:34:\"force_delete_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:176;a:4:{s:1:\"a\";i:177;s:1:\"b\";s:38:\"force_delete_any_docente::em::formacao\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:177;a:4:{s:1:\"a\";i:178;s:1:\"b\";s:19:\"view_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:178;a:4:{s:1:\"a\";i:179;s:1:\"b\";s:23:\"view_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:179;a:4:{s:1:\"a\";i:180;s:1:\"b\";s:21:\"create_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:180;a:4:{s:1:\"a\";i:181;s:1:\"b\";s:21:\"update_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:181;a:4:{s:1:\"a\";i:182;s:1:\"b\";s:22:\"restore_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:182;a:4:{s:1:\"a\";i:183;s:1:\"b\";s:26:\"restore_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:183;a:4:{s:1:\"a\";i:184;s:1:\"b\";s:24:\"replicate_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:184;a:4:{s:1:\"a\";i:185;s:1:\"b\";s:22:\"reorder_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:185;a:4:{s:1:\"a\";i:186;s:1:\"b\";s:21:\"delete_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:186;a:4:{s:1:\"a\";i:187;s:1:\"b\";s:25:\"delete_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:187;a:4:{s:1:\"a\";i:188;s:1:\"b\";s:27:\"force_delete_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:188;a:4:{s:1:\"a\";i:189;s:1:\"b\";s:31:\"force_delete_any_document::type\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:189;a:4:{s:1:\"a\";i:190;s:1:\"b\";s:24:\"view_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:190;a:4:{s:1:\"a\";i:191;s:1:\"b\";s:28:\"view_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:191;a:4:{s:1:\"a\";i:192;s:1:\"b\";s:26:\"create_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:192;a:4:{s:1:\"a\";i:193;s:1:\"b\";s:26:\"update_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:193;a:4:{s:1:\"a\";i:194;s:1:\"b\";s:27:\"restore_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:194;a:4:{s:1:\"a\";i:195;s:1:\"b\";s:31:\"restore_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:195;a:4:{s:1:\"a\";i:196;s:1:\"b\";s:29:\"replicate_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:196;a:4:{s:1:\"a\";i:197;s:1:\"b\";s:27:\"reorder_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:197;a:4:{s:1:\"a\";i:198;s:1:\"b\";s:26:\"delete_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:198;a:4:{s:1:\"a\";i:199;s:1:\"b\";s:30:\"delete_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:199;a:4:{s:1:\"a\";i:200;s:1:\"b\";s:32:\"force_delete_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:200;a:4:{s:1:\"a\";i:201;s:1:\"b\";s:36:\"force_delete_any_institutional::info\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:201;a:4:{s:1:\"a\";i:202;s:1:\"b\";s:20:\"view_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:202;a:4:{s:1:\"a\";i:203;s:1:\"b\";s:24:\"view_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:203;a:4:{s:1:\"a\";i:204;s:1:\"b\";s:22:\"create_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:204;a:4:{s:1:\"a\";i:205;s:1:\"b\";s:22:\"update_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:205;a:4:{s:1:\"a\";i:206;s:1:\"b\";s:23:\"restore_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:206;a:4:{s:1:\"a\";i:207;s:1:\"b\";s:27:\"restore_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:207;a:4:{s:1:\"a\";i:208;s:1:\"b\";s:25:\"replicate_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:208;a:4:{s:1:\"a\";i:209;s:1:\"b\";s:23:\"reorder_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:209;a:4:{s:1:\"a\";i:210;s:1:\"b\";s:22:\"delete_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:210;a:4:{s:1:\"a\";i:211;s:1:\"b\";s:26:\"delete_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:211;a:4:{s:1:\"a\";i:212;s:1:\"b\";s:28:\"force_delete_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:212;a:4:{s:1:\"a\";i:213;s:1:\"b\";s:32:\"force_delete_any_knowledge::area\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:213;a:4:{s:1:\"a\";i:214;s:1:\"b\";s:9:\"view_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:214;a:4:{s:1:\"a\";i:215;s:1:\"b\";s:13:\"view_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:215;a:4:{s:1:\"a\";i:216;s:1:\"b\";s:11:\"create_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:216;a:4:{s:1:\"a\";i:217;s:1:\"b\";s:11:\"update_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:217;a:4:{s:1:\"a\";i:218;s:1:\"b\";s:12:\"restore_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:218;a:4:{s:1:\"a\";i:219;s:1:\"b\";s:16:\"restore_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:219;a:4:{s:1:\"a\";i:220;s:1:\"b\";s:14:\"replicate_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:220;a:4:{s:1:\"a\";i:221;s:1:\"b\";s:12:\"reorder_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:221;a:4:{s:1:\"a\";i:222;s:1:\"b\";s:11:\"delete_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:222;a:4:{s:1:\"a\";i:223;s:1:\"b\";s:15:\"delete_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:223;a:4:{s:1:\"a\";i:224;s:1:\"b\";s:17:\"force_delete_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:224;a:4:{s:1:\"a\";i:225;s:1:\"b\";s:21:\"force_delete_any_menu\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:225;a:4:{s:1:\"a\";i:226;s:1:\"b\";s:13:\"view_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:226;a:4:{s:1:\"a\";i:227;s:1:\"b\";s:17:\"view_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:227;a:4:{s:1:\"a\";i:228;s:1:\"b\";s:15:\"create_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:228;a:4:{s:1:\"a\";i:229;s:1:\"b\";s:15:\"update_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:229;a:4:{s:1:\"a\";i:230;s:1:\"b\";s:16:\"restore_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:230;a:4:{s:1:\"a\";i:231;s:1:\"b\";s:20:\"restore_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:231;a:4:{s:1:\"a\";i:232;s:1:\"b\";s:18:\"replicate_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:232;a:4:{s:1:\"a\";i:233;s:1:\"b\";s:16:\"reorder_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:233;a:4:{s:1:\"a\";i:234;s:1:\"b\";s:15:\"delete_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:234;a:4:{s:1:\"a\";i:235;s:1:\"b\";s:19:\"delete_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:235;a:4:{s:1:\"a\";i:236;s:1:\"b\";s:21:\"force_delete_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:236;a:4:{s:1:\"a\";i:237;s:1:\"b\";s:25:\"force_delete_any_official\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:237;a:4:{s:1:\"a\";i:238;s:1:\"b\";s:16:\"view_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:238;a:4:{s:1:\"a\";i:239;s:1:\"b\";s:20:\"view_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:239;a:4:{s:1:\"a\";i:240;s:1:\"b\";s:18:\"create_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:240;a:4:{s:1:\"a\";i:241;s:1:\"b\";s:18:\"update_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:241;a:4:{s:1:\"a\";i:242;s:1:\"b\";s:19:\"restore_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:242;a:4:{s:1:\"a\";i:243;s:1:\"b\";s:23:\"restore_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:243;a:4:{s:1:\"a\";i:244;s:1:\"b\";s:21:\"replicate_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:244;a:4:{s:1:\"a\";i:245;s:1:\"b\";s:19:\"reorder_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:245;a:4:{s:1:\"a\";i:246;s:1:\"b\";s:18:\"delete_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:246;a:4:{s:1:\"a\";i:247;s:1:\"b\";s:22:\"delete_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:247;a:4:{s:1:\"a\";i:248;s:1:\"b\";s:24:\"force_delete_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:248;a:4:{s:1:\"a\";i:249;s:1:\"b\";s:28:\"force_delete_any_publication\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:249;a:3:{s:1:\"a\";i:250;s:1:\"b\";s:27:\"view_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:250;a:3:{s:1:\"a\";i:251;s:1:\"b\";s:31:\"view_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:251;a:3:{s:1:\"a\";i:252;s:1:\"b\";s:29:\"create_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:252;a:3:{s:1:\"a\";i:253;s:1:\"b\";s:29:\"update_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:253;a:3:{s:1:\"a\";i:254;s:1:\"b\";s:30:\"restore_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:254;a:3:{s:1:\"a\";i:255;s:1:\"b\";s:34:\"restore_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:255;a:3:{s:1:\"a\";i:256;s:1:\"b\";s:32:\"replicate_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:256;a:3:{s:1:\"a\";i:257;s:1:\"b\";s:30:\"reorder_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:257;a:3:{s:1:\"a\";i:258;s:1:\"b\";s:29:\"delete_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:258;a:3:{s:1:\"a\";i:259;s:1:\"b\";s:33:\"delete_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:259;a:3:{s:1:\"a\";i:260;s:1:\"b\";s:35:\"force_delete_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:260;a:3:{s:1:\"a\";i:261;s:1:\"b\";s:39:\"force_delete_any_cooperation::agreement\";s:1:\"c\";s:3:\"web\";}i:261;a:4:{s:1:\"a\";i:262;s:1:\"b\";s:25:\"view_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:262;a:4:{s:1:\"a\";i:263;s:1:\"b\";s:29:\"view_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:263;a:4:{s:1:\"a\";i:264;s:1:\"b\";s:27:\"create_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:264;a:4:{s:1:\"a\";i:265;s:1:\"b\";s:27:\"update_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:265;a:4:{s:1:\"a\";i:266;s:1:\"b\";s:28:\"restore_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:266;a:4:{s:1:\"a\";i:267;s:1:\"b\";s:32:\"restore_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:267;a:4:{s:1:\"a\";i:268;s:1:\"b\";s:30:\"replicate_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:268;a:4:{s:1:\"a\";i:269;s:1:\"b\";s:28:\"reorder_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:269;a:4:{s:1:\"a\";i:270;s:1:\"b\";s:27:\"delete_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:270;a:4:{s:1:\"a\";i:271;s:1:\"b\";s:31:\"delete_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:271;a:4:{s:1:\"a\";i:272;s:1:\"b\";s:33:\"force_delete_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:272;a:4:{s:1:\"a\";i:273;s:1:\"b\";s:37:\"force_delete_any_cooperation::project\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:273;a:4:{s:1:\"a\";i:274;s:1:\"b\";s:30:\"view_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:274;a:4:{s:1:\"a\";i:275;s:1:\"b\";s:34:\"view_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:275;a:4:{s:1:\"a\";i:276;s:1:\"b\";s:32:\"create_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:276;a:4:{s:1:\"a\";i:277;s:1:\"b\";s:32:\"update_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:277;a:4:{s:1:\"a\";i:278;s:1:\"b\";s:33:\"restore_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:278;a:4:{s:1:\"a\";i:279;s:1:\"b\";s:37:\"restore_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:279;a:4:{s:1:\"a\";i:280;s:1:\"b\";s:35:\"replicate_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:280;a:4:{s:1:\"a\";i:281;s:1:\"b\";s:33:\"reorder_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:281;a:4:{s:1:\"a\";i:282;s:1:\"b\";s:32:\"delete_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:282;a:4:{s:1:\"a\";i:283;s:1:\"b\";s:36:\"delete_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:283;a:4:{s:1:\"a\";i:284;s:1:\"b\";s:38:\"force_delete_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:284;a:4:{s:1:\"a\";i:285;s:1:\"b\";s:42:\"force_delete_any_meu::relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:285;a:4:{s:1:\"a\";i:286;s:1:\"b\";s:25:\"view_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:286;a:4:{s:1:\"a\";i:287;s:1:\"b\";s:29:\"view_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:287;a:4:{s:1:\"a\";i:288;s:1:\"b\";s:27:\"create_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:288;a:4:{s:1:\"a\";i:289;s:1:\"b\";s:27:\"update_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:289;a:4:{s:1:\"a\";i:290;s:1:\"b\";s:28:\"restore_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:290;a:4:{s:1:\"a\";i:291;s:1:\"b\";s:32:\"restore_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:291;a:4:{s:1:\"a\";i:292;s:1:\"b\";s:30:\"replicate_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:292;a:4:{s:1:\"a\";i:293;s:1:\"b\";s:28:\"reorder_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:293;a:4:{s:1:\"a\";i:294;s:1:\"b\";s:27:\"delete_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:294;a:4:{s:1:\"a\";i:295;s:1:\"b\";s:31:\"delete_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:295;a:4:{s:1:\"a\";i:296;s:1:\"b\";s:33:\"force_delete_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:296;a:4:{s:1:\"a\";i:297;s:1:\"b\";s:37:\"force_delete_any_relatorio::progresso\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:297;a:4:{s:1:\"a\";i:298;s:1:\"b\";s:28:\"widget_DireccaoStatsOverview\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:298;a:4:{s:1:\"a\";i:299;s:1:\"b\";s:28:\"widget_DocentesFormacaoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:299;a:4:{s:1:\"a\";i:300;s:1:\"b\";s:25:\"widget_EventosGeneroChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:300;a:4:{s:1:\"a\";i:301;s:1:\"b\";s:31:\"widget_PendenciasRecentesWidget\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:301;a:4:{s:1:\"a\";i:302;s:1:\"b\";s:30:\"widget_ProducaoPorUnidadeChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:302;a:4:{s:1:\"a\";i:303;s:1:\"b\";s:31:\"widget_PublicacoesEvolucaoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:303;a:4:{s:1:\"a\";i:304;s:1:\"b\";s:30:\"widget_PublicacoesPorTipoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:304;a:4:{s:1:\"a\";i:305;s:1:\"b\";s:31:\"widget_RelatoriosProgressoChart\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:305;a:4:{s:1:\"a\";i:306;s:1:\"b\";s:14:\"page_Dashboard\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"super_admin\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:6:\"Gestor\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:10:\"gestor_fae\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:16:\"docente_formacao\";s:1:\"c\";s:3:\"web\";}}}', 1796158686);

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
) ;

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
  `coordinator_id` bigint(20) UNSIGNED NOT NULL,
  `organic_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `external_coordinator_name` varchar(255) DEFAULT NULL COMMENT 'Responsável no parceiro',
  `external_coordinator_email` varchar(255) DEFAULT NULL,
  `abstract` text NOT NULL COMMENT 'Resumo / Objetivos do projeto de cooperação',
  `expected_results` text DEFAULT NULL COMMENT 'Artigos, teses, equipamentos ou relatórios previstos',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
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

INSERT INTO `cooperation_projects` (`id`, `title`, `code`, `partner_institution`, `partner_country`, `scope`, `modality`, `coordinator_id`, `organic_unit_id`, `knowledge_area_id`, `external_coordinator_name`, `external_coordinator_email`, `abstract`, `expected_results`, `start_date`, `end_date`, `funding_agency`, `budget`, `currency`, `document_path`, `status`, `is_public`, `created_at`, `updated_at`) VALUES
(1, 'Desenvolimento de um sistema informatizado', NULL, 'Universidade Coimbra', 'Portugal', 'Internacional (Bilateral)', 'Investigação Científica Conjunta', 1, 1, NULL, 'Prof Zebito', NULL, 'hhhhshhs\nsdhghjhgjsd\nsdnjhnj bsjdhbjbsmd kmkjknjk', NULL, '2026-11-01', '2026-11-07', NULL, 250000.00, 'MZN', 'cooperation-projects/docs/01M6BRZVM7TN3M7JKXXJ4R315N.pdf', 'in_progress', 1, '2026-10-27 11:54:23', '2026-11-01 13:02:44');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `level` varchar(255) NOT NULL,
  `regime` varchar(255) NOT NULL DEFAULT 'Pós-Laboral',
  `duration` text DEFAULT NULL,
  `organic_unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `name`, `description`, `level`, `regime`, `duration`, `organic_unit_id`, `created_at`, `updated_at`) VALUES
(1, 'Mestrado em Informática Educacional', '<p>O Programa de Mestrado em Informática Educacional tem a duração de 2 anos (4 semestres). Este mestrado tem como objectivo geral propiciar estudos aprofundados na área de Informática na Educação, formando, prioritariamente, pessoal de alto nível para o exercício das actividades de pesquisa, ensino e extensão.&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', 1, '2026-08-19 15:29:21', '2026-11-27 10:07:17'),
(2, 'Doutoramento em Psicologia', '<p>O Programa tem a duração de 4 anos (8 semestres) e tem como objectivo principal promover a formação avançada em Psicologia através da investigação, contribuindo para o desenvolvimento do conhecimento e para a formação de investigadores e profissionais de elevada capacidade científica.&nbsp;&nbsp;</p>', 'Doutoramento', 'Pós-Laboral', '4 anos', 5, '2026-10-27 12:13:59', '2026-11-27 09:58:44'),
(3, 'Doutoramento em Políticas Públicas e Desenvolvimento', '<p>O Programa de Doutoramento em Políticas Públicas e Desenvolvimento tem a duração de quatro (4) anos correspondentes a oito (8) semestre. O objectivo do Programa é&nbsp; formar técnicos superiores qualificados com o nível de doutoramento nas áreas de Políticas Públicas e Desenvolvimento.&nbsp;</p>', 'Doutoramento', 'Pós-Laboral', '4 anos', 3, '2026-11-27 10:04:19', '2026-11-27 10:04:19'),
(4, 'Mestrado em Ordenamento do Território e Planeamento Ambiental', '<p>O Programa de Mestrado em Ordenamento do Território e Planeamento Ambiental tem a duração de 2 anos (24 meses). O Objectivo principal do Programa é formar profissionais qualificados de modo a relacionar conhecimento através do estudo crítico das teorias de ordenamento urbano, regional e planeamento ambiental enfatizando a acção, a prática e integração multidisciplinar de saberes.&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', 12, '2026-12-02 05:48:47', '2026-12-02 06:18:26'),
(5, 'Mestrado em Ciência e Inovação Tecnológica', '<p>O Programa tem a duração de 2 anos correspondentes a 24 semestres. O objectivo principal do Programa é formar profissionais habilitados em inovação tecnológica nas áreas de ciências naturais, ciências ambientais, ciências de materiais, matemática e informática.&nbsp;&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', 12, '2026-12-02 05:54:22', '2026-12-02 05:54:22'),
(6, 'Mestrado em Formação de Formadores de Professores Primários', '<p>O Programa tem a duração de 2 anos e seu principal objectivo é formar profissionais de educação com bases sólidas para formar professores do ensino primário qualificados para a promoção de um ensino e aprendizagem de qualidade.&nbsp;&nbsp;</p>', 'Mestrado', 'Pós-Laboral', '2 Anos', 5, '2026-12-02 06:02:33', '2026-12-02 06:02:33');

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
) ;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `slug`, `description`, `featured_image`, `start_date`, `end_date`, `location`, `registration_url`, `organic_unit_id`, `user_id`, `is_published`, `created_at`, `updated_at`, `submitter_name`, `submitter_email`, `event_type`, `scope`, `scientific_area`, `organizing_institution`, `partners`, `director_name`, `professors`, `students`, `staff_cta`, `is_completed`, `results_obtained`, `main_constraints`, `evidence_photos`, `participants_list_pdf`, `modality`, `link`, `province`, `participants_male`, `participants_female`) VALUES
(1, 'dchbhsbdchb', 'dchbhsbdchb-846', 'schbhbsc\nsdcbujbsc\ndsv\nsd\nsd', 'events/01M1KE8MPZ2ZSJTSBKY9RBBHAM.jpg', '2026-09-04 12:38:00', '2026-10-26 12:38:00', 'Centro Cultural', NULL, 1, NULL, 1, '2026-09-03 08:41:14', '2026-11-30 07:09:35', 'bhdbhbdsh', 'nchance@unirovuma.ac.mz', 'Lançamento de livro', 'Local', 'jgvhvbjbjbjbjbj', NULL, NULL, NULL, '[\"Ana\",\"Donaldo\"]', '[]', '[]', 0, NULL, NULL, '[\"events\\/evidences\\/01M6214QD5Y5KE5RV2Z5GT40ED.jpg\",\"events\\/evidences\\/01M6214QE091SNY8MVAVVBTYPY.jpg\"]', NULL, 'Híbrido', 'https://www.google.com/search', 'Nampula', 0, 0),
(2, 'Aula Inagural DINTER', 'aula-inagural-dinter-914', 'Aula Inagural DINTER', 'events/LH6tFIG4pxM3nbuKCl3UiJVTenOeapoouWXd1fRZ.jpg', '2026-09-03 14:58:00', '2026-09-03 16:00:00', 'Centro Cultural', NULL, 1, NULL, 1, '2026-09-03 08:57:16', '2026-09-03 08:57:44', 'Ntwali Chance Filme', 'ntwalichancefilme@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Presencial', NULL, NULL, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `extension_projects`
--

CREATE TABLE `extension_projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `coordinator_id` bigint(20) UNSIGNED NOT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED NOT NULL,
  `community_partner` varchar(255) NOT NULL,
  `target_beneficiaries` varchar(255) DEFAULT NULL,
  `abstract` text NOT NULL,
  `expected_impact` text DEFAULT NULL,
  `project_file_path` varchar(255) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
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

INSERT INTO `extension_projects` (`id`, `title`, `coordinator_id`, `knowledge_area_id`, `community_partner`, `target_beneficiaries`, `abstract`, `expected_impact`, `project_file_path`, `start_date`, `end_date`, `requested_budget`, `funding_source`, `status`, `is_public`, `created_at`, `updated_at`) VALUES
(1, 'Desenvolimento de um sistema informatizado', 2, 1, 'Marrere', NULL, 'rnweghnae\nerfjhjhjsdaf\nasdjfbjnsadf', NULL, 'extension-projects/docs/01M6BSKWWAY4ZTEVAZE0DVSVFT.pdf', '2026-11-01', '2026-11-04', 250000000.00, NULL, 'pending', 1, '2026-11-01 12:53:31', '2026-11-01 12:53:31'),
(2, 'jhjhjhjhjhvhsa asbhdbshad', 2, 1, 'gsdhajdgshjhhsgds ashdhghadsgh', 'yjguhuhuhuhu', 'sjdhjhasf\nFJHSFJHJSAFHjhbfa CHFEdshxgbsjafbc\nFADSJZBDJBJ DFDG\nDFGNCVJMN BVNKDFNB jhJBJB NBJbjbjsbfvjkdgsnvkj ', 'sdjbjbjsd fdgjnsjgnjb fdbjdnfj dfsgmkndsmfg', 'extension-projects/docs/01M7MPZ3396PQJBX3C9SPMYACA.pdf', '2026-11-17', '2026-11-10', 112000.00, 'jhvcjkdk djsfvjndvnv jfdvujfvj', 'pending', 1, '2026-11-17 12:16:04', '2026-11-17 12:16:04');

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
  `inventor_id` bigint(20) UNSIGNED NOT NULL,
  `knowledge_area_id` bigint(20) UNSIGNED NOT NULL,
  `innovation_type` varchar(255) NOT NULL,
  `trl_level` varchar(255) NOT NULL DEFAULT 'trl_3',
  `abstract` text NOT NULL,
  `market_potential` text DEFAULT NULL,
  `project_file_path` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `innovation_projects`
--

INSERT INTO `innovation_projects` (`id`, `title`, `inventor_id`, `knowledge_area_id`, `innovation_type`, `trl_level`, `abstract`, `market_potential`, `project_file_path`, `status`, `is_public`, `created_at`, `updated_at`) VALUES
(1, 'Desenvolimento de um sistema informatizado', 2, 1, 'prototipo_tecnologico', 'trl_4_6', 'dfdfsdf\nsdf\ns\ndf\nsdfdsfds\nsdfdsf\n', NULL, 'innovation-projects/docs/01M6BT0CVJ65JQJXY6GWN211K7.pdf', 'pending', 1, '2026-11-01 13:00:20', '2026-11-01 13:00:20');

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
(4, 'history', 'Historial', '<p>A Universidade Rovuma (UniRovuma) descende principalmente do antigo pólo da Universidade Pedagógica (UP) em Nampula.</p><p>Em 2019, os pólos de Nampula, Lichinga e Montepuez foram afetados pela reforma do ensino superior promovida pelo governo de Moçambique. A reforma propunha a descentralização da UP, de maneira a constituir novos centros universitários autónomos. Dessa proposta surgiu a UniRovuma, efetivada pelo Decreto-Lei n.º 7/2019, de 15 de Fevereiro, aprovado pelo Conselho de Ministros.</p><p>Em 26 de novembro de 2021, foi inaugurado o Centro Cultural da Universidade Rovuma.</p><h3>Estrutura Orgânica</h3><p>Faculdades</p><ul><li><strong>Faculdade de Ciências</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Engenharia</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Ciências Alimentares e Agrárias</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Ciências Económicas e Empresariais</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Letras</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Direito</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Educação e Psicologia</strong> — Campus Universitário de Napipine</li><li><strong>Faculdade de Ciências Sociais e Filosofia</strong> — Campus Universitário de Napipine</li></ul><p>Institutos Superiores</p><ul><li><strong>Instituto Superior de Desenvolvimento Rural e Biociências</strong> — Campus Universitário de Nángala (Lichinga)</li><li><strong>Instituto Superior de Recursos Naturais e Ambiente</strong> — Campus Universitário de N\'coripo (Montepuez)</li><li><strong>Instituto Superior de Transportes, Logística e Telecomunicações (Pousada-CFM)</strong> — Nacala-Porto</li><li><strong>Instituto Superior de Educação Aberta e à Distância</strong> — Cidade de Pemba</li></ul><p>Centros de Pesquisa</p><ul><li>Centro de Estudos em Políticas e Práticas Educativas</li><li>Centro de Estudos em Psicologia Aplicada</li><li>Centro de Estudos Linguísticos e Culturais</li></ul>', 'heroicon-o-clock', 1, '2026-09-08 06:09:47', '2026-11-26 07:44:45'),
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
(1, 'Tecnologia Inovadora', NULL, '2026-08-11 04:32:17', '2026-08-11 04:32:17');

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
(9, 'Projectos de Investigação', '/projectos', 4, 0, 0, 1, 'header', '2026-08-19 10:54:10', '2026-09-03 09:46:55'),
(10, 'Política de Investigação', '/politicas-investigacao', 6, 0, 0, 1, 'header', '2026-08-19 10:55:58', '2026-09-09 07:48:30'),
(11, 'Política de Publicações', '/politicas-publicacoes', 6, 0, 0, 1, 'header', '2026-08-19 10:56:52', '2026-09-03 07:53:06'),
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
(64, '2026_12_04_093655_add_colunas_to_reseachers_table', 41);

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
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 3),
(1, 'App\\Models\\User', 4),
(1, 'App\\Models\\User', 5),
(3, 'App\\Models\\User', 2),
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
(306, 'page_Dashboard', 'web', '2026-11-30 18:49:27', '2026-11-30 18:49:27');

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
) ;

--
-- Dumping data for table `publications`
--

INSERT INTO `publications` (`id`, `community_id`, `sub_community_id`, `collection_id`, `title`, `journal_edition`, `slug`, `abstract`, `keywords`, `user_id`, `author_name`, `author_degree`, `author_qualification`, `advisor_name`, `issuing_institution`, `document_type_id`, `knowledge_area_id`, `organic_unit_id`, `course_id`, `publication_year`, `publication_country`, `url`, `doi`, `isbn`, `issn`, `journal_name`, `volume_issue`, `book_title`, `publisher`, `isbn_issn`, `language`, `file_path`, `external_link`, `visibility`, `status`, `rejection_reason`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 20, 74, 352, 'Desenvolimento de um sistema informatizado', NULL, 'desenvolimento-de-um-sistema-informatizado', 'sdhgfsdhfhhdhdshcbhds\nsdbvhfsdhabdsfbca\nsdfhbgchdbvc sdbfhbgashdfa\nsdhbfbsd dfhsdbfh ', '[\"nmn; desenvolimento, gestao escolar\"]', 3, 'Ana-Maria Miguel', NULL, 'Doutoramento', NULL, 'Universidade Rovuma', 16, 1, 1, NULL, '2025', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Português', 'repository/01M5Y7HDFZKA336GARGMQW9TK0.pdf', NULL, 'public', 'approved', NULL, '2026-08-19 15:41:37', '2026-11-30 07:47:09', NULL),
(2, NULL, NULL, NULL, ' a pesquisa no mundo digital', NULL, 'a-pesquisa-no-mundo-digital-5637', 'no mudo digital a pesqui e dependente ao sistema tecnologicos', '[\"Engenharia de software\"]', 1, 'Abdul Noor Ali', NULL, NULL, NULL, 'Universidade Rovuma', 1, 1, NULL, NULL, '2025', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Português', '[]', NULL, 'public', 'approved', NULL, '2026-08-19 17:03:22', '2026-09-09 06:37:24', NULL),
(3, NULL, NULL, NULL, 'bhbhnbhbhhvhh hbhbj', NULL, 'bhbhnbhbhhvhh-hbhbj-8366', 'vgvhvhvhbvgvhv\niuygfcgvhbjnm\njhdfcgvhbnmmn\njhgdcgvh/\njhgcgvhb\njvcvhbjm', '[\"hhb hvhvhbh hbhbhbh\"]', 1, 'Ze Ninguem', NULL, NULL, NULL, 'Universidade Rovuma', 4, 1, NULL, NULL, '2024', 'Moçambique', NULL, NULL, NULL, NULL, 'Departamento de Desenvolvimento de Aplicação', NULL, NULL, NULL, NULL, 'Português', 'repository/01M7MQ266BQJRA0DZ8X5DDVBBR.pdf', NULL, 'public', 'approved', NULL, '2026-09-03 09:03:48', '2026-11-17 12:17:45', NULL),
(4, NULL, NULL, NULL, ' a pesquisa no mundo digital', NULL, 'a-pesquisa-no-mundo-digital', 'Conversa do Modo IA: ghhhhh\nghhhhh\nParece que digitou uma sequência aleatória de letras (ghhhhh). Se isto foi um erro de digitação ou um teste, não há problema!\nPor outro lado, se estava à procura de algum conteúdo específico com esse nome, existem algumas referências online com este título:\n• Música e Áudio: O arquivo de voz por Studio Dream no Audio.com ou a página do artista Ggghhh Ghhhhh no SoundCloud.', '[]', 1, 'Abdul Noor Ali', NULL, 'PhD', NULL, 'Universidade Rovuma', 5, 1, NULL, NULL, '2025', 'Moçambique', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hghg6546dgc', 'Português', '{\"2827ad92-b57a-4c85-ab2c-af8488613a11\":\"repository\\/01M3RHR1HM3JX35KN2RKYHH2YZ.pdf\"}', NULL, 'public', 'approved', NULL, '2026-09-30 04:59:00', '2026-09-30 05:01:13', NULL),
(6, NULL, NULL, NULL, 'Desenvolimento de um sistema ', NULL, 'desenvolimento-de-um-sistema', 'hbhdshbchdbsdhnbc\nsdchjsbjbcjs\nsdcjbjbscjbjcs\ndscnkcnsknksdc\nscdnncsnmnmsd', '[\"jxhchnsd\",\"sdfjhjhdsjfhjdsf\",\"sdfnjndsjfnjndsf\"]', 1, 'Januario Jorge Padre', NULL, NULL, NULL, 'Universidade Rovuma', 4, 1, NULL, NULL, '2026', 'Moçambique', NULL, NULL, NULL, NULL, 'Revis', NULL, NULL, NULL, NULL, 'Português', 'repository/01M5YTW3P1R4B3FQ8QQ3EZ98W2.pdf', NULL, 'public', 'approved', NULL, '2026-10-27 12:05:21', '2026-10-27 12:05:21', NULL),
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
(187, 4, 'download', 'Desconhecido', 'Desconhecido', '40.77.167.68', '2026-12-04 05:57:24', '2026-12-04 05:57:24');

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
) ;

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
  `training_country` varchar(255) DEFAULT NULL,
  `orcid` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `researchers`
--

INSERT INTO `researchers` (`id`, `name`, `academic_title`, `email`, `phone`, `photo`, `created_at`, `updated_at`, `organic_unit_id`, `thesis_defense_date`, `training_university`, `course`, `training_country`, `orcid`) VALUES
(2, 'Vanito Viriato Marcelino Frei', 'Prof. Doutor', 'vfrei@unirovuma.ac.mz', '847053827', 'researchers-photos/01M8VJDB3W6CZKCEKBR297VVAT.jpg', '2026-12-02 12:25:16', '2026-12-02 12:26:51', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Lucas Mangrasse', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:02:47', '2026-12-02 13:02:47', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'João Alberto de Sã e Bonnet', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:07:06', '2026-12-02 13:07:06', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'Mário Jorge Caetano Brito dos Santos', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:10:41', '2026-12-02 13:10:41', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'José dos Santos Baptista', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:11:37', '2026-12-02 13:11:37', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Laurindo das Dores Caetano', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:14:08', '2026-12-02 13:14:08', NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'Júlio Pedro', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:14:40', '2026-12-02 13:14:40', NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Pompílio Armando Vintuar', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:16:00', '2026-12-02 13:16:00', NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'Alice Castigo Binda Freia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:17:17', '2026-12-02 13:17:17', NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'Melquisedec Graciano Muapala', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:18:55', '2026-12-02 13:18:55', NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'Geraldo Luís Macalane', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:20:02', '2026-12-02 13:20:02', NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'Ibraimo Hassane Mussagy', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:20:46', '2026-12-02 13:20:46', NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'Mohamed Nazir Ibraimo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:21:10', '2026-12-02 13:21:10', NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'Cristóvão Anselmo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:21:36', '2026-12-02 13:21:36', NULL, NULL, NULL, NULL, NULL, NULL),
(16, 'Sidónio Turra', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:22:00', '2026-12-02 13:22:00', NULL, NULL, NULL, NULL, NULL, NULL),
(17, 'Jaime Benedito Murambire', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:22:22', '2026-12-02 13:22:22', NULL, NULL, NULL, NULL, NULL, NULL),
(18, 'António Alone Maia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:23:09', '2026-12-02 13:23:09', NULL, NULL, NULL, NULL, NULL, NULL),
(19, 'Arlindo Tomás ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:24:34', '2026-12-02 13:24:34', NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'Mussa Abacar', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:24:54', '2026-12-02 13:24:54', NULL, NULL, NULL, NULL, NULL, NULL),
(21, 'Joaquim Miranda Maloa', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:25:21', '2026-12-02 13:25:21', NULL, NULL, NULL, NULL, NULL, NULL),
(22, 'César Manuel Paulo Camões Faria', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:25:39', '2026-12-02 13:25:39', NULL, NULL, NULL, NULL, NULL, NULL),
(23, 'Maria Luísa Chicote Agibo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:26:07', '2026-12-02 13:26:07', NULL, NULL, NULL, NULL, NULL, NULL),
(25, 'André Victorino Mindoso ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:46:59', '2026-12-02 13:46:59', NULL, NULL, NULL, NULL, NULL, NULL),
(26, 'Nicolau Atanásio', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:47:55', '2026-12-02 13:47:55', NULL, NULL, NULL, NULL, NULL, NULL),
(27, 'Julião Mussa ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:48:26', '2026-12-02 13:48:26', NULL, NULL, NULL, NULL, NULL, NULL),
(28, 'Saidilamine Abibe Mahadal', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:49:34', '2026-12-02 13:49:34', NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'Adelino Inácio Assane ', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:50:21', '2026-12-02 13:50:21', NULL, NULL, NULL, NULL, NULL, NULL),
(30, 'Arlindo Cornélio Ntunduatha', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:51:43', '2026-12-02 13:51:43', NULL, NULL, NULL, NULL, NULL, NULL),
(31, 'David Paulo António Caomba', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:52:06', '2026-12-02 13:52:06', NULL, NULL, NULL, NULL, NULL, NULL),
(32, 'Isaías Mutombo Mafavisse', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:53:10', '2026-12-02 13:53:10', NULL, NULL, NULL, NULL, NULL, NULL),
(33, 'Domingos Lusitâneo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:53:52', '2026-12-02 13:53:52', NULL, NULL, NULL, NULL, NULL, NULL),
(34, 'Júlio Ambrósio Masquete', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:54:36', '2026-12-02 13:54:36', NULL, NULL, NULL, NULL, NULL, NULL),
(35, 'Eduardo Jaime Bata', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:55:15', '2026-12-02 13:55:15', NULL, NULL, NULL, NULL, NULL, NULL),
(36, 'Guedes António Caetano', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:55:39', '2026-12-02 13:55:39', NULL, NULL, NULL, NULL, NULL, NULL),
(37, 'Feliciano Pedro', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:56:02', '2026-12-02 13:56:02', NULL, NULL, NULL, NULL, NULL, NULL),
(38, 'Lázaro Gonçalves Cuinica', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:56:38', '2026-12-02 13:56:38', NULL, NULL, NULL, NULL, NULL, NULL),
(39, 'Sérgio Niuaia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:57:13', '2026-12-02 13:57:13', NULL, NULL, NULL, NULL, NULL, NULL),
(40, 'Albino Massimaculo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:57:50', '2026-12-02 13:57:50', NULL, NULL, NULL, NULL, NULL, NULL),
(41, 'Saide Issufo Momade', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:58:28', '2026-12-02 13:58:28', NULL, NULL, NULL, NULL, NULL, NULL),
(42, 'Fernando João Tanleque Alberbo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:58:55', '2026-12-02 13:58:55', NULL, NULL, NULL, NULL, NULL, NULL),
(43, 'Reginaldo Rodrigues Moreno Muacuveia', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:59:21', '2026-12-02 13:59:21', NULL, NULL, NULL, NULL, NULL, NULL),
(44, 'Elias Luís Maxombe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 13:59:47', '2026-12-02 13:59:47', NULL, NULL, NULL, NULL, NULL, NULL),
(45, 'Eusébio André Pedro Gwembe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:08:40', '2026-12-02 14:08:40', NULL, NULL, NULL, NULL, NULL, NULL),
(46, 'Felizardo António Pedro', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:09:47', '2026-12-02 14:09:47', NULL, NULL, NULL, NULL, NULL, NULL),
(47, 'António dos Santos', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:11:02', '2026-12-02 14:11:02', NULL, NULL, NULL, NULL, NULL, NULL),
(48, 'Barbosa Alberto Morais', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:11:22', '2026-12-02 14:11:22', NULL, NULL, NULL, NULL, NULL, NULL),
(49, 'Cachimo Raúl', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:12:36', '2026-12-02 14:12:36', NULL, NULL, NULL, NULL, NULL, NULL),
(50, 'Almeida Meque Gomundanhe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:12:55', '2026-12-02 14:12:55', NULL, NULL, NULL, NULL, NULL, NULL),
(51, 'Manecas Cândido Azevedo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:13:15', '2026-12-02 14:13:15', NULL, NULL, NULL, NULL, NULL, NULL),
(52, 'Jafar Silvestre Jafar', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:13:37', '2026-12-02 14:13:37', NULL, NULL, NULL, NULL, NULL, NULL),
(53, 'Armando Agostinho Tomás', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:14:03', '2026-12-02 14:14:03', NULL, NULL, NULL, NULL, NULL, NULL),
(54, 'Amarildo Taquidir Gussule', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:14:22', '2026-12-02 14:14:22', NULL, NULL, NULL, NULL, NULL, NULL),
(55, 'Dércio dos Santos T. Abreu', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:14:41', '2026-12-02 14:14:41', NULL, NULL, NULL, NULL, NULL, NULL),
(56, 'Growene Will Queirós Mugas', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:15:28', '2026-12-02 14:15:28', NULL, NULL, NULL, NULL, NULL, NULL),
(57, 'Elisa da Conceição José Maria', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:16:20', '2026-12-02 14:16:20', NULL, NULL, NULL, NULL, NULL, NULL),
(58, 'Caísse Amisse', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:16:43', '2026-12-02 14:16:43', NULL, NULL, NULL, NULL, NULL, NULL),
(59, 'António de Abreu Pereira', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:17:11', '2026-12-02 14:17:11', NULL, NULL, NULL, NULL, NULL, NULL),
(60, 'Zacarias Milisse Chambe', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:17:51', '2026-12-02 14:17:51', NULL, NULL, NULL, NULL, NULL, NULL),
(61, 'Artur Afonso', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:18:21', '2026-12-02 14:18:21', NULL, NULL, NULL, NULL, NULL, NULL),
(62, 'Roberto Chaua', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:19:22', '2026-12-02 14:19:22', NULL, NULL, NULL, NULL, NULL, NULL),
(63, 'Eduardo Hélder Horácio', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:19:47', '2026-12-02 14:19:47', NULL, NULL, NULL, NULL, NULL, NULL),
(64, 'Calawia Salimo', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:20:06', '2026-12-02 14:20:06', NULL, NULL, NULL, NULL, NULL, NULL),
(65, 'Francisco Gonçalves Nhachungue', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:20:43', '2026-12-02 14:20:43', NULL, NULL, NULL, NULL, NULL, NULL),
(66, 'Geraldo Alfredo Gueze', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:21:05', '2026-12-02 14:21:05', NULL, NULL, NULL, NULL, NULL, NULL),
(67, 'Helena Armando Pequenino Muando', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:21:27', '2026-12-02 14:21:27', NULL, NULL, NULL, NULL, NULL, NULL),
(68, 'Jorge João Muchacona', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:21:44', '2026-12-02 14:21:44', NULL, NULL, NULL, NULL, NULL, NULL),
(69, 'Óscar Morais Namuholopa', 'Prof. Doutor', 'onamuholopa@unirovuma.ac.mz', '+258861786607', NULL, '2026-12-02 14:24:15', '2026-12-02 14:24:15', NULL, NULL, NULL, NULL, NULL, NULL),
(70, 'Calisto Adelino Silvestre', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:24:44', '2026-12-02 14:24:44', NULL, NULL, NULL, NULL, NULL, NULL),
(71, 'Ana Luisa Filipe Chiluvane', 'Prof. Doutor', NULL, NULL, NULL, '2026-12-02 14:27:01', '2026-12-02 14:27:01', NULL, NULL, NULL, NULL, NULL, NULL);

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
(5, '1. Ciências Tecnológicas; 2. Ciências Naturais e Matemática; 3. Ciências Ambientais Aplicadas e Sustentabilidade ', '1-ciencias-tecnologicas-2-ciencias-naturais-e-matematica-3-ciencias-ambientais-aplicadas-e-sustentabilidade', '1. Ciências Tecnológicas - abarca vários campos da engenharia (eléctrica, electrónica, informática, ciência e engenharia de computação, e áreas correlatas.  \n2. Ciências Naturais e Matemática - compreende várias temáticas das áreas de ciências naturais e matemática. \n3. Ciências Ambientais Aplicadas e Sustentabilidade - área de natureza multidisciplinar com enfoque em mudanças climáticas e deterioração dos recursos.   ', 12, 5, NULL, 1, '2026-12-02 12:16:50', '2026-12-02 12:18:27');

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
  `abstract` text NOT NULL,
  `description` longtext DEFAULT NULL,
  `status` enum('pending_validation','searching_funds','portfolio','funded','in_execution','completed','rejected') NOT NULL DEFAULT 'pending_validation',
  `requested_budget` decimal(15,2) NOT NULL DEFAULT 0.00,
  `approved_budget` decimal(15,2) NOT NULL DEFAULT 0.00,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `project_file_path` varchar(255) NOT NULL,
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

INSERT INTO `research_projects` (`id`, `title`, `abstract`, `description`, `status`, `requested_budget`, `approved_budget`, `start_date`, `end_date`, `project_file_path`, `coordinator_id`, `knowledge_area_id`, `organic_unit_id`, `funding_agency`, `created_at`, `updated_at`, `deleted_at`, `is_public`, `external_proponent_name`, `external_proponent_email`) VALUES
(1, 'congresso internacional', 'O Congresso Internacional de Ciência, Tecnologia e Desenvolvimento refere-se a um evento de destaque no cenário académico global em 2026, dependendo da instituição organizadora. O principal destaque em Moçambique é a edição organizada pela Universidade Rovuma (UniRovuma) na província de Nampula', NULL, 'in_execution', 100000.00, 0.00, '2026-08-04', '2026-08-04', 'projects/docs/01KZQRKBF54Y6Q9X3XQ2XJXMQ9.pdf', 1, 1, NULL, 'Uniao Europeia', '2026-08-11 04:36:45', '2026-11-01 13:08:19', NULL, 1, NULL, NULL),
(2, 'fcgvhbjn dsbfhguaweygdewgUDYUGD Fd', 'cggvgvgb ggggggggggggggcgzf\nsffdfdfdfd vdsguyfdhs cdhfbygc f\nsdhyhgfyhgbdv sd d sdh shdfhbhsd\ndfsjndsjhfjmsjdf dfshbjsdf', NULL, 'portfolio', 0.00, 0.00, NULL, NULL, 'projects/lZ1A6vFnHTX4hRtcl4YY3wc4PuusbV2Fyj69Wrfg.pdf', 1, 1, 1, NULL, '2026-09-03 10:11:51', '2026-09-03 10:21:58', NULL, 0, 'Ntwali Chance Filme', 'ntwalichancefilme@gmail.com');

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
(91, 1),
(91, 4),
(92, 1),
(92, 4),
(93, 1),
(93, 4),
(94, 1),
(94, 4),
(95, 1),
(95, 4),
(96, 1),
(96, 4),
(97, 1),
(97, 4),
(98, 1),
(98, 4),
(99, 1),
(99, 4),
(100, 1),
(100, 4),
(101, 1),
(101, 4),
(102, 1),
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
(115, 1),
(115, 4),
(116, 1),
(116, 4),
(117, 1),
(117, 4),
(118, 1),
(118, 4),
(119, 1),
(119, 4),
(120, 1),
(120, 4),
(121, 1),
(121, 4),
(122, 1),
(122, 4),
(123, 1),
(123, 4),
(124, 1),
(124, 4),
(125, 1),
(125, 4),
(126, 1),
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
(306, 4);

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
('2JZ6LPvb5rHJErlPUovvlDkCSxgjwm8dTm0bYr33', NULL, '45.165.172.150', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTIwU21uNDBlV28wcld1YmcyYVVVN25NYVVuQ3d0azdrT3cwYUJDSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vd3d3LmRyYS51bmlyb3Z1bWEuYWMubXoiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796374949),
('a7XIfUczM3HWBNOdbErQxq2V0lu9KIL59kAoFpVq', NULL, '85.208.96.194', 'Mozilla/5.0 (compatible; SemrushBot/7~bl; +http://www.semrush.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDh1VnltdzExQ2M3ZGlBd0IyRDNiYjBLTFVCc0pOOElOb1FjU2N1TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHBzOi8vd3d3LnVybmlhc3NhLnVuaXJvdnVtYS5hYy5tei9pbmRleC5waHAvcG9saXRpY2FzLWludmVzdGlnYWNhbyI7czo1OiJyb3V0ZSI7czoxNDoicG9saWNpZXMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796370398),
('cBi7m0tPDaUL9xw8obyekOQafgvXxcCnaoRr1bwc', NULL, '45.138.12.178', 'Nx-zDHub', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUtjdkhqTXNoaU9YeHZrWnRiN2pnZ1ExT1JGaWswdWZnQXhYeUNLUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTUyOiJodHRwczovLzE2MC4yNDIuNDAuMTUwL2luZGV4LnBocD9jb2x1bW5zPWlkJTJDbmFtZSZjdHJsPWZyb250ZW50aXR5c2VsZWN0JmVudGl0eT1saXN0JmpvaW49bm9uZSZvZmZzZXQ9MCZvcHRpb249Y29tX2FjeW0mcGVyQ2FsbHM9MSZ0YXNrPWxvYWRFbnRpdHlGcm9udCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796368329),
('CL2rZCuWPJkB1guOz7YHT5TaWuMiBmTrIkaG2NiM', NULL, '52.167.144.189', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT2l6c0hKd3Q1elJPMDR6aXNBQzIzcGRoZXZLV3dJT3FBcVl4RDcySyI7czoxMjoidmlld2VkX3B1Yl8yIjtiOjE7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzE6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvL2EtcGVzcXVpc2Etbm8tbXVuZG8tZGlnaXRhbC01NjM3IjtzOjU6InJvdXRlIjtzOjE2OiJwdWJsaWNhdGlvbi5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796370203),
('CVubLuAMCstUddpikIIKkJHjMiKtHknPwEIAGlwt', NULL, '197.249.5.79', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnVQWVgzeDVwZFpFVWd2N0hVYkZJcE13dk5uQXNZV1V2MzVpajQ4cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796368761),
('F4nV4lxwG3BGb8tZrZANoeVsMeMdCEpfxt0BZ3qO', NULL, '35.87.161.79', 'Mozilla/5.0 (compatible; wpbot/1.4; +https://forms.gle/ajBaxygz9jSR8p8G9)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSW9mWlFsSm5JVmJLR0Z0eGJKTGZsRGllcGtGdk1kUnlodGxtMTNodSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vY2VpdHJhYy51bmlyb3Z1bWEuYWMubXoiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796373484),
('fEsBgG1LAAyZxHF6Z13kxuQ38flIp98g6uh6Nzb8', 1, '197.218.108.231', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiS1VOM3NORVhYbnlMUGRjYmhKclVrMHpRV0E2TkE2ODRUUjUwRzFiOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L2FkbWluL2RvY2VudGUtZW0tZm9ybWFjYW9zL2NyZWF0ZSI7czo1OiJyb3V0ZSI7czo1MjoiZmlsYW1lbnQuYWRtaW4ucmVzb3VyY2VzLmRvY2VudGUtZW0tZm9ybWFjYW9zLmNyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6ImNjZDhjMjgyMjQxYzljZGYzZTAyNzZhZmY5NjhlYTJlNDVjYzgzMjcyNGFiNmJlNWMyNjJhN2MzMDc0M2Q4N2QiO30=', 1796375420),
('G8JMoe4NKGdlVBjAn4WRKmpssqb7Ao7X4sof2Unh', NULL, '185.191.171.19', 'Mozilla/5.0 (compatible; SemrushBot/7~bl; +http://www.semrush.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUI2OTNhNkpnQkhXbXRMOTZjZmxEdU9oeEs0QVNQa3pCMjZPNk5NdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODU6Imh0dHBzOi8vd3d3LmZhZGl1ci51bmlyb3Z1bWEuYWMubXovaW5kZXgucGhwP2lkPTMyJm9wdGlvbj1jb21fc3BwYWdlYnVpbGRlciZ2aWV3PXBhZ2UiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796372066),
('GEQoSBF9Lsq23e5DOAdPTehLQEIZ8Vl0FJz2yFAN', NULL, '40.77.167.52', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmluTmhaRDdOWWU5QUxxb0lpamQ0WlZ3ZTQ1RGFsZFpZenA3elNteSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvIjtzOjU6InJvdXRlIjtzOjExOiJyZXBvc2l0b3JpbyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796371625),
('gjMKfyFEpwo6bC2UbOiIOpy6nqMyPAAcP1NNRNe8', 4, '197.218.103.168', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiV1YzWEJxVUlITjRYdDNRTzl5VHlVZ2lTQjFST0VONHZ3QjRtME9iaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L2FkbWluL2RvY2VudGUtZW0tZm9ybWFjYW9zL2NyZWF0ZSI7czo1OiJyb3V0ZSI7czo1MjoiZmlsYW1lbnQuYWRtaW4ucmVzb3VyY2VzLmRvY2VudGUtZW0tZm9ybWFjYW9zLmNyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjQ7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjMwYTdkYmE0N2E0MDcyNDU4NjU0ZmQ2YWJiMWVkNzAyNjc0ZDRlMGE5ZjgwMjRlZWNjZWU5ODI2MmZkNjAyZGUiO30=', 1796369317),
('gYVIUdKfRm6PdReaImw9HIPLaVE3bxEVGbz0YZGJ', NULL, '52.167.144.189', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNFpEVkMyWmRaUXpXMFh4SUVrNUFmVk1idkRhYlVtQnhlRXBQYWxhOCI7czoxMjoidmlld2VkX3B1Yl82IjtiOjE7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njc6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvL2Rlc2Vudm9saW1lbnRvLWRlLXVtLXNpc3RlbWEiO3M6NToicm91dGUiO3M6MTY6InB1YmxpY2F0aW9uLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796370214),
('H9wa6m2xpa7xIry3aIqTD04ADXXrsq7mJYSWeEsb', NULL, '52.167.144.189', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVVZwdUhGRzdkZGYyRURKbWxmdW82S0J1cmNaYng5aTliaEtBbkVqOCI7czoxMjoidmlld2VkX3B1Yl8xIjtiOjE7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODE6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvL2Rlc2Vudm9saW1lbnRvLWRlLXVtLXNpc3RlbWEtaW5mb3JtYXRpemFkbyI7czo1OiJyb3V0ZSI7czoxNjoicHVibGljYXRpb24uc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796370215),
('Hn9zEunyAUAm7v1wrtZH2D90pJJqfwZloaZkWYPc', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiMzlVNUl3eXEwdmV3YXBWU2p3Y3E4WmZWMUtLNGFYaTdhYnVVblNuRCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vcmVzZWFyY2hlcnMiO3M6NToicm91dGUiO3M6NDI6ImZpbGFtZW50LmFkbWluLnJlc291cmNlcy5yZXNlYXJjaGVycy5pbmRleCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6ImNjZDhjMjgyMjQxYzljZGYzZTAyNzZhZmY5NjhlYTJlNDVjYzgzMjcyNGFiNmJlNWMyNjJhN2MzMDc0M2Q4N2QiO30=', 1796377668),
('iEpX2w0PBcx0SBAOu79Lp40NYYz6UlVyvBL6inic', NULL, '5.194.70.134', 'Mozilla/5.0 (Linux; Android 14; 23127PN0CC) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2pxY3ZSSFluSURDTno0cGVHRXZ5OHhRZXN3UHBodlNUU3FWVXhhYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vd3d3LmNlYWQudW5pcm92dW1hLmFjLm16IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796375127),
('jygua6iQgeCwhDO8EBwZRNA4qQRqosWt6TXw1k5v', NULL, '45.138.12.168', 'Nx-zDHub', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGlmV0FYWmZpa2QyVFhBNmRqSkZ2TDBuNzhrSTYyWXBsYzc1cnJabiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTU4OiJodHRwczovL2NlYWQudW5pcm92dW1hLmFjLm16L2luZGV4LnBocD9jb2x1bW5zPWlkJTJDbmFtZSZjdHJsPWZyb250ZW50aXR5c2VsZWN0JmVudGl0eT1saXN0JmpvaW49bm9uZSZvZmZzZXQ9MCZvcHRpb249Y29tX2FjeW0mcGVyQ2FsbHM9MSZ0YXNrPWxvYWRFbnRpdHlGcm9udCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796370812),
('lNREHBCcI5h7gvGckz3drIoKc1aRsV8ti9WSuRIw', NULL, '40.77.167.68', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicllLS2dzS0pteHJrRzdQam5JTHpxTXFJd2duWXVMUFBwM1k5VFpBUiI7czo1OiJlcnJvciI7czoyNToiRmljaGVpcm8gbsOjbyBlbmNvbnRyYWRvLiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjE6e2k6MDtzOjU6ImVycm9yIjt9fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjc1OiJodHRwczovL2RjLnVuaXJvdnVtYS5hYy5tei9yZXBvc2l0b3Jpby9hLXBlc3F1aXNhLW5vLW11bmRvLWRpZ2l0YWwvZG93bmxvYWQiO3M6NToicm91dGUiO3M6MjA6InB1YmxpY2F0aW9uLmRvd25sb2FkIjt9fQ==', 1796371044),
('mgX1aFmHUOEeqvpRdE85VwuxALOXE0GR3B9MoyXB', NULL, '52.167.144.161', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTFQR0sxV1FZeWlmejREZVJkVTJUelhCMUVXNnlCdkdCSWNrbjI5RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzY6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvL2Rlc2Vudm9saW1lbnRvLWRlLXVtLXNpc3RlbWEvZG93bmxvYWQiO3M6NToicm91dGUiO3M6MjA6InB1YmxpY2F0aW9uLmRvd25sb2FkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796370264),
('Og0pAG3R1CtoFCqdEQ5LIbrhG1298TfFWCWKxL6Z', NULL, '52.167.144.189', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGh5QkxtMEVsWkRtTURXYlc3a2NlZ3BwYmxvTnF2SjZaV2NzeEdsQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvIjtzOjU6InJvdXRlIjtzOjExOiJyZXBvc2l0b3JpbyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796370154),
('oPuSdyRXnYVzhWpeQDe1YgZgnkOtGjnr01DiLLKC', NULL, '52.167.144.165', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3R1dDZ3eEQ0RERlT2ZhQ0lZTXlweUNIeDhiTHJQQ084dWZmeVMydyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHBzOi8vd3d3LmZlY3QudW5pcm92dW1hLmFjLm16L2N1cnNvLzMiO3M6NToicm91dGUiO3M6MTI6ImNvdXJzZXMuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796371265),
('pZ8hwIaZ828T7LOpAJcZecMKMaGcwNWPDX3kkAPU', NULL, '41.225.195.157', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2pyUk1vMzJLaVVCVjhHNUpCUHhGaTJtNkVZR3d2aERDdzNxMWFtbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vd3d3LmNlaXRyYWMudW5pcm92dW1hLmFjLm16IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796370047),
('QazVEAc5w0RVYQ3V6f3vG6BvLJfeYNYyz5i167jm', NULL, '45.138.12.168', 'Nx-zDHub', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVNIRUR5OGFKN1QzUTBkQ2dsUm5aVGt1OWdLSVhBWTU3eUdnU2ZZRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTUyOiJodHRwczovLzE2MC4yNDIuNDAuMTUwL2luZGV4LnBocD9jb2x1bW5zPWlkJTJDbmFtZSZjdHJsPWZyb250ZW50aXR5c2VsZWN0JmVudGl0eT1saXN0JmpvaW49bm9uZSZvZmZzZXQ9MCZvcHRpb249Y29tX2FjeW0mcGVyQ2FsbHM9MSZ0YXNrPWxvYWRFbnRpdHlGcm9udCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796370812),
('QXElpNSpGUdG0jOkwjDtMGcuJBz4cGIr9ZJlyvAY', NULL, '52.167.144.161', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmhqZDRDczZZdG1TZ3JBVDVaWDcxWVJYRFBMVGNkdGtrdzIwZURrMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTk0OiJodHRwczovL3d3dy5mZXAudW5pcm92dW1hLmFjLm16L2luZGV4LnBocD9JdGVtaWQ9MTAxJmNhdGlkPTkmaWQ9NTAlM0FhLXVuaXJvdnVtYS1jdXJ2YS1zZS1hLWlzYXVyYS1ueXVzaS1lLXRvcm5hLXNlLW5hLXRlcmNlaXJhLWhvbm9yaXMtY2F1c2EtcG9yLWVzdGEtaW5zdGl0dWljYW8mb3B0aW9uPWNvbV9jb250ZW50JnZpZXc9YXJ0aWNsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796370783),
('sC1vLrrqfn2UlKnkYkoh921ECdT14qSlROy5Kiw5', NULL, '52.167.144.212', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaXQwUW9JM01oWHV0SFhYRXhxM2Fqck96Nmt0VXBMbnRSU0NWVEQ2eSI7czoxMjoidmlld2VkX3B1Yl80IjtiOjE7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16L3JlcG9zaXRvcmlvL2EtcGVzcXVpc2Etbm8tbXVuZG8tZGlnaXRhbCI7czo1OiJyb3V0ZSI7czoxNjoicHVibGljYXRpb24uc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796371003),
('SyecSqtDOQzhSSe1rZ8Iky1gTBCGJ2e1vWfFPBLu', NULL, '209.207.196.41', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamdPeHRyQmZLOGxEc2pJWU5wY1ZNdGdqV0F1ajc5UFdQeWkzc3cwNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vZmdjLnVuaXJvdnVtYS5hYy5teiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796371940),
('txftQWAy3tQZRbKV6XmMB9mIjg5b4bVpZIIeXD93', NULL, '46.101.108.111', 'Mozilla/5.0 (compatible; InternetData.io/1.0; +https://internetdata.io/scan)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0dNcDk3MlVZRXFLbnZDY2RuZ29wVlhXcW5uTUhUWXBJREdrN0J4aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vMTYwLjI0Mi40MC4xNTAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796371353),
('u3RhMHtlv3uJKbdlYkmNwcHmOdLIbsnQ7qMVFrhe', NULL, '59.182.244.215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3JPVklSR3ZRWG5wWnBJd2NmaHlWVTFEbmZjU2d1TEVtSW11Mmd6MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vdXJuaWFzc2EudW5pcm92dW1hLmFjLm16IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796373756),
('VinseOApM3FOdWTL8rYiiFOPTo8EQMOW0EOz8TVc', NULL, '80.93.118.19', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmNJamlvQkFaRXp6b1dpYjB5ZmJnT3V5R2w1aDE1N1B2Mk5rNnRzTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vd3d3LmZsY3MudW5pcm92dW1hLmFjLm16IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796373912),
('VtvrP2muun0Atx8UikvwOVbKPLS07A8eWpIkJ1gK', NULL, '45.138.12.168', 'Nx-zDHub', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUtyQklJNENrRm9OWU9KT0pTUU10UUJGT1M3RjVsM0VxR0dsdGxYdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTUyOiJodHRwczovLzE2MC4yNDIuNDAuMTUwL2luZGV4LnBocD9jb2x1bW5zPWlkJTJDbmFtZSZjdHJsPWZyb250ZW50aXR5c2VsZWN0JmVudGl0eT1saXN0JmpvaW49bm9uZSZvZmZzZXQ9MCZvcHRpb249Y29tX2FjeW0mcGVyQ2FsbHM9MSZ0YXNrPWxvYWRFbnRpdHlGcm9udCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796370810),
('wxNJTFNWVG4dHuM72NiYfI1qseWJmv1P0lxyFXTg', NULL, '197.235.56.119', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFRsZUV2TVE0TDgwVU5ydmJwaGx6MFhwcUltbWRTODNmSFZNN1dpTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHBzOi8vZGMudW5pcm92dW1hLmFjLm16IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796372130),
('XpAPsIBTnkpX6xHE2bckJmvmCyk9i7LXrcSpJzqm', NULL, '52.167.144.161', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMDhzbkR3R1M4dGlwNUR3eVZZU0pkNFdKM0ViSkJEaTBSZkJoRXJ1NSI7czo1OiJlcnJvciI7czoyNToiRmljaGVpcm8gbsOjbyBlbmNvbnRyYWRvLiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjE6e2k6MDtzOjU6ImVycm9yIjt9fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjgwOiJodHRwczovL2RjLnVuaXJvdnVtYS5hYy5tei9yZXBvc2l0b3Jpby9hLXBlc3F1aXNhLW5vLW11bmRvLWRpZ2l0YWwtNTYzNy9kb3dubG9hZCI7czo1OiJyb3V0ZSI7czoyMDoicHVibGljYXRpb24uZG93bmxvYWQiO319', 1796370251),
('xPSsQzpmSibGhkNtLW6JEEgoAcwY6JDgdGoa7cvE', NULL, '52.167.144.216', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzk4Rk5ieDRDdmt3WWRwNHpjVDBYMEZZWU0zTkFnWW9TU2pWZUNBQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDM6Imh0dHBzOi8vd3d3LmZlY3QudW5pcm92dW1hLmFjLm16L2lub3ZhY2FvLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796368570);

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
(1, 'Ze Ninguem', 'admin@exemplo.com', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$SGMw15L3aWuYN3T1eQsGMekmH1kcu5t65uKZOYGu8C8v3H.IOjdja', 1, NULL, '2026-08-06 17:00:45', '2026-11-30 06:41:59'),
(2, 'Alberto Sabonete', 'sabonete@exemplo.com', NULL, NULL, 1, 'docente', NULL, '$2y$12$RG9SXKntubBKFarzbr8nReynrwqP5AQCcUMeJolfP/PVHeRoPPSUe', 1, NULL, '2026-08-11 04:47:55', '2026-11-30 06:43:36'),
(3, 'Vanito Viriato Frei', 'vfrei@unirovuma.ac.mz', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$p7KqXslBkGtXlHx/Z8scne7KlTP70cPqxt9OLG1WzL2V2r74q7Qbu', 1, 'IeZvj2RY5t5A6dEhlNyh5s2fZYxOg1q34Yzx8ZYOUQJcoGkprrJYS4RdNi7X', '2026-11-26 07:15:42', '2026-11-26 07:15:42'),
(4, 'Crissantos Reveque', 'creveque@unirovuma.ac.mz', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$rvLViGCE8e9HAiguyU0RCeKRZcsgoBEYBhn/R7C5OvbiaG/ITQeXS', 1, NULL, '2026-11-26 07:16:23', '2026-11-26 07:16:23'),
(5, 'Jenete Azizi ', 'jazizi@unirovuma.ac.mz', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$sMP7axtTny9ibGvq8kUiiubETDT00lPfgLYXCLnw.VEDpEeMBzKfa', 1, NULL, '2026-11-26 07:20:23', '2026-11-26 07:20:23'),
(6, 'Alberto Corajoso', 'ntwalichancefilme@gmail.com', NULL, NULL, NULL, 'estudante', NULL, '$2y$12$RDmT/4X7x1u5nkc30YBZfO9f5CCC48b335HY.qnczPDG7az7MUKAK', 1, NULL, '2026-11-30 16:23:20', '2026-11-30 17:52:50');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `docentes_em_formacao`
--
ALTER TABLE `docentes_em_formacao`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `extension_projects`
--
ALTER TABLE `extension_projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `officials`
--
ALTER TABLE `officials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=307;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `publication_access_logs`
--
ALTER TABLE `publication_access_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=188;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `research_lines`
--
ALTER TABLE `research_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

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
  ADD CONSTRAINT `cooperation_projects_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cooperation_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `cooperation_projects_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`) ON DELETE SET NULL;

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
  ADD CONSTRAINT `extension_projects_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `extension_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `innovation_projects`
--
ALTER TABLE `innovation_projects`
  ADD CONSTRAINT `innovation_projects_inventor_id_foreign` FOREIGN KEY (`inventor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `innovation_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`) ON DELETE CASCADE;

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
  ADD CONSTRAINT `research_projects_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `research_projects_knowledge_area_id_foreign` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_areas` (`id`),
  ADD CONSTRAINT `research_projects_organic_unit_id_foreign` FOREIGN KEY (`organic_unit_id`) REFERENCES `organic_units` (`id`);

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
