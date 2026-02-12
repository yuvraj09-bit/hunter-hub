-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 03, 2026 at 02:29 PM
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
-- Database: `shopping`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `creationDate`, `updationDate`) VALUES
(1, 'admin', 'f925916e2754e5e03f75dd58a5733251', '2024-12-31 19:21:18', '');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) DEFAULT NULL,
  `categoryDescription` longtext DEFAULT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`, `creationDate`, `updationDate`) VALUES
(3, 'Hot  wheels', 'Hot  wheels', '2025-01-01 07:17:37', '19-01-2026 04:55:49 PM'),
(4, 'Hoodies and T-shirts', 'Hoodies and T-shirts', '2025-01-01 07:17:37', '03-02-2026 06:38:04 PM'),
(5, 'Poster', 'Poster', '2025-01-01 07:17:37', '20-01-2026 10:04:44 AM');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `paymentMethod` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `userId`, `productId`, `quantity`, `orderDate`, `paymentMethod`, `orderStatus`) VALUES
(1, 5, '20', 1, '2025-01-02 09:11:34', 'COD', 'Delivered'),
(2, 4, '3', 1, '2025-01-02 09:18:17', 'Debit / Credit card', 'Delivered'),
(6, 6, '54', 1, '2026-01-20 11:43:32', 'COD', NULL),
(7, 6, '22', 1, '2026-01-21 04:32:45', 'COD', NULL),
(8, 6, '22', 1, '2026-01-21 04:33:46', 'COD', NULL),
(9, 6, '32', 1, '2026-01-21 06:17:17', 'Internet Banking', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `remark` mediumtext DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ordertrackhistory`
--

INSERT INTO `ordertrackhistory` (`id`, `orderId`, `status`, `remark`, `postingDate`) VALUES
(1, 1, 'in Process', 'Project is packed and ready for shipping', '2025-01-02 09:12:41'),
(2, 1, 'in Process', 'Product is in transit', '2025-01-02 09:12:56'),
(3, 1, 'Delivered', 'Delivered to the customer', '2025-01-02 09:13:07'),
(4, 2, 'in Process', 'Product is packed and shipped.', '2025-01-02 09:18:50'),
(5, 2, 'Delivered', 'Delivered to to customer', '2025-01-02 09:19:07');

-- --------------------------------------------------------

--
-- Table structure for table `productreviews`
--

CREATE TABLE `productreviews` (
  `id` int(11) NOT NULL,
  `productId` int(11) DEFAULT NULL,
  `quality` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `review` longtext DEFAULT NULL,
  `reviewDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `subCategory` int(11) DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  `productCompany` varchar(255) DEFAULT NULL,
  `productPrice` int(11) DEFAULT NULL,
  `productPriceBeforeDiscount` int(11) DEFAULT NULL,
  `productDescription` longtext DEFAULT NULL,
  `productImage1` varchar(255) DEFAULT NULL,
  `productImage2` varchar(255) DEFAULT NULL,
  `productImage3` varchar(255) DEFAULT NULL,
  `shippingCharge` int(11) DEFAULT NULL,
  `productAvailability` varchar(255) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `subCategory`, `productName`, `productCompany`, `productPrice`, `productPriceBeforeDiscount`, `productDescription`, `productImage1`, `productImage2`, `productImage3`, `shippingCharge`, `productAvailability`, `postingDate`, `updationDate`) VALUES
(22, 3, 8, 'Hot Wheels', 'Hunter Hub', 1000, 1500, '<br>', '1.jpeg', '1.jpeg', '1.jpeg', 20, 'In Stock', '2026-01-20 04:57:17', NULL),
(23, 3, 8, 'Hot Wheels', 'Hunter Hub', 600, 700, '<br>', '2.jpeg', '2.jpeg', '2.jpeg', 20, 'In Stock', '2026-01-20 05:00:40', NULL),
(24, 3, 8, 'Hot Wheels', 'Hunter Hub', 600, 650, '<br>', '3.jpeg', '3.jpeg', '3.jpeg', 20, 'In Stock', '2026-01-20 05:01:21', NULL),
(25, 3, 8, 'Hot Wheels', 'Hunter Hub', 1200, 1500, '<br>', '4.jpeg', '4.jpeg', '4.jpeg', 20, 'In Stock', '2026-01-20 05:02:05', NULL),
(26, 3, 8, 'Hot Wheels', 'Hunter Hub', 900, 1000, '<br>', '5.jpeg', '5.jpeg', '5.jpeg', 20, 'In Stock', '2026-01-20 05:02:58', NULL),
(27, 3, 8, 'Hot Wheels', 'Hunter Hub', 1000, 1200, '<br>', '6.jpeg', '6.jpeg', '6.jpeg', 20, 'In Stock', '2026-01-20 05:04:18', NULL),
(28, 3, 8, 'Hot Wheels', 'Hunter Hub', 400, 450, '<br>', '7.jpeg', '7.jpeg', '7.jpeg', 20, 'In Stock', '2026-01-20 05:05:08', NULL),
(29, 3, 8, 'Hot Wheels', 'Hunter Hub', 899, 1000, '<br>', '8.jpeg', '8.jpeg', '8.jpeg', 20, 'In Stock', '2026-01-20 05:05:50', NULL),
(30, 3, 8, 'Hot Wheels', 'Hunter Hub', 999, 1200, '<br>', '9.jpeg', '9.jpeg', '9.jpeg', 20, 'In Stock', '2026-01-20 05:06:37', NULL),
(31, 3, 8, 'Hot Wheels', 'Hunter Hub', 500, 700, '<br>', '10.jpeg', '10.jpeg', '10.jpeg', 20, 'In Stock', '2026-01-20 05:07:19', NULL),
(32, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '1.jpeg', '1.jpeg', '1.jpeg', 20, 'In Stock', '2026-01-20 05:09:27', NULL),
(33, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '2.jpeg', '2.jpeg', '2.jpeg', 20, 'In Stock', '2026-01-20 05:11:23', NULL),
(34, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '3.jpeg', '3.jpeg', '3.jpeg', 20, 'In Stock', '2026-01-20 05:12:54', NULL),
(35, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '4.jpeg', '4.jpeg', '4.jpeg', 20, 'In Stock', '2026-01-20 05:13:41', NULL),
(36, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '5.jpeg', '5.jpeg', '5.jpeg', 20, 'In Stock', '2026-01-20 05:15:25', NULL),
(37, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '6.jpeg', '6.jpeg', '6.jpeg', 20, 'In Stock', '2026-01-20 05:17:00', NULL),
(38, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '7.jpeg', '7.jpeg', '7.jpeg', 20, 'In Stock', '2026-01-20 05:17:22', NULL),
(39, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '8.jpeg', '8.jpeg', '8.jpeg', 20, 'In Stock', '2026-01-20 05:18:50', NULL),
(40, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '9.jpeg', '9.jpeg', '9.jpeg', 20, 'In Stock', '2026-01-20 05:21:40', NULL),
(41, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '10.jpeg', '10.jpeg', '10.jpeg', 20, 'In Stock', '2026-01-20 06:08:12', NULL),
(42, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '11.jpeg', '11.jpeg', '11.jpeg', 20, 'In Stock', '2026-01-20 06:08:38', NULL),
(43, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '12.jpeg', '12.jpeg', '12.jpeg', 20, 'In Stock', '2026-01-20 06:09:06', NULL),
(44, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '13.jpeg', '13.jpeg', '13.jpeg', 20, 'In Stock', '2026-01-20 06:09:33', NULL),
(45, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '14.jpeg', '13.jpeg', '13.jpeg', 20, 'In Stock', '2026-01-20 06:10:06', NULL),
(46, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '15.jpeg', '15.jpeg', '15.jpeg', 20, 'In Stock', '2026-01-20 06:11:47', NULL),
(47, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '16.jpeg', '16.jpeg', '16.jpeg', 20, 'In Stock', '2026-01-20 06:12:14', NULL),
(48, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '17.jpeg', '17.jpeg', '17.jpeg', 20, 'In Stock', '2026-01-20 06:12:39', NULL),
(49, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '18.jpeg', '18.jpeg', '18.jpeg', 20, 'In Stock', '2026-01-20 06:13:00', NULL),
(50, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '19.jpeg', '19.jpeg', '19.jpeg', 20, 'In Stock', '2026-01-20 06:13:34', NULL),
(51, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '20.jpeg', '20.jpeg', '20.jpeg', 20, 'In Stock', '2026-01-20 06:13:56', NULL),
(52, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '21.jpeg', '21.jpeg', '21.jpeg', 20, 'In Stock', '2026-01-20 06:14:17', NULL),
(53, 5, 9, 'Poster', 'Hunter Hub', 100, 150, '<br>', '22.jpeg', '22.jpeg', '22.jpeg', 20, 'In Stock', '2026-01-20 06:14:47', NULL),
(54, 4, 7, 'Hoodie', 'Hunter Hub', 1300, 1500, '<br>', '1.jpeg', '1.jpeg', '1.jpeg', 20, 'In Stock', '2026-01-20 06:17:58', NULL),
(55, 4, 7, 'Hoodie', 'Hunter Hub', 1300, 1500, '<br>', '2.jpeg', '2.jpeg', '2.jpeg', 20, 'In Stock', '2026-01-20 06:19:00', NULL),
(56, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '3.jpeg', '3.jpeg', '3.jpeg', 20, 'In Stock', '2026-01-20 06:21:14', NULL),
(57, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '4.jpeg', '4.jpeg', '4.jpeg', 20, 'In Stock', '2026-01-20 06:22:08', NULL),
(58, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '5.jpeg', '5.jpeg', '5.jpeg', 20, 'In Stock', '2026-01-20 06:22:30', NULL),
(59, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '6.jpeg', '6.jpeg', '6.jpeg', 20, 'In Stock', '2026-01-20 06:23:01', NULL),
(60, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '7.jpeg', '7.jpeg', '7.jpeg', 20, 'In Stock', '2026-01-20 06:23:26', NULL),
(61, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '8.jpeg', '8.jpeg', '8.jpeg', 20, 'In Stock', '2026-01-20 06:23:55', NULL),
(62, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '9.jpeg', '9.jpeg', '9.jpeg', 20, 'In Stock', '2026-01-20 06:24:24', NULL),
(63, 4, 7, 'T-shirt', 'Hunter Hub', 300, 450, '<br>', '10.jpeg', '10.jpeg', '10.jpeg', 20, 'In Stock', '2026-01-20 06:24:48', NULL),
(64, 4, 7, 'Hoodie', 'Hunter Hub', 900, 1100, '<br>', '11.jpeg', '11.jpeg', '11.jpeg', 20, 'In Stock', '2026-01-20 06:27:50', NULL),
(65, 4, 7, 'Hoodie', 'Hunter Hub', 900, 1100, '<br>', '12.jpeg', '12.jpeg', '12.jpeg', 20, 'In Stock', '2026-01-20 06:28:45', NULL),
(66, 4, 7, 'Hoodie', 'Hunter Hub', 900, 1100, '<br>', '13.jpeg', '13.jpeg', '13.jpeg', 20, 'In Stock', '2026-01-20 06:29:09', NULL),
(67, 4, 7, 'Hoodie', 'Hunter Hub', 900, 1100, '<br>', '14.jpeg', '14.jpeg', '14.jpeg', 20, 'In Stock', '2026-01-20 06:29:35', NULL),
(68, 4, 7, 'Hoodie', 'Hunter Hub', 900, 1100, '<br>', '15.jpeg', '15.jpeg', '15.jpeg', 20, 'In Stock', '2026-01-20 06:30:01', NULL),
(69, 4, 7, 'Hoodie', 'Hunter Hub', 900, 1100, '<br>', '16.jpeg', '16.jpeg', '16.jpeg', 20, 'In Stock', '2026-01-20 06:30:24', NULL),
(70, 4, 7, 'T-shirt', 'Hunter Hub', 500, 700, '<br>', '17.jpeg', '17.jpeg', '17.jpeg', 20, 'In Stock', '2026-01-20 06:32:09', NULL),
(71, 4, 7, 'T-shirt', 'Hunter Hub', 500, 700, '<br>', '18.jpeg', '18.jpeg', '18.jpeg', 20, 'In Stock', '2026-01-20 06:32:34', NULL),
(72, 4, 7, 'T-shirt', 'Hunter Hub', 500, 700, '<br>', '19.jpeg', '19.jpeg', '19.jpeg', 20, 'In Stock', '2026-01-20 06:33:16', NULL),
(73, 4, 7, 'T-shirt', 'Hunter Hub', 500, 700, '<br>', '20.jpeg', '20.jpeg', '20.jpeg', 20, 'In Stock', '2026-01-20 06:33:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subcategory`
--

CREATE TABLE `subcategory` (
  `id` int(11) NOT NULL,
  `categoryid` int(11) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subcategory`
--

INSERT INTO `subcategory` (`id`, `categoryid`, `subcategory`, `creationDate`, `updationDate`) VALUES
(7, 4, 'Hoodie and T-shirts', '2025-01-01 07:24:52', '03-02-2026 06:56:50 PM'),
(8, 3, 'Hot Wheels', '2025-01-01 07:24:52', '20-01-2026 10:25:18 AM'),
(9, 5, 'Poster', '2025-01-01 07:24:52', '20-01-2026 10:25:26 AM'),
(12, 6, 'Men Footwears', '2025-01-01 07:24:52', '');

-- --------------------------------------------------------

--
-- Table structure for table `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `userlog`
--

INSERT INTO `userlog` (`id`, `userEmail`, `userip`, `loginTime`, `logout`, `status`) VALUES
(1, 'amit12@gmail.com', 0x3132372e302e302e3100000000000000, '2025-01-02 09:11:28', '02-01-2025 02:43:43 PM', 1),
(2, 'johndeo@gmail.com', 0x3132372e302e302e3100000000000000, '2025-01-02 09:15:08', NULL, 1),
(3, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-19 10:27:33', NULL, 0),
(4, '', 0x3a3a3100000000000000000000000000, '2026-01-19 10:27:48', NULL, 0),
(5, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-19 10:28:45', NULL, 1),
(6, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-20 08:43:05', '20-01-2026 05:10:01 PM', 1),
(7, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-20 11:40:47', '20-01-2026 05:13:55 PM', 1),
(8, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-20 11:49:13', NULL, 1),
(9, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-21 04:31:42', '21-01-2026 12:00:38 PM', 1),
(10, 'johndeo@gmail.com', 0x3a3a3100000000000000000000000000, '2026-01-21 06:30:53', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `shippingAddress` longtext DEFAULT NULL,
  `shippingState` varchar(255) DEFAULT NULL,
  `shippingCity` varchar(255) DEFAULT NULL,
  `shippingPincode` int(11) DEFAULT NULL,
  `billingAddress` longtext DEFAULT NULL,
  `billingState` varchar(255) DEFAULT NULL,
  `billingCity` varchar(255) DEFAULT NULL,
  `billingPincode` int(11) DEFAULT NULL,
  `regDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`, `shippingAddress`, `shippingState`, `shippingCity`, `shippingPincode`, `billingAddress`, `billingState`, `billingCity`, `billingPincode`, `regDate`, `updationDate`) VALUES
(1, 'Anuj Kumar', 'anuj.k@gmail.com', 9009857868, 'f925916e2754e5e03f75dd58a5733251', 'CS New Delhi', 'New Delhi', 'Delhi', 110001, 'pune', 'pune', 'pune', 411028, '2025-01-01 07:30:50', ''),
(2, 'Amit ', 'amit@gmail.com', 8285703355, '5c428d8875d2948607f3e3fe134d71b4', '', '', '', 0, '', '', '', 0, '2025-01-01 07:30:50', ''),
(3, 'hg', 'hgfhgf@gmass.com', 1121312312, '827ccb0eea8a706c4c34a16891f84e7b', '', '', '', 0, '', '', '', 0, '2025-01-01 07:30:50', ''),
(4, 'John Doe', 'johndeo@gmail.com', 4564566554, 'f925916e2754e5e03f75dd58a5733251', 'A 12323 XYZ Apartment ', 'Delhi', 'New Delhi', 110092, 'A 12323 XYZ Apartment ', 'Delhi', 'New Delhi', 110092, '2025-01-01 07:30:50', NULL),
(5, 'Amit kumar', 'amit12@gmail.com', 1414253625, 'f925916e2754e5e03f75dd58a5733251', 'A 123 XYZ Apartment', 'Delhi', 'new Delhi', 110023, 'A 123 XYZ Apartment', 'Delhi', 'new Delhi', 110023, '2025-01-01 07:30:50', NULL),
(6, 'demo', 'demo@gmail.com', 9145423978, '202cb962ac59075b964b07152d234b70', 'pune', 'pune', 'pune', 110001, 'pune', 'pune', 'pune', 411028, '2026-01-19 10:28:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategory`
--
ALTER TABLE `subcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `subcategory`
--
ALTER TABLE `subcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
