-- phpMyAdmin SQL Dump
-- version 5.0.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2022 at 11:14 AM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ocd_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add tbl_ user registration', 1, 'add_tbl_userregistration'),
(2, 'Can change tbl_ user registration', 1, 'change_tbl_userregistration'),
(3, 'Can delete tbl_ user registration', 1, 'delete_tbl_userregistration'),
(4, 'Can view tbl_ user registration', 1, 'view_tbl_userregistration'),
(5, 'Can add log entry', 2, 'add_logentry'),
(6, 'Can change log entry', 2, 'change_logentry'),
(7, 'Can delete log entry', 2, 'delete_logentry'),
(8, 'Can view log entry', 2, 'view_logentry'),
(9, 'Can add permission', 3, 'add_permission'),
(10, 'Can change permission', 3, 'change_permission'),
(11, 'Can delete permission', 3, 'delete_permission'),
(12, 'Can view permission', 3, 'view_permission'),
(13, 'Can add group', 4, 'add_group'),
(14, 'Can change group', 4, 'change_group'),
(15, 'Can delete group', 4, 'delete_group'),
(16, 'Can view group', 4, 'view_group'),
(17, 'Can add user', 5, 'add_user'),
(18, 'Can change user', 5, 'change_user'),
(19, 'Can delete user', 5, 'delete_user'),
(20, 'Can view user', 5, 'view_user'),
(21, 'Can add content type', 6, 'add_contenttype'),
(22, 'Can change content type', 6, 'change_contenttype'),
(23, 'Can delete content type', 6, 'delete_contenttype'),
(24, 'Can view content type', 6, 'view_contenttype'),
(25, 'Can add session', 7, 'add_session'),
(26, 'Can change session', 7, 'change_session'),
(27, 'Can delete session', 7, 'delete_session'),
(28, 'Can view session', 7, 'view_session'),
(29, 'Can add tbl_ counsellor_registration', 8, 'add_tbl_counsellor_registration'),
(30, 'Can change tbl_ counsellor_registration', 8, 'change_tbl_counsellor_registration'),
(31, 'Can delete tbl_ counsellor_registration', 8, 'delete_tbl_counsellor_registration'),
(32, 'Can view tbl_ counsellor_registration', 8, 'view_tbl_counsellor_registration'),
(33, 'Can add tbl_ question', 9, 'add_tbl_question'),
(34, 'Can change tbl_ question', 9, 'change_tbl_question'),
(35, 'Can delete tbl_ question', 9, 'delete_tbl_question'),
(36, 'Can view tbl_ question', 9, 'view_tbl_question'),
(37, 'Can add tbl_test_result', 10, 'add_tbl_test_result'),
(38, 'Can change tbl_test_result', 10, 'change_tbl_test_result'),
(39, 'Can delete tbl_test_result', 10, 'delete_tbl_test_result'),
(40, 'Can view tbl_test_result', 10, 'view_tbl_test_result'),
(41, 'Can add tbl_result', 11, 'add_tbl_result'),
(42, 'Can change tbl_result', 11, 'change_tbl_result'),
(43, 'Can delete tbl_result', 11, 'delete_tbl_result'),
(44, 'Can view tbl_result', 11, 'view_tbl_result'),
(45, 'Can add tbl_report', 12, 'add_tbl_report'),
(46, 'Can change tbl_report', 12, 'change_tbl_report'),
(47, 'Can delete tbl_report', 12, 'delete_tbl_report'),
(48, 'Can view tbl_report', 12, 'view_tbl_report'),
(49, 'Can add tbl_meditation', 13, 'add_tbl_meditation'),
(50, 'Can change tbl_meditation', 13, 'change_tbl_meditation'),
(51, 'Can delete tbl_meditation', 13, 'delete_tbl_meditation'),
(52, 'Can view tbl_meditation', 13, 'view_tbl_meditation'),
(53, 'Can add tbl_self', 14, 'add_tbl_self'),
(54, 'Can change tbl_self', 14, 'change_tbl_self'),
(55, 'Can delete tbl_self', 14, 'delete_tbl_self'),
(56, 'Can view tbl_self', 14, 'view_tbl_self'),
(57, 'Can add tbl_tip', 15, 'add_tbl_tip'),
(58, 'Can change tbl_tip', 15, 'change_tbl_tip'),
(59, 'Can delete tbl_tip', 15, 'delete_tbl_tip'),
(60, 'Can view tbl_tip', 15, 'view_tbl_tip'),
(61, 'Can add tbl_gratitude', 16, 'add_tbl_gratitude'),
(62, 'Can change tbl_gratitude', 16, 'change_tbl_gratitude'),
(63, 'Can delete tbl_gratitude', 16, 'delete_tbl_gratitude'),
(64, 'Can view tbl_gratitude', 16, 'view_tbl_gratitude'),
(65, 'Can add tbl_goal', 17, 'add_tbl_goal'),
(66, 'Can change tbl_goal', 17, 'change_tbl_goal'),
(67, 'Can delete tbl_goal', 17, 'delete_tbl_goal'),
(68, 'Can view tbl_goal', 17, 'view_tbl_goal'),
(69, 'Can add tbl_journal', 18, 'add_tbl_journal'),
(70, 'Can change tbl_journal', 18, 'change_tbl_journal'),
(71, 'Can delete tbl_journal', 18, 'delete_tbl_journal'),
(72, 'Can view tbl_journal', 18, 'view_tbl_journal');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(2, 'admin', 'logentry'),
(4, 'auth', 'group'),
(3, 'auth', 'permission'),
(5, 'auth', 'user'),
(6, 'contenttypes', 'contenttype'),
(8, 'ocdapp', 'tbl_counsellor_registration'),
(17, 'ocdapp', 'tbl_goal'),
(16, 'ocdapp', 'tbl_gratitude'),
(18, 'ocdapp', 'tbl_journal'),
(13, 'ocdapp', 'tbl_meditation'),
(9, 'ocdapp', 'tbl_question'),
(12, 'ocdapp', 'tbl_report'),
(11, 'ocdapp', 'tbl_result'),
(14, 'ocdapp', 'tbl_self'),
(10, 'ocdapp', 'tbl_test_result'),
(15, 'ocdapp', 'tbl_tip'),
(1, 'ocdapp', 'tbl_userregistration'),
(7, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2021-12-18 05:45:44.390148'),
(2, 'auth', '0001_initial', '2021-12-18 05:45:52.736110'),
(3, 'admin', '0001_initial', '2021-12-18 05:46:02.005639'),
(4, 'admin', '0002_logentry_remove_auto_add', '2021-12-18 05:46:04.369575'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2021-12-18 05:46:04.557047'),
(6, 'contenttypes', '0002_remove_content_type_name', '2021-12-18 05:46:05.690597'),
(7, 'auth', '0002_alter_permission_name_max_length', '2021-12-18 05:46:06.893924'),
(8, 'auth', '0003_alter_user_email_max_length', '2021-12-18 05:46:07.003293'),
(9, 'auth', '0004_alter_user_username_opts', '2021-12-18 05:46:07.050152'),
(10, 'auth', '0005_alter_user_last_login_null', '2021-12-18 05:46:07.833299'),
(11, 'auth', '0006_require_contenttypes_0002', '2021-12-18 05:46:07.895765'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2021-12-18 05:46:07.989523'),
(13, 'auth', '0008_alter_user_username_max_length', '2021-12-18 05:46:08.130148'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2021-12-18 05:46:08.302013'),
(15, 'auth', '0010_alter_group_name_max_length', '2021-12-18 05:46:08.442625'),
(16, 'auth', '0011_update_proxy_permissions', '2021-12-18 05:46:08.536346'),
(17, 'ocdapp', '0001_initial', '2021-12-18 05:46:08.833230'),
(18, 'ocdapp', '0002_auto_20211218_1115', '2021-12-18 05:46:10.028787'),
(19, 'sessions', '0001_initial', '2021-12-18 05:46:11.765397'),
(20, 'ocdapp', '0003_tbl_counsellor_registration', '2021-12-18 06:11:02.730624'),
(21, 'ocdapp', '0004_auto_20211218_1341', '2021-12-18 08:11:10.225762'),
(22, 'ocdapp', '0005_auto_20211218_1349', '2021-12-18 08:19:56.870482'),
(23, 'ocdapp', '0006_tbl_question', '2021-12-19 14:19:00.682840'),
(24, 'ocdapp', '0007_tbl_test_result', '2021-12-31 10:55:34.095527'),
(25, 'ocdapp', '0008_delete_tbl_test_result', '2021-12-31 17:08:27.501083'),
(26, 'ocdapp', '0009_tbl_test_result', '2021-12-31 17:08:42.763317'),
(27, 'ocdapp', '0010_tbl_test_result_counsellor', '2021-12-31 17:59:23.516974'),
(28, 'auth', '0012_alter_user_first_name_max_length', '2022-01-01 11:14:02.308868'),
(29, 'ocdapp', '0011_auto_20220101_1643', '2022-01-01 11:14:09.333270'),
(30, 'ocdapp', '0011_auto_20220208_1310', '2022-02-08 07:40:54.700454'),
(31, 'ocdapp', '0012_auto_20220208_1312', '2022-02-08 07:42:14.902041'),
(32, 'ocdapp', '0013_tbl_result_total', '2022-02-08 10:24:05.219070'),
(33, 'ocdapp', '0014_tbl_result_status', '2022-02-09 05:04:38.205268'),
(34, 'ocdapp', '0015_tbl_report', '2022-02-09 07:53:08.031851'),
(35, 'ocdapp', '0016_auto_20220209_1331', '2022-02-09 08:01:15.375725'),
(36, 'ocdapp', '0017_tbl_report_status', '2022-02-09 10:03:00.357430'),
(37, 'ocdapp', '0018_tbl_report_user_name', '2022-02-09 10:26:17.058316'),
(38, 'ocdapp', '0019_auto_20220209_1703', '2022-02-09 11:33:24.122475'),
(39, 'ocdapp', '0020_auto_20220209_1710', '2022-02-09 11:40:15.879026'),
(40, 'ocdapp', '0021_delete_tbl_report', '2022-02-10 05:12:44.875650'),
(41, 'ocdapp', '0022_tbl_meditation', '2022-02-10 05:14:29.789651'),
(42, 'ocdapp', '0023_tbl_meditation_date', '2022-02-10 05:33:41.515526'),
(43, 'ocdapp', '0024_tbl_self', '2022-03-18 05:51:28.084140'),
(44, 'ocdapp', '0025_auto_20220321_1347', '2022-03-21 08:21:51.003001'),
(45, 'ocdapp', '0026_auto_20220321_1348', '2022-03-21 08:21:53.233129'),
(46, 'ocdapp', '0027_delete_tbl_self', '2022-03-21 11:09:05.874037'),
(47, 'ocdapp', '0028_tbl_journal', '2022-03-23 07:39:26.572917'),
(48, 'ocdapp', '0029_delete_tbl_goal', '2022-03-26 07:30:40.392388');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('0bldyflq5wd8ssv23clnuigqjg5v60bp', 'eyJpZCI6M30:1nUKpx:2_I13qWp5QPjyiO_m8WpfzorFvn_83XKcorPwiYsTtY', '2022-03-30 04:00:37.856572'),
('0jy5m29pcz2gcyyx8e6yxx1wjyy3mabj', 'eyJpZCI6M30:1n6rUd:6L5J2_GQsA6dGZB75AYSuRQypjWqKDvMXSMP0OKfzFg', '2022-01-24 10:01:35.719530'),
('4y1z151ahg5zt0qlyawy17ywtjm8l54h', 'eyJpZCI6MX0:1n3cOl:JQRctWtTffdYD56OI3j0JNZMa-tX-wes2x8q0738YXw', '2022-01-15 11:18:07.394887'),
('5gyitkxmt4rwa1p77s7g18al7ewr4yn3', 'eyJpZCI6Mn0:1nOv7B:NLqMefLQI7KF2Nr4Z3KlfXTzDU6_nomg4yS6fpNOkKE', '2022-03-15 05:32:01.881298'),
('b1bbiz1v4unot4dn42uq00xfohztkgpa', 'eyJpZCI6MX0:1n9gul:BZm9MWfOxqvePG4mND5jaRp5Jw8hV75otfRM76ztWEU', '2022-02-01 05:20:15.231799'),
('gks1muxq1susrkw0rg844gzopj4apwm4', 'eyJpZCI6M30:1nXznT:biALr0PvTcV-7pVwAf7F0sFgctwgk5pEgoJqA7e7nz0', '2022-04-09 06:21:11.571945'),
('k6sb7xbv73n6fvd5vndyct2yrnin2dma', 'MzgwYjBhMzQ0YWNkODA3MjI1ZTc5Yjk5ODQ5NjI3MDFkM2I2N2M4MTp7ImlkIjoxfQ==', '2022-01-14 18:08:58.154846'),
('kvdxeya7obpj8r9slnyvdk43z6vt3q89', 'e30:1nWGAE:4PmNrwRXupSw_kkDaL82wPLJBGGZRddAhhAcIr6egRI', '2022-04-04 11:25:30.088403'),
('n5wv9vknjfu8dhh8oo0h3ym3f0tandfu', 'eyJpZCI6M30:1nV5Wq:KRmzc9nnZgqGtIhK9697ioPU9ChWrylS9KSRnFHo9nE', '2022-04-01 05:52:00.606001'),
('tpiw2g6dyswmrk2g3snez4euhv7invz7', 'e30:1nR5xu:hGAWhzevMhUCPUZ5CekLQ7-9mHSg_9AiDhONDHrUkBc', '2022-03-21 05:31:26.792934'),
('tweosmtis1ry97ccw1eorpzzac9j4q1b', 'eyJpZCI6MX0:1nI5Is:At0Y9lpBTbrznV12JdzTyAcu6Ne0wi6LGuRJ5c5BXLU', '2022-02-24 08:59:50.529854'),
('x947c18qn9gtxetbfo2b05i637wotnoi', 'eyJpZCI6M30:1nArek:hSuzgbhIFhev2pE3fZWWLjBix-GSVmQ495jv29BIe6A', '2022-02-04 11:00:34.609627'),
('yp9babtl1nf2f512xc3pm5sjzf1cyshx', 'eyJpZCI6M30:1nDNlR:V_b3W2kc_xaNsDmOMxe19vvaN58NT3IIGD0k8EMBhb8', '2022-02-11 09:41:53.558934');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_counsellor_registration`
--

CREATE TABLE `ocdapp_tbl_counsellor_registration` (
  `id` bigint(20) NOT NULL,
  `name` varchar(30) NOT NULL,
  `place` varchar(30) NOT NULL,
  `address` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(30) NOT NULL,
  `aadher_number` varchar(30) NOT NULL,
  `mobile_Number` varchar(30) NOT NULL,
  `status` varchar(30) NOT NULL,
  `qualification` varchar(30) NOT NULL,
  `Experience` varchar(30) NOT NULL,
  `certificate` varchar(100) NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_counsellor_registration`
--

INSERT INTO `ocdapp_tbl_counsellor_registration` (`id`, `name`, `place`, `address`, `email`, `password`, `aadher_number`, `mobile_Number`, `status`, `qualification`, `Experience`, `certificate`, `photo`) VALUES
(1, 'hima', '', 'sdfksjhbf baffbsadf', 'sn@gmail.com', '1234', '', '9999999999', 'approved', 'dsjghfjdfsdh', '2', 'files/download.jpg', 'files/football-turf-ground-booking.jpg'),
(2, 'kiran', '', 'ddgfgdbgth', 'snm123@gmail', '1234', '123344555', '2222222222', 'rejected', 'btech', '3', 'files/download_XuoFLna.jpg', 'files/teamwork.png'),
(3, 'Anu Alen', '', 'thrissur,kerala', 'anu@gmail.com', '123', '878667686', '9856565656', 'approved', 'B.tech.Cs', '5', 'files/download_XuoFLna.jpg', 'files/potrait_art.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_gratitude`
--

CREATE TABLE `ocdapp_tbl_gratitude` (
  `id` bigint(20) NOT NULL,
  `gratitude1` varchar(300) NOT NULL,
  `gratitude2` varchar(300) NOT NULL,
  `gratitude3` varchar(300) NOT NULL,
  `gratitude4` varchar(300) NOT NULL,
  `user_ID_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_gratitude`
--

INSERT INTO `ocdapp_tbl_gratitude` (`id`, `gratitude1`, `gratitude2`, `gratitude3`, `gratitude4`, `user_ID_id`) VALUES
(1, 'Parents', 'Friends', 'Dr.Ravi', 'Teachers', 3),
(5, 'hghghg', 'brother', 'cxcx', 'cxc', 6);

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_journal`
--

CREATE TABLE `ocdapp_tbl_journal` (
  `id` bigint(20) NOT NULL,
  `msg` varchar(300) NOT NULL,
  `user_ID_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_journal`
--

INSERT INTO `ocdapp_tbl_journal` (`id`, `msg`, `user_ID_id`) VALUES
(1, '	fdfdf\r\n					', 6),
(4, 'hghgggggggggggggggggggggggggggggggcccccccccccccccccccggggggggggggggggggggg	\r\n					', 6),
(5, 'Good Experience of Counselling	\r\n					', 3),
(10, 'good experience to the counselling', 3);

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_meditation`
--

CREATE TABLE `ocdapp_tbl_meditation` (
  `id` bigint(20) NOT NULL,
  `mtype` varchar(300) NOT NULL,
  `details` varchar(300) NOT NULL,
  `counsellor_id_id` bigint(20) DEFAULT NULL,
  `date` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_meditation`
--

INSERT INTO `ocdapp_tbl_meditation` (`id`, `mtype`, `details`, `counsellor_id_id`, `date`) VALUES
(1, 'walking', 'daily 2 tyms for walking', 3, '2022-02-17'),
(2, 'mindfulness', 'to stay silent for few minutes', 3, '2022-02-17'),
(3, 'mindfulness', 'sinlent nature', 3, '2022-03-17');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_question`
--

CREATE TABLE `ocdapp_tbl_question` (
  `id` bigint(20) NOT NULL,
  `question` varchar(300) NOT NULL,
  `option1` varchar(30) NOT NULL,
  `option2` varchar(50) NOT NULL,
  `option3` varchar(30) NOT NULL,
  `option4` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_question`
--

INSERT INTO `ocdapp_tbl_question` (`id`, `question`, `option1`, `option2`, `option3`, `option4`) VALUES
(1, 'Do you ever fear contamination (i.e. germs) from people or the environment and engage in excessive cleaning? ', 'Never', 'Rarely', 'some times', 'often'),
(2, 'Do you ever experience unwanted repetitive  thoughts that cause you anxiety?', 'Never', 'Rarely', 'Sometimes', 'Often'),
(4, 'are you fear for darkness', 'yes', 'sometimes', 'no', 'not at all');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_result`
--

CREATE TABLE `ocdapp_tbl_result` (
  `id` bigint(20) NOT NULL,
  `answer` varchar(300) NOT NULL,
  `counsellor` varchar(50) NOT NULL,
  `user_ID_id` bigint(20) DEFAULT NULL,
  `total` varchar(300) NOT NULL,
  `status` varchar(300) NOT NULL,
  `report_status` varchar(300) NOT NULL,
  `description` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_result`
--

INSERT INTO `ocdapp_tbl_result` (`id`, `answer`, `counsellor`, `user_ID_id`, `total`, `status`, `report_status`, `description`) VALUES
(2, '[\'5\', \'5\', \'5\']', '0', 3, '15', 'Normal', '', ''),
(3, '[\'15\', \'15\', \'10\']', 'Anu Alen', 3, '40', 'Modrate', 'pending', ''),
(5, '[\'20\', \'15\', \'20\']', '0', 3, '20', 'Normal', '', ''),
(6, '[\'20\', \'20\', \'20\']', 'Anu Alen', 3, '60', 'Strong', 'reported', 'ghghg'),
(7, '[\'15\', \'10\', \'15\']', '0', 3, '40', 'Modrate', '', ''),
(8, '[\'10\', \'5\', \'20\']', '0', 3, '35', 'Normal', '', ''),
(9, '[\'15\', \'10\', \'15\']', 'Anu Alen', 3, '40', 'Modrate', 'reported', 'contacted.she is fine and cooperate.'),
(10, '[\'10\', \'15\', \'20\']', '0', 1, '45', 'Modrate', 'pending', ''),
(11, '[\'20\', \'20\', \'20\']', '0', 1, '60', 'Strong', 'pending', ''),
(12, '[\'15\', \'15\', \'20\']', 'Anu Alen', 6, '50', 'Strong', 'pending', '');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_test_result`
--

CREATE TABLE `ocdapp_tbl_test_result` (
  `id` bigint(20) NOT NULL,
  `answer` varchar(300) NOT NULL,
  `question_id` bigint(20) DEFAULT NULL,
  `user_ID_id` bigint(20) DEFAULT NULL,
  `counsellor` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_test_result`
--

INSERT INTO `ocdapp_tbl_test_result` (`id`, `answer`, `question_id`, `user_ID_id`, `counsellor`) VALUES
(1, 'interested', 1, 1, 'hima'),
(2, 'interested', 2, 1, 'Anu Alen'),
(3, 'interested', 1, 1, 'Select counsellor'),
(4, 'more interested', 1, 1, 'Select counsellor'),
(5, 'interested', 1, 1, 'Select counsellor'),
(6, '[\'interested\', \'happy\']', 1, 1, 'Select counsellor'),
(7, '[\'interested\', \'happy\']', 2, 1, 'Select counsellor'),
(8, '[\'interested\', \'happy\']', 1, 1, 'Select counsellor'),
(9, '[\'interested\', \'happy\']', 2, 1, 'Anu Alen'),
(10, '[\'more interested\', \'not happy\', \'sometimes\']', 1, 1, 'Select counsellor'),
(11, '[\'more interested\', \'not happy\', \'sometimes\']', 2, 1, 'Select counsellor'),
(12, '[\'more interested\', \'not happy\', \'sometimes\']', 4, 1, 'Select counsellor'),
(13, '[\'interested\', \'happy\', \'yes\']', 1, 1, 'Select counsellor'),
(14, '[\'interested\', \'happy\', \'yes\']', 2, 1, '0'),
(15, '[\'interested\', \'happy\', \'yes\']', 4, 1, '0'),
(16, '[\'interested\', \'not happy\', \'yes\']', 1, 1, '0'),
(17, '[\'interested\', \'not happy\', \'yes\']', 2, 1, 'Select counsellor'),
(18, '[\'interested\', \'not happy\', \'yes\']', 4, 1, 'Select counsellor'),
(19, 'more interested', 1, 1, 'Select counsellor'),
(20, 'more interested', 1, 1, 'hima'),
(21, 'interested', 1, 1, 'Select counsellor'),
(22, 'interested', 1, 3, 'Select counsellor'),
(23, '5', 1, 3, '0');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_tip`
--

CREATE TABLE `ocdapp_tbl_tip` (
  `id` bigint(20) NOT NULL,
  `daytip` varchar(300) NOT NULL,
  `date` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_tip`
--

INSERT INTO `ocdapp_tbl_tip` (`id`, `daytip`, `date`) VALUES
(1, 'good day', '2022-03-21'),
(3, 'good smile', '2022-03-23'),
(4, 'stay close to the once that inspire you', '2022-03-26');

-- --------------------------------------------------------

--
-- Table structure for table `ocdapp_tbl_userregistration`
--

CREATE TABLE `ocdapp_tbl_userregistration` (
  `id` bigint(20) NOT NULL,
  `name` varchar(30) NOT NULL,
  `Phone` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(30) NOT NULL,
  `gender` varchar(30) NOT NULL,
  `status` varchar(30) NOT NULL,
  `user_type` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ocdapp_tbl_userregistration`
--

INSERT INTO `ocdapp_tbl_userregistration` (`id`, `name`, `Phone`, `email`, `password`, `gender`, `status`, `user_type`) VALUES
(1, 'Sneha', '1234444444', 'snehakailasam123@gmail.com', '1234', 'Female', '', 'User'),
(2, '', '', 'admin@gmail.com', 'admin', '', '', 'Admin'),
(3, 'Aswathy', '9887686656', 'aswathy@gmail.com', '123', 'Female', '', 'User'),
(4, 'ghhgh', '1212121212', 'geetha@gmail.com', '545', 'Female', '', 'User'),
(5, 'ytyt', '8765397820', 'geetha@gmail.com', '44', 'Female', '', 'User'),
(6, 'liya', '8765397820', 'liyatps07@gmail.com', '123', 'Female', '', 'User'),
(7, 'jjjjjjjjjjjjjjjjjjjjjjjjjjjjjj', '7878787878', 'geetha@gmail.com', '123', 'Female', '', 'User');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `ocdapp_tbl_counsellor_registration`
--
ALTER TABLE `ocdapp_tbl_counsellor_registration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ocdapp_tbl_gratitude`
--
ALTER TABLE `ocdapp_tbl_gratitude`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ocdapp_tbl_gratitude_user_ID_id_4968a7d5_fk_ocdapp_tb` (`user_ID_id`);

--
-- Indexes for table `ocdapp_tbl_journal`
--
ALTER TABLE `ocdapp_tbl_journal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ocdapp_tbl_journal_user_ID_id_ad9ab159_fk_ocdapp_tb` (`user_ID_id`);

--
-- Indexes for table `ocdapp_tbl_meditation`
--
ALTER TABLE `ocdapp_tbl_meditation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ocdapp_tbl_meditatio_counsellor_id_id_7cd99be7_fk_ocdapp_tb` (`counsellor_id_id`);

--
-- Indexes for table `ocdapp_tbl_question`
--
ALTER TABLE `ocdapp_tbl_question`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ocdapp_tbl_result`
--
ALTER TABLE `ocdapp_tbl_result`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ocdapp_tbl_result_user_ID_id_43f27358_fk_ocdapp_tb` (`user_ID_id`);

--
-- Indexes for table `ocdapp_tbl_test_result`
--
ALTER TABLE `ocdapp_tbl_test_result`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ocdapp_tbl_test_resu_question_id_e3644bf1_fk_ocdapp_tb` (`question_id`),
  ADD KEY `ocdapp_tbl_test_resu_user_ID_id_e01102c7_fk_ocdapp_tb` (`user_ID_id`);

--
-- Indexes for table `ocdapp_tbl_tip`
--
ALTER TABLE `ocdapp_tbl_tip`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ocdapp_tbl_userregistration`
--
ALTER TABLE `ocdapp_tbl_userregistration`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_counsellor_registration`
--
ALTER TABLE `ocdapp_tbl_counsellor_registration`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_gratitude`
--
ALTER TABLE `ocdapp_tbl_gratitude`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_journal`
--
ALTER TABLE `ocdapp_tbl_journal`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_meditation`
--
ALTER TABLE `ocdapp_tbl_meditation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_question`
--
ALTER TABLE `ocdapp_tbl_question`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_result`
--
ALTER TABLE `ocdapp_tbl_result`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_test_result`
--
ALTER TABLE `ocdapp_tbl_test_result`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_tip`
--
ALTER TABLE `ocdapp_tbl_tip`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ocdapp_tbl_userregistration`
--
ALTER TABLE `ocdapp_tbl_userregistration`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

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
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `ocdapp_tbl_gratitude`
--
ALTER TABLE `ocdapp_tbl_gratitude`
  ADD CONSTRAINT `ocdapp_tbl_gratitude_user_ID_id_4968a7d5_fk_ocdapp_tb` FOREIGN KEY (`user_ID_id`) REFERENCES `ocdapp_tbl_userregistration` (`id`);

--
-- Constraints for table `ocdapp_tbl_journal`
--
ALTER TABLE `ocdapp_tbl_journal`
  ADD CONSTRAINT `ocdapp_tbl_journal_user_ID_id_ad9ab159_fk_ocdapp_tb` FOREIGN KEY (`user_ID_id`) REFERENCES `ocdapp_tbl_userregistration` (`id`);

--
-- Constraints for table `ocdapp_tbl_meditation`
--
ALTER TABLE `ocdapp_tbl_meditation`
  ADD CONSTRAINT `ocdapp_tbl_meditatio_counsellor_id_id_7cd99be7_fk_ocdapp_tb` FOREIGN KEY (`counsellor_id_id`) REFERENCES `ocdapp_tbl_counsellor_registration` (`id`);

--
-- Constraints for table `ocdapp_tbl_result`
--
ALTER TABLE `ocdapp_tbl_result`
  ADD CONSTRAINT `ocdapp_tbl_result_user_ID_id_43f27358_fk_ocdapp_tb` FOREIGN KEY (`user_ID_id`) REFERENCES `ocdapp_tbl_userregistration` (`id`);

--
-- Constraints for table `ocdapp_tbl_test_result`
--
ALTER TABLE `ocdapp_tbl_test_result`
  ADD CONSTRAINT `ocdapp_tbl_test_result_question_id_e3644bf1_fk` FOREIGN KEY (`question_id`) REFERENCES `ocdapp_tbl_question` (`id`),
  ADD CONSTRAINT `ocdapp_tbl_test_result_user_ID_id_e01102c7_fk` FOREIGN KEY (`user_ID_id`) REFERENCES `ocdapp_tbl_userregistration` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
