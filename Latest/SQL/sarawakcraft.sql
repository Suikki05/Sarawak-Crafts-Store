-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 18, 2026 at 06:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sarawakcraft`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `action` varchar(100) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `admin_id`, `action`, `product_id`, `order_id`, `details`, `created_at`) VALUES
(1, 11, 'PRODUCT_CREATED', 32, NULL, 'Created product: Kuih Bom', '2026-12-18 16:08:45'),
(2, 11, 'VIEW_MEMBERS', NULL, NULL, 'Viewed members list', '2026-12-18 16:16:02'),
(3, 11, 'VIEW_MEMBERS', NULL, NULL, 'Viewed members list', '2026-12-18 16:16:50'),
(4, 12, 'LOGIN', NULL, NULL, 'Admin logged in', '2026-12-18 16:39:41'),
(5, 12, 'VIEW_MEMBERS', NULL, NULL, 'Viewed members list', '2026-12-18 16:39:43'),
(6, 12, 'PRICE_CHANGE', 30, NULL, 'Price: RM 26.00 → RM 30.00 (Sarawak Heritage Coaster Quartette)', '2026-12-18 16:41:55');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `product_id`, `qty`) VALUES
(2, 5, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp(),
  `name` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total_amount`, `status`, `created_at`, `name`, `phone`, `address`, `city`, `postcode`) VALUES
(1, 3, 135.00, 'paid', '2026-12-07 23:50:08', NULL, NULL, NULL, NULL, NULL),
(2, 6, 90.00, 'paid', '2026-12-11 00:28:47', NULL, NULL, NULL, NULL, NULL),
(3, 6, 90.00, 'paid', '2026-12-11 00:29:48', NULL, NULL, NULL, NULL, NULL),
(4, 6, 120.00, 'paid', '2026-12-11 00:39:32', NULL, NULL, NULL, NULL, NULL),
(5, 6, 80.00, 'paid', '2026-12-11 20:47:35', NULL, NULL, NULL, NULL, NULL),
(6, 7, 120.00, 'paid', '2026-12-15 12:48:36', NULL, NULL, NULL, NULL, NULL),
(7, 7, 45.00, 'paid', '2026-12-15 13:02:07', NULL, NULL, NULL, NULL, NULL),
(23, 7, 40.00, 'Completed', '2026-12-17 23:31:59', 'haziq', '123456', 'dwvwrgaw', 'wefe', 'ewfw'),
(26, 7, 26.00, 'Paid', '2026-12-18 23:38:15', 'haziq', '123456', 'dwvwrgaw', 'wefe', 'ewfw');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `name` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `qty`, `unit_price`, `name`) VALUES
(1, 1, 1, 3, 45.00, NULL),
(2, 2, 1, 2, 45.00, NULL),
(3, 3, 1, 2, 45.00, NULL),
(4, 4, 2, 1, 120.00, NULL),
(5, 5, 3, 1, 80.00, NULL),
(6, 6, 2, 1, 120.00, NULL),
(7, 7, 1, 1, 45.00, NULL),
(12, 23, 6, 1, 40.00, 'Contoh'),
(15, 26, 30, 1, 26.00, 'Sarawak Heritage Coaster Quartette');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `category` varchar(100) NOT NULL DEFAULT 'Uncategorised'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `stock`, `image`, `description`, `admin_id`, `category`) VALUES
(1, 'Sarawak Rattan Basket', 45.00, 0, 'kumbu.jpg', NULL, 6, 'Uncategorised'),
(2, 'Pua Kumbu Textile', 120.00, 3, NULL, NULL, 6, 'Uncategorised'),
(3, 'Borneo Wooden Mask', 80.00, 2, NULL, NULL, 6, 'Uncategorised'),
(4, 'Beaded Necklace', 35.00, 18, NULL, NULL, 6, 'Uncategorised'),
(5, 'Bamboo Craft Vase', 60.00, 7, NULL, NULL, 6, 'Uncategorised'),
(6, 'Contoh', 40.00, 28, NULL, 'Test', 12, 'Handicarf'),
(7, 'Kek Lapis Cheese Halal', 30.00, 10, 'prod_6b240c6993fcc4.06842703.png', 'Halal, Muslim products', 12, 'Local Food'),
(8, '1234', 30.00, 2, 'prod_6b240c26212912.58773659.jpg', '112313', 12, 'Pua Kumbu & Textiles'),
(9, 'Pua Kumbu Table Runner', 189.90, 18, NULL, 'Handwoven cotton table runner featuring traditional Sarawak geometric motifs in deep crimson and indigo tones.', 6, 'Pua Kumbu & Textiles'),
(10, 'Engkeramba Ceremonial Pua Kumbu Throw', 420.00, 7, NULL, 'Detailed heritage textile piece woven with natural dye-inspired patterns suitable for wall display or throws.', 6, 'Pua Kumbu & Textiles'),
(11, 'Sarawak Motif Woven Cushion Cover', 58.00, 35, NULL, 'Textured cushion cover crafted from traditional Sarawak woven fabric with concealed zipper closure.', 12, 'Pua Kumbu & Textiles'),
(12, 'Kain Tenunan Sarawak Scarf', 95.00, 22, NULL, 'Lightweight handwoven shawl showcasing subtle ethnic borders for formal wear or travel keepsakes.', 12, 'Pua Kumbu & Textiles'),
(13, 'Orang Ulu Beaded Choker Necklace', 75.00, 25, NULL, 'Hand-strung glass bead choker featuring classic Sarawak diamond and floral motifs with secure clasp.', 6, 'Beadwork & Jewellery'),
(14, 'Kenyah Multi-Strand Bead Bracelet', 34.50, 48, NULL, 'Colorful handcrafted bead bracelet made by local artisans using vibrant seed beads and traditional patterns.', 6, 'Beadwork & Jewellery'),
(15, 'Borneo Heritage Beaded Earrings', 28.00, 40, NULL, 'Lightweight dangle earrings crafted with intricate beadwork inspired by traditional Sarawak adornment.', 12, 'Beadwork & Jewellery'),
(16, 'Royal Hornbill Beaded Pendant Set', 89.00, 12, NULL, 'Statement beaded pendant paired with matching stud earrings celebrating Sarawak cultural symbolism.', 12, 'Beadwork & Jewellery'),
(17, 'Penan Handwoven Rattan Market Basket', 68.00, 30, NULL, 'Sturdy open-weave rattan basket ideal for market trips, picnics, or warm home storage solutions.', 6, 'Woven Baskets & Rattan'),
(18, 'Bemban Covered Storage Box Set', 112.00, 14, NULL, 'Set of two tightly woven bemban baskets with fitted lids for organizing crafts, linens, or accessories.', 6, 'Woven Baskets & Rattan'),
(19, 'Sarawak Rattan Serving Tray', 49.90, 27, NULL, 'Circular hand-plaited rattan tray with braided rim designed for serving tea, snacks, or table decor.', 12, 'Woven Baskets & Rattan'),
(20, 'Woven Pandan Picnic Mat', 54.00, 20, NULL, 'Foldable mat woven from dried leaves with patterned trim, easy to roll up and carry anywhere.', 12, 'Woven Baskets & Rattan'),
(21, 'Miniature Woven Rattan Backpack', 84.00, 9, NULL, 'Compact decorative and light-carry woven backpack blending traditional basketry with modern form.', 12, 'Woven Baskets & Rattan'),
(22, 'Hand-Carved Hornbill Wood Sculpture', 165.00, 11, NULL, 'Detailed wooden carving of Sarawak iconic hornbill finished with smooth natural wood polish.', 6, 'Wood Carvings & Pottery'),
(23, 'Traditional Sarawak Wooden Mask', 135.00, 8, NULL, 'Hand-chiseled decorative wall mask featuring expressive carved relief and earthy natural tones.', 6, 'Wood Carvings & Pottery'),
(24, 'Sarawak Glazed Ceramic Tea Jar', 64.00, 24, NULL, 'Wheel-thrown ceramic canister with snug lid and glaze finish suited for dry tea leaves or pantry goods.', 12, 'Wood Carvings & Pottery'),
(25, 'Terracotta Heritage Planter Pot', 42.00, 32, NULL, 'Hand-formed clay planter with subtle incised bands for indoor plants, succulents, or herbs.', 12, 'Wood Carvings & Pottery'),
(26, 'Carved Hardwood Desk Pen Holder', 38.00, 29, NULL, 'Solid wood desk organizer carved with traditional border motifs for stationery and daily essentials.', 12, 'Wood Carvings & Pottery'),
(27, 'Pua Motif Woven Bookmark Set', 18.00, 75, NULL, 'Pack of three woven fabric bookmarks with tassels featuring classic Sarawak textile patterns.', 6, 'Heritage Souvenirs & Keepsakes'),
(28, 'Sarawak Beaded Keychain Charm', 15.50, 90, NULL, 'Small handcrafted beaded keyring make an easy travel souvenir for friends, family, or colleagues.', 6, 'Heritage Souvenirs & Keepsakes'),
(29, 'Mini Wooden Perisai Shield Magnet', 14.00, 63, NULL, 'Miniature carved shield fridge magnet inspired by traditional Sarawak warrior motifs.', 12, 'Heritage Souvenirs & Keepsakes'),
(30, 'Sarawak Heritage Coaster Quartette', 30.00, 49, NULL, 'Set of four cork-backed coasters decorated with cultural motifs from across Sarawak communities.', 12, 'Heritage Souvenirs & Keepsakes'),
(31, 'test', 12.00, 8, NULL, '', 11, 'Pua Kumbu & Textiles'),
(32, 'Kek Lapis', 20.00, 200, NULL, '', 11, 'Local Food');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin') NOT NULL DEFAULT 'customer',
  `created_at` datetime DEFAULT current_timestamp(),
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`, `phone`, `address`, `city`, `postcode`) VALUES
(7, 'haziq', 'haziq@gmail.com', '$2y$10$Fm23Yu7gXjiKziA9bPAW4O0LNch6VpfTBfT6mUY8GBoVohe2HqUIi', 'customer', '2026-12-14 23:54:11', '123456', 'dwvwrgaw', 'wefe', 'ewfw'),
(9, 'Cuba', 'cuba@gmail.com', '$2y$10$xFyXOjOAfEZvIx75aH/ptuSpgZvNCIkw38kqAc/aUwpdrgCQEku5m', 'customer', '2026-12-15 13:27:55', NULL, NULL, NULL, NULL),
(12, 'Jamal', 'jam@test.com', '$2y$10$THhMHWoA4M..SdB/JPTem.Sm6Ehb5zT3h9RUxHu5V..H1cyQbisTi', 'admin', '2026-12-17 23:04:05', NULL, NULL, NULL, NULL),
(15, 'Ronaldo', 'ronaldo@gmail.com', '$2y$10$8PqVXjIOQeIdHLJ2dCA1b.0Stxq5CHhD/49ZGfFKCgBwn8sOR.Ltm', 'customer', '2026-12-19 00:48:53', '0123456789', 'Taman Yen Yen', 'Kuching', '123456'),
(16, 'hahaah', 'haha@hah.com', '$2y$10$Qj1en6VA2zHc5JwzxahJt.Q1.I5pAnySxSVKitL4rAfFKPMbT4vz.', 'customer', '2026-12-19 01:06:07', NULL, NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cart` (`user_id`,`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
