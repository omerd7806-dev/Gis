-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 04, 2026 at 11:33 PM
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
-- Database: `urban_planning_gis`
--

-- --------------------------------------------------------

--
-- Table structure for table `expansion_priority`
--

CREATE TABLE `expansion_priority` (
  `id` int(11) NOT NULL,
  `priority_level` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `geojson` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `land_use`
--

CREATE TABLE `land_use` (
  `id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `geojson` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `planning`
--

CREATE TABLE `planning` (
  `id` int(11) NOT NULL,
  `plan_name` varchar(255) NOT NULL,
  `layers` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `planning_alternatives`
--

CREATE TABLE `planning_alternatives` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `alternative_name` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `layers` text DEFAULT NULL,
  `result_geojson` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `planning_alternatives`
--

INSERT INTO `planning_alternatives` (`id`, `name`, `alternative_name`, `description`, `layers`, `result_geojson`, `created_at`) VALUES
(1, NULL, 'ؤ', 'ءؤ', NULL, '[]', '2026-04-03 22:57:50'),
(2, NULL, 'ؤ', 'ءؤ', NULL, '[]', '2026-04-03 23:00:26'),
(3, NULL, 'ؤ', 'ءؤ', NULL, '[]', '2026-04-03 23:03:04'),
(4, NULL, 'الجزيرة', 'قرية سودانية', NULL, '[]', '2026-04-03 23:06:48'),
(5, NULL, 'ؤ', 'ءء', NULL, '[\"2\"]', '2026-04-04 00:15:53'),
(6, 'البديل الأول - الخرطوم', NULL, 'بديل يضم منطقتين متداخلتين في الخرطوم', '[\"1\",\"2\"]', NULL, '2026-04-04 00:29:05'),
(7, 'البديل الثاني - خدمات وطرق', NULL, 'بديل يضم النقاط والخطوط', '[\"3\",\"4\"]', NULL, '2026-04-04 00:29:05'),
(8, NULL, 'الجزيرة', 'ئ', NULL, '[\"3\"]', '2026-04-04 11:15:56'),
(9, NULL, ' ى', 'و', NULL, '[\"5\"]', '2026-04-04 21:09:07');

-- --------------------------------------------------------

--
-- Table structure for table `proposed_plans`
--

CREATE TABLE `proposed_plans` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `layers` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `proposed_plans`
--

INSERT INTO `proposed_plans` (`id`, `name`, `description`, `layers`, `created_at`) VALUES
(1, 'البديل الأول', 'بديل تخطيطي تجريبي', '[\"1\",\"2\"]', '2026-04-04 00:21:51'),
(2, 'البديل الثاني', 'بديل تخطيطي آخر', '[\"3\",\"4\"]', '2026-04-04 00:21:51');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `report_title` varchar(150) DEFAULT NULL,
  `report_type` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `report_title`, `report_type`, `description`, `generated_at`, `title`, `content`, `created_at`) VALUES
(1, NULL, NULL, NULL, '2026-04-03 22:17:05', 'يسيسؤص', 'يبصي', '2026-04-04 00:17:05'),
(2, NULL, NULL, NULL, '2026-04-03 22:17:14', 'ي', 'ي', '2026-04-04 00:17:14'),
(3, NULL, NULL, NULL, '2026-04-04 00:17:14', 'ت', 'ت', '2026-04-04 02:17:14');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `service_name` varchar(255) NOT NULL,
  `service_type` varchar(100) NOT NULL,
  `geojson` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `spatial_analysis`
--

CREATE TABLE `spatial_analysis` (
  `id` int(11) NOT NULL,
  `analysis_name` varchar(150) DEFAULT NULL,
  `input_layer` varchar(150) DEFAULT NULL,
  `analysis_type` varchar(100) DEFAULT NULL,
  `layer1_id` int(11) DEFAULT NULL,
  `layer2_id` int(11) DEFAULT NULL,
  `output_layer` varchar(255) DEFAULT NULL,
  `parameters` text DEFAULT NULL,
  `result_geojson` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `spatial_data`
--

CREATE TABLE `spatial_data` (
  `id` int(11) NOT NULL,
  `layer_name` varchar(150) DEFAULT NULL,
  `layer_type` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `geojson` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spatial_data`
--

INSERT INTO `spatial_data` (`id`, `layer_name`, `layer_type`, `description`, `geojson`, `created_at`) VALUES
(2, 'Test Points', NULL, 'طبقة نقاط تجريبية', NULL, '2026-04-03 23:46:17'),
(3, 'Test Roads', NULL, 'طبقة خطوط تجريبية', NULL, '2026-04-03 23:46:17'),
(4, 'Test Area', NULL, 'طبقة مضلعات تجريبية', NULL, '2026-04-03 23:46:17'),
(5, 'الال', 'LineString', 'ء', '../layers_files/1775261873_360extremebrowser_setup.exe', '2026-04-04 00:17:53'),
(6, '4', 'LineString', '3', '../layers_files/1775336900_360extremebrowser_setup.exe', '2026-04-04 21:08:20');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`, `email`) VALUES
(4, 'admin', '81dc9bdb52d04dc20036dbd8313ed055', 'admin', '2026-04-04 21:15:40', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `expansion_priority`
--
ALTER TABLE `expansion_priority`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `land_use`
--
ALTER TABLE `land_use`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `planning`
--
ALTER TABLE `planning`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `planning_alternatives`
--
ALTER TABLE `planning_alternatives`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `proposed_plans`
--
ALTER TABLE `proposed_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `spatial_analysis`
--
ALTER TABLE `spatial_analysis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `spatial_data`
--
ALTER TABLE `spatial_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `expansion_priority`
--
ALTER TABLE `expansion_priority`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `land_use`
--
ALTER TABLE `land_use`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `planning`
--
ALTER TABLE `planning`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `planning_alternatives`
--
ALTER TABLE `planning_alternatives`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `proposed_plans`
--
ALTER TABLE `proposed_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `spatial_analysis`
--
ALTER TABLE `spatial_analysis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `spatial_data`
--
ALTER TABLE `spatial_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
