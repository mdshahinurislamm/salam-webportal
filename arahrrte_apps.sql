-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 07, 2026 at 03:38 AM
-- Server version: 8.0.46-37
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `arahrrte_apps`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(4, 'Banner 1', 'banners/yvfwQ38TYvfklHavaVkzx88sIe0bQxnbcpawXGmw.png', '2026-07-04 09:34:22', '2026-07-04 09:34:22'),
(5, 'Banner 2', 'banners/Ws7uWC4vHJPxwXbvzuopAWzxfEkXloCwIUSDpIvl.png', '2026-07-04 09:34:35', '2026-07-04 09:34:35');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_02_000000_create_posts_table', 1),
(5, '2026_06_09_034835_create_banners_table', 1),
(6, '2026_06_09_070614_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('shahinalam6644@gmail.com', '$2y$12$m/o.sW5QRAq94Ill8k4iTex0fG1ffYlcVoUgJ1AySUaikcmgCSS7G', '2026-12-07 13:48:22');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(5, 'App\\Models\\User', 11, 'auth_token', 'f835b3865ed297e0eeec33c3c6b7e6dbc06d301b943f0969acf4de364b153be7', '[\"*\"]', '2026-06-10 05:36:01', NULL, '2026-06-10 04:58:04', '2026-06-10 05:36:01'),
(6, 'App\\Models\\User', 12, 'auth_token', '02ad4a9af14c9e6a70217999120a42d1824298980adcab839774fff8d6154d88', '[\"*\"]', '2026-06-10 05:52:36', NULL, '2026-06-10 05:51:35', '2026-06-10 05:52:36'),
(7, 'App\\Models\\User', 12, 'auth_token', 'd8c15564d412167611ff4e026467c4b8f4000ab2854fb2ab64426f248540231a', '[\"*\"]', NULL, NULL, '2026-06-10 21:23:11', '2026-06-10 21:23:11'),
(8, 'App\\Models\\User', 12, 'auth_token', '48d1d434396ab2f2e1309631c6e1f07d69a9094692c683c973a59facf40ec0ea', '[\"*\"]', NULL, NULL, '2026-06-10 22:18:44', '2026-06-10 22:18:44'),
(9, 'App\\Models\\User', 12, 'auth_token', 'ca476a65f672c31d806b7482c4cc94cca8df18505ccd9b41dbb04d0091e4c5dd', '[\"*\"]', NULL, NULL, '2026-06-11 00:53:42', '2026-06-11 00:53:42'),
(10, 'App\\Models\\User', 12, 'auth_token', '5b43a83a99f360bc6e9cb73755f011f6149679a80c19cfd9d727743b426b476d', '[\"*\"]', '2026-06-11 01:00:09', NULL, '2026-06-11 00:57:55', '2026-06-11 01:00:09'),
(11, 'App\\Models\\User', 15, 'auth_token', '875a7200cfb601d2474dc8a32836534d5b6ad0a32be919e7c7e47b3c467f97ad', '[\"*\"]', NULL, NULL, '2026-06-11 02:02:54', '2026-06-11 02:02:54'),
(12, 'App\\Models\\User', 15, 'auth_token', '7c80731c575c6afd0850d4f72b9d4e58db31cd482c89e2c84532c6ef255a173c', '[\"*\"]', NULL, NULL, '2026-06-11 02:06:30', '2026-06-11 02:06:30'),
(13, 'App\\Models\\User', 15, 'auth_token', 'ba5fbd04d471eeb3739ae2d447eed99f0cb6c97a79cab98dbf3e57e83073da73', '[\"*\"]', NULL, NULL, '2026-06-11 02:09:09', '2026-06-11 02:09:09'),
(14, 'App\\Models\\User', 15, 'auth_token', 'd33b67a867a6d071fc413861ec3b95c53945e48f016c86ab0cd9599b0f5c777a', '[\"*\"]', '2026-06-11 02:31:50', NULL, '2026-06-11 02:30:48', '2026-06-11 02:31:50'),
(15, 'App\\Models\\User', 15, 'auth_token', '786fa2ad1bf10a6612565f97eade79c3e07537835b6cbd042a0fc1a0743b4555', '[\"*\"]', NULL, NULL, '2026-06-11 02:36:12', '2026-06-11 02:36:12'),
(16, 'App\\Models\\User', 15, 'auth_token', 'ea51b6ddfdaef4b4c3efce7b9b6bbaa83273c658d3df6e2ee6189f08191aac35', '[\"*\"]', NULL, NULL, '2026-06-11 05:51:16', '2026-06-11 05:51:16'),
(17, 'App\\Models\\User', 15, 'auth_token', '3a8b971c9cb43793c4539285281f0fe1da4265898770573ba86c786102a06c15', '[\"*\"]', '2026-06-22 11:42:24', NULL, '2026-06-22 11:41:40', '2026-06-22 11:42:24'),
(18, 'App\\Models\\User', 15, 'auth_token', '9cd5f4d2358691c360daf0fefe98abb419d0fc62d60389e2e1c1f48b30e73292', '[\"*\"]', NULL, NULL, '2026-07-03 09:14:19', '2026-07-03 09:14:19'),
(19, 'App\\Models\\User', 15, 'auth_token', '4b33378cccd11f16148ed8e80ad45564587eab7e1a47584bea35919f2a354e87', '[\"*\"]', NULL, NULL, '2026-07-03 09:35:53', '2026-07-03 09:35:53'),
(20, 'App\\Models\\User', 15, 'auth_token', '06fd6150aa29f8c3eda303512a28ba18fcd743143cbfd33f762c0850d17c439a', '[\"*\"]', NULL, NULL, '2026-07-03 09:41:02', '2026-07-03 09:41:02'),
(21, 'App\\Models\\User', 15, 'auth_token', '4afdd1bc4516c650e2a4f91adc7f89accc9c0d9cfcc21a6cf67cb163714781c1', '[\"*\"]', NULL, NULL, '2026-07-03 10:00:18', '2026-07-03 10:00:18'),
(22, 'App\\Models\\User', 15, 'auth_token', '7d181723cc0a7e835ee35f46e45f3ca4d6be0e5ceee8c6d6e071cab7d929f10f', '[\"*\"]', '2026-07-03 11:51:21', NULL, '2026-07-03 11:50:37', '2026-07-03 11:51:21'),
(23, 'App\\Models\\User', 15, 'auth_token', 'b9f454d5e9688478bbf36a6af4eec676d52e847f28fbce4b6a5ba5343b226d78', '[\"*\"]', '2026-07-03 12:10:43', NULL, '2026-07-03 11:57:17', '2026-07-03 12:10:43'),
(24, 'App\\Models\\User', 15, 'auth_token', '02c7f55c824cc9c0c6cfe32a7f45ff5b2fd328cc04ff3ce95d5a2913f81f0d2c', '[\"*\"]', NULL, NULL, '2026-07-04 08:54:22', '2026-07-04 08:54:22'),
(25, 'App\\Models\\User', 15, 'auth_token', '4450fc98490b16fddc23e09d5e915f643666fe9ed82702d154abe101b2e3234b', '[\"*\"]', NULL, NULL, '2026-07-04 08:59:31', '2026-07-04 08:59:31'),
(26, 'App\\Models\\User', 15, 'auth_token', '551b2282cc205af95215cd2e201000e88f047b24b78280220ef136259f9bfb89', '[\"*\"]', NULL, NULL, '2026-07-04 09:00:38', '2026-07-04 09:00:38'),
(27, 'App\\Models\\User', 15, 'auth_token', '66c71687a3cbdbfd5501db1b76c0170c5daa2017d51e5221994e56b9c9a510ae', '[\"*\"]', NULL, NULL, '2026-07-04 09:02:42', '2026-07-04 09:02:42'),
(28, 'App\\Models\\User', 15, 'auth_token', '8cd1776d3e924f571069f6e174ed34143d6ce24f61651e289dc5d10af0a00e26', '[\"*\"]', '2026-07-04 09:29:10', NULL, '2026-07-04 09:09:40', '2026-07-04 09:29:10'),
(29, 'App\\Models\\User', 15, 'auth_token', '15697b0ddf4090a4cd3aa85795a3598fe846ab367abb66b9ae9492d0e50cf818', '[\"*\"]', NULL, NULL, '2026-07-04 09:12:05', '2026-07-04 09:12:05'),
(30, 'App\\Models\\User', 15, 'auth_token', 'c0f5a4343e04d7124f5597915b0e2edf3c5ae7b338fd0da11d07b7129bcc053f', '[\"*\"]', NULL, NULL, '2026-07-04 09:15:15', '2026-07-04 09:15:15'),
(31, 'App\\Models\\User', 15, 'auth_token', 'ca8c664abd31c2bf209c5e3312db57eb0a3f48c06c593c46134acd33ea37b5c0', '[\"*\"]', NULL, NULL, '2026-07-04 09:18:28', '2026-07-04 09:18:28'),
(32, 'App\\Models\\User', 15, 'auth_token', '7ccfc71e5d34a1736d781d93431448f80d0570726a7361aa3f2aa9b358971c20', '[\"*\"]', NULL, NULL, '2026-07-04 09:20:41', '2026-07-04 09:20:41'),
(33, 'App\\Models\\User', 15, 'auth_token', '2ef5fa887a325b021759ed35b2eab898ce6996d00cb71d6b499e2ced0fab5ae1', '[\"*\"]', NULL, NULL, '2026-07-04 09:22:51', '2026-07-04 09:22:51'),
(34, 'App\\Models\\User', 15, 'auth_token', '43b38b269624431089aa289449df36ffff2cf480b56115100d1f721c3ac56077', '[\"*\"]', '2026-07-04 09:55:35', NULL, '2026-07-04 09:37:29', '2026-07-04 09:55:35'),
(35, 'App\\Models\\User', 16, 'auth_token', 'd8be820715c135be5ee1bad54a41cac4ae382c60480844dc6dc1b0f1c446a3f3', '[\"*\"]', '2026-07-04 09:57:07', NULL, '2026-07-04 09:56:40', '2026-07-04 09:57:07'),
(36, 'App\\Models\\User', 15, 'auth_token', 'd0ccd139f8e55430663cd2dde6a4ecf88c607e0ba8e9c3e23b434fc574257ad7', '[\"*\"]', NULL, NULL, '2026-07-04 10:32:03', '2026-07-04 10:32:03'),
(37, 'App\\Models\\User', 17, 'auth_token', 'b7ac3eee103cf834838646070616a32b22becd3e8549359a1ce2438000c9c0c9', '[\"*\"]', '2026-07-04 10:33:38', NULL, '2026-07-04 10:32:55', '2026-07-04 10:33:38'),
(38, 'App\\Models\\User', 15, 'auth_token', '608f8d2f15a461af3d19cabe607b4293a81ca017671c91d31f08c7e0e306a18b', '[\"*\"]', NULL, NULL, '2026-07-04 10:58:08', '2026-07-04 10:58:08'),
(39, 'App\\Models\\User', 15, 'auth_token', 'ba6812add4c7793f252fc20806f994d9681395efee888e27109405606232d0ca', '[\"*\"]', NULL, NULL, '2026-07-06 10:45:38', '2026-07-06 10:45:38'),
(40, 'App\\Models\\User', 15, 'auth_token', 'b55bb5822e850d1150e429879e21fdbee5e2c1c6e245e1735c62455dcfa0e884', '[\"*\"]', NULL, NULL, '2026-07-06 10:53:00', '2026-07-06 10:53:00'),
(41, 'App\\Models\\User', 15, 'auth_token', '3ed96828912ca1d7b31dc059cdb7224cd8d150e3c60152a855b17bddb74923c7', '[\"*\"]', NULL, NULL, '2026-07-06 11:04:18', '2026-07-06 11:04:18'),
(42, 'App\\Models\\User', 19, 'auth_token', '6f9b2318c36f8efc44912a04714e213ea573b08201b71bb24d4695905618c9ee', '[\"*\"]', NULL, NULL, '2026-07-06 11:06:40', '2026-07-06 11:06:40'),
(43, 'App\\Models\\User', 15, 'auth_token', 'b4e53680cdedfb136a9161bbec98b6435dbca33b9ad12bf75e97546d4d7b6b5a', '[\"*\"]', '2026-07-06 12:04:24', NULL, '2026-07-06 11:20:05', '2026-07-06 12:04:24'),
(44, 'App\\Models\\User', 15, 'auth_token', '7ce1b5a9a0aa11792d80c1536cf6045be200435d7cf79c7d39adc06ba631e88d', '[\"*\"]', NULL, NULL, '2026-07-06 12:12:18', '2026-07-06 12:12:18'),
(45, 'App\\Models\\User', 15, 'auth_token', '07358add4a593a79a72f3550e64c4b807c8e3ea113503912552a7c544cdee21c', '[\"*\"]', '2026-07-06 13:12:50', NULL, '2026-07-06 12:20:42', '2026-07-06 13:12:50'),
(46, 'App\\Models\\User', 15, 'auth_token', '8cc232543de054d9ca3fbb9a1ae72b991d6f2ba6b6a2836d58e66c9725d429eb', '[\"*\"]', NULL, NULL, '2026-07-06 13:05:23', '2026-07-06 13:05:23'),
(47, 'App\\Models\\User', 15, 'auth_token', '4fcc2e69e1176997c460f5533b313c37f046cace7b3fd923cb718698aee81fd1', '[\"*\"]', '2026-07-06 18:07:19', NULL, '2026-07-06 13:20:26', '2026-07-06 18:07:19'),
(48, 'App\\Models\\User', 15, 'auth_token', 'a348b32102bda815f52a4f0861e1688f574e26eda28d3f12693105bccadf1b60', '[\"*\"]', '2026-07-06 23:36:29', NULL, '2026-07-06 22:13:50', '2026-07-06 23:36:29'),
(49, 'App\\Models\\User', 15, 'auth_token', '31891df87d4e316b87776ac6224a575e8cfbdb920551fadf6c43f90fd1cc2315', '[\"*\"]', NULL, NULL, '2026-07-06 22:36:07', '2026-07-06 22:36:07'),
(50, 'App\\Models\\User', 20, 'auth_token', 'f698e351be283329f34cdbb316c8d6ec681c113859e6470e7d38b01534e630af', '[\"*\"]', '2026-08-14 09:16:48', NULL, '2026-08-14 09:10:35', '2026-08-14 09:16:48'),
(51, 'App\\Models\\User', 20, 'auth_token', '9715a2b41e8f23cbefb576c0b5c452fab81862b1fba8039c9a5e4fbc1f39c458', '[\"*\"]', NULL, NULL, '2026-08-14 09:22:01', '2026-08-14 09:22:01'),
(52, 'App\\Models\\User', 15, 'auth_token', 'e6f302b25e68aada1393b071be81ad6df9a0ba0f51706e65210612cdf9033881', '[\"*\"]', NULL, NULL, '2026-12-07 13:51:22', '2026-12-07 13:51:22');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `languages` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `slug`, `languages`, `user_id`, `image`, `type`, `is_published`, `created_at`, `updated_at`) VALUES
(5, 'Pathways to Forgiveness English Guide Trainer’s Guide (Ages 4–8)', '1', 'english', '1', 'posts/Wpz5eFYWN7lRtO0uYwvkqaywQx9mumlmROZW9GLS.pdf', 'group_a', 1, '2026-06-09 04:03:40', '2026-07-06 11:27:44'),
(6, 'دليل \"مسارات نحو الغفران\" (النسخة العربية) – دليل المدرب (للفئة العمرية 4–8 سنوات)', '2', 'arabic', '1', 'posts/JZqSbOCtbi0xFQB6OE7OXAgpofa848ybN4EQB9Lz.pdf', 'group_a', 1, '2026-06-09 04:03:49', '2026-07-06 11:30:25'),
(7, 'Pathways to Forgiveness English Guide Trainer’s Guide (Ages 12–16)', '3', 'english', '1', 'posts/6TT5zJ59BdvpkC9nIH53HCTjbwB45JzvvQmCNuoF.pdf', 'group_b', 1, '2026-06-09 04:03:58', '2026-07-06 11:27:11'),
(8, 'دليل \"مسارات نحو الغفران\" – دليل المدرب (للفئة العمرية 12–16 عاماً)', '4', 'arabic', '1', 'posts/9z50j4PoX5Dpmq1Vn1tpNtO0deIs1CKW3lkTAYTY.pdf', 'group_b', 1, '2026-06-09 04:04:09', '2026-07-06 11:30:08');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0vmflz4YhaDqFZS2ce93UK9UWa5Dy10ijTtjU8qF', NULL, '66.249.84.168', 'Mozilla/5.0 (Linux; Android 11; OnePlus8Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.210 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzZMUjJlSzRDU2NianhTeTY3ZmdVMEpPcGI3azBuTkttRkdiNkJ4bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvdGVybXMtb2Ytc2VydmljZSI7czo1OiJyb3V0ZSI7czoxMToibGVnYWwudGVybXMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796632405),
('1jxyDZzi8lhLxkSSt4nJXDGHDE9j7PDWCK9WHFYa', NULL, '64.233.172.12', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiek1uOVlTM3ZIUXN0aWR6ZjA4dExWaFljd1lHMzBjanJWTjJuTEJXSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635499),
('1Qz1CJRM1k4CSG5oaRWlxXW1aFJktwESq3hmNZdv', NULL, '66.249.88.101', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWURUcjdUQTBKVloxRHQ1dmF2enY0cU14TGVIQUk4SG1WMWFkdVU0ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635532),
('1Vu3LaeHCAIu6XOLe2KmqGrCDIuv2bwrpcq5sJS0', NULL, '64.233.172.10', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3lxNjhTR1hzNEFwRjdlS0RqVEhzTkJvQXJrTWlLTHlidWFaUjUxZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635511),
('4A3Ha9StdxXwnoEqmPhPy5CIiR0E5uPwCd2zDPr4', NULL, '64.233.172.11', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0lFb1RJaWRIb1I3QTJsYzdrMVFESVlEU2h1SVNyMU5qWWtYdkpQNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635489),
('4edfs54V8VjsyVAo0zpaLJSouWRqwOO6RrxzKYIS', NULL, '91.218.50.21', 'Mozilla/5.0 (compatible; OusanBot/1.0; +https://ousan.io/bot)', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZDlNVVgxcmVGNVNDaXNCZ2xrMm5rbm1KV0RFdnVrdHBMdHV1NDBmbCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0NToiaHR0cHM6Ly93d3cuYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGFzaGJvYXJkIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHBzOi8vd3d3LmFwcHMuc2FsYW1pbnN0aXR1dGUub3JnL2Rhc2hib2FyZCI7czo1OiJyb3V0ZSI7czo5OiJkYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796630879),
('4v0rdnyThJC729u4yWZHv0OG5OiErOA6rtNabWiz', NULL, '64.233.172.11', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRW96MjJSQTNjb0d1Nkh3Vm10MlRRZllDbVdYdjBCNnR0Q0FZckpuZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvcHJpdmFjeS1wb2xpY3kiO3M6NToicm91dGUiO3M6MTM6ImxlZ2FsLnByaXZhY3kiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796635371),
('53XB4yPc5Pt6fmtVRKASQbHFha2ZkeN8f3hPAwPb', NULL, '146.70.244.82', 'Mozilla/5.0 (compatible; OusanBot/1.0; +https://ousan.io/bot)', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMXlhUjRBQ0dFbU13akowQUptSkVQaDZhQVppUEREejkzcDdaZXU4ViI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MToiaHR0cHM6Ly9hcHBzLnNhbGFtaW5zdGl0dXRlLm9yZy9kYXNoYm9hcmQiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo0MToiaHR0cHM6Ly9hcHBzLnNhbGFtaW5zdGl0dXRlLm9yZy9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796630872),
('7IUjcCIJDSjHYxTtrwRTOfYOyRq5YnGc17BoW998', NULL, '64.233.172.10', 'GooglePlayConsole', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUZObVk5WXVQdDlIY2NVdlNIMFZaWU9GT2phbHFzSUJTWWhjQTF4RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvdGVybXMtb2Ytc2VydmljZSI7czo1OiJyb3V0ZSI7czoxMToibGVnYWwudGVybXMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796635505),
('9d0IVFmTiD52kC9VAgcbtaTf9a1AncGxGvzWU3Su', NULL, '66.102.8.168', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZllWS3pJN1hpbmFoNzM3TFlwN3BURVpzU0FaeDJjUjJYREpXZ1MwNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635478),
('9L5kEiSbP17UN7Xku94A5qtlkhMkxvbnhfg63Fte', NULL, '66.102.8.170', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEpjWm5VMVlEWGloUWZycUladXNVeUpaczg3V2k1ak11WjVvdDRFZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635692),
('A0Sf0CEpVW3u4mHvEuv8AYhkekrUaEO0dDNppBXZ', NULL, '146.70.244.82', 'Mozilla/5.0 (compatible; OusanBot/1.0; +https://ousan.io/bot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFBUUU8zTTZCOW9VYUE3TThNQjRJZWZhV1lmWDBnTXc2N0NwNE03VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796630872),
('AuOMHuvvFRBQPntxyfPdCvgOAEbdDbNVpMgsuf9h', NULL, '64.233.172.11', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia01Kc3UzelFlT2dIV2V2NTNpM1VRRU8wSkl5Tm56SlJZVWFWSmdxUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635511),
('bNuXpgvz7Edp4Ao7LGJ4f2ixYw9Qyboqfwc2QOxT', NULL, '146.70.244.82', 'Mozilla/5.0 (compatible; OusanBot/1.0; +https://ousan.io/bot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmFuTERHTnhHRklDbXA5M0lia1pacHo2MVpoVXQ4RzNKcnR1QWlHVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796630871),
('CdI7iv400J2sRCmWcmvJFdiAo96PXfi1PwllzZTk', 21, '103.245.109.132', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT0xITGdqNW5vRElqN1BqMG5FcEFpQXc5UGtyMEd5ZWs4Wm1GV3R3eCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtzOjk6ImRhc2hib2FyZCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjIxO30=', 1796633049),
('Cnhn7S6m25fMDaQIF8qM24x7oLwLuuOTxFNWjfnS', NULL, '64.233.172.11', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGxnUlJTQks1Nm1xc0xQcXR1aWVZaE5MZkNNUVFLMFhOOUl2SWFQQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635511),
('ctusbgAQTyIMMrTKFSMMLLU66MKYzisCP9jaAYhW', NULL, '64.233.172.10', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEZiWTlFbXAwVGowM3Q3bVFrSU5RREFST1I4YWxTRnNibjQ5a1FmVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635489),
('cxiUxqFn5OooOT5cxMUmY46spdSDMwQgOWaagwH7', NULL, '64.233.172.10', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3BiTzNLQm8zTUV6ZFQwZzFxRlhIS3RSQnkyWGRiemg3Z1Z1cTBxMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635440),
('D12qpubvzQwZGNoRLSShYfl03df4kOghKQP3UCca', NULL, '66.249.88.99', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVlNMm5zdGVaZ2lQeDZCTjBYeVFQb1NCa0M2UXdkUWtQTE1jVm51aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635532),
('dLjeXXxZidi7aBSDxmQ2sZl7iHiikMkwooO0VB0G', NULL, '5.78.29.59', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSXVKS0tWdG1TdERBcEFxM0NiaEJZYmJvVWZHWmpVUk9kOFAya0dHSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjQxOiJodHRwczovL2FwcHMuc2FsYW1pbnN0aXR1dGUub3JnL2Rhc2hib2FyZCI7fX0=', 1796635163),
('ewzJJLkus9WQmf0jODMgv3JHOpsCZHuA1XYYvuvX', NULL, '64.233.172.12', 'GooglePlayConsole', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDFvdDBXNHBXQXFDQnl4ZkZZOTQ3ZFJZNk1CTGtRNmUwWXcwekc3SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796633562),
('FNUs5pswQ7CF7lpurlf2yuysWOTjAvsPk0Sy4FOE', NULL, '64.233.172.11', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUh2WllDaERnMGdzSUJ4UERYVXl6TldEYnNPeENqSWVDYzY2bVVVNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvcHJpdmFjeS1wb2xpY3kiO3M6NToicm91dGUiO3M6MTM6ImxlZ2FsLnByaXZhY3kiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796632040),
('fnvoX8NDTLFdQoB9otlQBXGO0lOI3Q3t7KEM0dp0', NULL, '64.233.172.11', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNE1nT1FhZDJiemRxUmtnWHdXRUJpbE9OOXRSZU5uc0VoclBBN1oxOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635511),
('Fvi7DiUemfTQiDxgOyVezsawlplmPO4TGIrWi3TK', 15, '103.245.109.132', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiTURMelMwMVR3NEFjWTBFMmZHd2NqS0o2VkhmQVdHMWtnam10OUtlaCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvdGVybXMtb2Ytc2VydmljZSI7czo1OiJyb3V0ZSI7czoxMToibGVnYWwudGVybXMiO31zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjQxOiJodHRwczovL2FwcHMuc2FsYW1pbnN0aXR1dGUub3JnL2Rhc2hib2FyZCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE1O30=', 1796635499),
('GiRoKn32nAzXxNYEDmhuBi5LKglDiunQMoEXB0wa', NULL, '66.249.88.101', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnU5cXRybVVaR0NkdUc2ZndScDJPWnNtZkJ4S2pvazM0VEN3QzB1bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635532),
('H8aZrJKU6W1tRGGOsAip9uwGjakhIMvhycnNmVzY', NULL, '66.102.8.168', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicG5mTjlSSUJDd3YxRWM1UFlONDkwaktWUUtDNWpUQ3lRUW1PUVVsQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635691),
('ha25HlwXbq1rC571w35XhJVgfvdHz2IRVHLjR7as', NULL, '66.249.88.99', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUVzYTFPYXpPcFZLTHVkbGtsYVhtRmdRcXRGUDZOdGF1RnhCalJkayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635380),
('igVvrosz6zhxh9u8CIuKZ5dxpqw9lDqKwqmYDelR', NULL, '64.233.172.12', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzIyMGxsQzhyUW9YeVNLUXRnZnZjU1pIbEQ4QzQ0dmRPZmJ5SDU1ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635371),
('iyzbZ1aPx9eDDMnVUGlcGrYHbPJND88xu13OqF8r', NULL, '64.233.172.11', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnpiV1lra3ZNdVJaWUNTZkZWaUxFNEo4enZFQWxHSjdhVVFTaEdEciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635499),
('JNm6NZh9bHijADp40sxN71LlCaAEvxsFcYNm9nbk', NULL, '64.233.172.11', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickphd3k3VWtTcDBlTmE2dENveEJZNkhQZ0FEb3E1SHNPWng2Z1JLbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635489),
('kCDRkoGg5EMDaTPl45K9MKxbBw7IQnLmvNK59vDT', NULL, '64.233.172.11', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXRjRWp6U1RuOWpQWFB0TVBLVEZsWUhYM1FCYTR1WDJBMnh6M1lLYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635489),
('ku2x6aH2uFx6Ui4BZJPHiy2QxoJ2jXI8riWTATJH', NULL, '64.233.172.12', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFNidGhqNDVia0Y2OUx0VjRmSWxacUJmSDFNZUgyQ1Y1dHJmWjFJTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635499),
('lBarTXmnRHtrLC6zkKq7BJjMTy3PGg98VbL5eNUd', NULL, '91.218.50.21', 'Mozilla/5.0 (compatible; OusanBot/1.0; +https://ousan.io/bot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmRyWHFtaEpJOGxwaVFaZzY3VU1HQ21wem9FS1ZXWnp0ajRZcFpWUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vd3d3LmFwcHMuc2FsYW1pbnN0aXR1dGUub3JnIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796630879),
('lkIg66UeQui7IWSEHRu51kj2uAJasZwQyVZ8v7aK', NULL, '64.233.172.10', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUZuNFM0ZGRIU1JMNURieG5YN2xlY0NVdnZhNW5VeTkwWUxTb0Q2ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvcHJpdmFjeS1wb2xpY3kiO3M6NToicm91dGUiO3M6MTM6ImxlZ2FsLnByaXZhY3kiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796632050),
('lQZ9Lr6gBgn9vkfO2ZD7pUaRdA9RF532xNW4i2y0', NULL, '133.242.174.119', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNERuT3BKWmNrbUJpNzNtbUlsSlhsbFNmZHUyaTRCaWpBemtNaEx0ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjQxOiJodHRwczovL2FwcHMuc2FsYW1pbnN0aXR1dGUub3JnL2Rhc2hib2FyZCI7fX0=', 1796636078),
('NmYPSvpD1tIJuNmu7hO08nrX5UZpJb78ZoWGGM1V', NULL, '64.233.172.12', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVBRc2tFQVVpbFg3U3ZFWTJ5ZVBlYTVHekV4aEdQREE4c0ZER0kwaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635371),
('NwKGwj0VtZUVm2JqglrVBWDM0Xxnu3yXpLm0VL4c', NULL, '146.70.134.158', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSktYNHZ0RFkwaXlzaHh4aEMya3ZadlNKTFh2cnlBUjExcWRIbW1saSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vd3d3LmFwcHMuc2FsYW1pbnN0aXR1dGUub3JnIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796629819),
('sGuqnEN1aVBV91uWem5QZHnw5W0s8pxrrZrIPiFW', NULL, '103.245.109.132', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUWhmaGVlYnNFd09Dekd0bkplS3ZhelNuSjZ0Z1JyWkxiTGxmVXpUZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZm9yZ290LXBhc3N3b3JkIjtzOjU6InJvdXRlIjtzOjE2OiJwYXNzd29yZC5yZXF1ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MToiaHR0cHM6Ly9hcHBzLnNhbGFtaW5zdGl0dXRlLm9yZy9kYXNoYm9hcmQiO319', 1796629016),
('SJhakGStRXU80ICOPsSazywXUz1B6uVHuJYte4xn', NULL, '91.218.50.21', 'Mozilla/5.0 (compatible; OusanBot/1.0; +https://ousan.io/bot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYk80a0hIV3IyMWRDMG13bnFkdXZYZlFCRE5la0R1UGFCS012aEYyZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHBzOi8vd3d3LmFwcHMuc2FsYW1pbnN0aXR1dGUub3JnL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796630880),
('Su2Cu15wyd8eVPYcjPKV0oKQxoErLzelkABZgFqL', NULL, '103.245.109.132', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2xPdlpqVVdoN0NUVXdCRDVuRzJ3WmZtOUJaVmRRQW9PczJ1S1N1YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvdGVybXMtb2Ytc2VydmljZSI7czo1OiJyb3V0ZSI7czoxMToibGVnYWwudGVybXMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796629872),
('tlnyvhGN02n3ecaE91DSS689tFpGjvfkpJsxTdPu', NULL, '66.249.88.99', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUs4VGhsNm1mNDFoWG5EalIySkRjbVZXTkhGbFI2SUFQdU03ak9aZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635532),
('tlSCp26FUi8nlMCTSNXH337zuHKdydTORDKOvnyx', NULL, '66.102.8.168', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWxUU0RvTEN1VG9DZmdaUDR0djBjNjZUbEprcEJnczRsYTdhMElNbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635691),
('VR7H9gkRAeBisAgwyyk5r4FM9qHUoQoeWFevJGWo', NULL, '66.102.8.170', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienFQanJnOW43WWVWZlRmWEQyUlROblUzQnJzN09CWmN0eVFDZDh1TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635691),
('XNA8GNpZm77WEl4lMA1zCaDRJsvOxR9l6uGkox5K', NULL, '108.177.6.28', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR29manhZTTBlM2k0R2FGenhXbUllMTFzSFVpVEw1NWpwOWR2QlQwbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvdGVybXMtb2Ytc2VydmljZSI7czo1OiJyb3V0ZSI7czoxMToibGVnYWwudGVybXMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796633106),
('zohPEhrhQRpFE6P7AJagNnOg5txDuCcBTqP1e5vd', NULL, '64.233.172.10', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0JUYzdwNTFJOWJqTGszQVFsY2NLcTZKMDJSdWptNEg1QmU4MGI3byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796635499),
('zP885ijHs4XsMgZn1hKp0zuMhLeOdCFqTcvKjWiX', NULL, '64.233.172.10', 'GooglePlayConsole', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGpHYnd3Q3Q4b21CM2p6aDJzRERJUWhUTXlyUE5wb2ZEcUFrck01eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vYXBwcy5zYWxhbWluc3RpdHV0ZS5vcmcvZGVsZXRlLWFjY291bnQiO3M6NToicm91dGUiO3M6MTI6ImxlZ2FsLmRlbGV0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796633562);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp_expires_at` timestamp NULL DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `email_verified_at`, `password`, `role`, `age`, `country`, `otp`, `otp_expires_at`, `is_verified`, `remember_token`, `created_at`, `updated_at`) VALUES
(15, 'Md. Shahinur', 'Islam', 'shahinalam6644@gmail.com', '2026-06-11 02:02:54', '$2y$12$57Y/Glz8juoKTirjHTX/tOBgjTTTWCIdh0W5pN9aenx9DwAv3iG7e', '1', 'group_a', 'Bangladesh', NULL, NULL, 1, NULL, '2026-06-11 02:02:36', '2026-07-06 23:36:29'),
(18, 'Shahinur', 'Islam', 'testershahin042@gmail.com', '2026-07-06 11:06:31', '$2y$12$bvmBDbFQ7VWQ.GqXw4Com.vfPU75vCOI8aW0bbz3sw36cFvnuz/dm', '2', 'group_a', 'Barbados', NULL, NULL, 0, NULL, '2026-07-06 11:04:11', '2026-07-06 12:07:41'),
(19, 'Jalal', 'Maqableh', 'jalalmaq@gmail.com', '2026-07-06 11:06:38', '$2y$12$UkBQn/PdWib9b4lOMJIJsOryVB8xUkFr.2kSx/gruUrhhOCMDP4ui', '1', 'group_b', 'Jordan', NULL, NULL, 1, NULL, '2026-07-06 11:06:13', '2026-07-06 11:07:36'),
(20, 'Jalal', 'Maqableh', 'jalal@salaminstitute.org', '2026-08-14 09:10:34', '$2y$12$E5aqDySUspUtllkOX2hHU.1htjYEl0bgx7rSNSuCL2LRRGBSlCg0W', '0', 'group_a', 'United States', NULL, NULL, 1, NULL, '2026-08-14 09:10:02', '2026-08-14 09:16:48'),
(21, 'Md Shahinur', 'Islamm', 'mdshahinurislamm.bd@gmail.com', '2026-12-07 14:41:04', '$2y$12$v3sJxnJH1gblz77kvSgGlO37fHpfc34X55Lnk2fVhVT.dWXrF745m', '1', 'group_a', 'Bangladesh', NULL, NULL, 0, NULL, '2026-12-07 14:40:55', '2026-12-07 14:41:59');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
