-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 28, 2024 at 08:58 AM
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
-- Database: `sareeshoping`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointment_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time(6) DEFAULT NULL,
  `appointment_status` varchar(200) NOT NULL,
  `no_of_people` int(11) NOT NULL,
  `customer_phnumber` int(11) NOT NULL,
  `customer_id_id` int(11) NOT NULL,
  `customer_addresh` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`appointment_id`, `appointment_date`, `appointment_time`, `appointment_status`, `no_of_people`, `customer_phnumber`, `customer_id_id`, `customer_addresh`) VALUES
(4, '2024-01-31', '17:46:00.000000', '0', 3, 123, 2, 'asdw'),
(5, '2024-01-30', '17:15:00.000000', '0', 2, 12, 2, 'wasd'),
(6, '2024-02-05', '18:50:00.000000', '0', 2, 12456, 6, 'wasd'),
(7, '2024-03-15', '15:35:00.000000', '0', 5, 85236, 2, 'asdw');

-- --------------------------------------------------------

--
-- Table structure for table `area`
--

CREATE TABLE `area` (
  `area_id` int(11) NOT NULL,
  `area_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `area`
--

INSERT INTO `area` (`area_id`, `area_name`) VALUES
(1, 'Newvadaj'),
(2, 'Naranpura'),
(3, 'Ranip');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add area', 7, 'add_area'),
(26, 'Can change area', 7, 'change_area'),
(27, 'Can delete area', 7, 'delete_area'),
(28, 'Can view area', 7, 'view_area'),
(29, 'Can add category', 8, 'add_category'),
(30, 'Can change category', 8, 'change_category'),
(31, 'Can delete category', 8, 'delete_category'),
(32, 'Can view category', 8, 'view_category'),
(33, 'Can add customer', 9, 'add_customer'),
(34, 'Can change customer', 9, 'change_customer'),
(35, 'Can delete customer', 9, 'delete_customer'),
(36, 'Can view customer', 9, 'view_customer'),
(37, 'Can add appointment', 10, 'add_appointment'),
(38, 'Can change appointment', 10, 'change_appointment'),
(39, 'Can delete appointment', 10, 'delete_appointment'),
(40, 'Can view appointment', 10, 'view_appointment'),
(41, 'Can add order', 11, 'add_order'),
(42, 'Can change order', 11, 'change_order'),
(43, 'Can delete order', 11, 'delete_order'),
(44, 'Can view order', 11, 'view_order'),
(45, 'Can add product', 12, 'add_product'),
(46, 'Can change product', 12, 'change_product'),
(47, 'Can delete product', 12, 'delete_product'),
(48, 'Can view product', 12, 'view_product'),
(49, 'Can add order_items', 13, 'add_order_items'),
(50, 'Can change order_items', 13, 'change_order_items'),
(51, 'Can delete order_items', 13, 'delete_order_items'),
(52, 'Can view order_items', 13, 'view_order_items'),
(53, 'Can add feedback', 14, 'add_feedback'),
(54, 'Can change feedback', 14, 'change_feedback'),
(55, 'Can delete feedback', 14, 'delete_feedback'),
(56, 'Can view feedback', 14, 'view_feedback'),
(57, 'Can add product_image', 15, 'add_product_image'),
(58, 'Can change product_image', 15, 'change_product_image'),
(59, 'Can delete product_image', 15, 'delete_product_image'),
(60, 'Can view product_image', 15, 'view_product_image'),
(61, 'Can add wishlist', 16, 'add_wishlist'),
(62, 'Can change wishlist', 16, 'change_wishlist'),
(63, 'Can delete wishlist', 16, 'delete_wishlist'),
(64, 'Can view wishlist', 16, 'view_wishlist'),
(65, 'Can add contactus', 17, 'add_contactus'),
(66, 'Can change contactus', 17, 'change_contactus'),
(67, 'Can delete contactus', 17, 'delete_contactus'),
(68, 'Can view contactus', 17, 'view_contactus'),
(69, 'Can add cart table', 18, 'add_carttable'),
(70, 'Can change cart table', 18, 'change_carttable'),
(71, 'Can delete cart table', 18, 'delete_carttable'),
(72, 'Can view cart table', 18, 'view_carttable'),
(73, 'Can add products', 19, 'add_products'),
(74, 'Can change products', 19, 'change_products'),
(75, 'Can delete products', 19, 'delete_products'),
(76, 'Can view products', 19, 'view_products');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carttable`
--

CREATE TABLE `carttable` (
  `cart_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `date` date NOT NULL,
  `Total` int(11) NOT NULL,
  `customer_id_id` int(11) NOT NULL,
  `product_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carttable`
--

INSERT INTO `carttable` (`cart_id`, `quantity`, `date`, `Total`, `customer_id_id`, `product_id_id`) VALUES
(40, 1, '2024-03-28', 18500, 6, 7),
(41, 1, '2024-03-28', 23500, 2, 10);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(200) NOT NULL,
  `description` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`, `description`) VALUES
(1, 'Bandhej', '...'),
(2, 'Banarasi Saree', '...'),
(3, 'Paithani Saree', 'asw'),
(5, 'Kanjeevaram Saree', 'wqe');

-- --------------------------------------------------------

--
-- Table structure for table `contactus`
--

CREATE TABLE `contactus` (
  `contact_id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(254) NOT NULL,
  `Message` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contactus`
--

INSERT INTO `contactus` (`contact_id`, `Name`, `Email`, `Message`) VALUES
(1, 'chamankaka', 'chaman123@gmail.com', 'wasd'),
(2, 'chamankaka', 'chaman123@gmail.com', 'wasd'),
(3, 'zenil', 'asas@gmail.com', 'wasdwasd');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `password` varchar(50) NOT NULL,
  `Address` varchar(500) NOT NULL,
  `is_admin` varchar(100) NOT NULL,
  `area_id_id` int(11) NOT NULL,
  `phone_number` varchar(11) NOT NULL,
  `otp` varchar(10) DEFAULT NULL,
  `otp_used` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `first_name`, `last_name`, `email`, `password`, `Address`, `is_admin`, `area_id_id`, `phone_number`, `otp`, `otp_used`) VALUES
(1, 'zenil', 'shah', 'zenil20300@gmail.com', '1111', 'a', '0', 1, '12', '83138', 0),
(2, 'harshil1235', 'patel1235', 'harshilp316@gmail.com', '0258', 'a', '1', 1, '9852601850', '88748', 0),
(6, 'priyanka', 'shah', 'p123@gmail.com', '789', 'wasd', '1', 1, '123', '0', 0),
(7, 'Ram', 'asdw', 'ram123@gmail.com', '01234', 'wasdwsadwdasdwsadadwsdwdas', '1', 1, '8523686951', '0', 0);

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(10, 'SriSAICreation_admin', 'appointment'),
(7, 'SriSAICreation_admin', 'area'),
(18, 'SriSAICreation_admin', 'carttable'),
(8, 'SriSAICreation_admin', 'category'),
(17, 'SriSAICreation_admin', 'contactus'),
(9, 'SriSAICreation_admin', 'customer'),
(14, 'SriSAICreation_admin', 'feedback'),
(11, 'SriSAICreation_admin', 'order'),
(13, 'SriSAICreation_admin', 'order_items'),
(12, 'SriSAICreation_admin', 'product'),
(19, 'SriSAICreation_admin', 'products'),
(15, 'SriSAICreation_admin', 'product_image'),
(16, 'SriSAICreation_admin', 'wishlist');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'SriSAICreation_admin', '0001_initial', '2024-01-29 09:40:41.158031'),
(2, 'SriSAICreation_admin', '0002_rename_inamge_path_product_image_image_path', '2024-01-29 09:40:41.164989'),
(3, 'SriSAICreation_admin', '0003_customer_phone_number_and_more', '2024-01-29 09:40:41.242073'),
(4, 'SriSAICreation_admin', '0004_customer_otp_customer_otp_used', '2024-01-29 09:40:41.259773'),
(5, 'SriSAICreation_admin', '0005_appointment_customer_addresh', '2024-01-29 09:40:41.273741'),
(6, 'SriSAICreation_admin', '0006_remove_appointment_customer_name', '2024-01-29 09:40:41.273741'),
(7, 'contenttypes', '0001_initial', '2024-01-29 09:40:41.321344'),
(8, 'auth', '0001_initial', '2024-01-29 09:40:41.881487'),
(9, 'admin', '0001_initial', '2024-01-29 09:40:42.013299'),
(10, 'admin', '0002_logentry_remove_auto_add', '2024-01-29 09:40:42.017418'),
(11, 'admin', '0003_logentry_add_action_flag_choices', '2024-01-29 09:40:42.023832'),
(12, 'contenttypes', '0002_remove_content_type_name', '2024-01-29 09:40:42.074664'),
(13, 'auth', '0002_alter_permission_name_max_length', '2024-01-29 09:40:42.125321'),
(14, 'auth', '0003_alter_user_email_max_length', '2024-01-29 09:40:42.131301'),
(15, 'auth', '0004_alter_user_username_opts', '2024-01-29 09:40:42.131301'),
(16, 'auth', '0005_alter_user_last_login_null', '2024-01-29 09:40:42.191832'),
(17, 'auth', '0006_require_contenttypes_0002', '2024-01-29 09:40:42.193580'),
(18, 'auth', '0007_alter_validators_add_error_messages', '2024-01-29 09:40:42.200248'),
(19, 'auth', '0008_alter_user_username_max_length', '2024-01-29 09:40:42.212856'),
(20, 'auth', '0009_alter_user_last_name_max_length', '2024-01-29 09:40:42.225228'),
(21, 'auth', '0010_alter_group_name_max_length', '2024-01-29 09:40:42.240874'),
(22, 'auth', '0011_update_proxy_permissions', '2024-01-29 09:40:42.249845'),
(23, 'auth', '0012_alter_user_first_name_max_length', '2024-01-29 09:40:42.256582'),
(24, 'sessions', '0001_initial', '2024-01-29 09:40:42.294060'),
(25, 'SriSAICreation_admin', '0007_wishlist', '2024-01-29 15:54:03.802807'),
(26, 'SriSAICreation_admin', '0008_delete_wishlist', '2024-01-29 16:10:43.994613'),
(27, 'SriSAICreation_admin', '0009_wishlist', '2024-01-30 09:08:30.987943'),
(28, 'SriSAICreation_admin', '0010_contactus', '2024-02-01 08:24:18.882492'),
(29, 'SriSAICreation_admin', '0011_remove_customer_is_employee', '2024-02-06 10:53:48.716091'),
(30, 'SriSAICreation_admin', '0012_carttable', '2024-02-07 10:11:47.958562'),
(31, 'SriSAICreation_admin', '0002_alter_product_image_image_path', '2024-03-07 09:02:49.850650');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('0r2bxk7t6mdtzx3fd57ffk8vtv38q13b', '.eJyrVnIuLS7Jz00tis9MUbIy00HwXXMTM3OUrJQKDI2MHdJBHL3k_FwloIqczNS8kviCxOJioLS5hSVQLCAjPy813q80Nym1CCgI1KJUCwCeAB3A:1rk3Qu:rQ6MIFN7D90xCw6W0cMw4uEnkoDl6C8V-i8ikLEfWZE', '2024-03-26 14:48:48.970865'),
('12nj1a8na5h2axt79phk2lnyu0o4e8xw', '.eJyrVgrIyM9LjfcrzU1KLVKyUjI0MlbSUXIuLS7Jz00tis9MUbIyQ-K75iZm5gCVFQDVOaSDOHrJ-bkgHTmZqXkl8QWJxcVAaXMLS6VaAHjzHcA:1rXfbO:kzL65MWaRQVQyCo7FhJEJONaE6XS4-VJ9nNjbvHKhlM', '2024-02-21 10:56:26.383348'),
('17vd5so7s5rusbjvwnrt5m7fpum61oov', '.eJyrVnIuLS7Jz00tis9MUbIy0kHwXXMTM3OUrJQyEouKMzJzDI2MHdJBQnrJ-blKQHU5mal5JfEFicXFQEUmpmZKtQATcxno:1rUm32:Wf_7YWWMIkxX8a9lcCvp8rP09q9u8XLd1laQB25jZhw', '2024-02-13 11:13:00.284074'),
('19mnw6s830ropj3ajkxmdsica9kst74l', '.eJyrVnIuLS7Jz00tis9MUbIy00HwXXMTM3OUrJQKDI2MHdJBHL3k_FwloIqczNS8kviCxOJioLS5hSVQLCAjPy813q80Nym1CCgI1KJUCwCeAB3A:1rVrdF:0xvGuPBxZeSIrvejQgZHcU2370EhGKNLLzUBV0WBzOI', '2024-02-16 11:22:53.815787'),
('1xv6q4vig2blr1yfkesumkzpj9j9guom', '.eJyrVnIuLS7Jz00tis9MUbIy00HwXXMTM3OUrJQKDI2MHdJBHL3k_FwloIqczNS8kviCxOJioLS5hSVQLCAjPy813q80Nym1CCgI1KJUCwCeAB3A:1rjxSq:S2Q9XNO3MHs8YRJbdB1FjzBxx4KU_pXVf_YGZgN2GRU', '2024-03-26 08:26:24.582679'),
('31l3792y3z5p3ywc6emmltmw1f5ki3iq', '.eJyrVnIuLS7Jz00tis9MUbIy0kHwXXMTM3OUrJQyEouKMzJzCowNzRzSQWJ6yfm5SkCFOZmpeSXxBYnFxUBVBkamFkDBgIz8vNR4v9LcpNQioKihkbGJqZm5haVSLQCJiyIZ:1rkJKI:MQQR35HTIsin8HU8G64Or82q0zaolbRKnNslYiTjjKc', '2024-03-27 07:47:02.509477'),
('43sxuhmailr499auypyohugpdeo5ksh8', '.eJyrVnIuLS7Jz00tis9MUbIy0kHwXXMTM3OUrJQyEouKMzJzDI2MHdJBQnrJ-blKQHU5mal5JfEFicXFQEUmpmZAsYCM_LzUeL_S3KTUIqAgUItSLQB6ZiAu:1rXJ6L:FCjobMgQUR7zXAOabxGFIcD5-eH-oHQX0xH0RtNr7EE', '2024-02-20 10:54:53.975165'),
('4ux0kxb62bztg1r29yahwebi7m8q7m8n', '.eJxlj8EKwjAMhl9Fci7DbehmT-LwKgMfYMRZtsra1bY7yNi7mwpqYTkE_vz5v5AZ6n7UorlM6iYscEizHBi0aD3wGbLQ5B14xuA5ofbSv4CnDIyVrfisb6kooVEFXaP0PWq5uaIVguZSYbc2kofpYGFQfPlFzM8jfrmL8SfUaNGt8T_D_fHErybnRyVsE27sI31WKAfKGfr32AWRtKMiYDVIoX1j0Dmyi_IAyxsqE1tB:1rZTnp:pj5nKO0bhuT4h7_2GaLly40S6pRxdl81Qxt8TGsTkTQ', '2024-02-26 10:44:45.370843'),
('54rafx5i8p6qkhleu44qcmookd3grxlv', '.eJyrVnIuLS7Jz00tis9MUbIy0kHwXXMTM3OUrJQyEouKMzJzDI2MHdJBQnrJ-blKQHU5mal5JfEFicXFQEUmpmZAsYCM_LzUeL_S3KTUIqAgUAtQ3NzCUqkWAD7EIXU:1revJr:7byFaEAnUMj5EPJ_GhpX8Kclt3UNCcXCiO5Tz-NCITE', '2024-03-12 11:08:19.657069'),
('63pundpgotjxd7yopz1snrc3scloswlf', '.eJyrVnJMyc3Mi89MUbIy1IFyXHMTM3OUrJSqUvMyc4wMjA0MHNJBQnrJ-blKMEUFicXFQDWGQAAUcy4tLsnPTS0CG2SExIeZlZFYVJyRmVNgbGiGYphzTmZqXgnMNAMjUwugYEBGfl5qvF9pblJqEcgOI2MTUzNzC0ulWgCZVjem:1rjcOx:8vaXTVjvzUB_VVDWZv0lXTrPCRxXh54jMgx1l1Em4H0', '2024-03-25 09:56:59.577613'),
('6snj30kufrmw9wwf3zm8n95fpi92gef9', '.eJyrVnIuLS7Jz00tis9MUbIy0kHwXXMTM3OUrJQyEouKMzJzCowNzRzSQWJ6yfm5SkCFOZmpeSXxBYnFxUBVBkamFkDBgIz8vNR4v9LcpNQioKilhamRmYGhhamBUi0Aq-MiSA:1rpkcY:Jx6fopxcsZlazSfr2GcdDPJy6BtvI7Zqcjxyu-HyCiw', '2024-04-11 07:56:22.596185'),
('70ogzdhuj3nuwylj3shack84n7kjraxa', '.eJyrVnIuLS7Jz00tis9MUbIy0kHwXXMTM3OUrJQyEouKMzJzDI2MHdJBQnrJ-blKQHU5mal5JfEFicXFQEUmpmZKtQATcxno:1rVbUd:TlLoQ5J7hUCrqmTELhaEAsqE65cvgkuY_DRAYY2d81A', '2024-02-15 18:08:55.790663'),
('7ti8igc5a8ymj6lfybjwtlb5tmoyd9up', '.eJyrVnJMyc3Mi89MUbIy1IFyXHMTM3OUrJSqUvMyc4wMjA0MHNJBQnrJ-blKMEUFicXFQDWGQKBUCwA5PBZa:1rnvva:i9NKsdxCQWPrLyKpU67G2tOjbSj-3_CAKiwVhVwxujg', '2024-04-06 07:36:30.304808'),
('87dlupojmmt0d99ksvmlda9qpwfm96j7', '.eJxljt0KwjAMhV9Fcj1G24E_vVKGtzLwAUbcyoysXe26Cx17d9vpQPFcBM5J8iUjVOg8yBFELFSDFAncBzSe_AMkT8A6qhRI4IIFQQIGdfQFkr-iodUZnVIhJ43NfyO92QamKYF86H2nlSvjkfWXP2qkNuxZLrJ9E01adToA85aU8aXFvg_tzXYXsuLaGVWeBn1Rbn4qC-Gh1mRmLl_MAn0qQ61gGWM_6PfQh8yDYHoBvjNTpw:1rjxxC:ppm-IbsQiwTXihcWg36LkfrsZQbMKKC56kr2UWU2ngI', '2024-03-26 08:57:46.489942'),
('8gjwdvw3duvytrbhte1pm9li26x3zsy7', '.eJyrVnIuLS7Jz00tis9MUbIy00HwXXMTM3OUrJQKDI2MHdJBHL3k_FwloIqczNS8kviCxOJioLS5hSVQLCAjPy813q80Nym1CCgI1AIUdEzJzcwDm2sI48AMrUrNy8wxMjA2MEAxGqIIarIhECjVAgDBWTNN:1rjzkW:U5B9aKSnwYYFDgNWrTWegXLW_XQBQCivom8dLvx9t1g', '2024-03-26 10:52:48.450857'),
('8ytc1wgn5g5sibmnfvc2qt63ppc4s7xb', '.eJyrVipJzU3MzFGyUqpKzcvMMTIwNjBwSAcJ6SXn5yrpKDmm5GbmxWemKFkZwjiuxOgoSCwuBqoxBAKgmHNpcUl-bmoR2CAjJD7MrIzEouKMzJwCY0MzFMOcczJT80pgphkYmVoABQMy8vNS4_1Kc5NSi4CilhamRmYGhhamBkq1AJOOQg0:1rpk2v:euW4XvNvwFBXb_eHnBPs-PjlYJAqxe9VQJYN82EU-No', '2024-04-11 07:19:33.027045'),
('b49jpwpov4xyhrs3lk927gcgmou66h7i', '.eJxNjEEKgzAQRe_y10G0LdZmVRC3pTeQMYYYMTGNcVHEu3ey6ywG3vsz_4CimCAPNHnZEbIR-Ozkk01fyJtAiFZpSNQlDwQ8uYwD-XHSMwvryGRTVsUcDM5ToN23tDod-1xY_3HnyC58G6rL9WkyFGp1XNIuVvvUB9o2ju_Ng917Wr3uX7sbdGTJLzh_0Bo2rQ:1rZpHI:tkI6Ntktx78ZvCTH8aWPys8AHbXMsCl0VAL9P4OTpmU', '2024-02-27 09:40:36.514739'),
('c0xzsotb7lg7cm09wqqshrghps6p8oa9', 'eyJQaG9uZV9OdW1iZXIiOiIxMjMifQ:1rZSlL:FLef27oWgzkg1tM133v56aXbDE9J2z2FIosIUpK46mc', '2024-02-26 09:38:07.160085'),
('e8qnqc1onrveujxinemrwwdylhrvd0kc', '.eJxljc0KwjAQhF9F5hyKrT-HnATxWgo-QFnr0qw0aU3Sg5S-u4mIF_ewMLPfzC7oyEfoBVVecoeuFJ4zuSjxBV0qTF46hkZZbdNAwZHNuiGJhpxsruSZky-W-v9D8Zh6rKtCY0bHbT3bG_tP3S5lznOIo2Xffj__9MWSDAkz5IORIdGnPltFN9qcG4RdbCcKIUH7wxHrGy3ZQIg:1rZqLO:zVMsBSXML8_NJrhrp3yts9PzIDFJ_eYFHmiEr2oQr4g', '2024-02-27 10:48:54.938988'),
('f77ng9wb6r8ab5xen31g5jdjva6zfqlv', '.eJxljc0KwjAQhF9F5hyKrT-HnATxWgo-QFnr0qw0aU3Sg5S-u4mIF_ewMLPfzC7oyEfoBVVecoeuFJ4zuSjxBV0qTF46hkZZbdNAwZHNuiGJhpxsruSZky-W-v9D8Zh6rKtCY0bHbT3bG_tP3S5lznOIo2Xffj__9MWSDAkz5IORIdGnPltFN9qcG4RdbCcKIUH7wxHrGy3ZQIg:1rZvOW:RZ_PpbByNTM474MuNe62Q-y5xK3qyRnu8Ajx_psDxIY', '2024-02-27 16:12:28.728408'),
('gp368asxmyvt2expw57p36xfkxffvs07', '.eJyrVnIuLS7Jz00tis9MUbIy00HwXXMTM3OUrJQKDI2MHdJBHL3k_FwloIqczNS8kviCxOJioLS5hSVQLCAjPy813q80Nym1CCgI1KJUCwCeAB3A:1ri9qJ:RrAR10oHkxbUTGIwAX5tz_EgGkGAwM_yBViT8vENtSc', '2024-03-21 09:15:11.749364'),
('nj5e4suarhczwy7haz7u27tli0ppncnh', '.eJxNjEEKgzAQRe8y6yAaq02zKki3pTeQUYMZMTEmcVHEuzfZdRYD__H_O-GjN6v692EG5UFCxetb097FAxiM6CPIE0R-NIEUDPYDbaT4BckZOE-jSqO2TJcGFk2OA9pJqyUBMjhnUlbF4ma4LgbdEeJmlO-zkP_ll0FaU1ejD5pWV1ftc86sGDeTXN1KysbeYQjZyBsB1w-ORTsE:1rfJIr:qvk9TkLnNramgr3u07FMRaFS5DXUol8j3rHBCRFeTgE', '2024-03-13 12:44:53.554766'),
('nyhefoaxtf6duzrlq8h04wqbo4bvk3ci', '.eJx9j8EKwjAQRH9F9hxKEkFKT3rwLvgBsrah3dKsaRoPWvrvJpZiRXAPCzO782BGCMYidVDA0zB1Wm6l3NfJysqbBQEl-gDFCDotqqDQAvo7cqDweAvnqTQxr7SMExOMNukTUmiQaXNGb0z0yWL9e8haV8MkIF_4-ZqvPvzdN_6KXDWmXXGlmlkRdqgs8SXR1CKO_2vOTw6HIVWJA9MLW_hWtw:1rkJH0:opcoBPQ7Bnq4JcBjQ6bdCDaaQH8AR95J57tdi4OYNnY', '2024-03-27 07:43:38.853540'),
('o685p4k32u4o9bht16z7qq84jqs92aod', '.eJxVjs0KwjAQhF9F9hxKf-yPOYnFqwg-QFlraLc0adykByl9d5ObXhbmm52d3aBH9iA3qOOgF8hawHtF48l_QGYCLFOvQELWlGkKAgzqKC9okNHR4YGsVOCkcfgzXDSSyQ6w7wLa1flFK-5iR_6jrxppDrkR2Y002yKrzkNkSb_ocLedSRnfWXQubKV52QR4Hxejutuqn4rjb3lxLKu6OcH-BVTwQl4:1rjctW:Wp-ykYbvCLtfR5dybl9JtHbiSST3w3IIlRCbSfkntGc', '2024-03-25 10:28:34.282462'),
('pq0g0jonia1zu37lkfrjrkpckodukiyx', '.eJxljsEKwjAMhl9Fci5j69ycPQnDqwx8gBFnWSNtV9vuIGPvbifixRx--L8kf7LAgD6CWIBvQncQnMFzRhspvkAUDJynQYKAguepgIFFs_kOKSq0tLuilzJxMjj-N7KHG2FdGbRziJORvv8e-fmzQdJpT6EPirQri_o0biwbJpNyW03Sxt5hCGkq51WTYKcmK_vLbG7Sf54r91V9aI6wvgFyTEJz:1rjcih:w2stSe5jG5pdF-KrGjvJAzGIkJUTFSpgz6L_iwdMm0Y', '2024-03-25 10:17:23.657977'),
('r0i9vw0gepnvgts6utwabbcdnpd11pug', 'eyJjYXJ0Ijp7fX0:1rjcrd:E1c9Q0cNh1C52M1gdhrbcFvqa51wFZzHoYGaSIkA1Ok', '2024-03-25 10:26:37.697855'),
('ydj1is26mf2ghaymuy3t3hsq0soetupq', '.eJyrVgrIyM9LjfcrzU1KLVKyUjI0MlbSUXIuLS7Jz00tis9MUbIyQ-K75iZm5gCVFQDVOaSDOHrJ-bkgHTmZqXkl8QWJxcVAaXMLS6VaAHjzHcA:1rVr8d:BMvr-PwSkH2hjs72ThrCIn9SquAakajiB7DA5m9kcCw', '2024-02-16 10:51:15.175054');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `feedback_id` int(11) NOT NULL,
  `description` varchar(400) NOT NULL,
  `feedback_date` date NOT NULL,
  `rating` varchar(200) NOT NULL,
  `customer_id_id` int(11) NOT NULL,
  `product_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`feedback_id`, `description`, `feedback_date`, `rating`, `customer_id_id`, `product_id_id`) VALUES
(1, 'asasas', '2024-02-06', '2', 6, 8),
(2, 'niceeeeeeeeee', '2024-02-07', '5', 6, 7),
(3, 'wasdwasd', '2024-02-07', '5', 6, 2),
(6, 'wasdwasd', '2024-02-13', '5', 2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `order`
--

CREATE TABLE `order` (
  `order_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `order_amount` int(11) NOT NULL,
  `order_status` varchar(100) NOT NULL,
  `payment_status` varchar(100) NOT NULL,
  `delivery_status` varchar(100) NOT NULL,
  `customer_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order`
--

INSERT INTO `order` (`order_id`, `order_date`, `order_amount`, `order_status`, `payment_status`, `delivery_status`, `customer_id_id`) VALUES
(5, '2024-01-10', 25000, '1', '1', '0', 6),
(456322, '2024-02-21', 50000, '1', '0', '1', 2),
(456323, '2024-02-29', 20000, '2', '2', '0', 1),
(456324, '2024-03-06', 120000, '2', '0', '0', 7),
(456331, '2024-03-15', 120500, '1', '1', '0', 2),
(456335, '2024-03-15', 60500, '0', '1', '0', 2);

-- --------------------------------------------------------

--
-- Table structure for table `order_iteams`
--

CREATE TABLE `order_iteams` (
  `order_items_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_price` int(11) NOT NULL,
  `order_id_id` int(11) NOT NULL,
  `product_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_iteams`
--

INSERT INTO `order_iteams` (`order_items_id`, `quantity`, `total_price`, `order_id_id`, `product_id_id`) VALUES
(1, 1, 10245, 5, 2),
(2, 2, 150000, 5, 2),
(3, 1, 2030145, 456322, 2),
(11, 1, 120000, 456331, 2),
(14, 1, 60000, 456335, 8);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `description` varchar(400) NOT NULL,
  `price` int(11) NOT NULL,
  `material` varchar(500) NOT NULL,
  `quantity` int(11) NOT NULL,
  `image` varchar(5000) NOT NULL,
  `category_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `description`, `price`, `material`, `quantity`, `image`, `category_id_id`) VALUES
(2, 'Paithani Saree', 'asa', 120000, 'silk', 3, '05.jpg', 3),
(7, 'Banarasi Saree', 'mnb', 18500, 'silk', 100, 'Banarasi saree.jpg', 2),
(8, 'bandhej', 'asa', 60000, 'silk', 1, '01.jpg', 1),
(10, 'Silk k.g', '....', 23500, 'silk', 10, '06.jpg', 5);

-- --------------------------------------------------------

--
-- Table structure for table `product_image`
--

CREATE TABLE `product_image` (
  `image_id` int(11) NOT NULL,
  `image_path` varchar(5000) NOT NULL,
  `product_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_image`
--

INSERT INTO `product_image` (`image_id`, `image_path`, `product_id_id`) VALUES
(2, '05.jpg', 2),
(7, 'Chanderi Sare.png', 7),
(13, '01.jpg', 8),
(16, '06.jpg', 7),
(17, '02.jpg', 8);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `wishlist_id` int(11) NOT NULL,
  `wishlist_date` date NOT NULL,
  `customer_id_id` int(11) NOT NULL,
  `product_id_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`wishlist_id`, `wishlist_date`, `customer_id_id`, `product_id_id`) VALUES
(15, '2024-03-01', 7, 7);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `Appointment_customer_id_id_a8583b98_fk_Customer_customer_id` (`customer_id_id`);

--
-- Indexes for table `area`
--
ALTER TABLE `area`
  ADD PRIMARY KEY (`area_id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `carttable`
--
ALTER TABLE `carttable`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `CartTable_customer_id_id_15acd681_fk_Customer_customer_id` (`customer_id_id`),
  ADD KEY `CartTable_product_id_id_e7331da7_fk_Product_product_id` (`product_id_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `contactus`
--
ALTER TABLE `contactus`
  ADD PRIMARY KEY (`contact_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `Customer_area_id_id_1db23c88_fk_Area_area_id` (`area_id_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `Feedback_customer_id_id_262d3b8d_fk_Customer_customer_id` (`customer_id_id`),
  ADD KEY `Feedback_product_id_id_e2d3e440_fk_Product_product_id` (`product_id_id`);

--
-- Indexes for table `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `Order_customer_id_id_c199af47_fk_Customer_customer_id` (`customer_id_id`);

--
-- Indexes for table `order_iteams`
--
ALTER TABLE `order_iteams`
  ADD PRIMARY KEY (`order_items_id`),
  ADD KEY `Order_iteams_order_id_id_e4985e3a_fk_Order_order_id` (`order_id_id`),
  ADD KEY `Order_iteams_product_id_id_8416849b_fk_Product_product_id` (`product_id_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `Product_category_id_id_1576b0cd_fk_Category_category_id` (`category_id_id`);

--
-- Indexes for table `product_image`
--
ALTER TABLE `product_image`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `Product_image_product_id_id_26e4fba2_fk_Product_product_id` (`product_id_id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`wishlist_id`),
  ADD KEY `Wishlist_customer_id_id_f547058d_fk_Customer_customer_id` (`customer_id_id`),
  ADD KEY `Wishlist_product_id_id_9a0cc7f9_fk_Product_product_id` (`product_id_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `area`
--
ALTER TABLE `area`
  MODIFY `area_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `carttable`
--
ALTER TABLE `carttable`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `contactus`
--
ALTER TABLE `contactus`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order`
--
ALTER TABLE `order`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=456336;

--
-- AUTO_INCREMENT for table `order_iteams`
--
ALTER TABLE `order_iteams`
  MODIFY `order_items_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `product_image`
--
ALTER TABLE `product_image`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `wishlist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `Appointment_customer_id_id_a8583b98_fk_Customer_customer_id` FOREIGN KEY (`customer_id_id`) REFERENCES `customer` (`customer_id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `carttable`
--
ALTER TABLE `carttable`
  ADD CONSTRAINT `CartTable_customer_id_id_15acd681_fk_Customer_customer_id` FOREIGN KEY (`customer_id_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `CartTable_product_id_id_e7331da7_fk_Product_product_id` FOREIGN KEY (`product_id_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `Customer_area_id_id_1db23c88_fk_Area_area_id` FOREIGN KEY (`area_id_id`) REFERENCES `area` (`area_id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `Feedback_customer_id_id_262d3b8d_fk_Customer_customer_id` FOREIGN KEY (`customer_id_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `Feedback_product_id_id_e2d3e440_fk_Product_product_id` FOREIGN KEY (`product_id_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `Order_customer_id_id_c199af47_fk_Customer_customer_id` FOREIGN KEY (`customer_id_id`) REFERENCES `customer` (`customer_id`);

--
-- Constraints for table `order_iteams`
--
ALTER TABLE `order_iteams`
  ADD CONSTRAINT `Order_iteams_order_id_id_e4985e3a_fk_Order_order_id` FOREIGN KEY (`order_id_id`) REFERENCES `order` (`order_id`),
  ADD CONSTRAINT `Order_iteams_product_id_id_8416849b_fk_Product_product_id` FOREIGN KEY (`product_id_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `Product_category_id_id_1576b0cd_fk_Category_category_id` FOREIGN KEY (`category_id_id`) REFERENCES `category` (`category_id`);

--
-- Constraints for table `product_image`
--
ALTER TABLE `product_image`
  ADD CONSTRAINT `Product_image_product_id_id_26e4fba2_fk_Product_product_id` FOREIGN KEY (`product_id_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `Wishlist_customer_id_id_f547058d_fk_Customer_customer_id` FOREIGN KEY (`customer_id_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `Wishlist_product_id_id_9a0cc7f9_fk_Product_product_id` FOREIGN KEY (`product_id_id`) REFERENCES `product` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
