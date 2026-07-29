-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2025 at 11:44 PM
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
-- Database: `library_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(128) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password_hash`) VALUES
(1, 'admin', 'scrypt:32768:8:1$nNaNGwZSAwU7Pr31$d7a9e86ae87d80f1ed55451176c49d52789726becf422385debe1a30195981a5ef05c6c6bc0365ae8e4c7c5b0bd9636c469a7043e57cb88a6192d111d1b32f69');

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `isbn` varchar(64) DEFAULT NULL,
  `copies_total` int(11) DEFAULT 1,
  `copies_available` int(11) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`id`, `title`, `author`, `isbn`, `copies_total`, `copies_available`, `created_at`) VALUES
(1, 'Programming Fundamentals - BS-CS 1st Year', 'Dept. of CS', 'PK0001', 5, 4, '2025-12-14 03:24:42'),
(2, 'Introduction to Computing - BS-IT 1st Year', 'Dept. of IT', 'PK0002', 4, 4, '2025-12-14 03:24:42'),
(3, 'Data Structures - BS-CS 2nd Year', 'Dr. Aslam', 'PK0003', 5, 5, '2025-12-14 03:24:42'),
(4, 'Algorithms - BS-CS 2nd Year', 'Dr. Ahmed', 'PK0004', 4, 4, '2025-12-14 03:24:42'),
(5, 'Database Systems - BS-IT 2nd Year', 'Prof. Khan', 'PK0005', 6, 6, '2025-12-14 03:24:42'),
(6, 'Operating Systems - BS-CS 3rd Year', 'M. Iqbal', 'PK0006', 3, 3, '2025-12-14 03:24:42'),
(7, 'Computer Networks - BS-SE 3rd Year', 'S. Ali', 'PK0007', 4, 4, '2025-12-14 03:24:42'),
(8, 'Software Engineering - BS-SE 2nd Year', 'N. Hussain', 'PK0008', 4, 4, '2025-12-14 03:24:42'),
(9, 'Web Development - BS-IT 2nd Year', 'R. Shah', 'PK0009', 5, 5, '2025-12-14 03:24:42'),
(10, 'Object Oriented Programming - BS-CS 1st Year', 'Z. Malik', 'PK0010', 6, 6, '2025-12-14 03:24:42'),
(11, 'Discrete Mathematics - 1st Year', 'Prof. Saeed', 'PK0011', 5, 5, '2025-12-14 03:24:42'),
(12, 'Introduction to Electronics - 1st Year', 'M. Yousaf', 'PK0012', 3, 3, '2025-12-14 03:24:42'),
(13, 'Calculus I - 1st Year', 'A. Raza', 'PK0013', 6, 6, '2025-12-14 03:24:42'),
(14, 'Calculus II - 2nd Year', 'S. Farooq', 'PK0014', 5, 5, '2025-12-14 03:24:42'),
(15, 'Linear Algebra - BS-CS', 'T. Khan', 'PK0015', 4, 4, '2025-12-14 03:24:42'),
(16, 'Software Testing - BS-SE', 'L. Qureshi', 'PK0016', 3, 3, '2025-12-14 03:24:42'),
(17, 'Mobile App Development - BS-IT', 'F. Ahmed', 'PK0017', 4, 4, '2025-12-14 03:24:42'),
(18, 'Human Computer Interaction - BS-SE', 'R. Khan', 'PK0018', 2, 2, '2025-12-14 03:24:42'),
(19, 'Artificial Intelligence - BS-CS', 'A. Siddiqui', 'PK0019', 3, 3, '2025-12-14 03:24:42'),
(20, 'Machine Learning - BS-CS', 'H. Raza', 'PK0020', 4, 4, '2025-12-14 03:24:42'),
(21, 'Digital Logic Design - BS-CS', 'K. Nawaz', 'PK0021', 3, 3, '2025-12-14 03:24:42'),
(22, 'Principles of Programming Languages - BS-CS', 'M. Bilal', 'PK0022', 2, 2, '2025-12-14 03:24:42'),
(23, 'Computer Graphics - BS-CS', 'S. Farhan', 'PK0023', 2, 2, '2025-12-14 03:24:42'),
(24, 'Compiler Design - BS-CS', 'N. Iqbal', 'PK0024', 2, 2, '2025-12-14 03:24:42'),
(25, 'Information Security - BS-IT', 'I. Khan', 'PK0025', 3, 3, '2025-12-14 03:24:42'),
(26, 'Embedded Systems - BS-SE', 'J. Ali', 'PK0026', 2, 2, '2025-12-14 03:24:42'),
(27, 'Principles of Management - 1st Year', 'H. Ahmed', 'PK0027', 5, 5, '2025-12-14 03:24:42'),
(28, 'Communication Skills - 1st Year', 'A. Saeed', 'PK0028', 6, 6, '2025-12-14 03:24:42'),
(29, 'Ethics in Computing - BS-CS', 'Z. Rehman', 'PK0029', 3, 3, '2025-12-14 03:24:42'),
(30, 'Research Methods - BS-CS', 'Dr. Naveed', 'PK0030', 3, 3, '2025-12-14 03:24:42'),
(31, 'Numerical Methods - BS-IT', 'S. Tariq', 'PK0031', 2, 2, '2025-12-14 03:24:42'),
(32, 'Software Project Management - BS-SE', 'M. Usman', 'PK0032', 3, 3, '2025-12-14 03:24:42'),
(33, 'Cloud Computing - BS-IT', 'A. Javed', 'PK0033', 4, 4, '2025-12-14 03:24:42'),
(34, 'Big Data Analytics - BS-CS', 'R. Zafar', 'PK0034', 2, 2, '2025-12-14 03:24:42'),
(35, 'Network Security - BS-IT', 'F. Khan', 'PK0035', 3, 3, '2025-12-14 03:24:42'),
(36, 'Cryptography - BS-CS', 'S. Mir', 'PK0036', 2, 2, '2025-12-14 03:24:42'),
(37, 'Project Work Compendium - BS-SE', 'Team', 'PK0037', 4, 4, '2025-12-14 03:24:42'),
(38, 'Advanced Database Systems - BS-CS', 'G. Abbas', 'PK0038', 2, 2, '2025-12-14 03:24:42'),
(39, 'Probability & Statistics - 1st Year', 'R. Iqbal', 'PK0039', 5, 5, '2025-12-14 03:24:42'),
(40, 'Numerical Analysis - 2nd Year', 'A. Mir', 'PK0040', 2, 2, '2025-12-14 03:24:42'),
(41, 'Principles of Accounting - 1st Year', 'K. Liaqat', 'PK0041', 3, 3, '2025-12-14 03:24:42'),
(42, 'Business Communication - 1st Year', 'S. Anwar', 'PK0042', 4, 4, '2025-12-14 03:24:42'),
(43, 'Internet of Things - BS-IT', 'T. Shah', 'PK0043', 2, 2, '2025-12-14 03:24:42'),
(44, 'Data Mining - BS-CS', 'M. Salman', 'PK0044', 3, 3, '2025-12-14 03:24:42'),
(45, 'Numerical Computing with Python - BS-CS', 'Z. Ali', 'PK0045', 3, 3, '2025-12-14 03:24:42'),
(46, 'Linux Administration - BS-IT', 'R. Ahmed', 'PK0046', 3, 3, '2025-12-14 03:24:42'),
(47, 'Advanced Algorithms - BS-CS', 'A. Farhan', 'PK0047', 2, 2, '2025-12-14 03:24:42'),
(48, 'Software Architecture - BS-SE', 'M. Sharif', 'PK0048', 2, 2, '2025-12-14 03:24:42'),
(49, 'Capstone Project Guide - Final Year', 'Department', 'PK0049', 6, 6, '2025-12-14 03:24:42'),
(50, 'Career Guidance for IT Students', 'Counselor', 'PK0050', 5, 5, '2025-12-14 03:24:42');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`) VALUES
(1, 'Fiction'),
(4, 'History'),
(2, 'Non-Fiction'),
(3, 'Science');

-- --------------------------------------------------------

--
-- Table structure for table `issue`
--

CREATE TABLE `issue` (
  `id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `issue_date` datetime DEFAULT current_timestamp(),
  `due_date` datetime DEFAULT NULL,
  `returned` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `issue`
--

INSERT INTO `issue` (`id`, `book_id`, `member_id`, `issue_date`, `due_date`, `returned`) VALUES
(1, 1, 1, '2025-12-13 22:27:06', '2025-12-27 22:27:06', 1),
(2, 1, 1, '2025-11-14 22:27:42', '2025-11-27 22:27:42', 0),
(3, 3, 48, '2025-11-05 22:40:13', '2025-12-12 22:40:13', 1);

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `joined_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id`, `name`, `email`, `joined_at`) VALUES
(1, 'Ali Khan', 'ali.khan1@example.com', '2025-12-14 03:24:42'),
(2, 'Ahmed Raza', 'ahmed.raza@example.com', '2025-12-14 03:24:42'),
(3, 'Ayesha Khan', 'ayesha.khan@example.com', '2025-12-14 03:24:42'),
(4, 'Fatima Tariq', 'fatima.tariq@example.com', '2025-12-14 03:24:42'),
(5, 'Hassan Ali', 'hassan.ali@example.com', '2025-12-14 03:24:42'),
(6, 'Hina Iqbal', 'hina.iqbal@example.com', '2025-12-14 03:24:42'),
(7, 'Imran Siddiqui', 'imran.siddiqui@example.com', '2025-12-14 03:24:42'),
(8, 'Javed Akhtar', 'javed.akhtar@example.com', '2025-12-14 03:24:42'),
(9, 'Khadija Malik', 'khadija.malik@example.com', '2025-12-14 03:24:42'),
(10, 'Liaquat Ali', 'liaquat.ali@example.com', '2025-12-14 03:24:42'),
(11, 'Maria Khan', 'maria.khan@example.com', '2025-12-14 03:24:42'),
(12, 'Mohammad Aslam', 'mohammad.aslam@example.com', '2025-12-14 03:24:42'),
(13, 'Muhammad Usman', 'muhammad.usman@example.com', '2025-12-14 03:24:42'),
(14, 'Naveed Shah', 'naveed.shah@example.com', '2025-12-14 03:24:42'),
(15, 'Nida Rehman', 'nida.rehman@example.com', '2025-12-14 03:24:42'),
(16, 'Omer Farooq', 'omer.farooq@example.com', '2025-12-14 03:24:42'),
(17, 'Rabia Anwar', 'rabia.anwar@example.com', '2025-12-14 03:24:42'),
(18, 'Sana Qureshi', 'sana.qureshi@example.com', '2025-12-14 03:24:42'),
(19, 'Sarwar Khan', 'sarwar.khan@example.com', '2025-12-14 03:24:42'),
(20, 'Sohail Ahmed', 'sohail.ahmed@example.com', '2025-12-14 03:24:42'),
(21, 'Saba Javed', 'saba.javed@example.com', '2025-12-14 03:24:42'),
(22, 'Tahira Hussain', 'tahira.hussain@example.com', '2025-12-14 03:24:42'),
(23, 'Usama Shah', 'usama.shah@example.com', '2025-12-14 03:24:42'),
(24, 'Uzma Khan', 'uzma.khan@example.com', '2025-12-14 03:24:42'),
(25, 'Waqas Mir', 'waqas.mir@example.com', '2025-12-14 03:24:42'),
(26, 'Yasir Ali', 'yasir.ali@example.com', '2025-12-14 03:24:42'),
(27, 'Zara Nawaz', 'zara.nawaz@example.com', '2025-12-14 03:24:42'),
(28, 'Zubair Khan', 'zubair.khan@example.com', '2025-12-14 03:24:42'),
(29, 'Asma Rafiq', 'asma.rafiq@example.com', '2025-12-14 03:24:42'),
(30, 'Bilal Ahmed', 'bilal.ahmed@example.com', '2025-12-14 03:24:42'),
(31, 'Daniyal Shah', 'daniyal.shah@example.com', '2025-12-14 03:24:42'),
(32, 'Esha Khan', 'esha.khan@example.com', '2025-12-14 03:24:42'),
(33, 'Fawad Iqbal', 'fawad.iqbal@example.com', '2025-12-14 03:24:42'),
(34, 'Gulzar Hussain', 'gulzar.hussain@example.com', '2025-12-14 03:24:42'),
(35, 'Hamza Tariq', 'hamza.tariq@example.com', '2025-12-14 03:24:42'),
(36, 'Irfan Siddiqui', 'irfan.siddiqui@example.com', '2025-12-14 03:24:42'),
(37, 'Jamal Khan', 'jamal.khan@example.com', '2025-12-14 03:24:42'),
(38, 'Kiran Ahmed', 'kiran.ahmed@example.com', '2025-12-14 03:24:42'),
(39, 'Lubna Shah', 'lubna.shah@example.com', '2025-12-14 03:24:42'),
(40, 'Muneeb Ali', 'muneeb.ali@example.com', '2025-12-14 03:24:42'),
(41, 'Noman Riaz', 'noman.riaz@example.com', '2025-12-14 03:24:42'),
(42, 'Parveen Akhtar', 'parveen.akhtar@example.com', '2025-12-14 03:24:42'),
(43, 'Qasim Noor', 'qasim.noor@example.com', '2025-12-14 03:24:42'),
(44, 'Rameez Khan', 'rameez.khan@example.com', '2025-12-14 03:24:42'),
(45, 'Samar Iqbal', 'samar.iqbal@example.com', '2025-12-14 03:24:42'),
(46, 'Tahir Latif', 'tahir.latif@example.com', '2025-12-14 03:24:42'),
(47, 'Ulfat Begum', 'ulfat.begum@example.com', '2025-12-14 03:24:42'),
(48, 'Alisha Maqsood Malik', 'alishamalik@example.com', '2025-12-13 22:39:08');

-- --------------------------------------------------------

--
-- Table structure for table `reservation`
--

CREATE TABLE `reservation` (
  `id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `reserved_at` datetime DEFAULT current_timestamp(),
  `fulfilled` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservation`
--

INSERT INTO `reservation` (`id`, `book_id`, `member_id`, `reserved_at`, `fulfilled`) VALUES
(1, 1, 1, '2025-12-13 22:38:13', 0),
(2, 3, 3, '2025-12-13 22:38:27', 0),
(3, 5, 48, '2025-12-13 22:39:47', 0);

-- --------------------------------------------------------

--
-- Table structure for table `returns`
--

CREATE TABLE `returns` (
  `id` int(11) NOT NULL,
  `issue_id` int(11) NOT NULL,
  `return_date` datetime DEFAULT current_timestamp(),
  `fine_amount` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `returns`
--

INSERT INTO `returns` (`id`, `issue_id`, `return_date`, `fine_amount`) VALUES
(1, 1, '2025-12-13 22:27:15', 0.00),
(2, 3, '2025-12-13 22:42:24', 20.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `isbn` (`isbn`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `issue`
--
ALTER TABLE `issue`
  ADD PRIMARY KEY (`id`),
  ADD KEY `book_id` (`book_id`),
  ADD KEY `member_id` (`member_id`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `reservation`
--
ALTER TABLE `reservation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `book_id` (`book_id`),
  ADD KEY `member_id` (`member_id`);

--
-- Indexes for table `returns`
--
ALTER TABLE `returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `issue_id` (`issue_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `book`
--
ALTER TABLE `book`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `issue`
--
ALTER TABLE `issue`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `member`
--
ALTER TABLE `member`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `reservation`
--
ALTER TABLE `reservation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `returns`
--
ALTER TABLE `returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `issue`
--
ALTER TABLE `issue`
  ADD CONSTRAINT `issue_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `issue_ibfk_2` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservation`
--
ALTER TABLE `reservation`
  ADD CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservation_ibfk_2` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `returns`
--
ALTER TABLE `returns`
  ADD CONSTRAINT `returns_ibfk_1` FOREIGN KEY (`issue_id`) REFERENCES `issue` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
