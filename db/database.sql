-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 22, 2025 at 05:29 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mydb`
--
CREATE DATABASE IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `mydb`;

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
CREATE TABLE IF NOT EXISTS `books` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `cover_image` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author`, `cover_image`, `status`, `description`) VALUES
(1, 'Self Improvement ', 'Chris Pell', 'ebook_cover_templify.jpg', 'Available', 'This book is help to improve daily habit and help to grow up with good mindset.'),
(9, 'History Of India', 'Anurag Dave', 'IMG-20181110-WA0035.jpg', 'Available', 'This book covers the most important topic of Indian history.'),
(3, 'Spoken English', 'Alex Hales', 'cover1.jpg', 'Available', 'This book helps to improve english communication with people with easy methods and tutorial.');

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

DROP TABLE IF EXISTS `transaction`;
CREATE TABLE IF NOT EXISTS `transaction` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `book_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `borrow_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `return_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaction`
--

INSERT INTO `transaction` (`id`, `user_id`, `book_id`, `title`, `author`, `borrow_date`, `return_date`) VALUES
(14, 0, 3, 'Spoken English', 'Alex Hales', '2025-09-02', '2025-09-11'),
(15, 0, 9, 'History Of India', 'Anurag Dave', '2025-09-12', '2025-09-16'),
(13, 0, 3, 'Spoken English', 'Alex Hales', '2025-09-03', '2025-09-12'),
(12, 0, 3, 'Spoken English', 'Alex Hales', '2025-09-12', '2025-09-05'),
(11, 0, 3, 'Spoken English', 'Alex Hales', '2025-09-01', '2025-09-05'),
(16, 0, 3, 'Spoken English', 'Alex Hales', '2025-09-12', '2025-09-16'),
(17, 0, 9, 'History Of India', 'Anurag Dave', '2025-09-02', '2025-09-15'),
(18, 1, 3, 'Spoken English', 'Alex Hales', '2025-09-06', '2025-09-16'),
(19, 1, 1, 'Self Improvement ', 'Chris Pell', '2025-09-07', '2025-09-16'),
(25, 1, 1, 'Self Improvement ', 'Chris Pell', '2025-09-16', '2025-09-16');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `password`, `role`) VALUES
(1, 'Arya', 'arya684@gmail.com', '$2y$10$lmjnhAcsFAAvdPLlLQABt.kjKPtYtTiT1E3158kZRHsTfJBcesbLi', 'Member'),
(2, 'Kevin', 'kevin3110@gmail.com', '$2y$10$IwS/QiIUiueOEd4bRXnhXOobmrVqmIX5VX6TEKulPZ7fssg4AQHVi', 'Member'),
(10, 'admin1', 'admin123@gmail.com', '$2y$10$wMlRRWnnmh4IZ..shE/ec.gXVTGLXRRIpOIxhbnPmFkfcpw9SwTwC', 'Admin');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
