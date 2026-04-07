-- phpMyAdmin SQL Dump
-- version 4.0.4
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Feb 02, 2022 at 11:02 AM
-- Server version: 5.6.12-log
-- PHP Version: 5.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `driver_drowsiness_classification`
--
CREATE DATABASE IF NOT EXISTS `driver_drowsiness_classification` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `driver_drowsiness_classification`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=28 ;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can add permission', 2, 'add_permission'),
(5, 'Can change permission', 2, 'change_permission'),
(6, 'Can delete permission', 2, 'delete_permission'),
(7, 'Can add group', 3, 'add_group'),
(8, 'Can change group', 3, 'change_group'),
(9, 'Can delete group', 3, 'delete_group'),
(10, 'Can add user', 4, 'add_user'),
(11, 'Can change user', 4, 'change_user'),
(12, 'Can delete user', 4, 'delete_user'),
(13, 'Can add content type', 5, 'add_contenttype'),
(14, 'Can change content type', 5, 'change_contenttype'),
(15, 'Can delete content type', 5, 'delete_contenttype'),
(16, 'Can add session', 6, 'add_session'),
(17, 'Can change session', 6, 'change_session'),
(18, 'Can delete session', 6, 'delete_session'),
(19, 'Can add client register_ model', 7, 'add_clientregister_model'),
(20, 'Can change client register_ model', 7, 'change_clientregister_model'),
(21, 'Can delete client register_ model', 7, 'delete_clientregister_model'),
(22, 'Can add client posts_ model', 8, 'add_clientposts_model'),
(23, 'Can change client posts_ model', 8, 'change_clientposts_model'),
(24, 'Can delete client posts_ model', 8, 'delete_clientposts_model'),
(25, 'Can add feedbacks_ model', 9, 'add_feedbacks_model'),
(26, 'Can change feedbacks_ model', 9, 'change_feedbacks_model'),
(27, 'Can delete feedbacks_ model', 9, 'delete_feedbacks_model');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(8, 'Client_Site', 'clientposts_model'),
(7, 'Client_Site', 'clientregister_model'),
(9, 'Client_Site', 'feedbacks_model'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=22 ;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'Remote_User', '0001_initial', '2019-04-23 07:01:48.050781'),
(2, 'contenttypes', '0001_initial', '2019-04-23 07:01:49.494140'),
(3, 'auth', '0001_initial', '2019-04-23 07:02:03.837890'),
(4, 'admin', '0001_initial', '2019-04-23 07:02:05.832031'),
(5, 'admin', '0002_logentry_remove_auto_add', '2019-04-23 07:02:05.863281'),
(6, 'contenttypes', '0002_remove_content_type_name', '2019-04-23 07:02:07.041015'),
(7, 'auth', '0002_alter_permission_name_max_length', '2019-04-23 07:02:07.839843'),
(8, 'auth', '0003_alter_user_email_max_length', '2019-04-23 07:02:08.330078'),
(9, 'auth', '0004_alter_user_username_opts', '2019-04-23 07:02:08.361328'),
(10, 'auth', '0005_alter_user_last_login_null', '2019-04-23 07:02:08.921875'),
(11, 'auth', '0006_require_contenttypes_0002', '2019-04-23 07:02:08.953125'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2019-04-23 07:02:08.989257'),
(13, 'auth', '0008_alter_user_username_max_length', '2019-04-23 07:02:09.785156'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2019-04-23 07:02:10.580078'),
(15, 'sessions', '0001_initial', '2019-04-23 07:02:11.764648'),
(16, 'Remote_User', '0002_clientposts_model', '2019-04-25 05:53:57.702132'),
(17, 'Remote_User', '0003_clientposts_model_usefulcounts', '2019-04-25 10:00:02.521468'),
(18, 'Remote_User', '0004_auto_20190429_1027', '2019-04-29 04:57:32.672296'),
(19, 'Remote_User', '0005_clientposts_model_dislikes', '2019-04-29 05:15:16.668390'),
(20, 'Remote_User', '0006_Review_model', '2019-04-29 05:19:26.382257'),
(21, 'Remote_User', '0007_clientposts_model_names', '2019-04-30 04:45:46.472656');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('0jpcgnd1gmwbp3e8tw54e6nxjylsogyo', 'YmM4NjE0MDQ2MzBmYWIxNzIzNTkxZjBiN2I5M2MxMzQyYTE0YmMxODp7InVzZXJpZCI6Mn0=', '2020-02-21 08:52:28.687500'),
('27z30gg6r2u8x0qtl5lqdosq91djihoq', 'eyJ1c2VyaWQiOjExfQ:1m5pEW:Mh1PJYjgfZi4PIWu-oiJjfllqcUfm3GQq2oMBUm-zj4', '2021-08-03 12:52:24.202194'),
('49qo7iki5uxczhyymi8ka7dnh6a2wva5', 'MmE4N2EzZmM3NTI1ODc3MjUxYjUxNWM3OWM4ZGExNWViMzRkN2MzYTp7Im5hbWUiOjF9', '2019-05-08 09:19:45.486328'),
('4df7s82pddaszour6twx23d86058ppjq', 'ZmNkODA5MmI1ZGQ0Yjk5MmZlNzEyNTcwNTcxNjk2ZWYxZTE3NThkMjp7InVzZXJpZCI6NX0=', '2020-11-23 11:49:21.396484'),
('4x6b78w9rfcn34v650kd2j7oij6atr8p', 'Zjk0Y2RlYjc4OTJhNWMyZjQyNmM4ZGRhYTVjNmVlNDFhZGE4ZmU3NTp7InVzZXJpZCI6Nn0=', '2019-12-27 12:07:42.082031'),
('7jzanwz07s7idstihjy10j2vttpqjtam', 'eyJ1c2VyaWQiOjExfQ:1m5oBZ:lYaXbGBE8KgeqAflNq569F4MzB68Mx5jLvvVCWB909Q', '2021-08-03 11:45:17.449545'),
('b9cu6cjsfqfm5mame5dy1ikpiiy7yn3w', 'OTk3NTk2YTE0NjM5MWQ0OGQ0MjY3NzBjNzdhOTc0ZWJhM2ZkMzdkMjp7InVzZXJpZCI6MX0=', '2019-05-09 11:00:08.480453'),
('ct13q5fpn94zvnij8ekixwzcky2imc5e', 'YWUzM2IzMWJiYmQ3YmY2YzlkMGFlNTM1YmU5ZGM4YjQ0MmY1YTc0NTp7InVzZXJpZCI6NH0=', '2019-05-14 11:44:10.978515'),
('e07j4duysh402dedtomm8icctvs9ljgy', 'MmE4N2EzZmM3NTI1ODc3MjUxYjUxNWM3OWM4ZGExNWViMzRkN2MzYTp7Im5hbWUiOjF9', '2019-05-09 06:08:12.306625'),
('hbv74sg6w6e4wp89vq807vw0xhkh5s1h', 'MzU0ZWYzNTQ3MjM4MWZlOTVjM2M1MWQ4MmE5ODE0OTlkNDRkNDkwMDp7InVzZXJpZCI6MX0=', '2020-01-10 07:40:38.067382'),
('hhtt48je70l9nzw6dee4ocuxxm9blqej', 'NGRhY2JkNmQ4ZTM4OTU0Y2UzMzFlZmZmOTgzYmE0MWVkOThiNjc2NTp7Im5hbWUiOjEsInVzZXJpZCI6MX0=', '2019-05-09 10:12:38.380843'),
('ic3hqykgws5iy6fz5ns6h6f921jbjzmt', 'eyJ1c2VyaWQiOjExfQ:1kywHL:I_tahJ0VJb7myAbMbXpWZu9XrSaAMmduNxGd2x5gtmY', '2021-01-25 12:26:35.043761'),
('iun2f5i4jybnzsdawedgiqoxahcx1qke', 'eyJ1c2VyaWQiOjE3fQ:1m7vrd:oc8ytnwfDlS8bFEMPdFvQ7YluxZu-96JMcWfvxRDAb0', '2021-08-09 08:21:29.560601'),
('iz6wcyx97x1w6mpfc51g1tj72z2xghfn', 'eyJ1c2VyaWQiOjl9:1kwlIp:YKOKMwJARe6w057AKTGY1-GCuRcZAeAbJ0bdQao23wY', '2021-01-19 12:19:07.663490'),
('k7dyn4irgrj5wb4jucb4po527iw724dp', 'eyJ1c2VyaWQiOjEzfQ:1l0JrY:2_TJ4L_XoHdOW51Zdp0MOdyBEZEzntk5pdXZFDmX9x4', '2021-01-29 07:49:40.202848'),
('ltezz5rgolsm5v9vwzfj4yhbezcg05cu', 'eyJ1c2VyaWQiOjExfQ:1nFD15:66QZ-zs2fWCEFphLGojDdkxfS5sKl8mZB5aGNIMZdSk', '2022-02-16 10:37:35.436728'),
('o7x1vhluuypdfmgv7fmv6nohgfn5ub55', 'NzMyZjlhNzFhZjk2ZGUzZmFiMmIzYjMwNTJkYTg5MDUzNmNlMDk4Mjp7InVzZXJpZCI6MTZ9', '2020-01-02 12:51:55.659179'),
('pes2b1xnktt8m8seys83y53o69tum2e2', 'eyJ1c2VyaWQiOjExfQ:1m80KZ:2kM_OTs1MduOmmB1i_JDkMpKA-252bjgKPQqh9j5yZQ', '2021-08-09 13:07:39.140118'),
('qnaolidvfx6bu9ra3uyqvkgva7bv92f1', 'OTk3NTk2YTE0NjM5MWQ0OGQ0MjY3NzBjNzdhOTc0ZWJhM2ZkMzdkMjp7InVzZXJpZCI6MX0=', '2019-05-14 05:34:50.069335'),
('sdcvtwp7s5yj8q1lb0mdvlg8nj5wujqo', 'eyJ1c2VyaWQiOjEyfQ:1kzJ3p:0g6nRuJv3TXWVpANqNgbJcrUv96ZU5UQwv3bgqBbL1I', '2021-01-26 12:46:09.538596'),
('tejgl09oettnyva23kqdbns5nfz5g8ug', 'OTk3NTk2YTE0NjM5MWQ0OGQ0MjY3NzBjNzdhOTc0ZWJhM2ZkMzdkMjp7InVzZXJpZCI6MX0=', '2019-05-09 11:19:24.387679'),
('tp1ndcda6mwydlqouswklc1lq3vzfpyk', 'eyJ1c2VyaWQiOjE1fQ:1lFcDF:KyGDTigpTk46_2ysp-pWl5v9SmgoEBgM3HHhAb5LthQ', '2021-03-12 12:27:17.779206'),
('u5icgvq3qt5nthdlv99go3r804ccghbo', 'MmE4N2EzZmM3NTI1ODc3MjUxYjUxNWM3OWM4ZGExNWViMzRkN2MzYTp7Im5hbWUiOjF9', '2019-05-09 06:00:13.573226'),
('x9im8f0mh9drjgli1vdg03w0jz9bky44', 'eyJ1c2VyaWQiOjE1fQ:1lD4uL:wHgBWG2qHdDPkxTENf2GM-xfs9NuNLyZdS_XcJ4eIp8', '2021-03-05 12:29:17.094327'),
('zega5sz46ivu1tb1o1mtmg3v2ysxog1w', 'eyJ1c2VyaWQiOjh9:1kuVm4:L7RizVvw4EC0IyYCYAIhGjC8lvZol_Z1abqVwdkdKkY', '2021-01-13 07:20:00.767751');

-- --------------------------------------------------------

--
-- Table structure for table `remote_user_clientregister_model`
--

CREATE TABLE IF NOT EXISTS `remote_user_clientregister_model` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(50) NOT NULL,
  `phoneno` varchar(50) NOT NULL,
  `country` varchar(30) NOT NULL,
  `state` varchar(30) NOT NULL,
  `city` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=18 ;

--
-- Dumping data for table `remote_user_clientregister_model`
--

INSERT INTO `remote_user_clientregister_model` (`id`, `username`, `email`, `password`, `phoneno`, `country`, `state`, `city`) VALUES
(10, 'Govind', 'Govind.123@gmail.com', 'Govind', '9535866270', 'India', 'Karnataka', 'Bangalore'),
(11, 'Manjunath', 'tmksmanju13@gmail.com', 'Manjunath', '9535866270', 'India', 'Karnataka', 'Bangalore'),
(12, 'tmksmanju', 'tmksmanju13@gmail.com', 'tmksmanju', '9535866271', 'India', 'Karnataka', 'Bangalore'),
(13, 'Arvind', 'Arvind123@gmail.com', 'Arvind', '9535866270', 'India', 'Karnataka', 'Bangalore'),
(14, 'Sudeep', 'Sudeep.123@gmail.com', 'Sudeep', '9535866270', 'India', 'Karnataka', 'Bangalore'),
(15, 'Gopi', 'Gopi.123@gmail.com', 'Gopi', '9535866270', 'India', 'Karnataka', 'Bangalore'),
(16, 'Gopinath', 'Gopinath123@gmail.com', 'Gopinath', '9535866270', 'India', 'Karnataka', 'India'),
(17, 'Abhisek', 'Abhisek123@gmail.com', 'Abhisek', '9535866270', 'India', 'Karnataka', 'Bangalore');

-- --------------------------------------------------------

--
-- Table structure for table `remote_user_detection_accuracy`
--

CREATE TABLE IF NOT EXISTS `remote_user_detection_accuracy` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `names` varchar(300) NOT NULL,
  `ratio` varchar(300) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `remote_user_detection_accuracy`
--

INSERT INTO `remote_user_detection_accuracy` (`id`, `names`, `ratio`) VALUES
(1, 'Naive Bayes', '100.0'),
(2, 'SVM', '100.0'),
(3, 'Logistic Regression', '100.0'),
(4, 'Decision Tree Classifier', '75.0'),
(5, 'SGD Classifier', '75.0'),
(6, 'KNeighborsClassifier', '100.0');

-- --------------------------------------------------------

--
-- Table structure for table `remote_user_drowsiness_classification_model`
--

CREATE TABLE IF NOT EXISTS `remote_user_drowsiness_classification_model` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `names` varchar(300) NOT NULL,
  `reg_State` varchar(300) NOT NULL,
  `driver_dl_no` varchar(300) NOT NULL,
  `vehicle_status` varchar(300) NOT NULL,
  `driver_steering_behavior` varchar(300) NOT NULL,
  `driver_drowsiness_status` varchar(300) NOT NULL,
  `causeOf_drowsiness` varchar(300) NOT NULL,
  `detection_speed` varchar(300) NOT NULL,
  `detection_place` varchar(300) NOT NULL,
  `detection_city` varchar(300) NOT NULL,
  `detection_time` varchar(300) NOT NULL,
  `detection_date` varchar(300) NOT NULL,
  `classification` varchar(300) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=49 ;

--
-- Dumping data for table `remote_user_drowsiness_classification_model`
--

INSERT INTO `remote_user_drowsiness_classification_model` (`id`, `names`, `reg_State`, `driver_dl_no`, `vehicle_status`, `driver_steering_behavior`, `driver_drowsiness_status`, `causeOf_drowsiness`, `detection_speed`, `detection_place`, `detection_city`, `detection_time`, `detection_date`, `classification`) VALUES
(33, 'AP-02-342892', 'Andra Pradesh', 'Ap0220072389323', 'Loading', 'Normal', 'head bobbing and inability to keep eyes open', 'No Accident', '120', 'Chennai', 'Tamil Nadu', '23:20:00', '15/07/2021', 'Eye Blinking'),
(34, 'AP-02-842992', 'Andra Pradesh', 'Ap0220116389323', 'Empty', 'Normal', 'Feeling restless by closing eyes often while driving the vechile', 'No Accident', '98', 'Karnool', 'Andrapradesh', '22:10:00', '17/07/2021', 'Eye Blinking'),
(35, 'AP-02-742092', 'Andra Pradesh', 'Ap0219978380323', 'Loading', 'Normal', 'irritable or impatient in the eyes', 'No Accident', '140', 'Hydrabad', 'Telungana', '18:11:00', '21/07/2021', 'Eye Blinking'),
(36, 'AP-02-142092', 'Andra Pradesh', 'Ap0219811309323', 'Loading', 'Abnormal', 'found slepless in the eyes and closing eyes for long time', 'About to Accident', '110', 'Secundrabad', 'Telungana', '09:10:00', '17/07/2021', 'Eye Blinking'),
(37, 'AP-02-421892', 'Andra Pradesh', 'Ap0219977309023', 'Loading', 'Normal', 'Taking a Nap to Take the Edge Off Sleepiness', 'No Accident', '130', 'Chennai', 'Tamil Nadu', '23:20:00', '15/07/2021', 'Eye Blinking'),
(38, 'AP-02-542292', 'Andra Pradesh', 'Ap0219929309313', 'Empty', 'Normal', 'feeling sleepy or tired, or being unable to keep your eyes open', 'No Accident', '140', 'Bangalore', 'Karnataka', '22:10:00', '2021-09-07 00:00:00', 'Eye Blinking'),
(39, 'KA-02-772892', 'Karnataka', 'KA0219912345673', 'Loading', 'Normal', 'Driver Depression is increasing drowsiness', 'Accident', '160', 'Simoga', 'Karnataka', '21:45:00', '2021-07-07 00:00:00', 'Depression'),
(40, 'KA-02-897263', 'Karnataka', 'KA0219959375613', 'Empty', 'Abnormal', 'causing driver to feel to sleep and closing eyes often', 'No Accident', '80', 'Tumkur', 'Karnataka', '22:10:00', '17/07/2021', 'Eye Blinking'),
(41, 'KA-02-982732', 'Karnataka', 'KA0219939872631', 'Loading', 'Normal', 'head bobbing and inability to keep eyes open', 'No Accident', '135', 'Davanagere', 'Karnataka', '23:20:00', '16/07/2021', 'Eye Blinking'),
(42, 'KA-02-789272', 'Karnataka', 'KA0219979829381', 'Empty', 'Normal', 'The Driver common causes of excessive sleepiness are sleep deprivation captured. ', 'No Accident', '150', 'Mysore', 'Karnataka', '19:10:00', '17/07/2021', 'Depression'),
(43, 'KA-02-709821', 'Karnataka', 'KA0219987829384', 'Loading', 'Normal', 'The driver head found often to fall down on steering', 'No Accident', '160', 'Mandya', 'Karnataka', '21:17:00', '15/07/2021', 'Head Movement'),
(44, 'KA-02-901821', 'Karnataka', 'KA0219997617283', 'Empty', 'Normal', 'feeling of being sleepy and lethargic', 'No Accident', '156', 'Pune', 'Maharastra', '21:51:00', '17/07/2021', 'Eye Blinking'),
(45, 'AP-02-342892', 'Andra Pradesh', 'Ap0220176380313', 'Loading', 'Normal', 'The driver is smooking while driving vechile and feeling tired ', 'No Accident', '140', 'Nellore', 'Andrapradesh', '20:30:00', '15/07/2021', 'Depression'),
(46, 'AP-02-812112', 'Andra Pradesh', 'Ap0219819081313', 'Empty', 'Normal', 'Drowsiness found feeling abnormally sleepy during driving by putting head down', 'About to Accident', '130', 'Guntur', 'Andrapradesh', '19:20:00', '17/07/2021', 'Head Movement'),
(47, 'AP-02-412892', 'Andra Pradesh', 'Ap0219812538132', 'Loading', 'Normal', 'being unable to keep driver eyes open', 'No Accident', '111', 'Hindupoor', 'Andrapradesh', '21:15:00', '15/07/2021', 'Eye Blinking'),
(48, 'TN-02-928302', 'Tamilnadu', 'TN0219946189283', 'Empty', 'Normal', 'Feeling restless by closing eyes often while driving the vechile', 'No Accident', '130', 'Madurai', 'Tamil Nadu', '21:18:00', '17/07/2021', 'Eye Blinking');

-- --------------------------------------------------------

--
-- Table structure for table `remote_user_drowsiness_details_model`
--

CREATE TABLE IF NOT EXISTS `remote_user_drowsiness_details_model` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `names` varchar(300) NOT NULL,
  `reg_State` varchar(300) NOT NULL,
  `driver_dl_no` varchar(300) NOT NULL,
  `vehicle_status` varchar(300) NOT NULL,
  `driver_steering_behavior` varchar(300) NOT NULL,
  `driver_drowsiness_status` varchar(300) NOT NULL,
  `causeOf_drowsiness` varchar(300) NOT NULL,
  `detection_speed` varchar(300) NOT NULL,
  `detection_place` varchar(300) NOT NULL,
  `detection_city` varchar(300) NOT NULL,
  `detection_time` varchar(300) NOT NULL,
  `detection_date` varchar(300) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=17 ;

--
-- Dumping data for table `remote_user_drowsiness_details_model`
--

INSERT INTO `remote_user_drowsiness_details_model` (`id`, `names`, `reg_State`, `driver_dl_no`, `vehicle_status`, `driver_steering_behavior`, `driver_drowsiness_status`, `causeOf_drowsiness`, `detection_speed`, `detection_place`, `detection_city`, `detection_time`, `detection_date`) VALUES
(1, 'AP-02-342892', 'Andra Pradesh', 'Ap0220072389323', 'Loading', 'Normal', 'head bobbing and inability to keep eyes open', 'No Accident', '120', 'Chennai', 'Tamil Nadu', '23:20:00', '15/07/2021'),
(2, 'AP-02-842992', 'Andra Pradesh', 'Ap0220116389323', 'Empty', 'Normal', 'Feeling restless by closing eyes often while driving the vechile', 'No Accident', '98', 'Karnool', 'Andrapradesh', '22:10:00', '17/07/2021'),
(3, 'AP-02-742092', 'Andra Pradesh', 'Ap0219978380323', 'Loading', 'Normal', 'irritable or impatient in the eyes', 'No Accident', '140', 'Hydrabad', 'Telungana', '18:11:00', '21/07/2021'),
(4, 'AP-02-142092', 'Andra Pradesh', 'Ap0219811309323', 'Loading', 'Abnormal', 'found slepless in the eyes and closing eyes for long time', 'About to Accident', '110', 'Secundrabad', 'Telungana', '09:10:00', '17/07/2021'),
(5, 'AP-02-421892', 'Andra Pradesh', 'Ap0219977309023', 'Loading', 'Normal', 'Taking a Nap to Take the Edge Off Sleepiness', 'No Accident', '130', 'Chennai', 'Tamil Nadu', '23:20:00', '15/07/2021'),
(6, 'AP-02-542292', 'Andra Pradesh', 'Ap0219929309313', 'Empty', 'Normal', 'feeling sleepy or tired, or being unable to keep your eyes open', 'No Accident', '140', 'Bangalore', 'Karnataka', '22:10:00', '2021-09-07 00:00:00'),
(7, 'KA-02-772892', 'Karnataka', 'KA0219912345673', 'Loading', 'Normal', 'Driver Depression is increasing drowsiness', 'Accident', '160', 'Simoga', 'Karnataka', '21:45:00', '2021-07-07 00:00:00'),
(8, 'KA-02-897263', 'Karnataka', 'KA0219959375613', 'Empty', 'Abnormal', 'causing driver to feel to sleep and closing eyes often', 'No Accident', '80', 'Tumkur', 'Karnataka', '22:10:00', '17/07/2021'),
(9, 'KA-02-982732', 'Karnataka', 'KA0219939872631', 'Loading', 'Normal', 'head bobbing and inability to keep eyes open', 'No Accident', '135', 'Davanagere', 'Karnataka', '23:20:00', '16/07/2021'),
(10, 'KA-02-789272', 'Karnataka', 'KA0219979829381', 'Empty', 'Normal', 'The Driver common causes of excessive sleepiness are sleep deprivation captured. ', 'No Accident', '150', 'Mysore', 'Karnataka', '19:10:00', '17/07/2021'),
(11, 'KA-02-709821', 'Karnataka', 'KA0219987829384', 'Loading', 'Normal', 'The driver head found often to fall down on steering', 'No Accident', '160', 'Mandya', 'Karnataka', '21:17:00', '15/07/2021'),
(12, 'KA-02-901821', 'Karnataka', 'KA0219997617283', 'Empty', 'Normal', 'feeling of being sleepy and lethargic', 'No Accident', '156', 'Pune', 'Maharastra', '21:51:00', '17/07/2021'),
(13, 'AP-02-342892', 'Andra Pradesh', 'Ap0220176380313', 'Loading', 'Normal', 'The driver is smooking while driving vechile and feeling tired ', 'No Accident', '140', 'Nellore', 'Andrapradesh', '20:30:00', '15/07/2021'),
(14, 'AP-02-812112', 'Andra Pradesh', 'Ap0219819081313', 'Empty', 'Normal', 'Drowsiness found feeling abnormally sleepy during driving by putting head down', 'About to Accident', '130', 'Guntur', 'Andrapradesh', '19:20:00', '17/07/2021'),
(15, 'AP-02-412892', 'Andra Pradesh', 'Ap0219812538132', 'Loading', 'Normal', 'being unable to keep driver eyes open', 'No Accident', '111', 'Hindupoor', 'Andrapradesh', '21:15:00', '15/07/2021'),
(16, 'TN-02-928302', 'Tamilnadu', 'TN0219946189283', 'Empty', 'Normal', 'Feeling restless by closing eyes often while driving the vechile', 'No Accident', '130', 'Madurai', 'Tamil Nadu', '21:18:00', '17/07/2021');

-- --------------------------------------------------------

--
-- Table structure for table `remote_user_search_ratio_model`
--

CREATE TABLE IF NOT EXISTS `remote_user_search_ratio_model` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `names` varchar(300) NOT NULL,
  `ratio` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `remote_user_search_ratio_model`
--

INSERT INTO `remote_user_search_ratio_model` (`id`, `names`, `ratio`) VALUES
(1, 'Head Movement', '12.5'),
(2, 'Eye Blinking', '68.75'),
(3, 'Depression', '18.75');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
