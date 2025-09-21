-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 24, 2024 at 11:20 AM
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
-- Database: `ticketing`
--

-- --------------------------------------------------------

--
-- Table structure for table `chart`
--

CREATE TABLE `chart` (
  `id` int(11) NOT NULL,
  `category` varchar(50) NOT NULL,
  `sub_category` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chart`
--

INSERT INTO `chart` (`id`, `category`, `sub_category`) VALUES
(1, 'Netsuite', '4'),
(2, 'Defect', '1'),
(3, 'IT helpdesk', '1'),
(4, 'IT equpiment', '1');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `dept_id` int(8) NOT NULL,
  `department_name` varchar(90) NOT NULL,
  `short_depname` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`dept_id`, `department_name`, `short_depname`) VALUES
(1, 'Information Technology', 'IT'),
(2, 'Accounting', 'Accounting'),
(3, 'Credit and Collection', 'C&C'),
(4, 'Corporate Planning', 'Corporate'),
(5, 'Executive Committee', 'EXECOM'),
(6, 'Human Resources', 'HR');

-- --------------------------------------------------------

--
-- Table structure for table `kra_list`
--

CREATE TABLE `kra_list` (
  `kra_id` int(8) NOT NULL,
  `kra_type` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kra_list`
--

INSERT INTO `kra_list` (`kra_id`, `kra_type`) VALUES
(1, 'User Accessibility'),
(2, 'Support'),
(4, 'Device Performance'),
(6, 'b');

-- --------------------------------------------------------

--
-- Table structure for table `request`
--

CREATE TABLE `request` (
  `ticketno` int(8) NOT NULL,
  `userid` int(8) NOT NULL,
  `type_request` varchar(90) NOT NULL,
  `subsidiary` varchar(90) NOT NULL,
  `department` varchar(90) NOT NULL,
  `contact_no` varchar(90) NOT NULL,
  `subject_request` varchar(90) NOT NULL,
  `desc_request` longtext NOT NULL,
  `created_by` varchar(90) NOT NULL,
  `group_type` varchar(90) NOT NULL,
  `date_created` date NOT NULL,
  `datetime_created` timestamp NOT NULL DEFAULT current_timestamp(),
  `time_created` varchar(90) NOT NULL,
  `status_update` varchar(90) NOT NULL,
  `date_response` date NOT NULL,
  `datetime_response` varchar(90) NOT NULL,
  `time_response` varchar(90) NOT NULL,
  `actual_nohrs_response` float NOT NULL,
  `resolved_by` varchar(90) NOT NULL,
  `resolution` longtext NOT NULL,
  `due_date` date NOT NULL,
  `due_datetime` varchar(90) NOT NULL,
  `total_time_lapse` varchar(30) NOT NULL,
  `remaining_time_lapse` varchar(30) NOT NULL,
  `kra_type` varchar(90) NOT NULL,
  `category_type` varchar(90) NOT NULL,
  `subcategory` varchar(90) NOT NULL,
  `action_type` varchar(90) NOT NULL,
  `impact` varchar(90) NOT NULL,
  `urgency` varchar(90) NOT NULL,
  `priority` varchar(90) NOT NULL,
  `nohrs_response` varchar(30) NOT NULL,
  `nohrs_resolve` varchar(30) NOT NULL,
  `date_resolved` date NOT NULL,
  `datetime_resolve` varchar(90) NOT NULL,
  `time_resolve` varchar(90) NOT NULL,
  `actual_nohrs_resolve` float NOT NULL,
  `resolve_status` varchar(90) NOT NULL,
  `closed_by` varchar(90) NOT NULL,
  `datetime_closed` varchar(90) NOT NULL,
  `upload_file` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request`
--

INSERT INTO `request` (`ticketno`, `userid`, `type_request`, `subsidiary`, `department`, `contact_no`, `subject_request`, `desc_request`, `created_by`, `group_type`, `date_created`, `datetime_created`, `time_created`, `status_update`, `date_response`, `datetime_response`, `time_response`, `actual_nohrs_response`, `resolved_by`, `resolution`, `due_date`, `due_datetime`, `total_time_lapse`, `remaining_time_lapse`, `kra_type`, `category_type`, `subcategory`, `action_type`, `impact`, `urgency`, `priority`, `nohrs_response`, `nohrs_resolve`, `date_resolved`, `datetime_resolve`, `time_resolve`, `actual_nohrs_resolve`, `resolve_status`, `closed_by`, `datetime_closed`, `upload_file`) VALUES
(103, 12, 'Incident', 'Velox', 'Corporate Planning', '088833333', 'Unable to login ', 'Due to aunthenticator unable to login', 'Erika June Ramos', 'Software', '2024-08-27', '2024-08-27 03:13:56', '11:13 AM', 'Closed', '2024-08-27', '2024-08-27 11:21:53', '11:21 AM', 7, 'Jayson Alquiza', 'RESET PASSWORD               ', '2024-08-27', '2024-08-27 17:12:56', '05:59:00', '', 'User Accessibility', 'Software Application', 'Netsuite', 'Account Access/Permission', 'Affects User', 'Low', 'Low', '00:59', '05:00:00', '2024-08-27', '2024-08-27 11:24:06', '11:24 AM', 2, '', 'Jayson Alquiza', '2024-08-29 10:56:55', 0),
(104, 12, 'Incident', 'Velox', 'Corporate Planning', '088833333', 'Keyboard not function', 'Keys are not functioning anymore', 'Erika June Ramos', 'Software', '2024-08-27', '2024-08-27 03:17:10', '11:17 AM', 'Resolved', '2024-08-27', '2024-08-27 11:28:06', '11:28 AM', 10, 'Jayson Alquiza', 'not valid request', '2024-08-27', '2024-08-27 12:47:10', '01:30:00', '', 'Support', 'Software Application', 'Netsuite', 'Account Creation', 'Affects Business', 'Low', 'Critical', '00:30', '01:00:00', '2024-08-29', '2024-08-29 10:56:41', '10:56 AM', 2848, '', '', '', 0),
(105, 11, 'Incident', 'Velox', 'Credit and Collection', '988888222', 'CAR error', 'unable to liquidate CAR', 'Pio Cid III', 'Software', '2024-08-27', '2024-08-27 03:19:03', '11:19 AM', 'On Hold', '2024-08-29', '2024-08-29 10:55:01', '10:55 AM', 2855, 'Jayson Alquiza', '', '2024-08-29', '2024-08-27 13:49:03', '02:30:00', '', '', '', '', '', 'Affects Department', 'Normal', 'High', '00:30', '02:00:00', '0000-00-00', '', '', 0, '', '', '', 0),
(106, 13, 'Incident', 'Velox', 'Accounting', '9000444', 'PR unable to approve', 'PR error wrong approval assigned', 'Loui Agsoy', 'Software', '2024-08-29', '2024-08-29 00:38:17', '08:38 AM', 'On Hold', '2024-08-29', '2024-08-29 10:55:58', '10:55 AM', 137, 'Margie Tirol', '', '2024-08-29', '2024-08-29 14:37:17', '05:59:00', '', '', '', '', '', 'Affects User', 'Normal', 'Low', '00:59', '05:00:00', '0000-00-00', '', '', 0, '', '', '', 0),
(107, 13, 'Incident', 'Velox', 'Accounting', '9000444', 'Keyboard not function', 'please evaluate\r\n', 'Loui Agsoy', 'Hardware', '2024-08-29', '2024-08-29 00:55:06', '08:55 AM', 'Reassigned', '2024-08-30', '2024-08-30 11:39:40', '11:39 AM', 1604, 'Charmange Janubas', '', '2024-08-30', '2024-08-29 10:25:06', '01:30:00', '', '', '', '', '', 'Affects Business', 'Urgent', 'Critical', '00:30', '01:00:00', '0000-00-00', '', '', 0, '', '', '', 0),
(108, 13, 'Incident', 'Velox', 'Accounting', '9000444', 'mouse rightlick defective', 'mouse rightlick defective', 'Loui Agsoy', '', '2024-08-29', '2024-08-29 02:30:25', '10:30 AM', 'Open', '0000-00-00', '', '', 0, '', '', '0000-00-00', '', '', '', '', '', '', '', '', '', '', '', '', '0000-00-00', '', '', 0, '', '', '', 0),
(109, 13, 'Incident', 'Velox', 'Accounting', '9000444', 'reset MS outlook', 'Please help us to reset', 'Loui Agsoy', 'Hardware', '2024-08-29', '2024-08-29 02:35:12', '10:35 AM', 'Acknowledge', '2024-09-06', '2024-09-06 16:00:44', '04:00 PM', 11845, 'Jesan Rey Divino', '', '2024-09-06', '2024-08-29 16:34:12', '05:59:00', '', '', '', '', '', 'Affects User', 'Low', 'Low', '00:59', '05:00:00', '0000-00-00', '', '', 0, '', '', '', 0),
(110, 12, 'Incident', 'Velox', 'Corporate Planning', '088833333', 'netsuite', 'netsuite concern', 'Erika June Ramos', 'Software', '2024-08-29', '2024-08-29 08:17:39', '04:17 PM', 'Work in Progress', '2024-08-29', '2024-08-29 16:24:31', '04:24 PM', 6, 'Margie Tirol', '', '2024-08-29', '2024-08-29 17:47:39', '01:30:00', '', '', '', '', '', 'Affects Business', 'Normal', 'Critical', '00:30', '01:00:00', '0000-00-00', '', '', 0, '', '', '', 1),
(111, 12, 'Incident', 'Velox', 'Corporate Planning', '088833333', 'email', 'email', 'Erika June Ramos', 'Hardware', '2024-08-29', '2024-08-29 08:52:29', '04:52 PM', 'Work in Progress', '2024-08-29', '2024-08-29 16:53:41', '04:53 PM', 1, 'Ronaldo Agad', '', '2024-08-29', '2024-08-29 19:51:29', '02:59:00', '', '', '', '', '', 'Affects Group', 'Normal', 'Normal', '00:59', '02:00:00', '0000-00-00', '', '', 0, '', '', '', 0),
(112, 11, 'User Client Support', 'Velox', 'Credit and Collection', '091622991', 'pa ayo ko projector', 'guba ang projector sa opal', 'Pio Cid III', '', '2024-09-10', '2024-09-10 02:22:14', '10:22 AM', 'Open', '0000-00-00', '', '', 0, '', '', '0000-00-00', '', '', '', '', '', '', '', '', '', '', '', '', '0000-00-00', '', '', 0, '', '', '', 0),
(113, 11, 'Service Request', 'Velox', 'Credit and Collection', '09263555', 'pa balhin ko sa printer', 'mo balhin meg office palihug ko pa transfer sa printer', 'Pio Cid III', '', '2024-09-10', '2024-09-10 02:22:55', '10:22 AM', 'Open', '0000-00-00', '', '', 0, '', '', '0000-00-00', '', '', '', '', '', '', '', '', '', '', '', '', '0000-00-00', '', '', 0, '', '', '', 0),
(114, 11, 'Incident', 'Velox', 'Credit and Collection', '988888222', 'Save search error', 'Not found save search', 'Pio Cid III', '', '2024-09-11', '2024-09-11 00:09:47', '08:09 AM', 'Open', '0000-00-00', '', '', 0, '', '', '0000-00-00', '', '', '', '', '', '', '', '', '', '', '', '', '0000-00-00', '', '', 0, '', '', '', 1),
(115, 11, 'Service Request', 'Velox', 'Credit and Collection', '988888222', 'ssss', 'dsdsdfsdsdfsdfsd', 'Pio Cid III', '', '2024-09-17', '2024-09-17 08:59:56', '04:59 PM', 'Open', '0000-00-00', '', '', 0, '', '', '0000-00-00', '', '', '', '', '', '', '', '', '', '', '', '', '0000-00-00', '', '', 0, '', '', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `request_details`
--

CREATE TABLE `request_details` (
  `id` int(8) NOT NULL,
  `ticketno` int(8) NOT NULL,
  `status_update` varchar(90) NOT NULL,
  `work_progress` longtext NOT NULL,
  `attendedby` varchar(90) NOT NULL,
  `reptype` int(2) NOT NULL COMMENT 'reply type either 1 user 2 support',
  `dateonly` date NOT NULL,
  `datetimeonly` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `timeonly` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_details`
--

INSERT INTO `request_details` (`id`, `ticketno`, `status_update`, `work_progress`, `attendedby`, `reptype`, `dateonly`, `datetimeonly`, `timeonly`) VALUES
(238, 103, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-27', '2024-08-27 11:21:53', '11:21 AM'),
(239, 103, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-27', '2024-08-27 11:21:53', ''),
(240, 103, 'Resolved', 'RESET PASSWORD               ', 'Jayson Alquiza', 2, '2024-08-27', '2024-08-27 11:24:06', '11:24 AM'),
(241, 104, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-27', '2024-08-27 11:28:06', '11:28 AM'),
(242, 104, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-27', '2024-08-27 11:28:06', ''),
(243, 105, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 10:55:01', '10:55 AM'),
(244, 105, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 10:55:01', ''),
(245, 106, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 10:55:58', '10:55 AM'),
(246, 106, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Margie Tirol', 2, '2024-08-29', '2024-08-29 10:55:58', ''),
(247, 104, 'Resolved', 'not valid request', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 10:56:41', '10:56 AM'),
(248, 103, 'Closed', 'Your ticket is tagged as closed.                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 10:56:55', '10:56 AM'),
(249, 106, 'On Hold', 'We currently on hold your ticket.                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 11:00:42', ''),
(250, 105, 'On Hold', 'We currently on hold your ticket.                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 11:00:56', ''),
(251, 105, 'On Hold', 'We currently on hold your ticket.      11111              ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 11:01:09', ''),
(252, 105, 'On Hold', 'We currently on hold your ticket.                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 11:23:33', ''),
(253, 110, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 16:24:31', '04:24 PM'),
(254, 110, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Margie Tirol', 2, '2024-08-29', '2024-08-29 16:24:31', ''),
(255, 110, 'Work in Progress', 'Dear Client User,\r\n\r\nWe would like to inform you that we are now attending your concern. \r\n\r\nThank you                                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 16:24:57', '04:24 PM'),
(256, 111, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 16:53:42', '04:53 PM'),
(257, 111, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Ronaldo Agad', 2, '2024-08-29', '2024-08-29 16:53:42', ''),
(258, 111, 'Work in Progress', 'Dear Client User,\r\n\r\nWe would like to inform you that we are now attending your concern. \r\n\r\nThank you                                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 16:54:26', '04:54 PM'),
(259, 111, 'On Hold', 'We currently on hold your ticket.                    ', 'Jayson Alquiza', 2, '2024-08-29', '2024-08-29 16:54:38', ''),
(260, 107, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-08-30', '2024-08-30 11:39:40', '11:39 AM'),
(261, 107, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Ronaldo Agad', 2, '2024-08-30', '2024-08-30 11:39:40', ''),
(262, 107, 'On Hold', 'We currently on hold your ticket.                    ', 'Jayson Alquiza', 2, '2024-08-30', '2024-08-30 11:40:08', ''),
(263, 107, 'Work in Progress', 'Dear Client User,\r\n\r\nWe would like to inform you that we are now attending your concern. \r\n\r\nThank you                                    ', 'Jayson Alquiza', 2, '2024-08-30', '2024-08-30 11:40:18', '11:40 AM'),
(264, 111, 'Work in Progress', 'Dear Client User,\r\n\r\nWe would like to inform you that we are now attending your concern. \r\n\r\nThank you                                    ', 'Jayson Alquiza', 2, '2024-08-30', '2024-08-30 15:03:04', '03:03 PM'),
(265, 109, 'Acknowledge', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jayson Alquiza', 2, '2024-09-06', '2024-09-06 16:00:44', '04:00 PM'),
(266, 109, 'Assign', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.                            ', 'Jesan Rey Divino', 2, '2024-09-06', '2024-09-06 16:00:44', ''),
(267, 107, 'Reassigned', 'Your ticket reassign to <b>Charmange Janubas of (Hardware) </b> team.', 'Jayson Alquiza', 2, '2024-09-06', '2024-09-06 16:19:44', '');

-- --------------------------------------------------------

--
-- Table structure for table `request_reassign_details`
--

CREATE TABLE `request_reassign_details` (
  `reassign_id` int(8) NOT NULL,
  `ticketno` int(8) NOT NULL,
  `reassign_by` varchar(90) NOT NULL,
  `reason_reassigned` varchar(90) NOT NULL,
  `origin_group` varchar(90) NOT NULL,
  `origin_techsupport` varchar(90) NOT NULL,
  `assign_group` varchar(90) NOT NULL,
  `assign_to` varchar(90) NOT NULL,
  `date_reassigned` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_reassign_details`
--

INSERT INTO `request_reassign_details` (`reassign_id`, `ticketno`, `reassign_by`, `reason_reassigned`, `origin_group`, `origin_techsupport`, `assign_group`, `assign_to`, `date_reassigned`) VALUES
(4, 107, 'Jayson Alquiza', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our ', 'Hardware', 'Ronaldo Agad', 'Hardware', 'Charmange Janubas', '2024-09-06 08:19:44');

-- --------------------------------------------------------

--
-- Table structure for table `request_type`
--

CREATE TABLE `request_type` (
  `request_id` int(8) NOT NULL,
  `request_type` varchar(90) NOT NULL,
  `request_type_desc` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_type`
--

INSERT INTO `request_type` (`request_id`, `request_type`, `request_type_desc`) VALUES
(1, 'Incident', 'Records all incident report like system down or network down accidentally or intentional'),
(2, 'Service Request', 'To support the client user by request transfer files or reset password'),
(3, 'User Client Support', 'Records all request client end user support like transfer files or transfer PC not totally');

-- --------------------------------------------------------

--
-- Table structure for table `request_uploadfiles`
--

CREATE TABLE `request_uploadfiles` (
  `upload_id` int(8) NOT NULL,
  `ticketno` int(8) NOT NULL,
  `file_name` varchar(90) NOT NULL,
  `file_desc` varchar(90) NOT NULL,
  `upload_date` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_uploadfiles`
--

INSERT INTO `request_uploadfiles` (`upload_id`, `ticketno`, `file_name`, `file_desc`, `upload_date`) VALUES
(20, 110, 'Velox Flow Chart 8-21-2024.pdf', '20240829101739_Velox Flow Chart 8-21-2024.pdf', '2024-08-29 16:17:39'),
(21, 114, 'FOR SAVE SEARCH REFERENCE.png', '20240911020947_FOR SAVE SEARCH REFERENCE.png', '2024-09-11 08:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `service_actiontype`
--

CREATE TABLE `service_actiontype` (
  `action_id` int(8) NOT NULL,
  `subcat_id` int(8) NOT NULL,
  `action_type` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_actiontype`
--

INSERT INTO `service_actiontype` (`action_id`, `subcat_id`, `action_type`) VALUES
(3, 4, 'Account Access/Permission'),
(4, 4, 'Account Creation'),
(6, 5, 'Backup Email'),
(7, 5, 'New Email Account'),
(8, 1, 'Installation/Setup'),
(9, 1, 'Preventive Maintenance'),
(10, 1, 'Problem/Issue/Concern'),
(11, 2, 'Request for Toner Ink');

-- --------------------------------------------------------

--
-- Table structure for table `service_category`
--

CREATE TABLE `service_category` (
  `catid` int(8) NOT NULL,
  `category_type` varchar(90) NOT NULL,
  `cat_description` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_category`
--

INSERT INTO `service_category` (`catid`, `category_type`, `cat_description`) VALUES
(1, 'Hardware', 'Hardware including printer'),
(2, 'Network', 'For all network related concern'),
(3, 'Security', 'Cyber security'),
(4, 'Software Application', 'to all application concern');

-- --------------------------------------------------------

--
-- Table structure for table `service_subcat`
--

CREATE TABLE `service_subcat` (
  `subcat_id` int(8) NOT NULL,
  `catid` int(8) NOT NULL,
  `sub_category` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_subcat`
--

INSERT INTO `service_subcat` (`subcat_id`, `catid`, `sub_category`) VALUES
(1, 1, 'IT Equipment'),
(2, 1, 'Printer'),
(4, 4, 'Netsuite'),
(5, 4, 'Email'),
(6, 4, 'Operating System'),
(8, 2, 'Network Firewall'),
(9, 2, 'Network sophos');

-- --------------------------------------------------------

--
-- Table structure for table `severity`
--

CREATE TABLE `severity` (
  `severity_id` int(8) NOT NULL,
  `severity_type` varchar(90) NOT NULL,
  `priority_type` varchar(90) NOT NULL,
  `severity_type_desc` varchar(90) NOT NULL,
  `response_hrs` varchar(30) NOT NULL,
  `resolution_hrs` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `severity`
--

INSERT INTO `severity` (`severity_id`, `severity_type`, `priority_type`, `severity_type_desc`, `response_hrs`, `resolution_hrs`) VALUES
(1, 'Low', 'Low', 'Not totally urgent or high', '00:59', '05:00:00'),
(2, 'Normal', 'Normal', 'Normal total 8hrs to response and close the issue', '00:59', '02:00:00'),
(3, 'High', 'High', 'Important', '00:30', '02:00:00'),
(4, 'Urgent', 'Critical', 'High important top priority', '00:30', '01:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `severity_affect`
--

CREATE TABLE `severity_affect` (
  `affect_id` int(8) NOT NULL,
  `priority_type` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `severity_affect`
--

INSERT INTO `severity_affect` (`affect_id`, `priority_type`) VALUES
(1, 'Critical'),
(2, 'High'),
(3, 'Normal'),
(4, 'Low');

-- --------------------------------------------------------

--
-- Table structure for table `severity_impact`
--

CREATE TABLE `severity_impact` (
  `impact_id` int(8) NOT NULL,
  `impact` varchar(90) NOT NULL,
  `description` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `severity_impact`
--

INSERT INTO `severity_impact` (`impact_id`, `impact`, `description`) VALUES
(1, 'Affects Business', 'Affects normal business'),
(2, 'Affects Department', 'Affects a department'),
(3, 'Affects Group', 'Affects group or people'),
(4, 'Affects user', 'Affects individual user');

-- --------------------------------------------------------

--
-- Table structure for table `severity_matrix`
--

CREATE TABLE `severity_matrix` (
  `id` int(8) NOT NULL,
  `impact` varchar(90) NOT NULL,
  `urgency_high` varchar(90) NOT NULL,
  `urgency_low` varchar(90) NOT NULL,
  `urgency_normal` varchar(90) NOT NULL,
  `urgency_urgent` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `severity_matrix`
--

INSERT INTO `severity_matrix` (`id`, `impact`, `urgency_high`, `urgency_low`, `urgency_normal`, `urgency_urgent`) VALUES
(1, 'Affects Business', 'Critical', 'Critical', 'Critical', 'Critical'),
(2, 'Affects Department', 'Critical', 'High', 'High', 'Critical'),
(3, 'Affects Group', 'High', 'Normal', 'Normal', 'Critical'),
(4, 'Affects User', 'Normal', 'Low', 'Low', 'High');

-- --------------------------------------------------------

--
-- Table structure for table `severity_result`
--

CREATE TABLE `severity_result` (
  `id` int(8) NOT NULL,
  `affected_impact` varchar(90) NOT NULL,
  `urgency_type` varchar(90) NOT NULL,
  `priority_results` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `severity_result`
--

INSERT INTO `severity_result` (`id`, `affected_impact`, `urgency_type`, `priority_results`) VALUES
(1, 'Affects User', 'Urgent', 'High'),
(2, 'Affects User', 'Low', 'Low'),
(3, 'Affects User', 'Normal', 'Low'),
(4, 'Affects User', 'High', 'Normal'),
(5, 'Affects Group', 'High', 'High'),
(6, 'Affects Group', 'Low', 'Normal'),
(7, 'Affects Group', 'Normal', 'Normal'),
(8, 'Affects Group', 'Urgent', 'Critical'),
(9, 'Affects Department', 'High', 'Critical'),
(10, 'Affects Department', 'Low', 'High'),
(11, 'Affects Department', 'Normal', 'High'),
(12, 'Affects Department', 'Urgent', 'Critical'),
(13, 'Affects Business', 'High', 'Critical'),
(14, 'Affects Business', 'Low', 'Critical'),
(15, 'Affects Business', 'Normal', 'Critical'),
(16, 'Affects Business', 'Urgent', 'Critical');

-- --------------------------------------------------------

--
-- Table structure for table `subsidiary`
--

CREATE TABLE `subsidiary` (
  `subsidiary_id` int(8) NOT NULL,
  `subsidiary_name` varchar(90) NOT NULL,
  `short_name` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subsidiary`
--

INSERT INTO `subsidiary` (`subsidiary_id`, `subsidiary_name`, `short_name`) VALUES
(1, 'Generic', 'Generic'),
(2, 'Velox Energy Phils', 'Velox'),
(3, 'Good Force Trading Inc.', 'GFTI'),
(4, 'Cailum Holdings Corp.', 'Cailum');

-- --------------------------------------------------------

--
-- Table structure for table `support_group`
--

CREATE TABLE `support_group` (
  `sg_id` int(8) NOT NULL,
  `group_remark` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `support_group`
--

INSERT INTO `support_group` (`sg_id`, `group_remark`) VALUES
(1, 'Client'),
(2, 'Helpdesk'),
(3, 'Hardware'),
(5, 'Software'),
(6, 'Operation');

-- --------------------------------------------------------

--
-- Table structure for table `template_format`
--

CREATE TABLE `template_format` (
  `tempid` int(8) NOT NULL,
  `location_format` varchar(90) NOT NULL,
  `format_remarks` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `template_format`
--

INSERT INTO `template_format` (`tempid`, `location_format`, `format_remarks`) VALUES
(1, 'Acknowledgement', 'Dear Client User,\r\n\r\nWe want to inform you that we have received your ticket/concern. Our support team operates on First In, First Our support\r\nbasis to ensure fairness and efficiency in addressing  request. We will keep you posted we appreciate your patience.\r\n\r\nThank you for reaching us.'),
(2, 'Work in Progress', 'Dear Client User,\r\n\r\nWe would like to inform you that we are now attending your concern. \r\n\r\nThank you                    '),
(3, 'On Hold', 'We currently on hold your ticket.'),
(4, 'Resolved', 'Hi User,\r\n\r\nWe already resolved your concern, we found out solution of the following:\r\n\r\nThank you'),
(5, 'Closed', 'Your ticket is tagged as closed.');

-- --------------------------------------------------------

--
-- Table structure for table `user_list`
--

CREATE TABLE `user_list` (
  `userid` int(8) NOT NULL,
  `first_name` varchar(90) NOT NULL,
  `last_name` varchar(90) NOT NULL,
  `middle_name` varchar(90) NOT NULL,
  `sg_id` int(8) NOT NULL COMMENT 'support group id',
  `dept_id` int(8) NOT NULL,
  `subsidiary_id` int(8) NOT NULL,
  `contact_no` varchar(90) NOT NULL,
  `user_login` varchar(90) NOT NULL,
  `user_password` longtext NOT NULL,
  `user_status` varchar(90) NOT NULL,
  `date_register` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_list`
--

INSERT INTO `user_list` (`userid`, `first_name`, `last_name`, `middle_name`, `sg_id`, `dept_id`, `subsidiary_id`, `contact_no`, `user_login`, `user_password`, `user_status`, `date_register`) VALUES
(1, 'Admin', 'Helpdesk', 'Admin', 2, 1, 1, '091100000', 'adminhelpdesk@helpdesk.com', 'Qwerty01', 'Active', '2024-03-16 11:13:32'),
(4, 'Jayson', 'Alquiza', 'Manego', 5, 1, 4, '0981188888', 'jalquiza@cailumholdings.com', 'Qwerty01', 'Active', '2024-03-16 11:13:46'),
(5, 'Ronaldo', 'Agad', 'Dom', 3, 1, 4, '89933111', 'rongads@cailum.com', 'Qwerty01', 'Active', '2024-03-16 11:18:42'),
(6, 'Jesan Rey', 'Divino', 'Divino', 3, 1, 3, '667777tt', 'jesandivino@gfti.com', 'Qwerty01', 'Active', '2024-03-16 11:15:50'),
(7, 'Winelston', 'Tabunan', 'Tabunan', 6, 1, 2, '98883383', 'tabunan@velox.com', 'Qwerty01', 'Active', '2024-03-16 11:21:47'),
(8, 'Charmange', 'Janubas', 'Janubas', 3, 1, 2, '66565656', 'janubas@velox.com', 'Qwerty01', 'Active', '2024-03-16 11:19:20'),
(9, 'Nilo', 'Arances', 'Arances', 6, 1, 2, '09882222', 'arances@velox.com', 'Qwerty01', 'Active', '2024-03-16 11:22:47'),
(10, 'Margie', 'Tirol', 'Tirol', 5, 1, 4, '09887287222', 'tirol@cailum.com', 'Qwerty01', 'Active', '2024-03-16 11:22:47'),
(11, 'Pio', 'Cid III', 'Cid', 1, 3, 2, '988888222', 'cid@velox.com', 'Qwerty01', 'Active', '2024-03-16 11:26:52'),
(12, 'Erika June', 'Ramos', 'Ramos', 1, 4, 2, '088833333', 'ramos@velox.com', 'Qwerty01', 'Active', '2024-03-16 11:28:29'),
(13, 'Loui', 'Agsoy', 'Agsoy', 1, 2, 2, '9000444', 'agsoy@velox.com', 'Qwerty01', 'Active', '2024-03-16 11:28:29'),
(14, 'Raymundo', 'Abejuela', 'R', 5, 1, 4, '656666', 'raymuno@cailum.com', 'Qwerty01', 'Active', '2024-08-29 17:39:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chart`
--
ALTER TABLE `chart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`dept_id`);

--
-- Indexes for table `kra_list`
--
ALTER TABLE `kra_list`
  ADD PRIMARY KEY (`kra_id`);

--
-- Indexes for table `request`
--
ALTER TABLE `request`
  ADD PRIMARY KEY (`ticketno`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `request_details`
--
ALTER TABLE `request_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticketno` (`ticketno`);

--
-- Indexes for table `request_reassign_details`
--
ALTER TABLE `request_reassign_details`
  ADD PRIMARY KEY (`reassign_id`),
  ADD KEY `ticketno` (`ticketno`);

--
-- Indexes for table `request_type`
--
ALTER TABLE `request_type`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `request_uploadfiles`
--
ALTER TABLE `request_uploadfiles`
  ADD PRIMARY KEY (`upload_id`),
  ADD KEY `ticketno` (`ticketno`);

--
-- Indexes for table `service_actiontype`
--
ALTER TABLE `service_actiontype`
  ADD PRIMARY KEY (`action_id`),
  ADD KEY `subcat_id` (`subcat_id`);

--
-- Indexes for table `service_category`
--
ALTER TABLE `service_category`
  ADD PRIMARY KEY (`catid`);

--
-- Indexes for table `service_subcat`
--
ALTER TABLE `service_subcat`
  ADD PRIMARY KEY (`subcat_id`),
  ADD KEY `catid` (`catid`);

--
-- Indexes for table `severity`
--
ALTER TABLE `severity`
  ADD PRIMARY KEY (`severity_id`);

--
-- Indexes for table `severity_affect`
--
ALTER TABLE `severity_affect`
  ADD PRIMARY KEY (`affect_id`);

--
-- Indexes for table `severity_impact`
--
ALTER TABLE `severity_impact`
  ADD PRIMARY KEY (`impact_id`);

--
-- Indexes for table `severity_matrix`
--
ALTER TABLE `severity_matrix`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `severity_result`
--
ALTER TABLE `severity_result`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subsidiary`
--
ALTER TABLE `subsidiary`
  ADD PRIMARY KEY (`subsidiary_id`);

--
-- Indexes for table `support_group`
--
ALTER TABLE `support_group`
  ADD PRIMARY KEY (`sg_id`);

--
-- Indexes for table `template_format`
--
ALTER TABLE `template_format`
  ADD PRIMARY KEY (`tempid`);

--
-- Indexes for table `user_list`
--
ALTER TABLE `user_list`
  ADD PRIMARY KEY (`userid`),
  ADD KEY `sg_id` (`sg_id`),
  ADD KEY `subsidiary_id` (`subsidiary_id`),
  ADD KEY `dept_id` (`dept_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chart`
--
ALTER TABLE `chart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `dept_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `kra_list`
--
ALTER TABLE `kra_list`
  MODIFY `kra_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `request`
--
ALTER TABLE `request`
  MODIFY `ticketno` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `request_details`
--
ALTER TABLE `request_details`
  MODIFY `id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=268;

--
-- AUTO_INCREMENT for table `request_reassign_details`
--
ALTER TABLE `request_reassign_details`
  MODIFY `reassign_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `request_type`
--
ALTER TABLE `request_type`
  MODIFY `request_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `request_uploadfiles`
--
ALTER TABLE `request_uploadfiles`
  MODIFY `upload_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `service_actiontype`
--
ALTER TABLE `service_actiontype`
  MODIFY `action_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `service_category`
--
ALTER TABLE `service_category`
  MODIFY `catid` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `service_subcat`
--
ALTER TABLE `service_subcat`
  MODIFY `subcat_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `severity`
--
ALTER TABLE `severity`
  MODIFY `severity_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `severity_affect`
--
ALTER TABLE `severity_affect`
  MODIFY `affect_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `severity_impact`
--
ALTER TABLE `severity_impact`
  MODIFY `impact_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `severity_matrix`
--
ALTER TABLE `severity_matrix`
  MODIFY `id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `severity_result`
--
ALTER TABLE `severity_result`
  MODIFY `id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `subsidiary`
--
ALTER TABLE `subsidiary`
  MODIFY `subsidiary_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `support_group`
--
ALTER TABLE `support_group`
  MODIFY `sg_id` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `template_format`
--
ALTER TABLE `template_format`
  MODIFY `tempid` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user_list`
--
ALTER TABLE `user_list`
  MODIFY `userid` int(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `request`
--
ALTER TABLE `request`
  ADD CONSTRAINT `request_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `user_list` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `request_details`
--
ALTER TABLE `request_details`
  ADD CONSTRAINT `request_details_ibfk_1` FOREIGN KEY (`ticketno`) REFERENCES `request` (`ticketno`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `request_reassign_details`
--
ALTER TABLE `request_reassign_details`
  ADD CONSTRAINT `request_reassign_details_ibfk_1` FOREIGN KEY (`ticketno`) REFERENCES `request` (`ticketno`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `request_uploadfiles`
--
ALTER TABLE `request_uploadfiles`
  ADD CONSTRAINT `request_uploadfiles_ibfk_1` FOREIGN KEY (`ticketno`) REFERENCES `request` (`ticketno`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `service_actiontype`
--
ALTER TABLE `service_actiontype`
  ADD CONSTRAINT `service_actiontype_ibfk_1` FOREIGN KEY (`subcat_id`) REFERENCES `service_subcat` (`subcat_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `service_subcat`
--
ALTER TABLE `service_subcat`
  ADD CONSTRAINT `service_subcat_ibfk_1` FOREIGN KEY (`catid`) REFERENCES `service_category` (`catid`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_list`
--
ALTER TABLE `user_list`
  ADD CONSTRAINT `user_list_ibfk_1` FOREIGN KEY (`sg_id`) REFERENCES `support_group` (`sg_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_list_ibfk_2` FOREIGN KEY (`subsidiary_id`) REFERENCES `subsidiary` (`subsidiary_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_list_ibfk_3` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
