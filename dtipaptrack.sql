-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 27, 2026 at 09:34 AM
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
-- Database: `dtipaptrack`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `module` varchar(50) DEFAULT NULL,
  `action` varchar(30) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `reference_no` varchar(100) DEFAULT NULL,
  `before_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`before_data`)),
  `after_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`after_data`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` datetime DEFAULT utc_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `username`, `role`, `module`, `action`, `record_id`, `reference_no`, `before_data`, `after_data`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 2, 'admin', 'Administrator', 'PR', 'CREATE', 284, 'PR-2026-Mar-002', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 17:49:35'),
(2, 2, 'admin', 'Administrator', 'PR', 'DELETE', 284, '284', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:03:08'),
(3, 2, 'admin', 'Administrator', 'PR', 'UPDATE', 283, 'PR-2026-Mar-001', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:22:07'),
(4, 2, 'admin', 'Administrator', 'USER', 'CREATE', 6, 'cycy', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:36:35'),
(5, 2, 'admin', 'Administrator', 'USER', 'SUSPEND', 6, '', '{\"reason\":\"violation\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:37:03'),
(6, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:37:47'),
(7, 2, 'admin', 'Administrator', 'USER', 'UNSUSPEND', 6, '', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:37:54'),
(8, 2, 'admin', 'Administrator', 'USER', 'DELETE', 6, '', '{\"id\":6}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 18:38:05'),
(9, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 19:54:19'),
(10, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-19 20:54:51'),
(11, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 14:04:17'),
(12, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 14:19:58'),
(13, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 14:20:19'),
(14, 2, 'admin', 'Administrator', 'LATE_PR', 'UPDATE', 286, 'PR-2026-Mar-001-A', '{\"pr_date\":\"2026-03-18\",\"total_amount\":\"1200.00\",\"purpose\":\"ako\"}', '{\"pr_date\":\"2026-03-18\",\"total_amount\":1200,\"purpose\":\"Supplies\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 14:29:11'),
(15, 2, 'admin', 'Administrator', 'PR', 'CREATE', 287, 'PR-2026-03-001', NULL, '{\"pr_number\":\"PR-2026-03-001\",\"pr_date\":\"2026-03-21\",\"entity_name\":\"DTI Provincial Office\",\"fund_cluster\":\"GEN\",\"total_amount\":\"5000\",\"purpose\":\"School\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:14:42'),
(16, 2, 'admin', 'Administrator', 'RFQ', 'CREATE', 23, 'RFQ-2026-03-001', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:15:30'),
(17, 2, 'admin', 'Administrator', 'PO', 'CREATE', 234, 'PO-2026-03-001', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:16:12'),
(18, 2, 'admin', 'Administrator', 'DV', 'CREATE', 22, 'DV-2026-03-001', NULL, '{\"dv_number\":\"DV-2026-03-001\",\"dv_date\":\"2026-03-20\",\"supplier\":\"Fire Safety Systems Inc.\",\"gross_amount\":\"4000\",\"tax_amount\":\"298.57142857142856\",\"net_amount\":\"3701.4285714285716\",\"status\":\"Complete\",\"pr_id\":\"287\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:17:45'),
(19, 2, 'admin', 'Administrator', 'LATE_PR', 'CREATE', 288, 'PR-2026-03-001-A', NULL, '{\"pr_number\":\"PR-2026-03-001-A\",\"pr_date\":\"2026-03-21\",\"entity_name\":\"DTI Provincial Office\",\"fund_cluster\":\"GEN\",\"total_amount\":\"5000.00\",\"purpose\":\"School\",\"parent_id\":\"287\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:28:17'),
(20, 2, 'admin', 'Administrator', 'LATE_PR', 'UPDATE', 288, 'PR-2026-03-001-A', '{\"pr_date\":\"2026-03-21\",\"total_amount\":\"5000.00\",\"purpose\":\"School\"}', '{\"pr_date\":\"2026-03-21\",\"total_amount\":5000,\"purpose\":\"Schools\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:28:49'),
(21, 2, 'admin', 'Administrator', 'LATE_PR', 'DELETE', 288, 'PR-2026-03-001-A', '{\"pr_number\":\"PR-2026-03-001-A\",\"entity_name\":\"DTI Provincial Office\",\"total_amount\":\"5000.00\",\"purpose\":\"Schools\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:29:17'),
(22, 2, 'admin', 'Administrator', 'PR', 'CANCEL', 287, '287', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:31:14'),
(23, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:40:09'),
(24, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:41:45'),
(25, 2, 'admin', 'Administrator', 'PO', 'DELETE', 234, '234', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:06'),
(26, 2, 'admin', 'Administrator', 'PO', 'DELETE', 233, '233', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:09'),
(27, 2, 'admin', 'Administrator', 'RFQ', 'DELETE', 23, '23', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:17'),
(28, 2, 'admin', 'Administrator', 'RFQ', 'DELETE', 22, '22', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:19'),
(29, 2, 'admin', 'Administrator', 'IAR', 'DELETE', 22, '22', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:28'),
(30, 2, 'admin', 'Administrator', 'IAR', 'DELETE', 21, '21', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:30'),
(31, 2, 'admin', 'Administrator', 'DV', 'DELETE', 21, '21', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:40'),
(32, 2, 'admin', 'Administrator', 'DV', 'DELETE', 22, '22', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:48'),
(33, 2, 'admin', 'Administrator', 'PR', 'DELETE', 287, '287', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:42:57'),
(34, 2, 'admin', 'Administrator', 'PR', 'DELETE', 283, '283', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-20 15:43:01'),
(35, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-21 17:29:44'),
(36, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-21 17:35:07'),
(37, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-21 17:35:24'),
(38, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 13:14:21'),
(39, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 15:10:35'),
(40, 2, 'admin', 'Administrator', 'PR', 'CREATE', 289, 'PR-2026-03-001', NULL, '{\"pr_number\":\"PR-2026-03-001\",\"pr_date\":\"2026-03-22\",\"entity_name\":\"Schools\",\"fund_cluster\":\"FIN\",\"total_amount\":\"4000\",\"purpose\":\"Office\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 15:27:10'),
(41, 2, 'admin', 'Administrator', 'PR', 'DELETE', 289, '289', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:05:34'),
(42, 2, 'admin', 'Administrator', 'PR', 'CANCEL', 20, '20', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:14:30'),
(43, 2, 'admin', 'Administrator', 'PR', 'CANCEL', 20, '20', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:25:49'),
(44, 2, 'admin', 'Administrator', 'PR', 'CREATE', 290, 'PR-2026-03-001', NULL, '{\"pr_number\":\"PR-2026-03-001\",\"pr_date\":\"2026-03-23\",\"entity_name\":\"Schools\",\"fund_cluster\":\"HAYS\",\"total_amount\":\"6000\",\"purpose\":\"hhahah\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:30:04'),
(45, 2, 'admin', 'Administrator', 'PR', 'DELETE', 290, '290', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:38:23'),
(46, 2, 'admin', 'Administrator', 'PR', 'CREATE', 291, 'PR-2026-03-001', NULL, '{\"pr_number\":\"PR-2026-03-001\",\"pr_date\":\"2026-03-22\",\"entity_name\":\"Schools\",\"fund_cluster\":\"HAYS\",\"total_amount\":\"40000\",\"purpose\":\"gjfjh\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:39:23'),
(47, 2, 'admin', 'Administrator', 'PR', 'DELETE', 291, '291', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:39:53'),
(48, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 16:55:42'),
(49, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-22 20:28:28'),
(50, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-23 09:47:34'),
(51, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-23 09:48:50'),
(52, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-03-30 12:27:01'),
(53, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 17:40:07'),
(54, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 18:49:34'),
(55, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 18:49:44'),
(56, 2, 'admin', 'Administrator', 'PR', 'CREATE', 292, 'PR-2026-04-001', NULL, '{\"pr_number\":\"PR-2026-04-001\",\"pr_date\":\"2026-04-08\",\"entity_name\":\"Schools\",\"fund_cluster\":\"FIN\",\"total_amount\":\"1000\",\"purpose\":\"sdfg\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 18:58:37'),
(57, 2, 'admin', 'Administrator', 'RFQ', 'CREATE', 24, 'RFQ-2026-04-001', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 18:59:17'),
(58, 2, 'admin', 'Administrator', 'RFQ', 'DELETE', 24, '24', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 19:01:18'),
(59, 2, 'admin', 'Administrator', 'PR', 'DELETE', 292, '292', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 19:02:01'),
(60, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-08 20:13:55'),
(61, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 09:54:57'),
(62, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 14:26:03'),
(63, 2, 'admin', 'Administrator', 'LATE_PR', 'CREATE', 293, 'PR-2026-0020-A', NULL, '{\"pr_number\":\"PR-2026-0020-A\",\"pr_date\":\"2026-05-12\",\"entity_name\":\"DTI Regional Office XI\",\"fund_cluster\":\"102\",\"total_amount\":\"58000.00\",\"purpose\":\"First aid kits and medical supplies\",\"parent_id\":\"20\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 14:28:55'),
(64, 2, 'admin', 'Administrator', 'LATE_PR', 'DELETE', 293, 'PR-2026-0020-A', '{\"pr_number\":\"PR-2026-0020-A\",\"entity_name\":\"DTI Regional Office XI\",\"total_amount\":\"58000.00\",\"purpose\":\"First aid kits and medical supplies\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 14:35:14'),
(65, 2, 'admin', 'Administrator', 'LATE_PR', 'CREATE', 294, 'PR-2026-0020-A', NULL, '{\"pr_number\":\"PR-2026-0020-A\",\"pr_date\":\"2026-05-12\",\"entity_name\":\"DTI Regional Office XI\",\"fund_cluster\":\"102\",\"total_amount\":\"58000.00\",\"purpose\":\"First aid kits and medical supplies\",\"parent_id\":\"20\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 14:36:00'),
(66, 2, 'admin', 'Administrator', 'LATE_PR', 'DELETE', 294, 'PR-2026-0020-A', '{\"pr_number\":\"PR-2026-0020-A\",\"entity_name\":\"DTI Regional Office XI\",\"total_amount\":\"58000.00\",\"purpose\":\"First aid kits and medical supplies\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 14:36:27'),
(67, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:34:04'),
(68, 4, 'accounting', 'Acceptance Section', 'AUTH', 'LOGIN', 4, 'accounting', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:37:38'),
(69, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:41:54'),
(70, 2, 'admin', 'Administrator', 'PR', 'CREATE', 295, 'PR-2026-04-001', NULL, '{\"pr_number\":\"PR-2026-04-001\",\"pr_date\":\"2026-04-09\",\"entity_name\":\"Schools\",\"fund_cluster\":\"FIN\",\"total_amount\":\"4000\",\"purpose\":\"fgjf\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:42:26'),
(71, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:57:23'),
(72, 3, 'encoder', 'Procurement Section', 'RFQ', 'CREATE', 25, 'RFQ-2026-04-001', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:59:02'),
(73, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 19:59:28'),
(74, 2, 'admin', 'Administrator', 'RFQ', 'DELETE', 25, '25', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 20:00:03'),
(75, 2, 'admin', 'Administrator', 'PR', 'DELETE', 295, '295', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-09 20:00:11'),
(76, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 12:07:46'),
(77, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 13:22:59'),
(78, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 18:45:07'),
(79, 4, 'accounting', 'Acceptance Section', 'AUTH', 'LOGIN', 4, 'accounting', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 18:50:31'),
(80, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 18:55:16'),
(81, 4, 'accounting', 'Acceptance Section', 'AUTH', 'LOGIN', 4, 'accounting', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 19:28:44'),
(82, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 19:29:43'),
(83, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-21 19:46:21'),
(84, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-22 18:54:27'),
(85, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', '2026-04-22 18:54:47'),
(86, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-22 18:55:21'),
(87, 3, 'encoder', 'Procurement Section', 'AUTH', 'LOGIN', 3, 'encoder', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-22 18:56:30'),
(88, 4, 'accounting', 'Acceptance Section', 'AUTH', 'LOGIN', 4, 'accounting', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', '2026-04-22 18:56:50'),
(89, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-22 19:58:36'),
(90, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-22 20:07:51'),
(91, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', '2026-04-22 20:09:24'),
(92, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-23 00:10:00'),
(93, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-23 00:11:44'),
(94, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-23 00:22:30'),
(95, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-25 21:05:25'),
(96, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-26 14:41:12'),
(97, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-26 22:13:02'),
(98, 2, 'admin', 'Administrator', 'PR', 'CREATE', 296, 'PR-2026-04-001', NULL, '{\"pr_number\":\"PR-2026-04-001\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-26 22:16:37'),
(99, 2, 'admin', 'Administrator', 'PR', 'UPDATE', 296, 'PR-2026-04-001', '{\"pr_date\":\"2026-04-26\",\"entity_name\":\"Schools\",\"fund_cluster\":\"FIN\",\"total_amount\":\"0.00\",\"purpose\":\"Office\"}', '{\"pr_date\":\"2026-04-26\",\"entity_name\":\"Schools\",\"fund_cluster\":\"FIN\",\"total_amount\":\"5000\",\"purpose\":\"Office\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-26 22:17:58'),
(100, 2, 'admin', 'Administrator', 'RFQ', 'CREATE', 26, 'RFQ-2026-04-001', NULL, '{\"rfq_number\":\"RFQ-2026-04-001\",\"pr_id\":296}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-26 22:19:38'),
(101, 2, 'admin', 'Administrator', 'PO', 'CREATE', 235, 'PO-2026-04-001', NULL, '{\"po_number\":\"PO-2026-04-001\",\"pr_id\":296}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-26 22:20:41'),
(102, 2, 'admin', 'Administrator', 'AUTH', 'LOGIN', 2, 'admin', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-27 14:13:08'),
(103, 2, 'admin', 'Administrator', 'PR', 'CREATE', 297, 'PR-2026-04-002', NULL, '{\"pr_number\":\"PR-2026-04-002\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-27 14:41:40'),
(104, 2, 'admin', 'Administrator', 'PR', 'DELETE', 297, '297', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-27 14:41:55');

-- --------------------------------------------------------

--
-- Table structure for table `disbursement_vouchers`
--

CREATE TABLE `disbursement_vouchers` (
  `id` int(11) NOT NULL,
  `dv_number` varchar(50) DEFAULT NULL,
  `dv_date` date DEFAULT NULL,
  `supplier` varchar(255) DEFAULT NULL,
  `gross_amount` decimal(15,2) DEFAULT 0.00,
  `tax` varchar(100) DEFAULT NULL,
  `status` enum('Complete','Lacking') DEFAULT 'Lacking',
  `pr_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `tax_type` varchar(100) DEFAULT NULL,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `net_amount` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `disbursement_vouchers`
--

INSERT INTO `disbursement_vouchers` (`id`, `dv_number`, `dv_date`, `supplier`, `gross_amount`, `tax`, `status`, `pr_id`, `created_at`, `tax_type`, `tax_amount`, `net_amount`) VALUES
(1, 'DV-2026-001', '2026-01-20', 'Davao Office Supplies Co.', 118750.00, '5%', 'Complete', 1, '2026-01-20 01:00:00', 'Tax Based Classification (VAT: 5301.34 + Non-VAT: 3562.50 = 8863.84)', 8863.84, 109886.16),
(2, 'DV-2026-002', '2026-01-27', 'TechHub Solutions Inc.', 82000.00, '5%', 'Complete', 2, '2026-01-27 02:30:00', 'Tax Based Classification (VAT: 3660.71 + Non-VAT: 2460.00 = 6120.71)', 6120.71, 75879.29),
(3, 'DV-2026-003', '2026-02-02', 'Mindanao Construction Supply', 245000.00, '5%', 'Complete', 3, '2026-02-02 03:15:00', 'Tax Based Classification (VAT: 10937.50 + Non-VAT: 7350.00 = 18287.50)', 18287.50, 226712.50),
(4, 'DV-2026-004', '2026-02-07', 'Philippine Training Materials Corp.', 43500.00, '3%', 'Complete', 4, '2026-02-07 00:45:00', 'Professional Withholding Tax', 4350.00, 39150.00),
(5, 'DV-2026-005', '2026-02-15', 'Davao Auto Parts Center', 175500.00, '5%', 'Complete', 5, '2026-02-15 01:30:00', 'Goods Withholding Tax', 1755.00, 173745.00),
(6, 'DV-2026-006', '2026-02-20', 'Furniture World Philippines', 72000.00, '5%', 'Complete', 6, '2026-02-20 02:00:00', 'Tax Based Classification (VAT: 3214.29 + Non-VAT: 2160.00 = 5374.29)', 5374.29, 66625.71),
(7, 'DV-2026-007', '2026-02-28', 'IT Solutions Davao', 315000.00, '5%', 'Complete', 7, '2026-02-28 03:00:00', 'Goods Withholding Tax', 3150.00, 311850.00),
(8, 'DV-2026-008', '2026-03-05', 'Marketing Creatives Co.', 92000.00, '3%', 'Complete', 8, '2026-03-05 00:30:00', 'Professional Withholding Tax', 9200.00, 82800.00),
(9, 'DV-2026-009', '2026-03-12', 'Safety First Equipment', 138000.00, '5%', 'Complete', 9, '2026-03-12 01:15:00', 'Tax Based Classification (VAT: 6160.71 + Non-VAT: 4140.00 = 10300.71)', 10300.71, 127699.29),
(10, 'DV-2026-010', '2026-03-18', 'Audio Visual Systems Inc.', 205000.00, '5%', 'Complete', 10, '2026-03-18 02:45:00', 'Services Withholding Tax', 4100.00, 200900.00),
(11, 'DV-2026-011', '2026-03-25', 'Electrical Supplies Philippines', 66000.00, '3%', 'Complete', 11, '2026-03-25 03:30:00', 'Tax Based Classification (VAT: 2946.43 + Non-VAT: 1980.00 = 4926.43)', 4926.43, 61073.57),
(12, 'DV-2026-012', '2026-04-01', 'Cool Air Conditioning Services', 268000.00, '5%', 'Complete', 12, '2026-04-01 00:00:00', 'Tax Based Classification (VAT: 11964.29 + Non-VAT: 8040.00 = 20004.29)', 20004.29, 247995.71),
(13, 'DV-2026-013', '2026-04-08', 'Print Masters Davao', 49500.00, '3%', 'Complete', 13, '2026-04-08 01:45:00', 'Tax Based Classification (VAT: 2209.82 + Non-VAT: 1485.00 = 3694.82)', 3694.82, 45805.18),
(14, 'DV-2026-014', '2026-04-15', 'Network Solutions PH', 158000.00, '5%', 'Complete', 14, '2026-04-15 02:30:00', 'Tax Based Classification (VAT: 7053.57 + Non-VAT: 4740.00 = 11793.57)', 11793.57, 146206.43),
(15, 'DV-2026-015', '2026-04-22', 'Clean World Janitorial Supply', 85000.00, '3%', 'Complete', 15, '2026-04-22 03:15:00', 'Goods Withholding Tax', 850.00, 84150.00),
(16, 'DV-2026-016', '2026-04-29', 'Fire Safety Systems Inc.', 188000.00, '5%', 'Complete', 16, '2026-04-29 00:30:00', 'Tax Based Classification (VAT: 8392.86 + Non-VAT: 5640.00 = 14032.86)', 14032.86, 173967.14),
(17, 'DV-2026-017', '2026-05-05', 'Power Generator Supply Co.', 75000.00, '3%', 'Complete', 17, '2026-05-05 01:00:00', 'Rent Withholding Tax', 3750.00, 71250.00),
(18, 'DV-2026-018', '2026-05-12', 'Aqua Pure Water Systems', 128000.00, '5%', 'Complete', 18, '2026-05-12 02:00:00', 'Tax Based Classification (VAT: 5714.29 + Non-VAT: 3840.00 = 9554.29)', 9554.29, 118445.71),
(19, 'DV-2026-019', '2026-05-18', 'Solar Power Philippines', 215000.00, '5%', 'Complete', 19, '2026-05-18 03:00:00', 'Tax Based Classification (VAT: 9598.21 + Non-VAT: 6450.00 = 16048.21)', 16048.21, 198951.79),
(20, 'DV-2026-020', '2026-05-25', 'MediCare Supply Co.', 55000.00, '3%', 'Complete', 20, '2026-05-25 00:45:00', 'Goods Withholding Tax', 550.00, 54450.00);

-- --------------------------------------------------------

--
-- Table structure for table `document_drafts`
--

CREATE TABLE `document_drafts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `doc_type` enum('pr','rfq','po','iar','dv') NOT NULL,
  `doc_id` int(11) NOT NULL,
  `draft_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`draft_data`)),
  `is_final` tinyint(1) NOT NULL DEFAULT 0,
  `saved_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dropdown_options`
--

CREATE TABLE `dropdown_options` (
  `id` int(11) NOT NULL,
  `field_key` varchar(100) NOT NULL,
  `value` varchar(500) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dropdown_options`
--

INSERT INTO `dropdown_options` (`id`, `field_key`, `value`, `created_at`) VALUES
(1, 'entity_name', 'School', '2026-03-21 09:30:40'),
(2, 'fund_cluster', 'FIN', '2026-03-21 09:30:52'),
(3, 'employee_name', 'CYRIL', '2026-03-21 09:41:37');

-- --------------------------------------------------------

--
-- Table structure for table `dropdown_values`
--

CREATE TABLE `dropdown_values` (
  `id` int(11) NOT NULL,
  `field_name` varchar(60) NOT NULL,
  `value_text` varchar(255) NOT NULL,
  `use_count` int(11) NOT NULL DEFAULT 1,
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dropdown_values`
--

INSERT INTO `dropdown_values` (`id`, `field_name`, `value_text`, `use_count`, `created_by`, `created_at`) VALUES
(5, 'entity_name', 'Schools', 6, 'admin', '2026-03-22 15:26:52'),
(6, 'fund_cluster', 'FIN', 4, 'admin', '2026-03-22 15:27:00');

-- --------------------------------------------------------

--
-- Table structure for table `dv_document`
--

CREATE TABLE `dv_document` (
  `id` int(11) NOT NULL,
  `dv_id` int(11) NOT NULL,
  `account_title` varchar(255) DEFAULT NULL,
  `uacs_code` varchar(50) DEFAULT NULL,
  `debit` decimal(15,4) DEFAULT NULL,
  `credit` decimal(15,4) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `iars`
--

CREATE TABLE `iars` (
  `id` int(11) NOT NULL,
  `iar_number` varchar(50) DEFAULT NULL,
  `iar_date` date DEFAULT NULL,
  `invoice_number` varchar(100) DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `date_inspected` date DEFAULT NULL,
  `date_received` date DEFAULT NULL,
  `status` enum('Complete','Lacking') NOT NULL DEFAULT 'Lacking',
  `po_id` int(11) DEFAULT NULL,
  `receipt_status` enum('Complete','Partial') DEFAULT 'Complete',
  `pr_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `iars`
--

INSERT INTO `iars` (`id`, `iar_number`, `iar_date`, `invoice_number`, `invoice_date`, `date_inspected`, `date_received`, `status`, `po_id`, `receipt_status`, `pr_id`, `created_at`, `updated_at`) VALUES
(1, 'IAR-2026-001', '2026-01-15', 'INV-2026-1001', '2026-01-14', '2026-01-15', '2026-01-15', 'Complete', 1, 'Complete', 1, '2026-01-15 02:00:00', '2026-01-15 06:30:00'),
(2, 'IAR-2026-002', '2026-01-22', 'INV-2026-2050', '2026-01-21', '2026-01-22', '2026-01-22', 'Complete', 2, 'Complete', 2, '2026-01-22 03:00:00', '2026-01-22 07:00:00'),
(3, 'IAR-2026-003', '2026-01-28', 'INV-2026-3080', '2026-01-27', '2026-01-28', '2026-01-28', 'Complete', 3, 'Complete', 3, '2026-01-28 01:30:00', '2026-01-28 05:45:00'),
(4, 'IAR-2026-004', '2026-02-02', 'INV-2026-0042', '2026-02-01', '2026-02-02', '2026-02-02', 'Complete', 4, 'Complete', 4, '2026-02-02 02:15:00', '2026-02-02 08:00:00'),
(5, 'IAR-2026-005', '2026-02-10', 'INV-2026-5120', '2026-02-09', '2026-02-10', '2026-02-10', 'Complete', 5, 'Complete', 5, '2026-02-10 00:45:00', '2026-02-10 04:30:00'),
(6, 'IAR-2026-006', '2026-02-17', 'INV-2026-6180', '2026-02-16', '2026-02-17', '2026-02-26', 'Complete', 6, 'Partial', 6, '2026-02-17 01:20:00', '2026-02-24 16:14:33'),
(7, 'IAR-2026-007', '2026-02-22', 'INV-2026-7200', '2026-02-21', '2026-02-22', '2026-02-22', 'Complete', 7, 'Complete', 7, '2026-02-22 02:30:00', '2026-02-22 06:15:00'),
(8, 'IAR-2026-008', '2026-03-01', 'INV-2026-8150', '2026-02-28', '2026-03-01', '2026-03-01', 'Complete', 8, 'Complete', 8, '2026-03-01 03:00:00', '2026-03-01 07:30:00'),
(9, 'IAR-2026-009', '2026-03-08', 'INV-2026-9020', '2026-03-07', '2026-03-08', '2026-02-26', 'Complete', 9, 'Partial', 9, '2026-03-08 00:15:00', '2026-02-24 16:14:19'),
(10, 'IAR-2026-010', '2026-03-15', 'INV-2026-1025', '2026-03-14', '2026-03-15', '2026-03-15', 'Complete', 10, 'Complete', 10, '2026-03-15 01:45:00', '2026-03-15 05:20:00'),
(11, 'IAR-2026-011', '2026-03-22', 'INV-2026-1105', '2026-03-21', '2026-03-22', '2026-03-22', 'Complete', 11, 'Complete', 11, '2026-03-22 02:30:00', '2026-03-22 08:00:00'),
(12, 'IAR-2026-012', '2026-03-28', 'INV-2026-1250', '2026-03-27', '2026-03-28', '2026-03-28', 'Complete', 12, 'Complete', 12, '2026-03-28 03:15:00', '2026-03-28 06:45:00'),
(13, 'IAR-2026-013', '2026-04-05', 'INV-2026-1308', '2026-04-04', '2026-04-05', '2026-02-28', 'Complete', 13, 'Partial', 13, '2026-04-05 00:50:00', '2026-02-24 16:14:00'),
(14, 'IAR-2026-014', '2026-04-10', 'INV-2026-1420', '2026-04-09', '2026-04-10', '2026-04-10', 'Complete', 14, 'Complete', 14, '2026-04-10 01:30:00', '2026-04-10 07:00:00'),
(15, 'IAR-2026-015', '2026-04-17', 'INV-2026-1505', '2026-04-16', '2026-04-17', '2026-04-17', 'Complete', 15, 'Complete', 15, '2026-04-17 02:20:00', '2026-04-17 05:30:00'),
(16, 'IAR-2026-016', '2026-04-24', 'INV-2026-1610', '2026-04-23', '2026-04-24', '2026-02-27', 'Complete', 16, 'Partial', 16, '2026-04-24 03:00:00', '2026-02-24 16:13:49'),
(17, 'IAR-2026-017', '2026-05-01', 'INV-2026-1702', '2026-04-30', '2026-05-01', '2026-05-01', 'Complete', 17, 'Complete', 17, '2026-05-01 00:40:00', '2026-05-01 06:20:00'),
(18, 'IAR-2026-018', '2026-05-07', 'INV-2026-1820', '2026-05-06', '2026-05-07', '2026-05-07', 'Complete', 18, 'Complete', 18, '2026-05-07 01:25:00', '2026-05-07 08:00:00'),
(19, 'IAR-2026-019', '2026-05-14', 'INV-2026-1905', '2026-05-13', '2026-05-14', '2026-02-26', 'Complete', 19, 'Partial', 19, '2026-05-14 02:15:00', '2026-02-24 16:13:38'),
(20, 'IAR-2026-020', '2026-05-20', 'INV-2026-2008', '2026-05-19', '2026-05-20', '2026-05-20', 'Complete', 20, 'Complete', 20, '2026-05-20 03:30:00', '2026-05-20 07:45:00'),
(23, 'IAR-2026-04-001', '2026-04-26', 'ghfgdjd', '2026-04-26', '2026-04-26', '2026-04-26', 'Complete', 235, 'Complete', NULL, '2026-04-26 14:23:28', '2026-04-26 14:23:28');

-- --------------------------------------------------------

--
-- Table structure for table `iar_document`
--

CREATE TABLE `iar_document` (
  `id` int(11) NOT NULL,
  `iar_id` int(11) NOT NULL,
  `stock_property_no` varchar(100) DEFAULT NULL,
  `unit` varchar(100) DEFAULT NULL,
  `item_description` text DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT NULL,
  `unit_cost` decimal(15,4) DEFAULT NULL,
  `total_cost` decimal(15,4) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_dvs`
--

CREATE TABLE `payroll_dvs` (
  `id` int(11) NOT NULL,
  `dv_number` varchar(50) NOT NULL,
  `dv_date` date NOT NULL,
  `payee` varchar(255) NOT NULL,
  `gross_amount` decimal(15,2) NOT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `payroll_id` int(11) DEFAULT NULL,
  `tax_percentage` decimal(5,2) DEFAULT 0.00,
  `tax_amount` decimal(12,2) DEFAULT 0.00,
  `net_amount` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_dvs`
--

INSERT INTO `payroll_dvs` (`id`, `dv_number`, `dv_date`, `payee`, `gross_amount`, `remarks`, `created_at`, `payroll_id`, `tax_percentage`, `tax_amount`, `net_amount`) VALUES
(1, 'PDV-2026-001', '2026-01-31', 'Alice Henderson', 25000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:00:00', 201, 10.00, 2500.00, 22500.00),
(2, 'PDV-2026-002', '2026-01-31', 'Bob Martinez', 18500.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:05:00', 202, 10.00, 1850.00, 16650.00),
(3, 'PDV-2026-003', '2026-01-31', 'Catherine Low', 32000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:10:00', 203, 15.00, 4800.00, 27200.00),
(4, 'PDV-2026-004', '2026-01-31', 'David Wilson', 45000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:15:00', 204, 15.00, 6750.00, 38250.00),
(5, 'PDV-2026-005', '2026-01-31', 'Elena Rodriguez', 21000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:20:00', 205, 10.00, 2100.00, 18900.00),
(6, 'PDV-2026-006', '2026-01-31', 'Franklin Pierce', 15000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:25:00', 206, 5.00, 750.00, 14250.00),
(7, 'PDV-2026-007', '2026-01-31', 'Grace Hopper', 55000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:30:00', 207, 20.00, 11000.00, 44000.00),
(8, 'PDV-2026-008', '2026-01-31', 'Henry Ford', 28000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:35:00', 208, 10.00, 2800.00, 25200.00),
(9, 'PDV-2026-009', '2026-01-31', 'Isabel Archer', 19000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:40:00', 209, 10.00, 1900.00, 17100.00),
(10, 'PDV-2026-010', '2026-01-31', 'Jack Sparrow', 24000.00, 'February 2026 Salary - Batch 1', '2026-01-31 01:45:00', 210, 10.00, 2400.00, 21600.00),
(11, 'PDV-2026-011', '2026-02-28', 'Kelly Clarkson', 30000.00, 'February 2026 Salary - Batch 2 - Pending', '2026-02-28 02:00:00', 211, 15.00, 4500.00, 25500.00),
(12, 'PDV-2026-012', '2026-02-28', 'Liam Neeson', 42000.00, 'February 2026 Salary - Batch 2 - Pending', '2026-02-28 02:05:00', 212, 15.00, 6300.00, 35700.00),
(13, 'PDV-2026-013', '2026-02-28', 'Mia Hamm', 22500.00, 'February 2026 Salary - Batch 2 - Pending', '2026-02-28 02:10:00', 213, 10.00, 2250.00, 20250.00),
(14, 'PDV-2026-014', '2026-02-28', 'Noah Webster', 17000.00, 'February 2026 Salary - Batch 2 - Pending', '2026-02-28 02:15:00', 214, 5.00, 850.00, 16150.00),
(15, 'PDV-2026-015', '2026-02-28', 'Olivia Pope', 38000.00, 'February 2026 Salary - Batch 2 - Pending', '2026-02-28 02:20:00', 215, 15.00, 5700.00, 32300.00),
(16, 'PDV-2026-016', '2026-03-31', 'Peter Parker', 25000.00, 'March 2026 Salary - Pending', '2026-03-31 03:00:00', 216, 10.00, 2500.00, 22500.00),
(17, 'PDV-2026-017', '2026-03-31', 'Quinn Fabray', 21000.00, 'March 2026 Salary - Pending', '2026-03-31 03:05:00', 217, 10.00, 2100.00, 18900.00),
(18, 'PDV-2026-018', '2026-03-31', 'Riley Reid', 19500.00, 'March 2026 Salary - Pending', '2026-03-31 03:10:00', 218, 10.00, 1950.00, 17550.00),
(19, 'PDV-2026-019', '2026-03-31', 'Steven Strange', 60000.00, 'March 2026 Salary - Pending', '2026-03-31 03:15:00', 219, 20.00, 12000.00, 48000.00),
(20, 'PDV-2026-020', '2026-03-31', 'Tony Stark', 58000.00, 'March 2026 Salary - Pending', '2026-03-31 03:20:00', 220, 20.00, 11600.00, 46400.00);

-- --------------------------------------------------------

--
-- Table structure for table `payroll_requests`
--

CREATE TABLE `payroll_requests` (
  `id` int(10) UNSIGNED NOT NULL,
  `payroll_number` varchar(50) NOT NULL,
  `employee_name` varchar(255) NOT NULL,
  `salary_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `dv_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_requests`
--

INSERT INTO `payroll_requests` (`id`, `payroll_number`, `employee_name`, `salary_amount`, `status`, `created_at`, `dv_id`) VALUES
(201, 'PYR-2026-FEB-001', 'Alice Henderson', 25000.00, 'Paid', '2026-01-15 00:30:00', 1),
(202, 'PYR-2026-FEB-002', 'Bob Martinez', 18500.00, 'Paid', '2026-01-15 00:35:00', 2),
(203, 'PYR-2026-FEB-003', 'Catherine Low', 32000.00, 'Paid', '2026-01-15 00:40:00', 3),
(204, 'PYR-2026-FEB-004', 'David Wilson', 45000.00, 'Paid', '2026-01-15 00:45:00', 4),
(205, 'PYR-2026-FEB-005', 'Elena Rodriguez', 21000.00, 'Paid', '2026-01-15 00:50:00', 5),
(206, 'PYR-2026-FEB-006', 'Franklin Pierce', 15000.00, 'Paid', '2026-01-15 00:55:00', 6),
(207, 'PYR-2026-FEB-007', 'Grace Hopper', 55000.00, 'Paid', '2026-01-15 01:00:00', 7),
(208, 'PYR-2026-FEB-008', 'Henry Ford', 28000.00, 'Paid', '2026-01-15 01:05:00', 8),
(209, 'PYR-2026-FEB-009', 'Isabel Archer', 19000.00, 'Paid', '2026-01-15 01:10:00', 9),
(210, 'PYR-2026-FEB-010', 'Jack Sparrow', 24000.00, 'Paid', '2026-01-15 01:15:00', 10),
(211, 'PYR-2026-FEB-011', 'Kelly Clarkson', 30000.00, 'Pending', '2026-02-10 00:30:00', 11),
(212, 'PYR-2026-FEB-012', 'Liam Neeson', 42000.00, 'Pending', '2026-02-10 00:35:00', 12),
(213, 'PYR-2026-FEB-013', 'Mia Hamm', 22500.00, 'Pending', '2026-02-10 00:40:00', 13),
(214, 'PYR-2026-FEB-014', 'Noah Webster', 17000.00, 'Pending', '2026-02-10 00:45:00', 14),
(215, 'PYR-2026-FEB-015', 'Olivia Pope', 38000.00, 'Pending', '2026-02-10 00:50:00', 15),
(216, 'PYR-2026-MAR-001', 'Peter Parker', 25000.00, 'Pending', '2026-03-05 01:00:00', 16),
(217, 'PYR-2026-MAR-002', 'Quinn Fabray', 21000.00, 'Pending', '2026-03-05 01:05:00', 17),
(218, 'PYR-2026-MAR-003', 'Riley Reid', 19500.00, 'Pending', '2026-03-05 01:10:00', 18),
(219, 'PYR-2026-MAR-004', 'Steven Strange', 60000.00, 'Pending', '2026-03-05 01:15:00', 19),
(220, 'PYR-2026-MAR-005', 'Tony Stark', 58000.00, 'Pending', '2026-03-05 01:20:00', 20);

-- --------------------------------------------------------

--
-- Table structure for table `po_document`
--

CREATE TABLE `po_document` (
  `id` int(11) NOT NULL,
  `po_id` int(11) NOT NULL,
  `stock_property_no` varchar(100) DEFAULT NULL,
  `unit` varchar(100) DEFAULT NULL,
  `item_description` text DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT NULL,
  `unit_cost` decimal(15,4) DEFAULT NULL,
  `total_cost` decimal(15,4) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pr_document`
--

CREATE TABLE `pr_document` (
  `id` int(11) NOT NULL,
  `pr_id` int(11) NOT NULL,
  `stock_property_no` varchar(100) DEFAULT NULL,
  `unit` varchar(100) DEFAULT NULL,
  `item_description` text DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT NULL,
  `unit_cost` decimal(15,4) DEFAULT NULL,
  `total_cost` decimal(15,4) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pr_document`
--

INSERT INTO `pr_document` (`id`, `pr_id`, `stock_property_no`, `unit`, `item_description`, `quantity`, `unit_cost`, `total_cost`, `sort_order`, `created_at`) VALUES
(11, 296, '1', 'fhjgh', 'uihuihui', 1.0000, 100.0000, 100.0000, 0, '2026-04-27 07:02:46'),
(12, 296, '2', 'ghkgk', 'gjfjfj', 1.0000, 100.0000, 100.0000, 1, '2026-04-27 07:02:46');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` int(11) NOT NULL,
  `po_number` varchar(50) DEFAULT NULL,
  `po_date` date DEFAULT NULL,
  `supplier` varchar(255) DEFAULT NULL,
  `date_of_award` date DEFAULT NULL,
  `total_amount` decimal(15,2) DEFAULT 0.00,
  `pr_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `po_number`, `po_date`, `supplier`, `date_of_award`, `total_amount`, `pr_id`, `created_at`, `status`) VALUES
(1, 'PO-2026-001', '2026-01-10', 'Davao Office Supplies Co.', '2026-01-08', 118750.00, 1, '2026-01-10 00:30:00', 'Completed'),
(2, 'PO-2026-002', '2026-01-17', 'TechHub Solutions Inc.', '2026-01-15', 82000.00, 2, '2026-01-17 01:15:00', 'Completed'),
(3, 'PO-2026-003', '2026-01-23', 'Mindanao Construction Supply', '2026-01-21', 245000.00, 3, '2026-01-23 02:00:00', 'Completed'),
(4, 'PO-2026-004', '2026-01-30', 'Philippine Training Materials Corp.', '2026-01-28', 43500.00, 4, '2026-01-30 03:30:00', 'Completed'),
(5, 'PO-2026-005', '2026-02-05', 'Davao Auto Parts Center', '2026-02-03', 175500.00, 5, '2026-02-05 00:45:00', 'Completed'),
(6, 'PO-2026-006', '2026-02-12', 'Furniture World Philippines', '2026-02-10', 72000.00, 6, '2026-02-12 01:20:00', 'Pending'),
(7, 'PO-2026-007', '2026-02-18', 'IT Solutions Davao', '2026-02-16', 315000.00, 7, '2026-02-18 02:10:00', 'Completed'),
(8, 'PO-2026-008', '2026-02-25', 'Marketing Creatives Co.', '2026-02-23', 92000.00, 8, '2026-02-25 03:00:00', 'Completed'),
(9, 'PO-2026-009', '2026-03-05', 'Safety First Equipment', '2026-03-03', 138000.00, 9, '2026-03-05 00:15:00', 'Pending'),
(10, 'PO-2026-010', '2026-03-10', 'Audio Visual Systems Inc.', '2026-03-08', 205000.00, 10, '2026-03-10 01:45:00', 'Completed'),
(11, 'PO-2026-011', '2026-03-17', 'Electrical Supplies Philippines', '2026-03-15', 66000.00, 11, '2026-03-17 02:30:00', 'Completed'),
(12, 'PO-2026-012', '2026-03-23', 'Cool Air Conditioning Services', '2026-03-21', 268000.00, 12, '2026-03-23 03:15:00', 'Completed'),
(13, 'PO-2026-013', '2026-03-30', 'Print Masters Davao', '2026-03-28', 49500.00, 13, '2026-03-30 00:50:00', 'Pending'),
(14, 'PO-2026-014', '2026-04-05', 'Network Solutions PH', '2026-04-03', 158000.00, 14, '2026-04-05 01:30:00', 'Completed'),
(15, 'PO-2026-015', '2026-04-12', 'Clean World Janitorial Supply', '2026-04-10', 85000.00, 15, '2026-04-12 02:20:00', 'Completed'),
(16, 'PO-2026-016', '2026-04-19', 'Fire Safety Systems Inc.', '2026-04-17', 188000.00, 16, '2026-04-19 03:00:00', 'Pending'),
(17, 'PO-2026-017', '2026-04-26', 'Power Generator Supply Co.', '2026-04-24', 75000.00, 17, '2026-04-26 00:40:00', 'Completed'),
(18, 'PO-2026-018', '2026-05-02', 'Aqua Pure Water Systems', '2026-04-30', 128000.00, 18, '2026-05-02 01:25:00', 'Completed'),
(19, 'PO-2026-019', '2026-05-09', 'Solar Power Philippines', '2026-05-07', 215000.00, 19, '2026-05-09 02:15:00', 'Pending'),
(20, 'PO-2026-020', '2026-05-16', 'MediCare Supply Co.', '2026-05-14', 55000.00, 20, '2026-05-16 03:30:00', NULL),
(235, 'PO-2026-04-001', '0000-00-00', 'Solar Power Philippines', '0000-00-00', 0.00, 296, '2026-04-26 14:20:41', 'draft');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_requests`
--

CREATE TABLE `purchase_requests` (
  `id` int(11) NOT NULL,
  `pr_number` varchar(50) DEFAULT NULL,
  `pr_date` date DEFAULT NULL,
  `entity_name` varchar(255) DEFAULT NULL,
  `fund_cluster` varchar(50) NOT NULL,
  `total_amount` decimal(15,2) DEFAULT 0.00,
  `status` varchar(50) DEFAULT NULL,
  `purpose` text NOT NULL,
  `office_section` varchar(255) DEFAULT NULL,
  `is_cancelled` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `parent_id` int(11) DEFAULT NULL,
  `is_inserted` tinyint(1) DEFAULT 0,
  `parent_pr_id` int(11) DEFAULT NULL,
  `pr_type` enum('MAIN','SUB','LATE') NOT NULL DEFAULT 'MAIN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_requests`
--

INSERT INTO `purchase_requests` (`id`, `pr_number`, `pr_date`, `entity_name`, `fund_cluster`, `total_amount`, `status`, `purpose`, `office_section`, `is_cancelled`, `created_at`, `parent_id`, `is_inserted`, `parent_pr_id`, `pr_type`) VALUES
(1, 'PR-2026-0001', '2026-01-05', 'DTI Regional Office XI', '101', 125000.00, 'Approved', 'Procurement of office supplies and equipment for Q1 operations', NULL, 0, '2026-01-05 00:30:00', NULL, 0, NULL, 'MAIN'),
(2, 'PR-2026-0002', '2026-01-12', 'DTI Provincial Office - Davao del Sur', '102', 85000.00, 'Approved', 'Purchase of computer hardware and peripherals', NULL, 0, '2026-01-12 01:15:00', NULL, 0, NULL, 'MAIN'),
(3, 'PR-2026-0003', '2026-01-18', 'DTI Provincial Office - Davao Oriental', '101', 250000.00, 'Approved', 'Construction materials for office renovation', NULL, 0, '2026-01-18 02:00:00', NULL, 0, NULL, 'MAIN'),
(4, 'PR-2026-0004', '2026-01-25', 'DTI Regional Office XI', '103', 45000.00, 'Approved', 'Training materials and seminar supplies', NULL, 0, '2026-01-25 03:30:00', NULL, 0, NULL, 'MAIN'),
(5, 'PR-2026-0005', '2026-02-01', 'DTI Provincial Office - Davao del Norte', '102', 180000.00, 'Approved', 'Vehicle maintenance and spare parts', NULL, 0, '2026-02-01 00:45:00', NULL, 0, NULL, 'MAIN'),
(6, 'PR-2026-0006', '2026-02-08', 'DTI Regional Office XI', '101', 75000.00, 'Pending', 'Office furniture and fixtures', NULL, 0, '2026-02-08 01:20:00', NULL, 0, NULL, 'MAIN'),
(7, 'PR-2026-0007', '2026-02-15', 'DTI Provincial Office - Compostela Valley', '103', 320000.00, 'Approved', 'IT equipment and software licenses', NULL, 0, '2026-02-15 02:10:00', NULL, 0, NULL, 'MAIN'),
(8, 'PR-2026-0008', '2026-02-20', 'DTI Regional Office XI', '102', 95000.00, 'Approved', 'Marketing and promotional materials', NULL, 0, '2026-02-20 03:00:00', NULL, 0, NULL, 'MAIN'),
(9, 'PR-2026-0009', '2026-02-28', 'DTI Provincial Office - Davao Occidental', '101', 145000.00, 'Pending', 'Safety equipment and uniforms', NULL, 0, '2026-02-28 00:15:00', NULL, 0, NULL, 'MAIN'),
(10, 'PR-2026-0010', '2026-03-05', 'DTI Regional Office XI', '103', 210000.00, 'Approved', 'Conference room equipment and AV systems', NULL, 0, '2026-03-05 01:45:00', NULL, 0, NULL, 'MAIN'),
(11, 'PR-2026-0011', '2026-03-12', 'DTI Provincial Office - Davao del Sur', '102', 68000.00, 'Approved', 'Electrical supplies and fixtures', NULL, 0, '2026-03-12 02:30:00', NULL, 0, NULL, 'MAIN'),
(12, 'PR-2026-0012', '2026-03-18', 'DTI Regional Office XI', '101', 275000.00, 'Approved', 'Air conditioning units and installation', NULL, 0, '2026-03-18 03:15:00', NULL, 0, NULL, 'MAIN'),
(13, 'PR-2026-0013', '2026-03-25', 'DTI Provincial Office - Davao Oriental', '103', 52000.00, 'Pending', 'Printing supplies and consumables', NULL, 0, '2026-03-25 00:50:00', NULL, 0, NULL, 'MAIN'),
(14, 'PR-2026-0014', '2026-04-01', 'DTI Regional Office XI', '102', 165000.00, 'Approved', 'Network equipment and cables', NULL, 0, '2026-04-01 01:30:00', NULL, 0, NULL, 'MAIN'),
(15, 'PR-2026-0015', '2026-04-08', 'DTI Provincial Office - Davao del Norte', '101', 89000.00, 'Approved', 'Janitorial supplies and cleaning equipment', NULL, 0, '2026-04-08 02:20:00', NULL, 0, NULL, 'MAIN'),
(16, 'PR-2026-0016', '2026-04-15', 'DTI Regional Office XI', '103', 195000.00, 'Pending', 'Fire safety equipment and extinguishers', NULL, 0, '2026-04-15 03:00:00', NULL, 0, NULL, 'MAIN'),
(17, 'PR-2026-0017', '2026-04-22', 'DTI Provincial Office - Compostela Valley', '102', 78000.00, 'Approved', 'Generator set and accessories', NULL, 0, '2026-04-22 00:40:00', NULL, 0, NULL, 'MAIN'),
(18, 'PR-2026-0018', '2026-04-28', 'DTI Regional Office XI', '101', 135000.00, 'Approved', 'Water filtration system and dispensers', NULL, 0, '2026-04-28 01:25:00', NULL, 0, NULL, 'MAIN'),
(19, 'PR-2026-0019', '2026-05-05', 'DTI Provincial Office - Davao Occidental', '103', 225000.00, 'Pending', 'Solar panel installation and accessories', NULL, 0, '2026-05-05 02:15:00', NULL, 0, NULL, 'MAIN'),
(20, 'PR-2026-0020', '2026-05-12', 'DTI Regional Office XI', '102', 58000.00, NULL, 'First aid kits and medical supplies', NULL, 0, '2026-05-12 03:30:00', NULL, 0, NULL, 'MAIN'),
(296, 'PR-2026-04-001', '2026-04-26', 'Schools', 'FIN', 200.00, 'draft', 'Office', '', 0, '2026-04-26 14:16:37', NULL, 0, NULL, '');

-- --------------------------------------------------------

--
-- Table structure for table `rfqs`
--

CREATE TABLE `rfqs` (
  `id` int(11) NOT NULL,
  `rfq_number` varchar(50) DEFAULT NULL,
  `rfq_date` date DEFAULT NULL,
  `pr_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rfqs`
--

INSERT INTO `rfqs` (`id`, `rfq_number`, `rfq_date`, `pr_id`, `created_at`) VALUES
(1, 'RFQ-2026-001', '2026-01-06', 1, '2026-01-06 00:30:00'),
(2, 'RFQ-2026-002', '2026-01-13', 2, '2026-01-13 01:15:00'),
(3, 'RFQ-2026-003', '2026-01-19', 3, '2026-01-19 02:00:00'),
(4, 'RFQ-2026-004', '2026-01-26', 4, '2026-01-26 03:30:00'),
(5, 'RFQ-2026-005', '2026-02-02', 5, '2026-02-02 00:45:00'),
(6, 'RFQ-2026-006', '2026-02-09', 6, '2026-02-09 01:20:00'),
(7, 'RFQ-2026-007', '2026-02-16', 7, '2026-02-16 02:10:00'),
(8, 'RFQ-2026-008', '2026-02-21', 8, '2026-02-21 03:00:00'),
(9, 'RFQ-2026-009', '2026-03-01', 9, '2026-03-01 00:15:00'),
(10, 'RFQ-2026-010', '2026-03-06', 10, '2026-03-06 01:45:00'),
(11, 'RFQ-2026-011', '2026-03-13', 11, '2026-03-13 02:30:00'),
(12, 'RFQ-2026-012', '2026-03-19', 12, '2026-03-19 03:15:00'),
(13, 'RFQ-2026-013', '2026-03-26', 13, '2026-03-26 00:50:00'),
(14, 'RFQ-2026-014', '2026-04-02', 14, '2026-04-02 01:30:00'),
(15, 'RFQ-2026-015', '2026-04-09', 15, '2026-04-09 02:20:00'),
(16, 'RFQ-2026-016', '2026-04-16', 16, '2026-04-16 03:00:00'),
(17, 'RFQ-2026-017', '2026-04-23', 17, '2026-04-23 00:40:00'),
(18, 'RFQ-2026-018', '2026-04-29', 18, '2026-04-29 01:25:00'),
(19, 'RFQ-2026-019', '2026-05-06', 19, '2026-05-06 02:15:00'),
(20, 'RFQ-2026-020', '2026-05-13', 20, '2026-05-13 03:30:00'),
(26, 'RFQ-2026-04-001', '2026-04-26', 296, '2026-04-26 14:19:38');

-- --------------------------------------------------------

--
-- Table structure for table `rfq_document`
--

CREATE TABLE `rfq_document` (
  `id` int(11) NOT NULL,
  `rfq_id` int(11) NOT NULL,
  `item_description` text DEFAULT NULL,
  `qty` decimal(15,4) DEFAULT NULL,
  `unit` varchar(100) DEFAULT NULL,
  `unit_price` decimal(15,4) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `key_name` varchar(100) DEFAULT NULL,
  `value_text` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key_name`, `value_text`) VALUES
(1, 'pr_counter', '21'),
(2, 'rfq_counter', '11'),
(3, 'po_counter', '10'),
(4, 'iar_counter', '10'),
(5, 'dv_counter', '10');

-- --------------------------------------------------------

--
-- Table structure for table `sub_prs`
--

CREATE TABLE `sub_prs` (
  `id` int(11) NOT NULL,
  `pr_id` int(11) DEFAULT NULL,
  `sub_pr_number` varchar(50) DEFAULT NULL,
  `sub_pr_date` date DEFAULT NULL,
  `entity_name` varchar(255) DEFAULT NULL,
  `fund_cluster` varchar(50) DEFAULT NULL,
  `total_amount` decimal(15,2) DEFAULT 0.00,
  `purpose` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`permissions`)),
  `is_suspended` tinyint(1) NOT NULL DEFAULT 0,
  `suspended_reason` varchar(255) DEFAULT NULL,
  `notif_cleared_at` datetime DEFAULT NULL,
  `notif_seen_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `created_at`, `permissions`, `is_suspended`, `suspended_reason`, `notif_cleared_at`, `notif_seen_at`) VALUES
(2, 'System Administrator', 'admin', '$2y$10$LtREQl1ncyHOwquVxaBUoOZN1mTBhsKNGBriexQmwRRHtP1yGUcGq', 'Administrator', '2025-10-19 08:40:49', NULL, 0, NULL, '2026-04-09 19:59:42', '2026-04-27 14:50:17'),
(3, 'Data Encoder', 'encoder', '$2y$10$GONELm6/bCKRuWCyqu9SSekvMQzTpi./EEDb.1pbdhv0niVxOO07C', 'Procurement Section', '2025-10-19 09:11:59', '[\"purchase_request\",\"payroll\",\"quotations\",\"purchase_orders\",\"cancelled_pr\",\"sub_pr\",\"reports\"]', 0, NULL, '2026-04-09 19:59:20', '2026-04-09 19:59:20'),
(4, 'Accounting Staff', 'accounting', '$2y$10$vF7kvwDUxnWFQutimJmtEunahZQ1O9Od6OaHZuT.JJTSvHv.01Hmy', 'Acceptance Section', '2025-10-19 09:19:58', '[\"iar\"]', 0, NULL, '2026-04-21 18:55:01', '2026-04-21 18:55:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_module` (`module`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `disbursement_vouchers`
--
ALTER TABLE `disbursement_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dv_number` (`dv_number`),
  ADD KEY `pr_id` (`pr_id`);

--
-- Indexes for table `document_drafts`
--
ALTER TABLE `document_drafts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_doc` (`user_id`,`doc_type`,`doc_id`),
  ADD KEY `idx_doc_type_id` (`doc_type`,`doc_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `dropdown_options`
--
ALTER TABLE `dropdown_options`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_field_value` (`field_key`,`value`(191));

--
-- Indexes for table `dropdown_values`
--
ALTER TABLE `dropdown_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_field_value` (`field_name`,`value_text`),
  ADD KEY `idx_field` (`field_name`);

--
-- Indexes for table `dv_document`
--
ALTER TABLE `dv_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_dv_document_dv_id` (`dv_id`);

--
-- Indexes for table `iars`
--
ALTER TABLE `iars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `iar_number` (`iar_number`),
  ADD KEY `pr_id` (`pr_id`),
  ADD KEY `fk_iar_po` (`po_id`);

--
-- Indexes for table `iar_document`
--
ALTER TABLE `iar_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_iar_document_iar_id` (`iar_id`);

--
-- Indexes for table `payroll_dvs`
--
ALTER TABLE `payroll_dvs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_requests`
--
ALTER TABLE `payroll_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payroll_number_unq` (`payroll_number`);

--
-- Indexes for table `po_document`
--
ALTER TABLE `po_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_po_document_po_id` (`po_id`);

--
-- Indexes for table `pr_document`
--
ALTER TABLE `pr_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pr_document_pr_id` (`pr_id`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `po_number` (`po_number`),
  ADD KEY `pr_id` (`pr_id`);

--
-- Indexes for table `purchase_requests`
--
ALTER TABLE `purchase_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pr_number` (`pr_number`);

--
-- Indexes for table `rfqs`
--
ALTER TABLE `rfqs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rfq_number` (`rfq_number`),
  ADD KEY `pr_id` (`pr_id`);

--
-- Indexes for table `rfq_document`
--
ALTER TABLE `rfq_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rfq_document_rfq_id` (`rfq_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key_name` (`key_name`);

--
-- Indexes for table `sub_prs`
--
ALTER TABLE `sub_prs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pr_id` (`pr_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

--
-- AUTO_INCREMENT for table `disbursement_vouchers`
--
ALTER TABLE `disbursement_vouchers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `document_drafts`
--
ALTER TABLE `document_drafts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dropdown_options`
--
ALTER TABLE `dropdown_options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `dropdown_values`
--
ALTER TABLE `dropdown_values`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `dv_document`
--
ALTER TABLE `dv_document`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `iars`
--
ALTER TABLE `iars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `iar_document`
--
ALTER TABLE `iar_document`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payroll_dvs`
--
ALTER TABLE `payroll_dvs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `payroll_requests`
--
ALTER TABLE `payroll_requests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=222;

--
-- AUTO_INCREMENT for table `po_document`
--
ALTER TABLE `po_document`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pr_document`
--
ALTER TABLE `pr_document`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=236;

--
-- AUTO_INCREMENT for table `purchase_requests`
--
ALTER TABLE `purchase_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=298;

--
-- AUTO_INCREMENT for table `rfqs`
--
ALTER TABLE `rfqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `rfq_document`
--
ALTER TABLE `rfq_document`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sub_prs`
--
ALTER TABLE `sub_prs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `disbursement_vouchers`
--
ALTER TABLE `disbursement_vouchers`
  ADD CONSTRAINT `disbursement_vouchers_ibfk_1` FOREIGN KEY (`pr_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dv_document`
--
ALTER TABLE `dv_document`
  ADD CONSTRAINT `dv_document_ibfk_1` FOREIGN KEY (`dv_id`) REFERENCES `disbursement_vouchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `iars`
--
ALTER TABLE `iars`
  ADD CONSTRAINT `fk_iar_po` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `iars_ibfk_1` FOREIGN KEY (`pr_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `iar_document`
--
ALTER TABLE `iar_document`
  ADD CONSTRAINT `iar_document_ibfk_1` FOREIGN KEY (`iar_id`) REFERENCES `iars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `po_document`
--
ALTER TABLE `po_document`
  ADD CONSTRAINT `po_document_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pr_document`
--
ALTER TABLE `pr_document`
  ADD CONSTRAINT `pr_document_ibfk_1` FOREIGN KEY (`pr_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`pr_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rfqs`
--
ALTER TABLE `rfqs`
  ADD CONSTRAINT `rfqs_ibfk_1` FOREIGN KEY (`pr_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rfq_document`
--
ALTER TABLE `rfq_document`
  ADD CONSTRAINT `rfq_document_ibfk_1` FOREIGN KEY (`rfq_id`) REFERENCES `rfqs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sub_prs`
--
ALTER TABLE `sub_prs`
  ADD CONSTRAINT `sub_prs_ibfk_1` FOREIGN KEY (`pr_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
