-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 07, 2025 at 08:03 AM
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
-- Database: `sp`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `decants`
--

CREATE TABLE `decants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `size` varchar(255) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `decants`
--

INSERT INTO `decants` (`id`, `name`, `size`, `price`, `created_at`, `updated_at`) VALUES
(1, 'Gold', '5', 850.00, '2024-12-24 08:51:27', '2025-01-04 08:31:46'),
(2, 'Rose Gold', '5', 900.00, '2024-12-24 09:57:05', '2025-01-04 08:31:38'),
(3, 'black night', '5', 1500.00, '2024-12-25 03:09:38', '2025-01-04 08:31:26'),
(4, 'PDM Althair', '10', 1000.00, '2025-01-04 08:31:15', '2025-01-04 08:31:31');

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
-- Table structure for table `mens`
--

CREATE TABLE `mens` (
  `id` int(11) NOT NULL COMMENT 'ID range: 1-100',
  `name` varchar(255) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `description` text NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mens`
--

INSERT INTO `mens` (`id`, `name`, `price`, `description`, `image_url`, `created_at`, `updated_at`, `tags`) VALUES
(102, 'Creed Aventus', 1300.00, 'A sophisticated and fruity fragrance with notes of pineapple, birch, and musk, exuding power, confidence, and elegance for distinguished individuals.', 'product_images/xWPIPvmavRz8F1I7ovCW5jKiFGTJMPhPRP0qvWAV.jpg', '2024-12-12 13:30:21', '2025-01-12 23:07:50', 'woody, fresh and woody, male, formal, special occasion, office, date night, gifting, strong, fruity, woody, aromatic, fruity and floral'),
(103, 'Armani Acqua di Gio Profumo', 1200.00, 'A deep, sensual fragrance with notes of lemon, olive blossom, and leather, offering a warm, spicy scent perfect for charismatic, sophisticated men.', 'product_images/UoAXpCGCER4f28AkB77XRm9O0DNxK21CxUKKjXvd.jpg', '2024-12-14 13:27:30', '2025-08-07 00:03:50', 'aquatic, fresh, male, casual, office, vacation, seasonal, gifting, medium, aquatic, woody, fresh, fresh and woody'),
(104, 'Tom Ford Tobacco Vanille', 1000.00, 'A luxurious and warm fragrance with oud, vanilla, and amber, creating a rich, oriental scent for those who appreciate sophisticated, exotic perfumes.', 'product_images/6KIU3gyAECSt8jI3CiHYqeYhjrUTUKeDr9sBFuEv.jpg', '2024-12-14 13:28:11', '2025-01-12 23:10:23', 'warm, spicy, tobacco, vanilla, male, formal, special occasion, date night, office, gifting, strong, oriental, spicy, woody, spicy and warm, oriental and earthy'),
(105, 'Prada Luna Rossa', 1050.00, 'A dynamic, sporty fragrance with a blend of lavender, citrus, and ambroxan, perfect for active, confident men seeking an energetic, refreshing scent.', 'product_images/qLAnP2WyU655gUHq5YXTIBowFJdHfX3GO1qijGrB.jpg', '2024-12-14 13:29:02', '2025-01-12 23:15:55', 'male, citrus, aromatic, fresh, woody, sport, casual, office, vacation, gifting, medium, citrus and aromatic, fresh and woody, spicy and warm'),
(106, 'Versace Eros', 1200.00, 'A passionate and sensual fragrance with a blend of mint, green apple, and tonka bean, inspired by Greek mythology\'s god of love, perfect for those who exude confidence and charisma.', 'product_images/PvZ58p1aXoAdNKhwJLEcDUWlSkfW7jvr5wcnNGpW.jpg', '2024-12-14 13:29:35', '2025-01-12 23:14:50', 'woody, citrus, male, party, date night, special occasion, vacation, gifting, strong, woody, citrus, fresh, citrus and spicy, citrus and aromatic, medium');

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
(4, '2024_11_05_173847_add_role_to_users_table', 1),
(5, '2024_11_08_124432_create_products_table', 1),
(6, '2024_11_08_131037_rename_products_table_to_mens', 1),
(7, '2024_11_08_132549_create_productwomen_table', 1),
(8, '2024_11_08_132601_create_productuni_table', 1),
(9, '2024_11_08_190554_create_product_womens_table', 1),
(10, '2024_11_08_191156_create_product_unisexes_table', 1),
(11, '2024_11_11_054535_create_mens_table', 1),
(12, '2024_11_11_054825_create_women_table', 1),
(13, '2024_11_11_054913_create_unisex_table', 1),
(14, '2024_11_15_052342_create_subscriptions_table', 1),
(15, '2024_11_15_114333_add_delivery_details_to_subscriptions_table', 1),
(16, '2024_11_15_133226_create_orders_table', 1),
(17, '2024_12_03_103149_create_refill_details_table', 2),
(18, '2024_12_10_140239_create_decants_table', 3),
(19, '2024_12_10_141300_create_refill_requests_table', 4),
(20, '2024_12_10_191008_create_refill_requests_table', 5),
(21, '2024_12_13_134942_create_refill_requests_table', 6),
(22, '2024_12_13_151957_create_refilling_requests_table', 7),
(23, '2024_12_14_015510_create_refill_requests_table', 8),
(24, '2024_12_14_020208_create_refill_requests_table', 9),
(25, '2024_12_14_121638_create_payments_table', 10),
(26, '2024_12_14_155034_create_refill_requests_table', 11),
(29, '2024_12_23_100456_create_decants_table', 12),
(30, '2024_12_24_142716_create_refill_requests_table', 13),
(31, '2025_01_03_045636_create_orders_table', 14),
(32, '2025_01_03_065949_create_refill_requests_table', 15),
(33, '2025_01_03_085955_add_tags_to_womens_table', 16),
(34, '2025_01_03_090017_add_tags_to_unisex_table', 16),
(35, '2025_01_03_090057_add_tags_to_mens_table', 16),
(36, '2025_01_19_103314_create_reviews_table', 17),
(37, '2025_01_19_105602_create_reviews_table', 18);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `postal_code` varchar(255) NOT NULL,
  `products` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`products`)),
  `subtotal` decimal(10,2) NOT NULL,
  `courier_charge` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `payment_method` varchar(255) NOT NULL,
  `delivery_status` enum('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `name`, `phone`, `address`, `postal_code`, `products`, `subtotal`, `courier_charge`, `total_price`, `payment_method`, `delivery_status`, `created_at`, `updated_at`) VALUES
(2, 'naduni', '0718212024', 'panadura', '40500', '{\"102_2ml\":{\"name\":\"Creed Aventus\",\"price\":\"1300.00\",\"image_url\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/product_images\\/xWPIPvmavRz8F1I7ovCW5jKiFGTJMPhPRP0qvWAV.jpg\",\"quantity\":\"2\",\"size\":\"2ml\"}}', 2600.00, 400.00, 3000.00, 'Cash on Delivery', 'Shipped', '2025-01-03 02:50:40', '2025-01-03 02:52:21'),
(3, 'kamal', '7777777777', 'polonnaruwa', '45000', '{\"302_2ml\":{\"name\":\"Initio Paragon\",\"price\":\"900.00\",\"image_url\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/product_images\\/tvRODFW5hMJXrWFM3QRVwvoKZEBXTPWRU1O5LMqc.png\",\"quantity\":\"1\",\"size\":\"2ml\"}}', 900.00, 400.00, 1300.00, 'Cash on Delivery', 'Processing', '2025-01-03 02:54:47', '2025-01-03 06:42:31'),
(4, 'Nimesh Perera', '0113344578', 'Kadawatha.', '11850', '{\"301_5ml\":{\"name\":\"Chanel Paris Chanel Bleu de Chanel\",\"price\":\"2350\",\"image_url\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/product_images\\/hZtDsHQQ8QFTh8s79zvMBBpxq0xqdc20uhtokXNK.jpg\",\"quantity\":\"1\",\"size\":\"5ml\"}}', 2350.00, 400.00, 2750.00, 'Cash on Delivery', 'Pending', '2025-01-03 22:09:06', '2025-01-03 22:09:06');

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
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(255) NOT NULL,
  `payment_status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `session_id`, `customer_name`, `product_name`, `customer_email`, `amount`, `currency`, `payment_status`, `created_at`, `updated_at`) VALUES
(13, 'cs_test_a1Qd7OprR0Jy4OZKa7CT0QgtO08nHNXZOGXafyRtIUqhhJi5W4nXhSsimg', 'AdminUser', 'Gold', 'admin1@gmail.com', 300.00, 'lkr', 'paid', '2024-12-25 13:58:27', '2024-12-25 13:58:27'),
(14, 'cs_test_a1Urq01vgrgxbmWJpjR9F8ZG0G6yVKlAAB3W4PAjbRUhNqaZjhhbfkPtyb', 'AdminUser', 'Gold', 'naduni79@gmail.com', 150.00, 'lkr', 'paid', '2024-12-25 14:03:21', '2024-12-25 14:03:21'),
(15, 'cs_test_a1UZ0lG5Cl1RFjeX7mIJI1XbQiS1R32c592JkE9D8GnwlqWYSSL8R2Oqju', 'naduni', 'black night', 'kolonnawa@gmail.com', 9000.00, 'lkr', 'paid', '2024-12-26 12:52:09', '2024-12-26 12:52:09'),
(16, 'cs_test_a1sr23vUm49m8TiJwzhdUAXyEy20SrHaDGFSfFj9nRiE0DT1iE9qYrvmOk', 'naduni', 'black night', 'naduni@gmail.com', 9000.00, 'lkr', 'paid', '2025-01-03 22:17:08', '2025-01-03 22:17:08');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productuni`
--

CREATE TABLE `productuni` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productwomen`
--

CREATE TABLE `productwomen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_unisexes`
--

CREATE TABLE `product_unisexes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_womens`
--

CREATE TABLE `product_womens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refill_details`
--

CREATE TABLE `refill_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `decants` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `refill_details`
--

INSERT INTO `refill_details` (`id`, `name`, `phone`, `address`, `decants`, `notes`, `created_at`, `updated_at`) VALUES
(1, 'naduni', '0705562796', '25\r\ngajaba road, kolonnawa', 'Decant 2', 'jsndkjddj', '2024-12-03 05:23:33', '2024-12-03 05:23:33'),
(2, 'PERERA', '0717878526', 'Kandy', 'Decant 3', 'NOOOOOO', '2024-12-08 04:56:00', '2024-12-08 04:56:00'),
(3, 'aloka', '0718182120', 'Horana', 'Decant 7', 'ommg', '2024-12-08 06:57:43', '2024-12-08 06:57:43'),
(4, 'anjalika', '0718182120', 'Kottawa', 'Amber Nights', 'nathooo', '2024-12-08 21:51:45', '2024-12-08 21:51:45');

-- --------------------------------------------------------

--
-- Table structure for table `refill_requests`
--

CREATE TABLE `refill_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `decant_id` bigint(20) UNSIGNED NOT NULL,
  `size` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `status` enum('Pending','Approved','Paid') NOT NULL DEFAULT 'Pending',
  `delivery_status` enum('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `refill_requests`
--

INSERT INTO `refill_requests` (`id`, `user_id`, `decant_id`, `size`, `price`, `address`, `phone_number`, `status`, `delivery_status`, `created_at`, `updated_at`) VALUES
(1, 4, 1, '5ml', 150.00, '25, gajaba road, kolonnawa', '0705562796', 'Approved', 'Delivered', '2025-01-03 01:48:32', '2025-01-03 02:47:49'),
(2, 2, 3, '5ml', 4500.00, 'Kolonnawa', '4545454545', 'Pending', 'Delivered', '2025-01-03 02:51:10', '2025-01-03 02:52:36'),
(3, 1, 2, '10ml', 400.00, 'Kandy', '0113344556', 'Pending', 'Pending', '2025-01-03 09:34:25', '2025-01-03 09:34:25'),
(4, 2, 3, '10ml', 9000.00, 'Matara', '0112345567', 'Approved', 'Pending', '2025-01-03 22:10:59', '2025-01-03 22:13:20'),
(5, 2, 1, '10ml', 300.00, 'Colombo', '0113344550', 'Pending', 'Pending', '2025-01-04 03:20:39', '2025-01-04 03:20:39'),
(6, 2, 1, '10ml', 300.00, 'Galle', '0113356500', 'Pending', 'Pending', '2025-01-04 08:29:33', '2025-01-04 08:29:33');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `review` text NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `review`, `rating`, `created_at`, `updated_at`) VALUES
(3, 2, 'gammk sudda', 5, '2025-01-19 07:45:28', '2025-01-19 07:45:28'),
(4, 2, 'pattaaa', 1, '2025-01-19 08:25:07', '2025-01-19 08:25:07'),
(6, 1, 'weeeeeeeeeeeeeeeeeeeeeeee', 2, '2025-01-19 08:29:35', '2025-01-19 08:29:35'),
(7, 1, 'ddddddddddddddddddddddddd', 5, '2025-01-19 08:29:46', '2025-01-19 08:29:46');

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
('0VEyNfA5sZd6vFtfoURFV3AA7SnHDgFOgN4xPcyw', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUE1HRTdGYWlwZk5sVjU0SGp3emhMZ3NKZ3J1SnRIemxKN0NZa1phZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hYm91dCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1737348700),
('MnbJyjwU51L6ktBBryhssNnWNLi0PjXx1EXHnykh', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZ3Y4R2thUHdYaXdSZ0lmU2tHVGF4SmI1WlFieW12Z3VNZW1MZjFlVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbiI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1754544845),
('QOUQ0gaMiyApX5P2adpPxzJzXSdUVhw3UML6shfy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3c0a3lZU2s4UFl3aFpHczFDenJFeXExQ01DQjZHZzFpVEpxMUg4OCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC8/X3Rva2VuPVN3NGt5WVNrOFBZd2haR3MxQ3pyRXlxMUNNQ0I2R2cxaVRKcTFIODgiO319', 1737297616),
('YkJy0nhrVpb8JlCivGfi93KFogngbVERUbONja0Q', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUG9MRDR0OFp0ZHZPeU55cUFZWGVDMmt2WlNwUHM0WWJKYVp2dG5GSCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kZWxpdmVyeS1kYXNoYm9hcmQiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo1O30=', 1737358550);

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `gender` varchar(255) NOT NULL,
  `perfumes` text NOT NULL,
  `notes` text DEFAULT NULL,
  `agreed_to_terms` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `gender`, `perfumes`, `notes`, `agreed_to_terms`, `created_at`, `updated_at`, `name`, `phone`, `address`) VALUES
(1, 'Male', 'Tom Ford Oud Wood', 'Yes', 1, '2024-12-08 03:49:50', '2024-12-08 03:49:50', 'M.Oshada Perera', '0705562796', '25\r\ngajaba road, kolonnawa'),
(2, 'Female', 'YSL Black Opium', 'Nothing', 1, '2024-12-08 07:58:39', '2024-12-08 07:58:39', 'M.Oshada Perera', '0705562796', '25\r\ngajaba road, kolonnawa'),
(3, 'Female', 'Creed Aventus', 'Gift', 1, '2024-12-09 04:37:31', '2024-12-09 04:37:31', 'perera', '0717152315', 'piliyandala'),
(4, 'Female', 'Versace Eros', 'Gift', 1, '2024-12-12 13:38:52', '2024-12-12 13:38:52', 'perera', '0778856321', 'Colombo'),
(5, 'Male', 'black night', 'nope', 1, '2024-12-14 12:21:50', '2024-12-14 12:21:50', 'M.Oshada Perera', '0705562796', '25\r\ngajaba road, kolonnawa'),
(6, 'Female', 'sun flowerr', 'i want 10ml one', 1, '2024-12-15 01:22:11', '2024-12-15 01:22:11', 'kamala', '0115723550', 'kolonnawa');

-- --------------------------------------------------------

--
-- Table structure for table `unisex`
--

CREATE TABLE `unisex` (
  `id` int(11) NOT NULL COMMENT 'ID range: 200-300',
  `name` varchar(255) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `description` text NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unisex`
--

INSERT INTO `unisex` (`id`, `name`, `price`, `description`, `image_url`, `created_at`, `updated_at`, `tags`) VALUES
(300, 'Le Labo Santal 33', 1130.00, 'A fresh and zesty fragrance with notes of lime, basil, and mandarin, creating an invigorating, citrusy scent for those who appreciate light, aromatic perfumes.', 'images/eWrM46wz1F1GlI6ifyJgTrojPMNLvGp02pH1MVWn.jpg', '2024-12-14 13:42:05', '2025-01-12 23:31:57', 'woody, smoky, unisex, earthy, casual, office, date night, vacation, special occasion, gifting, medium, woody, smoky, aromatic, woody and smoky'),
(302, 'Initio Paragon', 900.00, 'A bold and captivating fragrance that combines spicy, woody notes with a rich, aromatic blend of saffron, amber, and patchouli. Paragon is a luxurious, intense scent that embodies strength and elegance.', 'product_images/tvRODFW5hMJXrWFM3QRVwvoKZEBXTPWRU1O5LMqc.png', '2024-12-14 13:44:48', '2025-01-12 23:29:27', 'woody, spicy, fresh, aromatic, oriental, unisex, formal, special occasion, date night, office, gifting, medium, spicy and warm, oriental and earthy, fresh and woody'),
(303, 'Bella Vita Organic Fresh', 1000.00, 'A light, refreshing fragrance that blends citrusy notes with a hint of green tea and delicate florals. This invigorating scent is perfect for those who appreciate a natural, organic essence that exudes freshness, vitality, and a clean, uplifting aura.', 'product_images/InFj88DT8hKYGobxE9ZadEAWEf89X6PVRCiUasXk.jpg', '2024-12-14 13:46:10', '2025-01-12 23:30:43', 'fresh, citrus, aromatic, unisex, casual, office, vacation, gifting, light, fresh and woody, citrus and aromatic, medium'),
(304, 'Diptyque Philosykos', 1000.00, 'Unisex perfume\r\nnew arrival', 'product_images/99nozw2VdfXDblck85JlNRaSHUKDnSSnlw2mCmbf.jpg', '2025-01-12 23:34:23', '2025-01-12 23:35:15', 'woody, fresh, fruity, earthy, unisex, casual, vacation, seasonal, gifting, light, fresh and woody, fruity and floral, medium, oriental and earthy');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'AdminUser', 'admin1@gmail.com', NULL, '$2y$12$LdcME/iP2XdxBWn91vO6Ke4fBHlMf97Zw5P7NIyAO5dk9SqqI.Igy', NULL, '2024-12-03 04:36:03', '2024-12-03 04:36:03', 'admin'),
(2, 'naduni', 'naduni@gmail.com', NULL, '$2y$12$T2MWMjTwC3Jz86tmHkPngOv2PN.lISDXzosI4LbIKVSA8QdV61GOq', NULL, '2024-12-09 00:41:00', '2024-12-09 00:41:00', 'user'),
(4, 'oshada', 'oshada@gmail.com', NULL, '$2y$12$Qrdwcgb8pvbbZQBOj5VndeJH2CrPNVCcZ055BFFKZ8XeTrWiRUOa.', NULL, '2024-12-19 07:37:09', '2024-12-19 07:37:09', 'user'),
(5, 'delivery', 'delivery1@gmail.com', NULL, '$2y$12$i2xh9bMOf15lvJ6CEhqTc.Cu.jwZjI8TymGPQrxJcpUUqP6ralKsq', NULL, '2024-12-30 12:15:11', '2024-12-30 12:15:11', 'delivery');

-- --------------------------------------------------------

--
-- Table structure for table `women`
--

CREATE TABLE `women` (
  `id` int(11) NOT NULL COMMENT 'ID range: 100-200',
  `name` varchar(255) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `description` text NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `women`
--

INSERT INTO `women` (`id`, `name`, `price`, `description`, `image_url`, `created_at`, `updated_at`, `tags`) VALUES
(200, 'YSL Black Opium', 1390.00, 'A bold and seductive fragrance with coffee, vanilla, and white flowers, offering an intoxicating and energetic scent for modern, rebellious women.', 'product_images/JN4DGbPh036cbTm9XWYXcUzqgJwhwHJVttHhZRVB.jpg', '2024-12-14 13:30:16', '2025-01-13 01:03:16', 'floral, female, party, date night, special occasion, gifting, strong, floral, sweet, oriental, floral and sweet, sweet and powdery'),
(201, 'Gucci Bloom', 1160.00, 'A floral masterpiece that blends jasmine, tuberose, and Rangoon creeper, evoking a rich, vibrant scent ideal for sophisticated and free-spirited women.', 'product_images/05MyczCGBSzAGhdUEuoYj1rwlOc2VcorGDKP1tT1.jpg', '2024-12-14 13:30:55', '2025-01-12 23:20:41', 'floral, fresh, sweet, female, casual, wedding, special occasion, date night, gifting, light, floral and sweet, sweet and powdery, fresh and woody'),
(203, 'Dior Sauvage', 1400.00, 'A dynamic and refreshing fragrance with vibrant notes of citrus, patchouli, and a touch of floral essence. It exudes a sense of transformation, perfect for women who embrace change and enjoy a bold, confident scent.', 'product_images/SurZBkryg31pgF34mFaB2APh5EJ7nQjjtM1HHzpX.jpg', '2024-12-14 13:40:54', '2025-01-13 00:52:43', 'floral, fresh, citrus, female, casual, office, vacation, special occasion, gifting, light, floral and sweet, citrus and aromatic'),
(206, 'CHANEL N°5', 1200.00, 'With a blend of delicate florals, including jasmine and rose, balanced with warm, woody undertones, this scent exudes luxury and refinement, perfect for those who appreciate classic beauty and high-end allure.', 'product_images/AI48Nl94MexVUeOvQ6zC7axuW17KWOa03JtuEd29.jpg', '2025-01-12 23:27:07', '2025-01-12 23:28:21', 'citrus, floral, woody, powdery, female, formal, wedding, special occasion, date night, gifting, medium, strong, floral and sweet, sweet and powdery, fresh and woody');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `decants`
--
ALTER TABLE `decants`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `mens`
--
ALTER TABLE `mens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payments_session_id_unique` (`session_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productuni`
--
ALTER TABLE `productuni`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productwomen`
--
ALTER TABLE `productwomen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_unisexes`
--
ALTER TABLE `product_unisexes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_womens`
--
ALTER TABLE `product_womens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `refill_details`
--
ALTER TABLE `refill_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `refill_requests`
--
ALTER TABLE `refill_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `refill_requests_user_id_foreign` (`user_id`),
  ADD KEY `refill_requests_decant_id_foreign` (`decant_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unisex`
--
ALTER TABLE `unisex`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `women`
--
ALTER TABLE `women`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `decants`
--
ALTER TABLE `decants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mens`
--
ALTER TABLE `mens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID range: 1-100', AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `productuni`
--
ALTER TABLE `productuni`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `productwomen`
--
ALTER TABLE `productwomen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_unisexes`
--
ALTER TABLE `product_unisexes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_womens`
--
ALTER TABLE `product_womens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `refill_details`
--
ALTER TABLE `refill_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `refill_requests`
--
ALTER TABLE `refill_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `unisex`
--
ALTER TABLE `unisex`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID range: 200-300', AUTO_INCREMENT=305;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `women`
--
ALTER TABLE `women`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID range: 100-200', AUTO_INCREMENT=207;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `refill_requests`
--
ALTER TABLE `refill_requests`
  ADD CONSTRAINT `refill_requests_decant_id_foreign` FOREIGN KEY (`decant_id`) REFERENCES `decants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `refill_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
