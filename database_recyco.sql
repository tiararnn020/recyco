-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 19, 2025 at 06:00 AM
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
-- Database: `database_recyco`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `created_at`, `updated_at`) VALUES
(3, 'admin', '$2y$12$MNh8JQS0iGWLhFzhe8uNke1OX.vblRNWLVHTFfGkwQAfJVloKLQX6', '2025-06-17 22:27:23', '2025-06-17 22:27:23');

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
-- Table structure for table `item_orders`
--

CREATE TABLE `item_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `product_attributes` text NOT NULL,
  `qty` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_orders`
--

INSERT INTO `item_orders` (`id`, `order_id`, `product_id`, `product_attributes`, `qty`, `created_at`, `updated_at`) VALUES
(4, 3, 8, '{\"id\":8,\"seller_id\":2,\"name\":\"Hiasan Gantung Konus Pelangi Daur\\u00a0Ulang\",\"description\":\"cocok untuk gantungan dinding kamar\",\"price\":\"50000\",\"stock\":\"6\",\"image\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/products\\/fae68ba3-ac82-4030-8ef8-50bb40257558.jpg\",\"status\":\"1\",\"created_at\":\"2025-06-19T02:02:51.000000Z\",\"updated_at\":\"2025-06-19T02:03:04.000000Z\",\"category\":null}', '2', '2025-06-18 19:03:45', '2025-06-18 19:03:45'),
(5, 4, 7, '{\"id\":7,\"seller_id\":2,\"name\":\"Tempat Sampah Tutup Botol Motif\\u00a0Bunga\",\"description\":\"Pembuatan dari tutup botol bisa buat lebih keren\",\"price\":\"45000\",\"stock\":\"10\",\"image\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/products\\/53c6aac7-6df2-47b8-bf1f-43a799c6b629.jpg\",\"status\":\"1\",\"created_at\":\"2025-06-19T01:51:52.000000Z\",\"updated_at\":\"2025-06-19T01:52:02.000000Z\",\"category\":null}', '1', '2025-06-18 19:05:39', '2025-06-18 19:05:39'),
(6, 5, 6, '{\"id\":6,\"seller_id\":2,\"name\":\"Keranjang Multifungsi Handmade dari\\u00a0Koran\",\"description\":\"Produk ramah lingkungan\",\"price\":\"35000\",\"stock\":\"8\",\"image\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/products\\/3cf3a8fa-3cc8-4f57-93f7-b9d6319ce399.jpg\",\"status\":\"1\",\"created_at\":\"2025-06-19T01:10:11.000000Z\",\"updated_at\":\"2025-06-19T01:10:19.000000Z\",\"category\":null}', '1', '2025-06-18 19:14:11', '2025-06-18 19:14:11');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_06_17_095724_create_admins_table', 1),
(6, '2025_06_17_100111_create_sellers_table', 1),
(7, '2025_06_17_100118_create_products_table', 1),
(8, '2025_06_17_100124_create_orders_table', 1),
(9, '2025_06_17_100132_create_item_orders_table', 1),
(10, '2025_06_18_153221_add_reset_token_fields_to_users_table', 2),
(11, '2025_06_18_162440_add_category_to_products_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `total` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `payment_method` varchar(255) NOT NULL,
  `notes` varchar(255) NOT NULL,
  `status` enum('pending','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `email`, `total`, `address`, `payment_method`, `notes`, `status`, `created_at`, `updated_at`) VALUES
(3, 2, 'Tata', 'tata@gmail.com', '100000', 'Surabaya', 'Transfer Bank', 'beri bubblewarp', 'delivered', '2025-06-18 19:03:45', '2025-06-18 19:06:40'),
(4, 2, 'Tata', 'tata@gmail.com', '45000', 'Surabaya', 'cod', 'jangan sampai penyok', 'shipped', '2025-06-18 19:05:38', '2025-06-18 19:07:09'),
(5, 1, 'Sucii', 'sucii@gmail.com', '35000', 'Sidoarjo', 'bank_transfer', 'oke', 'shipped', '2025-06-18 19:14:11', '2025-06-18 19:20:28');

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `seller_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `price` varchar(255) NOT NULL,
  `stock` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` enum('0','1','-1') NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `price`, `stock`, `image`, `status`, `created_at`, `updated_at`, `category`) VALUES
(3, 2, 'Hiasan Dinding Tutup Botol', 'Produk handmade tutup botol', '30000', '5', 'products/f4a73e27-3e30-4d8f-b3d9-7a147ae93acf.jpg', '1', '2025-06-18 18:01:08', '2025-06-18 18:03:40', NULL),
(4, 2, 'Cermin Daur Ulang Sendok Estetik', 'Produk ramah lingkungan keren', '40000', '10', 'products/14a0cbd5-b182-4e75-8bc2-6717458346d9.jpg', '1', '2025-06-18 18:05:25', '2025-06-18 18:05:37', NULL),
(6, 2, 'Keranjang Multifungsi Handmade dari Koran', 'Produk ramah lingkungan', '35000', '8', 'products/3cf3a8fa-3cc8-4f57-93f7-b9d6319ce399.jpg', '1', '2025-06-18 18:10:11', '2025-06-18 18:10:19', NULL),
(7, 2, 'Tempat Sampah Tutup Botol Motif Bunga', 'Pembuatan dari tutup botol bisa buat lebih keren', '45000', '10', 'products/53c6aac7-6df2-47b8-bf1f-43a799c6b629.jpg', '1', '2025-06-18 18:51:52', '2025-06-18 18:52:02', NULL),
(8, 2, 'Hiasan Gantung Konus Pelangi Daur Ulang', 'cocok untuk gantungan dinding kamar', '50000', '6', 'products/fae68ba3-ac82-4030-8ef8-50bb40257558.jpg', '1', '2025-06-18 19:02:51', '2025-06-18 19:03:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sellers`
--

CREATE TABLE `sellers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `storename` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sellers`
--

INSERT INTO `sellers` (`id`, `storename`, `phone`, `location`, `address`, `created_at`, `updated_at`) VALUES
(2, 'Tokobu', '1234567890', 'Jatim', 'sby', '2025-06-18 17:54:59', '2025-06-18 17:54:59');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `security_question` varchar(255) NOT NULL,
  `security_answer` varchar(255) NOT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expires` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `name`, `security_question`, `security_answer`, `reset_token`, `reset_token_expires`, `created_at`, `updated_at`) VALUES
(1, 'sucii', 'sucii@gmail.com', '$2y$12$3jVFfULu/AUqB.DKvR6d9ueP/xRjpMynktouKJL7DoPivwQCTVS/C', NULL, 'Apa nama ibu kandung Anda?', 'sasa', NULL, NULL, '2025-06-18 05:37:05', '2025-06-18 19:11:43'),
(2, 'tata', 'tata@gmail.com', '$2y$12$TpstJrUEG1qrHQ2XV1beHODbNSi1yQ3aE.CvujFg3wKLqwIWXOkkC', NULL, 'Apa nama ibu kandung Anda?', 'titi', NULL, NULL, '2025-06-18 17:51:17', '2025-06-18 18:54:28'),
(3, 'vivi', 'vivi@gmail.com', '$2y$12$IUslLGwyIhSg9EK8oGVZAeZBgOeZz6RgTnHCKqLZmt0TbHbvA7kJy', NULL, 'Apa nama ibu kandung Anda?', 'lili', NULL, NULL, '2025-06-18 19:21:46', '2025-06-18 19:21:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_username_unique` (`username`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `item_orders`
--
ALTER TABLE `item_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `item_orders_order_id_foreign` (`order_id`),
  ADD KEY `item_orders_product_id_foreign` (`product_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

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
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `sellers`
--
ALTER TABLE `sellers`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `item_orders`
--
ALTER TABLE `item_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `sellers`
--
ALTER TABLE `sellers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `item_orders`
--
ALTER TABLE `item_orders`
  ADD CONSTRAINT `item_orders_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `item_orders_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
