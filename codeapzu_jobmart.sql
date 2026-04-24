-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 14, 2025 at 01:14 PM
-- Server version: 5.7.23-23
-- PHP Version: 8.1.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `codeapzu_jobmart`
--

-- --------------------------------------------------------

--
-- Table structure for table `candidate_details`
--

CREATE TABLE `candidate_details` (
  `emp_det_srno` int(10) NOT NULL,
  `userid` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `city` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `hometown` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `college` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `university` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `passing_year` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `branch` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `linkedinid` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `githubid` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `currentcompany` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `yearsOfExperience` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `currentDesignation` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `noticePeriod` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `currentSalary` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `skills` json DEFAULT NULL,
  `dob` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `workLocation` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `jobType` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `uploadCV` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(10) NOT NULL DEFAULT '0',
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `createdby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `updatedon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updatedby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `whatsapp_mobile` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `gender` varchar(10) COLLATE utf8_unicode_ci DEFAULT NULL,
  `language` varchar(250) COLLATE utf8_unicode_ci DEFAULT NULL,
  `country` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `state` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8_unicode_ci,
  `bio` text COLLATE utf8_unicode_ci,
  `profilepicture` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(30) COLLATE utf8_unicode_ci NOT NULL,
  `subcategory_id` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `category_icon` varchar(255) COLLATE utf8_unicode_ci DEFAULT '<i className="flaticon-creativity-1" />'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`, `subcategory_id`, `category_icon`) VALUES
(1, 'Frontend Developer', 'Management', '<i className=\"flaticon-creativity-1\" />'),
(2, 'Backend Developer', 'Management', '<i className=\"flaticon-creativity-1\" />'),
(3, 'Mobile App Developer', NULL, '<i className=\"flaticon-creativity-1\" />'),
(4, 'DevOps Engineer', NULL, '<i className=\"flaticon-creativity-1\" />'),
(5, 'Game Developer', NULL, '<i className=\"flaticon-creativity-1\" />'),
(6, 'Data Scientist', NULL, '<i className=\"flaticon-creativity-1\" />'),
(7, 'Data Analyst', NULL, '<i className=\"flaticon-creativity-1\" />'),
(8, 'Machine Learning Engineer', NULL, '<i className=\"flaticon-creativity-1\" />'),
(9, 'AI/ML Researcher', NULL, '<i className=\"flaticon-creativity-1\" />'),
(10, 'Big Data Engineer', NULL, '<i className=\"flaticon-creativity-1\" />'),
(11, 'Cloud Engineer', NULL, '<i className=\"flaticon-creativity-1\" />'),
(12, 'System Administrator', NULL, '<i className=\"flaticon-creativity-1\" />'),
(9020, 'abc1', 'abc1', 'flaticon-creativity-1'),
(30301, 'Full Stack Developer', '543212', '<i className=\"flaticon-creativity-1\" />'),
(48762, 'try3', '12334', '<i className=\"flaticon-creativity-1\" />'),
(75574, 'dummy', '123456', '<i className=\"flaticon-creativity-1\" />');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `srno` int(20) NOT NULL,
  `city_id` int(20) NOT NULL,
  `city_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(10) NOT NULL,
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `createdby` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `updatedon` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `updatedby` varchar(200) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`srno`, `city_id`, `city_name`, `isactive`, `createdon`, `createdby`, `updatedon`, `updatedby`) VALUES
(1, 2147483647, 'Delhi', 2, '2024-09-12 09:35:44', '', '0000-00-00 00:00:00', ''),
(6, 947992757, 'kanpur', 0, '2024-12-27 06:47:48', '', '0000-00-00 00:00:00', ''),
(8, 1740946728, 'faridabad', 0, '2024-12-29 06:18:18', '', '0000-00-00 00:00:00', ''),
(26, 205559868, 'aligarh', 0, '2024-01-25 12:53:05', '', '0000-00-00 00:00:00', ''),
(30, 1746561792, 'aligarh', 0, '2024-02-03 16:15:43', '', '0000-00-00 00:00:00', ''),
(38, 1243013968, 'Pune', 0, '2024-12-29 12:53:26', '', '0000-00-00 00:00:00', ''),
(47, 1151774177, 'kanpur', 0, '2024-12-29 14:23:58', '', '0000-00-00 00:00:00', ''),
(52, 261293887, 'faridabad', 15, '2024-12-31 05:19:08', '', '0000-00-00 00:00:00', ''),
(55, 1392062016, 'Thane', 0, '2024-12-29 12:49:15', '', '0000-00-00 00:00:00', ''),
(60, 1402640048, 'test', 0, '2024-12-29 07:44:53', '', '0000-00-00 00:00:00', ''),
(70, 372232341, 'Pune', 1, '2024-12-29 13:02:36', '', '0000-00-00 00:00:00', ''),
(72, 736479108, 'test', 0, '2024-12-29 14:38:01', '', '0000-00-00 00:00:00', ''),
(79, 900786047, 'test1', 0, '2024-12-29 14:37:55', '', '0000-00-00 00:00:00', ''),
(86, 1808189904, 'Vashi', 0, '2024-12-29 14:37:44', '', '0000-00-00 00:00:00', ''),
(88, 2126882226, 'test', 0, '2024-12-29 14:42:48', '', '0000-00-00 00:00:00', ''),
(89, 1660742418, 'test1', 0, '2024-12-29 14:42:43', '', '0000-00-00 00:00:00', ''),
(92, 423801113, 'Thane', 0, '2024-12-29 14:42:38', '', '0000-00-00 00:00:00', ''),
(94, 337513844, 'test1', 0, '2024-12-30 11:22:16', '', '0000-00-00 00:00:00', ''),
(110, 955252971, 'test1', 0, '2024-12-30 11:40:48', '', '0000-00-00 00:00:00', ''),
(118, 389846688, 'test1', 0, '2024-12-30 11:48:19', '', '0000-00-00 00:00:00', ''),
(119, 918651410, 'test', 0, '2024-12-30 11:51:19', '', '0000-00-00 00:00:00', ''),
(121, 1875888649, 'test', 0, '2024-12-30 12:00:00', '', '0000-00-00 00:00:00', ''),
(125, 1027074103, 'test1', 0, '2024-12-30 12:04:55', '', '0000-00-00 00:00:00', ''),
(129, 1808203505, 'hs', 0, '2024-12-31 05:19:26', '', '0000-00-00 00:00:00', ''),
(131, 1735163394, 'Mumbai', 0, '2025-01-06 07:44:00', '', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `company_id` varchar(15) COLLATE utf8_unicode_ci NOT NULL,
  `company_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `team_size` int(11) DEFAULT NULL,
  `email` varchar(25) COLLATE utf8_unicode_ci NOT NULL,
  `established_in` year(4) DEFAULT NULL,
  `contact_number` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `primary_industry` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `company_website` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `comp_registration_number` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `about_company` text COLLATE utf8_unicode_ci,
  `country` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `state` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8_unicode_ci,
  `zip_code` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `facebook` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `twitter` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `linkedin` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `whatsapp` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `instagram` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `pinterest` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `isactive` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`company_id`, `company_name`, `team_size`, `email`, `established_in`, `contact_number`, `primary_industry`, `company_website`, `comp_registration_number`, `about_company`, `country`, `state`, `city`, `address`, `zip_code`, `facebook`, `twitter`, `linkedin`, `whatsapp`, `instagram`, `pinterest`, `created_at`, `updated_at`, `isactive`) VALUES
('emploshz9dr', 'Employer', 50, 'employer@gmail.com', '2000', '8269326231', 'Information Technology', ' www.hbi.com', 'MCA9009787', 'HBI PVT LTD is a leading information technology company dedicated to delivering innovative solutions that drive digital transformation. Established in [year], we specialize in providing cutting-edge IT services, software development, and cloud-based solutions tailored to meet the needs of businesses worldwide.\n\nVision:\nTo be a global leader in the IT industry, enabling businesses to achieve their goals through advanced technology solutions.\n\nMission:\nTo deliver reliable, scalable, and innovative IT services that empower organizations to optimize their operations and drive growth.\n\nCore Values:\n\nIntegrity: Upholding the highest standards of honesty and transparency in every interaction.\nInnovation: Continuously evolving with the latest technology trends to offer unparalleled solutions.\nCustomer Focus: Putting client satisfaction at the forefront of everything we do.\nExcellence: Striving for perfection in every project and service.\nTeamwork: Fostering collaboration and mutual respect within our organization.\nServices:\n\nCustom Software Development – Tailored software solutions for businesses of all sizes.\nCloud Computing Solutions – Scalable cloud infrastructure and services to meet modern business demands.\nIT Consulting – Expert advice to help organizations streamline their IT processes.\nWeb and Mobile App Development – High-performance applications for web and mobile platforms.\nCybersecurity Services – Comprehensive security solutions to protect digital assets.\nKey Team Members:\n\nJohn Doe – CEO\nJane Smith – CTO\nRobert Brown – Head of Operations', 'India', 'Madhya Pradesh', 'Gurugram', ' 456 Tech Park Avenue, Innovation City, India', '453115', ' www.hbi.com', ' www.hbi.com', ' www.hbi.com', '8269326231', ' www.hbi.com', ' www.hbi.com', '2025-01-14 04:58:48', '2025-01-14 04:58:48', 1);

-- --------------------------------------------------------

--
-- Table structure for table `company_details`
--

CREATE TABLE `company_details` (
  `cmp_det_srno` int(10) NOT NULL,
  `company_id` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `company_name` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `domain` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `location` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `company_description` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `num_employees` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `company_type` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `company_linkedin_page` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `website` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(10) NOT NULL DEFAULT '0',
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `createdby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `updatedon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updatedby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `profilepicture` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `message` text COLLATE utf8_unicode_ci NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` varchar(50) COLLATE utf8_unicode_ci DEFAULT 'Pending',
  `isactive` tinyint(1) DEFAULT '1',
  `mobile` varchar(15) COLLATE utf8_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`id`, `user_id`, `subject`, `message`, `created_on`, `updated_on`, `status`, `isactive`, `mobile`, `name`, `email`) VALUES
(1, 123, '', '', '2025-01-08 16:44:04', '2025-01-08 17:16:25', 'Resolved', 0, '', '', ''),
(2, 12, '', '', '2025-01-08 17:19:37', '2025-01-09 06:55:16', 'Pending', 0, '', '', ''),
(3, 1234, '', '', '2025-01-08 17:23:31', '2025-01-08 17:39:34', 'Resolved', 0, '', '', ''),
(4, 12345, 'test', 'testttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttt', '2025-01-08 17:39:00', '2025-01-08 17:39:52', 'Resolved', 0, '9876543210', 'test', 'test@gmail.com'),
(5, 12, 'test', 'test', '2025-01-08 17:39:00', '2025-01-09 06:55:24', 'Pending', 0, '9876543210', 'test', 'abc@gmail.com'),
(6, 6, 'test', 'test', '2025-01-08 17:58:56', '2025-01-09 11:32:30', 'Resolved', 0, '8978675645', 'test', 'abc@123gmail.com'),
(7, 7, 'test', 'test', '2025-01-09 09:12:25', '2025-01-09 10:19:06', 'Pending', 0, '7845784928', 'abc', 'test@gmail.com'),
(8, 8, '', '', '2025-01-09 09:12:26', '2025-01-09 14:12:46', 'Resolved', 0, '', '', ''),
(9, 9, 'abc', 'abc', '2025-01-09 09:12:27', '2025-01-09 14:16:05', 'Resolved', 0, '9898989898', 'abc', 'abc@gmail.com'),
(10, 0, '', '', '2025-01-09 10:09:30', '2025-01-09 10:40:10', NULL, 0, '', '', ''),
(11, 0, 'abc', 'fgd', '2025-01-09 11:31:26', '2025-01-09 13:48:01', 'Pending', 0, '123', 'abc', 'ab1c@gmail.com'),
(12, 112, 'xyz', 'ghsgh', '2025-01-09 14:15:29', '2025-01-09 14:27:30', 'Pending', 0, '7898989787', 'check', 'ab@gmail.com'),
(13, 13, 'ahhka', 'jsd', '2025-01-09 14:15:30', '2025-01-09 14:15:30', 'Pending', 1, '67686778768', 'ap', 'ap@gmail.com'),
(14, 0, 'abc', 'dvv', '2025-01-11 14:31:40', '2025-01-11 14:31:40', 'Pending', 1, '123', 'dff', 'sasq@gmail.com'),
(15, 0, 'abc', 'dvv', '2025-01-11 14:31:55', '2025-01-11 14:31:55', 'Pending', 1, '123', 'dff', 'sasq@gmail.com'),
(16, 0, 'abc', 'dcd', '2025-01-11 14:34:09', '2025-01-11 14:34:09', 'Pending', 1, '123', 'dff', 'sasq@gmail.com'),
(17, 123, 'sxz', 'sds', '2025-01-12 13:08:03', '2025-01-12 13:08:03', 'Pending', 1, '123', 'dbcdh', 'zxs'),
(18, 123, 'sxz', 'sds', '2025-01-12 13:08:07', '2025-01-12 13:08:07', 'Pending', 1, '123', 'dbcdh', 'zxs'),
(19, 34344863, 'abc', 'sdsc', '2025-01-12 13:27:34', '2025-01-12 13:27:34', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(20, 552367135, 'abc', 'vdc', '2025-01-12 13:29:06', '2025-01-12 13:29:06', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(21, 288073269, 'abc', 'fgd', '2025-01-12 13:32:35', '2025-01-12 13:32:35', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(22, 924285362, 'abc', 'fgd', '2025-01-12 13:33:48', '2025-01-12 13:33:48', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(23, 934538703, 'xyz', 'xyz', '2025-01-12 13:34:00', '2025-01-12 13:34:00', 'Pending', 1, '123', 'xyz', 'xyz@gmail.com'),
(24, 584444831, 'dfd', 'jgj', '2025-01-12 13:34:44', '2025-01-12 13:34:44', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(25, 80315569, 'abc', 'sfc', '2025-01-13 09:19:02', '2025-01-13 09:19:02', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(26, 6566454, 'abc', 'dcsx', '2025-01-13 09:19:20', '2025-01-13 09:19:20', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com'),
(27, 944198919, 'abc', 'acd', '2025-01-13 11:42:14', '2025-01-13 11:42:14', 'Pending', 1, '123', 'abc', 'ab1c@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `srno` int(11) NOT NULL,
  `contactid` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `mobile` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `address` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `subject` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `message` varchar(1000) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(11) NOT NULL DEFAULT '1',
  `resolvestatus` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `userid` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`srno`, `contactid`, `name`, `email`, `mobile`, `address`, `subject`, `message`, `isactive`, `resolvestatus`, `userid`) VALUES
(57, '', 'test', 'test@gmail.com', '999999999', 'localhost', 'login issue', 'not able to login', 1, '0', NULL),
(58, '', 'test', 'test@gmail.com', '999999999', 'localhost', 'login issue', 'not able to login', 1, '0', '787878899'),
(98, '5389990633', 'SASMITA PALLAI', 'sasmitapallai587@gmail.cm', '08260000007', 'Gauttambudh Nagar,  Noida, barola', 'css', 'hello', 0, '', 'sasmitapallai2'),
(114, '8308294405', 'Ramavtar Kumar', 'yadavramavtar138@gmail.com', 'undefined', 'undefined', 'Welcome to Auth Company', 'hello', 0, 'undefined', 'undefined'),
(115, '6324175765', 'Ramavtar Kumar', 'yadavramavtar138@gmail.com', 'undefined', 'undefined', 'Welcome to Auth Company', 'hello', 0, 'undefined', 'undefined'),
(116, '6584135134', 'Ramavtar Kumar', 'yadavramavtar138@gmail.com', 'undefined', 'undefined', 'Welcome to Auth Company', 'hello', 0, 'undefined', 'undefined'),
(117, '6866468380', 'Ramavtar Kumar', 'ramavtar8032@gmail.com', 'undefined', 'undefined', 'Welcome to Auth Company', 'testing', 0, 'undefined', 'undefined'),
(118, '4784002128', 'Ramavtar Kumar', 'yadavramavtar138@gmail.com', 'undefined', 'undefined', 'Welcome to Auth Company', 'testing', 0, 'undefined', 'undefined'),
(119, '7028443407', 'Kumar Yadav', 'yadavramavtar138@gmail.com', 'undefined', 'undefined', 'Welcome to Auth Company', 'hello', 0, 'undefined', 'undefined'),
(121, '7922066798', 'test', 'abc@gmail.com', '123', 'add', 'cvd', 'sefd', 0, '', ''),
(122, '3501313674', 'a', 'v@s', 'undefined', 'undefined', 'q', 's', 0, 'undefined', 'undefined');

-- --------------------------------------------------------

--
-- Table structure for table `Department`
--

CREATE TABLE `Department` (
  `department_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `department_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `createdOn` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedOn` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `isActive` int(2) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `Department`
--

INSERT INTO `Department` (`department_id`, `department_name`, `createdOn`, `updatedOn`, `isActive`) VALUES
('16509', 'Foods', '2024-12-30 16:56:53', '2024-12-30 17:05:23', 0),
('7488', 'Marketing', '2024-12-30 17:05:02', '2025-01-09 17:53:16', 0),
('89890', 'HRw', '2024-12-27 17:23:05', '2025-01-09 17:53:25', 1);

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `fId` int(11) NOT NULL,
  `userid` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `message` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `rating` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `isActive` tinyint(4) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `feedbacks`
--

INSERT INTO `feedbacks` (`fId`, `userid`, `message`, `rating`, `isActive`) VALUES
(1, 'candidate', 'good', '5', 1),
(2, 'candidate', 'hello Jii....', '5', 1),
(3, 'candidate', 'goood', '5', 1),
(4, 'candidate', 'helllo..............', '5', 1),
(5, 'candidate', 'hello', '2', 1),
(6, 'candidate', 'good', '4', 1),
(7, 'candidate', 'hello', '4', 1),
(8, 'candidate', 'hello', '5', 1);

-- --------------------------------------------------------

--
-- Table structure for table `hr_details`
--

CREATE TABLE `hr_details` (
  `hr_det_srno` int(10) NOT NULL,
  `userid` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `linkedinid` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `designation` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(10) NOT NULL DEFAULT '0',
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `createdby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `updatedon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updatedby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `company_id` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `jobs_srno` int(10) NOT NULL,
  `job_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `job_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `company_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `company_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `hr_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `hr_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `post_date` date NOT NULL,
  `job_status` int(10) NOT NULL,
  `isactive` int(10) NOT NULL DEFAULT '0',
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `createdby` varchar(50) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `updatedon` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `updatedby` varchar(50) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `job_category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`jobs_srno`, `job_id`, `job_name`, `company_id`, `company_name`, `hr_id`, `hr_name`, `post_date`, `job_status`, `isactive`, `createdon`, `createdby`, `updatedon`, `updatedby`, `job_category`) VALUES
(1, '3122312971', 'MERNSTACK Developer', 'emploshz9dr', 'Employer', '', 'john ', '2025-01-12', 1, 1, '2025-01-14 05:04:41', 'admin', '0000-00-00 00:00:00', 'admin', 'Full Stack Developer'),
(2, '102', 'Frontend Developer', 'emploshz9dr', 'HBI PVT LTD', 'HR002', 'Jane Smith', '2025-01-11', 1, 1, '2025-01-14 05:21:13', 'admin', '0000-00-00 00:00:00', 'admin', 'Web Development'),
(3, '103', 'Backend Developer', 'emploshz9dr', 'HBI PVT LTD', 'HR001', 'John Doe', '2025-01-12', 1, 1, '2025-01-14 05:21:13', 'admin', '0000-00-00 00:00:00', 'admin', 'API Development'),
(4, '104', 'Cloud Engineer', 'emploshz9dr', 'HBI PVT LTD', 'HR003', 'Robert Brown', '2025-01-13', 1, 1, '2025-01-14 05:21:14', 'admin', '0000-00-00 00:00:00', 'admin', 'Cloud Computing'),
(5, '105', 'Data Analyst', 'emploshz9dr', 'HBI PVT LTD', 'HR002', 'Jane Smith', '2025-01-14', 1, 1, '2025-01-14 05:21:15', 'admin', '0000-00-00 00:00:00', 'admin', 'Data Analysis'),
(6, '101', 'Full Stack Developer', 'emploshz9dr', 'HBI PVT LTD', 'HR001', 'John Doe', '2025-01-10', 1, 1, '2025-01-14 05:21:16', 'admin', '0000-00-00 00:00:00', 'admin', 'Software Development'),
(7, '101', 'Full Stack Developer', 'emploshz9dr', 'HBI PVT LTD', 'HR001', 'John Doe', '2025-01-10', 1, 1, '2025-01-14 05:21:17', 'admin', '0000-00-00 00:00:00', 'admin', 'Software Development'),
(8, '102', 'Frontend Developer', 'emploshz9dr', 'HBI PVT LTD', 'HR002', 'Jane Smith', '2025-01-11', 1, 1, '2025-01-14 05:21:18', 'admin', '0000-00-00 00:00:00', 'admin', 'Web Development'),
(9, '103', 'Backend Developer', 'emploshz9dr', 'HBI PVT LTD', 'HR001', 'John Doe', '2025-01-12', 1, 1, '2025-01-14 05:21:19', 'admin', '0000-00-00 00:00:00', 'admin', 'API Development'),
(10, '104', 'Cloud Engineer', 'emploshz9dr', 'HBI PVT LTD', 'HR003', 'Robert Brown', '2025-01-13', 1, 1, '2025-01-14 05:21:20', 'admin', '0000-00-00 00:00:00', 'admin', 'Cloud Computing'),
(11, '105', 'Data Analyst', 'emploshz9dr', 'HBI PVT LTD', 'HR002', 'Jane Smith', '2025-01-14', 1, 1, '2025-01-14 05:21:21', 'admin', '0000-00-00 00:00:00', 'admin', 'Data Analysis');

-- --------------------------------------------------------

--
-- Table structure for table `job_application`
--

CREATE TABLE `job_application` (
  `application_no` int(10) NOT NULL,
  `userid` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `job_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(4) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `job_application`
--

INSERT INTO `job_application` (`application_no`, `userid`, `job_id`, `isactive`) VALUES
(1, '4530051005', '3122312971', 1),
(2, '4530051005', '101', 1);

-- --------------------------------------------------------

--
-- Table structure for table `job_details`
--

CREATE TABLE `job_details` (
  `jobs_det_srno` int(10) DEFAULT NULL,
  `number_of_positions` int(5) NOT NULL,
  `job_highlights` longtext COLLATE utf8_unicode_ci NOT NULL,
  `job_description` longtext COLLATE utf8_unicode_ci NOT NULL,
  `skills` json DEFAULT NULL,
  `industry` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `department` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `employment_duration` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `job_type` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `job_application_internal` tinyint(1) NOT NULL,
  `job_external_url` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(11) NOT NULL DEFAULT '0',
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `createdby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `updatedon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updatedby` varchar(20) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `job_id` bigint(20) NOT NULL,
  `city` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `package` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `job_details`
--

INSERT INTO `job_details` (`jobs_det_srno`, `number_of_positions`, `job_highlights`, `job_description`, `skills`, `industry`, `department`, `role`, `employment_duration`, `job_type`, `job_application_internal`, `job_external_url`, `isactive`, `createdon`, `createdby`, `updatedon`, `updatedby`, `job_id`, `city`, `package`) VALUES
(NULL, 12, 'Dynamic projects, Growth opportunities', 'Develop scalable full-stack applications.', '[\"JavaScript\", \"React\", \"Node.js\", \"MongoDB\"]', 'Information Technology', 'Software Development', 'Full Stack Developer', 'Permanent', 'Full-Time', 0, 'https://hbi.com/jobs/101', 1, '2025-01-14 05:17:41', 'admin', '2025-01-14 05:19:51', 'admin', 101, 'New York', '$100,000 - $120,000'),
(NULL, 23, 'Modern tech stack, Collaborative team', 'Design and implement user-friendly interfaces.', '[\"HTML\", \"CSS\", \"React\", \"Redux\"]', 'Information Technology', 'Web Development', 'Frontend Developer', 'Contract', 'Part-Time', 0, 'https://hbi.com/jobs/102', 1, '2025-01-14 05:17:41', 'admin', '2025-01-14 05:19:53', 'admin', 102, 'San Francisco', '$80,000 - $100,000'),
(NULL, 31, 'Challenging backend systems', 'Build robust server-side applications.', '[\"Node.js\", \"Express.js\", \"MongoDB\", \"REST APIs\"]', 'Information Technology', 'API Development', 'Backend Developer', 'Permanent', 'Full-Time', 0, 'https://hbi.com/jobs/103', 1, '2025-01-14 05:17:41', 'admin', '2025-01-14 05:19:54', 'admin', 103, 'Los Angeles', '$110,000 - $130,000'),
(NULL, 42, 'Cloud-native projects, Global clients', 'Design and manage cloud infrastructure.', '[\"AWS\", \"Azure\", \"Docker\", \"Kubernetes\"]', 'Information Technology', 'Cloud Computing', 'Cloud Engineer', 'Contract', 'Full-Time', 0, 'https://hbi.com/jobs/104', 1, '2025-01-14 05:17:41', 'admin', '2025-01-14 05:19:57', 'admin', 104, 'Chicago', '$120,000 - $140,000'),
(NULL, 51, 'Data-driven decision making', 'Analyze datasets to generate insights.', '[\"SQL\", \"Python\", \"Tableau\", \"Data Visualization\"]', 'Information Technology', 'Data Analysis', 'Data Analyst', 'Permanent', 'Full-Time', 0, 'https://hbi.com/jobs/105', 1, '2025-01-14 05:17:41', 'admin', '2025-01-14 05:19:57', 'admin', 105, 'Boston', '$90,000 - $110,000'),
(NULL, 7, '', 'Description of a MERN Stack Developer\n\nA MERN Stack Developer is a skilled software developer specializing in the MERN technology stack, which consists of MongoDB, Express.js, React.js, and Node.js. They are responsible for building dynamic, scalable, and robust full-stack web applications.\n\nKey Responsibilities:\nFrontend Development:\n\nDesign and develop user interfaces using React.js.\nCreate responsive and visually appealing web pages.\nIntegrate APIs with the frontend for seamless data flow.\nBackend Development:\n\nDevelop RESTful APIs and server-side logic using Node.js and Express.js.\nImplement secure and scalable backend architecture.\nHandle authentication, authorization, and session management.\nDatabase Management:\n\nDesign and manage NoSQL databases using MongoDB.\nWrite optimized queries for efficient data retrieval and storage.\nEnsure data consistency and security.\nIntegration & Deployment:\n\nDeploy applications on cloud platforms such as AWS, Azure, or Heroku.\nUse tools like Docker and Kubernetes for containerization and orchestration.\nOptimize applications for performance and scalability.\nTesting & Debugging:\n\nWrite unit tests and perform end-to-end testing to ensure application reliability.\nDebug and resolve issues in both frontend and backend code.\nCollaboration:\n\nWork closely with cross-functional teams, including designers and product managers.\nParticipate in code reviews and contribute to improving development processes.\nSkills and Qualifications:\nProficient in MongoDB, Express.js, React.js, and Node.js.\nStrong knowledge of JavaScript, ES6+, and related frameworks.\nExperience with version control systems like Git.\nFamiliarity with modern development tools such as Webpack, Babel, and NPM.\nUnderstanding of CI/CD pipelines and DevOps practices.\nKnowledge of frontend frameworks like Material-UI or Bootstrap.\nExperience in writing secure and scalable code.\nSoft Skills:\nStrong problem-solving abilities.\nExcellent communication and teamwork skills.\nAdaptability to new tools and technologies.\nAbility to manage time effectively in fast-paced environments.', '[{\"srno\": 124, \"isactive\": 1, \"skill_id\": \"1000000102\", \"createdby\": \"admin\", \"createdon\": \"2024-12-19T10:22:13.000Z\", \"skill_tag\": \"Database, NoSQL\", \"updatedby\": \"admin\", \"updatedon\": null, \"skill_name\": \"MongoDB\", \"skill_category\": \"Backend\", \"skill_shortname\": \"Mongo\"}, {\"srno\": 116, \"isactive\": 1, \"skill_id\": \"1000000094\", \"createdby\": \"admin\", \"createdon\": \"2024-12-19T10:22:13.000Z\", \"skill_tag\": \"Node, Framework\", \"updatedby\": \"admin\", \"updatedon\": null, \"skill_name\": \"Express.js\", \"skill_category\": \"Backend\", \"skill_shortname\": \"Express\"}, {\"srno\": 103, \"isactive\": 1, \"skill_id\": \"1000000081\", \"createdby\": \"admin\", \"createdon\": \"2024-12-19T10:22:13.000Z\", \"skill_tag\": \"JavaScript, UI\", \"updatedby\": \"admin\", \"updatedon\": null, \"skill_name\": \"React.js Development\", \"skill_category\": \"Frontend\", \"skill_shortname\": \"React\"}, {\"srno\": 115, \"isactive\": 1, \"skill_id\": \"1000000093\", \"createdby\": \"admin\", \"createdon\": \"2024-12-19T10:22:13.000Z\", \"skill_tag\": \"JavaScript, Server\", \"updatedby\": \"admin\", \"updatedon\": null, \"skill_name\": \"Node.js\", \"skill_category\": \"Backend\", \"skill_shortname\": \"Node\"}]', '', 'Software Developer', 'MERNSTACK Developer', '', 'Full Time', 0, '', 1, '2025-01-14 05:03:41', 'admin', '2025-01-14 05:19:59', 'admin', 3122312971, 'Gurugram', '5-9');

-- --------------------------------------------------------

--
-- Table structure for table `job_wishlist`
--

CREATE TABLE `job_wishlist` (
  `job_wish_srno` int(10) NOT NULL,
  `userid` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `job_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(2) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `job_wishlist`
--

INSERT INTO `job_wishlist` (`job_wish_srno`, `userid`, `job_id`, `isactive`) VALUES
(1, '4530051005', '103', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notice`
--

CREATE TABLE `notice` (
  `notice_id` int(11) NOT NULL,
  `job_id` int(11) DEFAULT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `description` text COLLATE utf8_unicode_ci NOT NULL,
  `audience` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `posted_by` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `posted_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expiry_date` date DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT '1',
  `updated_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `notice`
--

INSERT INTO `notice` (`notice_id`, `job_id`, `title`, `description`, `audience`, `posted_by`, `posted_on`, `expiry_date`, `isactive`, `updated_on`) VALUES
(1, 1252, 'NAA', 'fsy4y', 'B', '022', '2024-10-22 06:37:18', '2025-04-17', 0, '2025-01-02 11:37:07'),
(2, 123, 'ddd', 'dd', 'ALL', '0', '2024-10-22 06:38:26', '2024-10-23', 0, '2024-10-22 07:35:14'),
(3, 123, 'ddd', 'dd', 'ALL', 'JJJ', '2024-10-22 06:39:06', '2024-10-22', 0, '2024-12-29 05:01:19'),
(4, 123, 'ddd', 'ddcfe', 'Acc', '0', '2024-10-22 06:39:20', '2222-12-02', 1, '2025-01-09 09:14:53'),
(5, 123, 'qwe', 'www', 'wwww', '0', '2024-10-22 06:40:15', '2024-10-29', 0, '2024-12-31 05:19:56'),
(6, 0, 'NA', 'Na', 'NS', '0', '2024-10-22 06:47:28', '2024-10-23', 0, '2025-01-02 05:37:32'),
(7, 12, '222', '2222', '22', 'NA', '2024-10-22 06:56:54', '2025-12-11', 0, '2025-01-03 11:47:28'),
(8, 123, 'NA', 'BABB', 'BSLA', 'NA', '2024-10-22 08:32:01', '2024-10-23', 0, '2025-01-03 05:25:00'),
(9, 0, 'sdfa', 'efk', 'ge', 'geq', '2024-12-30 08:34:15', '4242-02-22', 0, '2025-01-03 05:30:45'),
(10, 0, 'bd', 'ddgd', 'd', 'db', '2024-12-30 08:56:30', '0000-00-00', 0, '2025-01-03 05:25:21'),
(11, 0, 'f', 'dgs', 'dfg', 'sd', '2025-01-03 05:31:03', '2025-12-12', 0, '2025-01-03 11:45:30'),
(12, 0, 'dgd', 'gw', 'fw', 'gw', '2025-01-03 11:36:11', '2025-02-02', 0, '2025-01-03 11:42:53'),
(13, 0, 'gsw', 'wg', 'geg', 'bdsgw', '2025-01-03 11:48:05', '2025-12-12', 0, '2025-01-03 11:49:21'),
(14, 12, 'd', 'dg', 'BS', 'geq', '2025-01-03 11:48:30', '2025-12-12', 0, '2025-01-03 11:48:33'),
(15, 0, 'fww', 'fg', 'eg', 'fw', '2025-01-03 11:59:42', '2025-12-12', 0, '2025-01-03 11:59:52');

-- --------------------------------------------------------

--
-- Table structure for table `resume`
--

CREATE TABLE `resume` (
  `resume_id` int(11) NOT NULL,
  `userid` varchar(25) COLLATE utf8_unicode_ci NOT NULL,
  `heading` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `skills` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `jobCategory` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `jobType` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `jobLevel` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `expectedSalary` decimal(10,2) DEFAULT NULL,
  `totalexperience` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `knownlanguage` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `maritalStatus` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `self_description` text COLLATE utf8_unicode_ci,
  `educationTitle` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `degree` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `institute` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `educationYear` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `educationDescription` text COLLATE utf8_unicode_ci,
  `designation` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `organization` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `currentSalary` decimal(10,2) DEFAULT NULL,
  `jobDuration` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `jobLocation` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `jobDescription` text COLLATE utf8_unicode_ci,
  `portfolioUrl` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `linkedinUrl` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT '1',
  `createon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `candidate_address` varchar(150) COLLATE utf8_unicode_ci DEFAULT NULL,
  `projecttitle1` varchar(150) COLLATE utf8_unicode_ci DEFAULT NULL,
  `projecttitle2` varchar(150) COLLATE utf8_unicode_ci DEFAULT NULL,
  `projectdescription1` text COLLATE utf8_unicode_ci,
  `projectdescription2` text COLLATE utf8_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `srno` int(11) NOT NULL,
  `setting_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `setting_name` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `setting_value` varchar(1000) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(11) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`srno`, `setting_id`, `setting_name`, `setting_value`, `isactive`) VALUES
(47, '7030699772', 'example', 'value', 1),
(48, '2254021183', 'Site Title', 'My Awesome Website', 1),
(49, '3355382864', 'Company Name', 'Tech Innovators Inc.', 1),
(50, '1065230339', 'Contact Email', 'support@techinnovators.com', 1),
(51, '6820775122', 'Phone Number', '+1-800-555-1234', 1),
(52, '6531533090', 'Company Website', 'https://www.techinnovators.com', 1),
(53, '5543618818', 'Team Size', '50', 1),
(54, '8329067229', 'Established Year', '2015', 1),
(55, '9832091913', 'New Site Title', 'My Updated Awesome Website', 1),
(56, '5238696987', 'Example Setting2', 'Example Value2', 1);

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `srno` int(20) NOT NULL,
  `skill_id` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `skill_name` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `skill_category` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `skill_tag` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `skill_shortname` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `isactive` int(11) NOT NULL,
  `createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `createdby` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `updatedon` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `updatedby` varchar(200) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`srno`, `skill_id`, `skill_name`, `skill_category`, `skill_tag`, `skill_shortname`, `isactive`, `createdon`, `createdby`, `updatedon`, `updatedby`) VALUES
(1, '6390047853', 'css', 'development', 'css3', 'css', 0, '2025-01-07 08:59:21', '', '0000-00-00 00:00:00', ''),
(2, '2482258450', 'hypertext markup language', 'frontend', 'taghtml', 'HTM', 0, '2025-01-09 12:19:34', '', '0000-00-00 00:00:00', ''),
(3, '6344295634', 'cascading style sheets', ' styling', 'css', 'css', 0, '2024-01-31 12:30:59', '', '0000-00-00 00:00:00', ''),
(4, '8436657160', 'undefined', ' undefined', 'undefined', 'undefined', 0, '2024-01-19 08:58:21', '', '0000-00-00 00:00:00', ''),
(5, '1238320494', 'Reactjs', ' Programming', 'Reacts', 'React', 0, '2024-01-31 12:27:20', '', '0000-00-00 00:00:00', ''),
(6, '6818276728', 'test vipin', ' test vipin', 'test vipin', 'test vipi', 0, '2024-01-19 10:37:17', '', '0000-00-00 00:00:00', ''),
(7, '7036407325', '', ' ', '', '', 0, '2024-01-19 10:48:16', '', '0000-00-00 00:00:00', ''),
(8, '5207527543', 'testing', 'test', '', 'hello', 0, '2024-01-19 12:10:09', '', '0000-00-00 00:00:00', ''),
(9, '8348226914', 'Test1', ' Tse2', 'undefined', 'Test1', 0, '2024-01-19 12:35:05', '', '0000-00-00 00:00:00', ''),
(10, '3569039420', 'VIPI', 'VIPI', 'css', 'bah', 0, '2024-01-19 12:38:09', '', '0000-00-00 00:00:00', ''),
(11, '9174971592', 'abc', ' test', 'test', 'test', 0, '2024-01-19 12:45:24', '', '0000-00-00 00:00:00', ''),
(12, '6537123089', 'hello', ' abc', 'bac', 'bagh', 0, '2024-01-19 12:46:29', '', '0000-00-00 00:00:00', ''),
(13, '4394580410', 'abc', ' abc', 'abc', 'abc', 0, '2024-01-19 12:47:31', '', '0000-00-00 00:00:00', ''),
(14, '4175416480', 'RUSt', ' Programming', 'R', 'Rust', 0, '2024-01-31 12:27:56', '', '0000-00-00 00:00:00', ''),
(15, '8089459761', 'test', ' test', 'test', 'test', 0, '2024-01-31 12:28:50', '', '0000-00-00 00:00:00', ''),
(16, '9091677347', 'Python', ' Programming', 'Py', 'Piq', 1, '2025-01-09 12:19:47', '', '0000-00-00 00:00:00', ''),
(17, '8812124294', 'tes', ' test', 'test', 'test', 0, '2024-01-31 13:07:37', '', '0000-00-00 00:00:00', ''),
(18, '8311666902', 'testv', ' test', 'testv', 'testv', 0, '2024-02-01 12:46:14', '', '0000-00-00 00:00:00', ''),
(19, '1298411075', 'css test', ' Programming', 'css', 'css', 1, '2024-10-06 06:29:17', '', '0000-00-00 00:00:00', ''),
(20, '1631886865', 'react', ' react', '7', 'react', 0, '2024-10-03 13:48:29', '', '0000-00-00 00:00:00', ''),
(21, '5788168681', 'react', ' react', '7', 'react', 0, '2024-10-03 14:00:56', '', '0000-00-00 00:00:00', ''),
(22, '4888144396', 'react', ' react', '7', 'react', 0, '2024-10-17 09:22:22', '', '0000-00-00 00:00:00', ''),
(23, '1000000001', 'Project Management', 'Management', 'Leadership, Planning', 'PM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(24, '1000000002', 'Data Analysis', 'Technical', 'Analysis, Insights', 'DA', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(25, '1000000003', 'Software Development', 'Technical', 'Coding, Programming', 'SD', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(26, '1000000004', 'Cybersecurity', 'Technical', 'Security, Networks', 'CS', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(27, '1000000005', 'Artificial Intelligence', 'Technical', 'AI, Machine Learning', 'AI', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(28, '1000000006', 'Cloud Computing', 'Technical', 'AWS, Azure, GCP', 'CC', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(29, '1000000007', 'Digital Marketing', 'Management', 'SEO, Content', 'DM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(30, '1000000008', 'Business Analysis', 'Management', 'Analysis, Strategy', 'BA', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(31, '1000000009', 'Graphic Design', 'Creative', 'Design, Creativity', 'GD', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(32, '1000000010', 'Team Leadership', 'Management', 'Leadership, Mentoring', 'TL', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(33, '1000000011', 'Database Management', 'Technical', 'SQL, NoSQL', 'DBM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(34, '1000000012', 'Web Development', 'Technical', 'Frontend, Backend', 'WD', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(35, '1000000013', 'DevOps', 'Technical', 'CI/CD, Automation', 'DO', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(36, '1000000014', 'Human Resources', 'Management', 'Recruiting, Training', 'HR', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(37, '1000000015', 'Financial Analysis', 'Management', 'Finance, Investments', 'FA', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(38, '1000000016', 'Mobile App Development', 'Technical', 'iOS, Android', 'MAD', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(39, '1000000017', 'Networking', 'Technical', 'LAN, WAN', 'NET', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(40, '1000000018', 'Quality Assurance', 'Technical', 'Testing, QA', 'QA', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(41, '1000000019', 'Content Writing', 'Creative', 'Writing, SEO', 'CW', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(42, '1000000020', 'Machine Learning', 'Technical', 'ML, Data Science', 'ML', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(43, '1000000021', 'Strategic Planning', 'Management', 'Strategy, Goals', 'SP', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(44, '1000000022', 'Product Management', 'Management', 'Product, Planning', 'PRM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(45, '1000000023', 'Customer Service', 'Management', 'Support, CRM', 'CSM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(46, '1000000024', 'Video Editing', 'Creative', 'Editing, Media', 'VE', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(47, '1000000025', 'Data Visualization', 'Technical', 'Dashboards, BI', 'DV', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(48, '1000000026', 'Blockchain', 'Technical', 'Cryptography, Ledgers', 'BC', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(49, '1000000027', 'UI/UX Design', 'Creative', 'User Experience, Design', 'UIX', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(50, '1000000028', 'Operations Management', 'Management', 'Processes, Efficiency', 'OM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(51, '1000000029', 'Search Engine Optimization', 'Creative', 'SEO, Keywords', 'SEO', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(52, '1000000030', 'Big Data', 'Technical', 'Hadoop, Spark', 'BD', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(53, '1000000031', 'IT Support', 'Technical', 'Troubleshooting, Helpdesk', 'ITS', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(54, '1000000032', 'Social Media Management', 'Creative', 'Social Platforms', 'SMM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(55, '1000000033', 'Embedded Systems', 'Technical', 'IoT, Microcontrollers', 'ES', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(56, '1000000034', 'Risk Management', 'Management', 'Risk, Compliance', 'RM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(57, '1000000035', 'Game Development', 'Technical', 'Unity, Unreal Engine', 'GDV', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(58, '1000000036', 'Supply Chain Management', 'Management', 'Logistics, Inventory', 'SCM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(59, '1000000037', 'Presentation Skills', 'Management', 'Communication, Delivery', 'PS', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(60, '1000000038', 'Ethical Hacking', 'Technical', 'Penetration Testing', 'EH', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(61, '1000000039', 'Robotics', 'Technical', 'Automation, Robotics', 'RB', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(62, '1000000040', 'Change Management', 'Management', 'Adaptability, Planning', 'CM', 1, '2024-12-19 07:10:20', 'admin', '0000-00-00 00:00:00', 'admin'),
(63, '1000000041', 'Natural Language Processing', 'Technical', 'NLP, AI', 'NLP', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(64, '1000000042', 'Ethics in AI', 'Technical', 'AI, Responsibility', 'EAI', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(65, '1000000043', 'Technical Writing', 'Creative', 'Documentation, Writing', 'TW', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(66, '1000000044', 'Virtual Reality Development', 'Technical', 'VR, Simulation', 'VRD', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(67, '1000000045', 'Augmented Reality', 'Technical', 'AR, Design', 'AR', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(68, '1000000046', 'Energy Management', 'Management', 'Efficiency, Resources', 'EM', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(69, '1000000047', 'Knowledge Management', 'Management', 'Information, Sharing', 'KM', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(70, '1000000048', 'E-Commerce Management', 'Management', 'Online Sales, Platforms', 'ECM', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(71, '1000000049', 'Performance Testing', 'Technical', 'Load, Stress Testing', 'PT', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(72, '1000000050', 'Agile Methodologies', 'Management', 'Scrum, Kanban', 'AG', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(73, '1000000051', 'Systems Architecture', 'Technical', 'Design, Frameworks', 'SA', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(74, '1000000052', 'Data Governance', 'Management', 'Compliance, Security', 'DG', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(75, '1000000053', 'Customer Relationship Management', 'Management', 'CRM, Loyalty', 'CRM', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(76, '1000000054', 'Digital Transformation', 'Management', 'Innovation, Strategy', 'DT', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(77, '1000000055', 'Presentation Design', 'Creative', 'Slides, Visuals', 'PD', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(78, '1000000056', 'Embedded Programming', 'Technical', 'Firmware, Systems', 'EP', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(79, '1000000057', 'Server Management', 'Technical', 'Hosting, Maintenance', 'SMr', 1, '2025-01-07 11:40:45', 'admin', '0000-00-00 00:00:00', 'admin'),
(80, '1000000058', 'IoT Development', 'Technical', 'Internet of Things', 'IoT', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(81, '1000000059', 'Predictive Analytics', 'Technical', 'Forecasting, Trends', 'PA', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(82, '1000000060', 'Natural Resource Management', 'Management', 'Sustainability, Planning', 'NRM', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(83, '1000000061', 'Public Speaking', 'Management', 'Communication, Influence', 'PS', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(84, '1000000062', 'Game Design', 'Creative', 'Concepts, Art', 'GD', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(85, '1000000063', 'IT Strategy', 'Management', 'Planning, Roadmaps', 'ITS', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(86, '1000000064', 'Creative Problem Solving', 'Management', 'Innovation, Thinking', 'CPS', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(87, '1000000065', 'Digital Security', 'Technical', 'Encryption, Security', 'DS', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(88, '1000000066', '3D Modeling', 'Creative', 'Design, Rendering', '3DM', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(89, '1000000067', 'Network Security', 'Technical', 'Firewalls, Threats', 'NS', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(90, '1000000068', 'Workflow Automation', 'Technical', 'Efficiency, RPA', 'WA', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(91, '1000000069', 'Social Media Analytics', 'Creative', 'Metrics, Insights', 'SMA', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(92, '1000000070', 'Hardware Prototyping', 'Technical', 'Devices, Systems', 'HP', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(93, '1000000071', 'Behavioral Economics', 'Management', 'Psychology, Decisions', 'BE', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(94, '1000000072', 'Digital Art', 'Creative', 'Design, Media', 'DA', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(95, '1000000073', 'Quantum Computing', 'Technical', 'Qubits, Algorithms', 'QC', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(96, '1000000074', 'Business Ethics', 'Management', 'Integrity, Responsibility', 'BE', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(97, '1000000075', 'Multimedia Production', 'Creative', 'Editing, Media', 'MP', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(98, '1000000076', 'Robotics Programming', 'Technical', 'Automation, Movement', 'RP', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(99, '1000000077', 'Urban Planning', 'Management', 'Cities, Infrastructure', 'UP', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(100, '1000000078', 'Creative Direction', 'Creative', 'Design, Vision', 'CD', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(101, '1000000079', 'Sensor Integration', 'Technical', 'IoT, Devices', 'SI', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(102, '1000000080', 'Market Research', 'Management', 'Surveys, Analysis', 'MR', 1, '2024-12-19 07:12:59', 'admin', '0000-00-00 00:00:00', 'admin'),
(103, '1000000081', 'React.js Development', 'Frontend', 'JavaScript, UI', 'React', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(104, '1000000082', 'Angular Development', 'Frontend', 'JavaScript, UI', 'Angular', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(105, '1000000083', 'Vue.js Development', 'Frontend', 'JavaScript, UI', 'Vue', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(106, '1000000084', 'HTML5', 'Frontend', 'Markup, Web', 'HTML5', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(107, '1000000085', 'CSS3', 'Frontend', 'Styles, Design', 'CSS3', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(108, '1000000086', 'JavaScript ES6+', 'Frontend', 'Scripting, Web', 'JS', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(109, '1000000087', 'Bootstrap Framework', 'Frontend', 'CSS, Responsive', 'Bootstrap', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(110, '1000000088', 'Tailwind CSS', 'Frontend', 'CSS, Utility-first', 'Tailwind', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(111, '1000000089', 'SASS/SCSS', 'Frontend', 'CSS Preprocessing', 'SASS', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(112, '1000000090', 'Webpack', 'Frontend', 'Bundler, Optimization', 'Webpack', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(113, '1000000091', 'RESTful APIs', 'Backend', 'Endpoints, Services', 'REST', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(114, '1000000092', 'GraphQL', 'Backend', 'Query Language, APIs', 'GraphQL', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(115, '1000000093', 'Node.js', 'Backend', 'JavaScript, Server', 'Node', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(116, '1000000094', 'Express.js', 'Backend', 'Node, Framework', 'Express', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(117, '1000000095', 'Django', 'Backend', 'Python, Framework', 'Django', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(118, '1000000096', 'Flask', 'Backend', 'Python, Microframework', 'Flask', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(119, '1000000097', 'Spring Boot', 'Backend', 'Java, Framework', 'Spring', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(120, '1000000098', 'Laravel', 'Backend', 'PHP, Framework', 'Laravel', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(121, '1000000099', 'Ruby on Rails', 'Backend', 'Ruby, Framework', 'RoR', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(122, '1000000100', 'PostgreSQL', 'Backend', 'Database, SQL', 'Postgres', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(123, '1000000101', 'MySQL', 'Backend', 'Database, SQL', 'MySQL', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(124, '1000000102', 'MongoDB', 'Backend', 'Database, NoSQL', 'Mongo', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(125, '1000000103', 'Firebase', 'Backend', 'Realtime, Database', 'Firebase', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(126, '1000000104', 'Graph Databases', 'Backend', 'Neo4j, Relationships', 'GraphDB', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(127, '1000000105', 'JWT Authentication', 'Backend', 'Security, Tokens', 'JWT', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(128, '1000000106', 'OAuth 2.0', 'Backend', 'Authentication, Security', 'OAuth', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(129, '1000000107', 'WebSocket Programming', 'Backend', 'Realtime, Protocol', 'WebSocket', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(130, '1000000108', 'Serverless Architecture', 'Backend', 'AWS, Functions', 'Serverless', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(131, '1000000109', 'Progressive Web Apps', 'Frontend', 'PWA, Offline', 'PWA', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(132, '1000000110', 'Single Page Applications', 'Frontend', 'SPA, JavaScript', 'SPA', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(133, '1000000111', 'Accessibility Compliance', 'Frontend', 'WCAG, UX', 'A11Y', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(134, '1000000112', 'Responsive Web Design', 'Frontend', 'Mobile, UX', 'RWD', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(135, '1000000113', 'Cross-browser Compatibility', 'Frontend', 'Web, Testing', 'CBC', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(136, '1000000114', 'Docker for Development', 'Backend', 'Containers, CI/CD', 'Docker', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(137, '1000000115', 'Kubernetes Basics', 'Backend', 'Orchestration, Deployment', 'K8s', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(138, '1000000116', 'CI/CD Pipelines', 'Backend', 'DevOps, Automation', 'CI/CD', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(139, '1000000117', 'Nginx Configuration', 'Backend', 'Server, Proxy', 'Nginx', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(140, '1000000118', 'ElasticSearch', 'Backend', 'Search, Database', 'ES', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(141, '1000000119', 'Content Delivery Networks', 'Backend', 'CDN, Optimization', 'CDN', 1, '2024-12-19 10:22:13', 'admin', '0000-00-00 00:00:00', 'admin'),
(142, '1000000120', 'Webpack Configuration', 'Frontend', 'Optimization, Bundling', 'WP', 0, '2025-01-07 11:44:39', 'admin', '0000-00-00 00:00:00', 'admin'),
(143, '4680027727', 'html', ' language', 'markup language', 'html', 0, '2025-01-07 11:40:16', '', '0000-00-00 00:00:00', ''),
(144, '9580365957', 'html', ' development', 'markup language', 'htm', 0, '2025-01-07 10:12:56', '', '0000-00-00 00:00:00', ''),
(145, '9320405848', 'html', ' development', 'markup language', 'htm', 0, '2025-01-07 10:12:47', '', '0000-00-00 00:00:00', ''),
(146, '4082294736', 'css', ' frontend', 'language', 'css', 0, '2025-01-07 09:16:32', '', '0000-00-00 00:00:00', ''),
(147, '6694578189', 'html', ' language', 'language', 'html..', 0, '2025-01-07 09:15:44', '', '0000-00-00 00:00:00', ''),
(148, '3452262663', 'html', '  language', 'markup language', 'htm', 0, '2025-01-07 09:11:12', '', '0000-00-00 00:00:00', ''),
(149, '2130762286', 'hypertext markup language', ' frontend', 'taghtml', 'HTML', 0, '2025-01-07 11:41:11', '', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `srno` int(11) NOT NULL,
  `id` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `designation` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `department` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `sequence` int(10) NOT NULL,
  `isactive` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `team`
--

INSERT INTO `team` (`srno`, `id`, `name`, `designation`, `department`, `image`, `description`, `sequence`, `isactive`) VALUES
(64, '2147483647', 'Kirti Sahu', 'Hr', 'hr', NULL, 'good communication skills', 0, 0),
(65, '2147483647', 'Kirti Sahu', 'Hr', 'hr', NULL, 'good communication skills', 0, 0),
(66, '2147483647', 'Kirti Sahu', 'Hr', 'hr', NULL, 'good communication skills', 0, 0),
(67, '2147483647', 'Kirti Sahu', 'Hr', 'hr', NULL, 'good communication skills', 0, 0),
(68, '2147483647', 'undefined', ' Hr', 'hr', 'undefined', 'good communication skills', 0, 0),
(69, '54556888', 'undefined', ' Hr', 'hr', 'undefined', 'good communication skills', 0, 1),
(70, '2147483647', 'undefined', ' Hr', 'hr', 'undefined', 'good communication skills', 0, 0),
(71, '2147483647', 'madhu Sahu', ' Hr', 'hr', 'undefined', 'good communication skills', 0, 0),
(72, '9660901647', 'Aditya Patil', 'Intern', 'Developer', 'uploads/team/ourteam-1736531830486.jpg', 'React Developer', 0, 0),
(73, '8434609529', 'Aditya Patil', 'Intern', 'Developer', 'uploads/team/ourteam-1736531919284.jpg', 'React Developer', 0, 0),
(74, '8026631985', 'Aditya Patil', 'Intern', 'Developer', 'uploads/team/ourteam-1736532114304.jpg', 'React Developer', 0, 0),
(75, '2605437318', 'AP', 'test', 'test', 'uploads/team/ourteam-1736576628075.jpg', 'testttt', 0, 0),
(76, '1109277811', 'testtt', 'testtt', 'test', 'uploads/team/ourteam-1736577790661.jpg', 'testtt', 0, 0),
(77, '7189055982', 'test', 'test', 'test', 'uploads/team/ourteam-1736577817218.jpg', 'testt', 4, 0),
(78, '5861822601', 'abc', 'abc', 'abc', 'uploads/team/ourteam-1736577837308.jpg', 'abc', 0, 0),
(79, '5425954925', 'abc', 'abc', 'bac', 'uploads/team/ourteam-1736578744408.jpg', 'abc', 1, 1),
(80, '6899958001', 'xyz', 'xyz', 'xyz', 'uploads/team/ourteam-1736578960471.jpg', 'xyz', 2, 1),
(81, '441093898', 'Aditya Patil', 'Intern', 'Developer', 'uploads/team/ourteam-1736579009366.jpg', 'React Dev', 3, 1),
(82, '8179676204', 'a', 'a', 'a', 'uploads/team/ourteam-1736752594556.jpg', 'a', 1, 0),
(83, '60650357', 'b', 'b', 'b', 'uploads/team/ourteam-1736752677791.jpg', 'b', 2, 0),
(84, '1287814512', 'a', 'a', 'a', 'uploads/team/ourteam-1736768079209.jpg', 'a', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `srno` int(10) NOT NULL,
  `userid` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `username` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `name` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `mobile` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `password` varchar(25) COLLATE utf8_unicode_ci DEFAULT NULL,
  `usertype` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `isactive` int(10) NOT NULL DEFAULT '0',
  `company_id` varchar(15) COLLATE utf8_unicode_ci DEFAULT NULL,
  `profile_url` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`srno`, `userid`, `username`, `name`, `email`, `mobile`, `password`, `usertype`, `isactive`, `company_id`, `profile_url`) VALUES
(1, '4530051005', 'candidate', 'candidate', 'candidate@gmail.com', '9876543210', '123456', 'candidate', 1, NULL, '/uploads/profilePicture-1736832210831.jpg'),
(2, '8573129664', 'employer', 'employer', 'employer@gmail.com', '8269326231', '123456', 'employer', 1, 'emploshz9dr', '/uploads/profilePicture-1736830051390.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `candidate_details`
--
ALTER TABLE `candidate_details`
  ADD PRIMARY KEY (`emp_det_srno`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`srno`),
  ADD UNIQUE KEY `city_id` (`city_id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`company_id`);

--
-- Indexes for table `company_details`
--
ALTER TABLE `company_details`
  ADD PRIMARY KEY (`cmp_det_srno`),
  ADD UNIQUE KEY `company_id` (`company_id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`srno`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `Department`
--
ALTER TABLE `Department`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_name` (`department_name`);

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`fId`);

--
-- Indexes for table `hr_details`
--
ALTER TABLE `hr_details`
  ADD PRIMARY KEY (`hr_det_srno`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`jobs_srno`);

--
-- Indexes for table `job_application`
--
ALTER TABLE `job_application`
  ADD PRIMARY KEY (`application_no`);

--
-- Indexes for table `job_details`
--
ALTER TABLE `job_details`
  ADD PRIMARY KEY (`job_id`),
  ADD UNIQUE KEY `job_id_UNIQUE` (`job_id`);

--
-- Indexes for table `job_wishlist`
--
ALTER TABLE `job_wishlist`
  ADD PRIMARY KEY (`job_wish_srno`);

--
-- Indexes for table `notice`
--
ALTER TABLE `notice`
  ADD PRIMARY KEY (`notice_id`);

--
-- Indexes for table `resume`
--
ALTER TABLE `resume`
  ADD PRIMARY KEY (`resume_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`srno`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`srno`),
  ADD UNIQUE KEY `skill_id` (`skill_id`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`srno`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userid`),
  ADD UNIQUE KEY `srno` (`srno`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `candidate_details`
--
ALTER TABLE `candidate_details`
  MODIFY `emp_det_srno` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `srno` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `company_details`
--
ALTER TABLE `company_details`
  MODIFY `cmp_det_srno` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `srno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `fId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `hr_details`
--
ALTER TABLE `hr_details`
  MODIFY `hr_det_srno` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `jobs_srno` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `job_application`
--
ALTER TABLE `job_application`
  MODIFY `application_no` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `job_wishlist`
--
ALTER TABLE `job_wishlist`
  MODIFY `job_wish_srno` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notice`
--
ALTER TABLE `notice`
  MODIFY `notice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `resume`
--
ALTER TABLE `resume`
  MODIFY `resume_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `srno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `srno` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `srno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `srno` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
