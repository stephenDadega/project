-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for hostel_dbms
CREATE DATABASE IF NOT EXISTS `hostel_dbms` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hostel_dbms`;

-- Dumping structure for table hostel_dbms.allocations
CREATE TABLE IF NOT EXISTS `allocations` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `room_id` int DEFAULT NULL,
  `allocation_date` date DEFAULT NULL,
  `checkout_date` date DEFAULT NULL,
  PRIMARY KEY (`allocation_id`),
  KEY `student_id` (`student_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `allocations_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `allocations_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.allocations: ~20 rows (approximately)
DELETE FROM `allocations`;
INSERT INTO `allocations` (`allocation_id`, `student_id`, `room_id`, `allocation_date`, `checkout_date`) VALUES
	(2, 1, 1, '2026-03-01', NULL),
	(3, 2, 1, '2026-03-01', NULL),
	(4, 3, 2, '2026-03-02', NULL),
	(5, 4, 2, '2026-03-02', NULL),
	(6, 5, 3, '2026-03-03', NULL),
	(7, 6, 3, '2026-03-03', NULL),
	(8, 7, 4, '2026-03-04', NULL),
	(9, 8, 4, '2026-03-04', NULL),
	(10, 9, 5, '2026-03-05', NULL),
	(11, 10, 5, '2026-03-05', NULL),
	(12, 11, 6, '2026-03-06', NULL),
	(13, 12, 6, '2026-03-06', NULL),
	(14, 13, 7, '2026-03-07', NULL),
	(15, 14, 7, '2026-03-07', NULL),
	(16, 15, 8, '2026-03-08', NULL),
	(17, 16, 8, '2026-03-08', NULL),
	(18, 17, 9, '2026-03-09', NULL),
	(19, 18, 9, '2026-03-09', NULL),
	(20, 19, 10, '2026-03-10', NULL),
	(21, 20, 10, '2026-03-10', NULL);

-- Dumping structure for table hostel_dbms.complaints
CREATE TABLE IF NOT EXISTS `complaints` (
  `complaint_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `complaint_text` text,
  `complaint_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`complaint_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `complaints_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.complaints: ~30 rows (approximately)
DELETE FROM `complaints`;
INSERT INTO `complaints` (`complaint_id`, `student_id`, `complaint_text`, `complaint_date`, `status`) VALUES
	(1, 1, 'Room light not working', '2026-03-01', 'Pending'),
	(2, 2, 'Water shortage in bathroom', '2026-03-01', 'Resolved'),
	(3, 3, 'Fan making noise', '2026-03-02', 'Pending'),
	(4, 4, 'Broken chair in room', '2026-03-02', 'Resolved'),
	(5, 5, 'WiFi very slow', '2026-03-03', 'Pending'),
	(6, 6, 'Mosquito problem', '2026-03-03', 'Pending'),
	(7, 7, 'Bathroom door damaged', '2026-03-04', 'Resolved'),
	(8, 8, 'Electric socket not working', '2026-03-04', 'Pending'),
	(9, 9, 'Room too hot at night', '2026-03-05', 'Pending'),
	(10, 10, 'Water heater faulty', '2026-03-05', 'Resolved'),
	(11, 11, 'Noise from next room', '2026-03-06', 'Pending'),
	(12, 12, 'Broken window', '2026-03-06', 'Resolved'),
	(13, 13, 'Bed frame loose', '2026-03-07', 'Pending'),
	(14, 14, 'Dirty corridor', '2026-03-07', 'Resolved'),
	(15, 15, 'Air conditioner not cooling', '2026-03-08', 'Pending'),
	(16, 16, 'Room smells bad', '2026-03-08', 'Pending'),
	(17, 17, 'Fan stopped working', '2026-03-09', 'Resolved'),
	(18, 18, 'Lights flickering', '2026-03-09', 'Pending'),
	(19, 19, 'Internet disconnected often', '2026-03-10', 'Pending'),
	(20, 20, 'Broken table', '2026-03-10', 'Resolved'),
	(21, 21, 'Water leakage in bathroom', '2026-03-11', 'Pending'),
	(22, 22, 'Window cannot close properly', '2026-03-11', 'Resolved'),
	(23, 23, 'Room lock damaged', '2026-03-12', 'Pending'),
	(24, 24, 'Bathroom sink clogged', '2026-03-12', 'Resolved'),
	(25, 25, 'Laundry area dirty', '2026-03-13', 'Pending'),
	(26, 26, 'Bed mattress uncomfortable', '2026-03-13', 'Pending'),
	(27, 27, 'Dust in room', '2026-03-14', 'Resolved'),
	(28, 28, 'Room door squeaking', '2026-03-14', 'Pending'),
	(29, 29, 'Hot water not available', '2026-03-15', 'Pending'),
	(30, 30, 'Electricity outage', '2026-03-15', 'Resolved');

-- Dumping structure for table hostel_dbms.maintenance
CREATE TABLE IF NOT EXISTS `maintenance` (
  `maintenance_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int DEFAULT NULL,
  `issue_description` text,
  `reported_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  PRIMARY KEY (`maintenance_id`),
  KEY `room_id` (`room_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `maintenance_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`),
  CONSTRAINT `maintenance_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.maintenance: ~10 rows (approximately)
DELETE FROM `maintenance`;
INSERT INTO `maintenance` (`maintenance_id`, `room_id`, `issue_description`, `reported_date`, `status`, `staff_id`) VALUES
	(1, 1, 'Broken light bulb', '2026-03-05', 'Fixed', 5),
	(2, 2, 'Leaking sink', '2026-03-06', 'Pending', 5),
	(3, 3, 'Air conditioner not working', '2026-03-06', 'In Progress', 5),
	(4, 4, 'Door lock damaged', '2026-03-07', 'Fixed', 5),
	(5, 5, 'Water heater faulty', '2026-03-08', 'Pending', 5),
	(6, 6, 'Window broken', '2026-03-08', 'Fixed', 5),
	(7, 7, 'Electric socket damaged', '2026-03-09', 'In Progress', 5),
	(8, 8, 'Bed frame loose', '2026-03-10', 'Pending', 5),
	(9, 9, 'Fan not spinning', '2026-03-11', 'Fixed', 5),
	(10, 10, 'Bathroom pipe leaking', '2026-03-12', 'In Progress', 5);

-- Dumping structure for table hostel_dbms.payments
CREATE TABLE IF NOT EXISTS `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.payments: ~50 rows (approximately)
DELETE FROM `payments`;
INSERT INTO `payments` (`payment_id`, `student_id`, `amount`, `payment_date`, `payment_method`, `payment_status`) VALUES
	(1, 1, 500.00, '2026-03-01', 'Cash', 'Paid'),
	(2, 2, 500.00, '2026-03-01', 'Cash', 'Paid'),
	(3, 3, 500.00, '2026-03-02', 'Mobile Money', 'Paid'),
	(4, 4, 500.00, '2026-03-02', 'Cash', 'Paid'),
	(5, 5, 500.00, '2026-03-03', 'Mobile Money', 'Paid'),
	(6, 6, 500.00, '2026-03-03', 'Cash', 'Paid'),
	(7, 7, 500.00, '2026-03-04', 'Bank Transfer', 'Paid'),
	(8, 8, 500.00, '2026-03-04', 'Cash', 'Paid'),
	(9, 9, 500.00, '2026-03-05', 'Mobile Money', 'Paid'),
	(10, 10, 500.00, '2026-03-05', 'Cash', 'Paid'),
	(11, 11, 500.00, '2026-03-06', 'Mobile Money', 'Paid'),
	(12, 12, 500.00, '2026-03-06', 'Cash', 'Paid'),
	(13, 13, 500.00, '2026-03-07', 'Bank Transfer', 'Paid'),
	(14, 14, 500.00, '2026-03-07', 'Cash', 'Paid'),
	(15, 15, 500.00, '2026-03-08', 'Mobile Money', 'Paid'),
	(16, 16, 500.00, '2026-03-08', 'Cash', 'Paid'),
	(17, 17, 500.00, '2026-03-09', 'Bank Transfer', 'Paid'),
	(18, 18, 500.00, '2026-03-09', 'Cash', 'Paid'),
	(19, 19, 500.00, '2026-03-10', 'Mobile Money', 'Paid'),
	(20, 20, 500.00, '2026-03-10', 'Cash', 'Paid'),
	(21, 21, 500.00, '2026-03-11', 'Cash', 'Paid'),
	(22, 22, 500.00, '2026-03-11', 'Mobile Money', 'Paid'),
	(23, 23, 500.00, '2026-03-12', 'Bank Transfer', 'Paid'),
	(24, 24, 500.00, '2026-03-12', 'Cash', 'Paid'),
	(25, 25, 500.00, '2026-03-13', 'Mobile Money', 'Paid'),
	(26, 26, 500.00, '2026-03-13', 'Cash', 'Paid'),
	(27, 27, 500.00, '2026-03-14', 'Bank Transfer', 'Paid'),
	(28, 28, 500.00, '2026-03-14', 'Cash', 'Paid'),
	(29, 29, 500.00, '2026-03-15', 'Mobile Money', 'Paid'),
	(30, 30, 500.00, '2026-03-15', 'Cash', 'Paid'),
	(31, 31, 500.00, '2026-03-16', 'Mobile Money', 'Paid'),
	(32, 32, 500.00, '2026-03-16', 'Cash', 'Paid'),
	(33, 33, 500.00, '2026-03-17', 'Bank Transfer', 'Paid'),
	(34, 34, 500.00, '2026-03-17', 'Cash', 'Paid'),
	(35, 35, 500.00, '2026-03-18', 'Mobile Money', 'Paid'),
	(36, 36, 500.00, '2026-03-18', 'Cash', 'Paid'),
	(37, 37, 500.00, '2026-03-19', 'Bank Transfer', 'Paid'),
	(38, 38, 500.00, '2026-03-19', 'Cash', 'Paid'),
	(39, 39, 500.00, '2026-03-20', 'Mobile Money', 'Paid'),
	(40, 40, 500.00, '2026-03-20', 'Cash', 'Paid'),
	(41, 41, 500.00, '2026-03-21', 'Mobile Money', 'Paid'),
	(42, 42, 500.00, '2026-03-21', 'Cash', 'Paid'),
	(43, 43, 500.00, '2026-03-22', 'Bank Transfer', 'Paid'),
	(44, 44, 500.00, '2026-03-22', 'Cash', 'Paid'),
	(45, 45, 500.00, '2026-03-23', 'Mobile Money', 'Paid'),
	(46, 1, 500.00, '2026-03-23', 'Cash', 'Paid'),
	(47, 2, 500.00, '2026-03-24', 'Mobile Money', 'Paid'),
	(48, 3, 500.00, '2026-03-24', 'Cash', 'Paid'),
	(49, 4, 500.00, '2026-03-25', 'Bank Transfer', 'Paid'),
	(50, 5, 500.00, '2026-03-25', 'Cash', 'Paid');

-- Dumping structure for table hostel_dbms.rooms
CREATE TABLE IF NOT EXISTS `rooms` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `room_number` varchar(10) NOT NULL,
  `room_type` varchar(50) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.rooms: ~10 rows (approximately)
DELETE FROM `rooms`;
INSERT INTO `rooms` (`room_id`, `room_number`, `room_type`, `capacity`, `price`, `status`) VALUES
	(1, 'A101', 'Single', 1, 500.00, 'Available'),
	(2, 'A102', 'Double', 2, 800.00, 'Available'),
	(3, 'B201', 'Triple', 3, 1000.00, 'Available'),
	(4, 'B301', 'Single', 1, 4000.00, 'Available'),
	(5, 'B302', 'Double', 2, 300.00, 'Available'),
	(6, 'C101', 'Double', 2, 500.00, 'Available'),
	(7, 'C102', 'Single', 1, 1000.00, 'Available'),
	(8, 'D201', 'Triple', 3, 3500.00, 'Available'),
	(9, 'D211', 'Undecided', 0, 1200.00, 'Available'),
	(10, 'E111', '4 in a room', 4, 900.00, 'Available');

-- Dumping structure for table hostel_dbms.staff
CREATE TABLE IF NOT EXISTS `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `position` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.staff: ~14 rows (approximately)
DELETE FROM `staff`;
INSERT INTO `staff` (`staff_id`, `name`, `position`, `phone`, `email`, `salary`) VALUES
	(1, 'Mr. Kofi', 'cook', '0241111111', 'kofi@email.com', 3000.00),
	(2, 'Sarah Adams', 'Cleaner', '0242222222', 'sarah@email.com', 1500.00),
	(3, 'Mr.Adu Agyemang', 'Manager', '0244456784', 'aduagyemang123', 16.00),
	(4, 'Richard', 'Errand boy', '0245678924', 'richard1234', 500.00),
	(5, 'Kofi Mensah', 'Manager', '0241110001', 'kofi.mensah@email.com', 3500.00),
	(6, 'Sarah Adams', 'Cleaner', '0241110002', 'sarah.adams@email.com', 1500.00),
	(7, 'Daniel Osei', 'Security', '0241110003', 'daniel.osei@email.com', 1800.00),
	(8, 'Linda Boateng', 'Receptionist', '0241110004', 'linda.boateng@email.com', 2000.00),
	(9, 'Michael Asare', 'Maintenance Officer', '0241110005', 'michael.asare@email.com', 2200.00),
	(10, 'Patricia Owusu', 'Accountant', '0241110006', 'patricia.owusu@email.com', 3000.00),
	(11, 'George Mensima', 'Cleaner', '0241110007', 'george.mensima@email.com', 1500.00),
	(12, 'Beatrice Adu', 'Receptionist', '0241110008', 'beatrice.adu@email.com', 2000.00),
	(13, 'Richard Tetteh', 'Security', '0241110009', 'richard.tetteh@email.com', 1800.00),
	(14, 'Joyce Amankwah', 'Supervisor', '0241110010', 'joyce.amankwah@email.com', 2800.00);

-- Dumping structure for table hostel_dbms.students
CREATE TABLE IF NOT EXISTS `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `course` varchar(100) DEFAULT NULL,
  `check_in_date` date DEFAULT NULL,
  PRIMARY KEY (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=259 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.students: ~140 rows (approximately)
DELETE FROM `students`;
INSERT INTO `students` (`student_id`, `name`, `gender`, `date_of_birth`, `phone`, `email`, `course`, `check_in_date`) VALUES
	(112, 'Salamatu Fatawu', 'female', '2026-03-07', '02345667788', 'salamatu123@email.com', 'ITE234', '2026-03-07'),
	(119, 'Ebenezer Nsiah', 'male', '1990-03-05', '+233534456123', 'ebn123@email.com', 'ITE234', '2026-03-07'),
	(120, 'John Mensah', 'Male', '2002-05-10', '0240000000', 'john@email.com', 'Computer Science', '2026-03-01'),
	(121, 'Ama Owusu', 'Female', '2003-02-20', '0550000000', 'ama@email.com', 'Business Admin', '2026-03-02'),
	(123, 'Stephen Dadega', 'male', '2026-03-07', '02567899878', 'dadega@gmail.com', 'ITE234', '2026-03-07'),
	(124, 'John Mensah', 'Male', '2002-01-05', '0240000001', 'john1@email.com', 'Computer Science', '2026-03-01'),
	(125, 'Ama Owusu', 'Female', '2002-02-10', '0240000002', 'ama2@email.com', 'Business Admin', '2026-03-01'),
	(126, 'Kwame Asare', 'Male', '2001-03-12', '0240000003', 'kwame3@email.com', 'Accounting', '2026-03-02'),
	(127, 'Akosua Boateng', 'Female', '2002-04-15', '0240000004', 'akosua4@email.com', 'Marketing', '2026-03-02'),
	(128, 'Kofi Adu', 'Male', '2001-05-11', '0240000005', 'kofi5@email.com', 'Computer Science', '2026-03-03'),
	(129, 'Efua Osei', 'Female', '2002-06-18', '0240000006', 'efua6@email.com', 'Economics', '2026-03-03'),
	(130, 'Yaw Appiah', 'Male', '2001-07-22', '0240000007', 'yaw7@email.com', 'Information Tech', '2026-03-04'),
	(131, 'Abena Frimpong', 'Female', '2002-08-09', '0240000008', 'abena8@email.com', 'Business Admin', '2026-03-04'),
	(132, 'Kojo Antwi', 'Male', '2001-09-14', '0240000009', 'kojo9@email.com', 'Accounting', '2026-03-05'),
	(133, 'Adwoa Nyarko', 'Female', '2002-10-01', '0240000010', 'adwoa10@email.com', 'Marketing', '2026-03-05'),
	(134, 'Samuel Tetteh', 'Male', '2002-02-05', '0240000011', 'samuel11@email.com', 'Computer Science', '2026-03-06'),
	(135, 'Patricia Arthur', 'Female', '2002-03-10', '0240000012', 'patricia12@email.com', 'Economics', '2026-03-06'),
	(136, 'Daniel Addo', 'Male', '2001-04-12', '0240000013', 'daniel13@email.com', 'Accounting', '2026-03-06'),
	(137, 'Grace Owusu', 'Female', '2002-05-15', '0240000014', 'grace14@email.com', 'Business Admin', '2026-03-07'),
	(138, 'Michael Ofori', 'Male', '2001-06-20', '0240000015', 'michael15@email.com', 'Information Tech', '2026-03-07'),
	(139, 'Linda Mensah', 'Female', '2002-07-22', '0240000016', 'linda16@email.com', 'Marketing', '2026-03-08'),
	(140, 'Peter Asante', 'Male', '2001-08-18', '0240000017', 'peter17@email.com', 'Economics', '2026-03-08'),
	(141, 'Janet Boakye', 'Female', '2002-09-25', '0240000018', 'janet18@email.com', 'Computer Science', '2026-03-09'),
	(142, 'Emmanuel Yeboah', 'Male', '2001-10-19', '0240000019', 'emma19@email.com', 'Accounting', '2026-03-09'),
	(143, 'Ruth Opoku', 'Female', '2002-11-11', '0240000020', 'ruth20@email.com', 'Business Admin', '2026-03-10'),
	(144, 'Isaac Amankwah', 'Male', '2001-01-21', '0240000021', 'isaac21@email.com', 'Information Tech', '2026-03-10'),
	(145, 'Mary Badu', 'Female', '2002-02-14', '0240000022', 'mary22@email.com', 'Marketing', '2026-03-11'),
	(146, 'Eric Gyasi', 'Male', '2001-03-17', '0240000023', 'eric23@email.com', 'Computer Science', '2026-03-11'),
	(147, 'Deborah Osei', 'Female', '2002-04-09', '0240000024', 'deb24@email.com', 'Economics', '2026-03-12'),
	(148, 'Patrick Adu', 'Male', '2001-05-13', '0240000025', 'patrick25@email.com', 'Accounting', '2026-03-12'),
	(149, 'Joyce Mensima', 'Female', '2002-06-22', '0240000026', 'joyce26@email.com', 'Business Admin', '2026-03-13'),
	(150, 'George Owusu', 'Male', '2001-07-29', '0240000027', 'george27@email.com', 'Marketing', '2026-03-13'),
	(151, 'Martha Aidoo', 'Female', '2002-08-30', '0240000028', 'martha28@email.com', 'Computer Science', '2026-03-14'),
	(152, 'Richard Asiedu', 'Male', '2001-09-07', '0240000029', 'richard29@email.com', 'Economics', '2026-03-14'),
	(153, 'Esther Koomson', 'Female', '2002-10-18', '0240000030', 'esther30@email.com', 'Accounting', '2026-03-15'),
	(154, 'Stephen Nartey', 'Male', '2001-11-22', '0240000031', 'stephen31@email.com', 'Business Admin', '2026-03-15'),
	(155, 'Gloria Asamoah', 'Female', '2002-12-01', '0240000032', 'gloria32@email.com', 'Marketing', '2026-03-16'),
	(156, 'Joseph Lamptey', 'Male', '2001-03-06', '0240000033', 'joseph33@email.com', 'Computer Science', '2026-03-16'),
	(157, 'Hannah Tetteh', 'Female', '2002-04-11', '0240000034', 'hannah34@email.com', 'Economics', '2026-03-17'),
	(158, 'David Ansah', 'Male', '2001-05-15', '0240000035', 'david35@email.com', 'Accounting', '2026-03-17'),
	(159, 'Beatrice Amoah', 'Female', '2002-06-19', '0240000036', 'bea36@email.com', 'Business Admin', '2026-03-18'),
	(160, 'Kennedy Osei', 'Male', '2001-07-25', '0240000037', 'kennedy37@email.com', 'Marketing', '2026-03-18'),
	(161, 'Victoria Owusu', 'Female', '2002-08-28', '0240000038', 'victoria38@email.com', 'Computer Science', '2026-03-19'),
	(162, 'Felix Boadu', 'Male', '2001-09-14', '0240000039', 'felix39@email.com', 'Economics', '2026-03-19'),
	(163, 'Sandra Mensah', 'Female', '2002-10-30', '0240000040', 'sandra40@email.com', 'Accounting', '2026-03-20'),
	(164, 'Prince Ofori', 'Male', '2001-11-08', '0240000041', 'prince41@email.com', 'Business Admin', '2026-03-20'),
	(165, 'Naana Adjei', 'Female', '2002-12-12', '0240000042', 'naana42@email.com', 'Marketing', '2026-03-21'),
	(166, 'Kelvin Boateng', 'Male', '2001-01-17', '0240000043', 'kelvin43@email.com', 'Computer Science', '2026-03-21'),
	(167, 'Eunice Owusu', 'Female', '2002-02-23', '0240000044', 'eunice44@email.com', 'Economics', '2026-03-22'),
	(168, 'Frank Gyamfi', 'Male', '2001-03-28', '0240000045', 'frank45@email.com', 'Accounting', '2026-03-22'),
	(169, 'John Mensah', 'Male', '2002-01-05', '0240000001', 'john1@email.com', 'Computer Science', '2026-03-01'),
	(170, 'Ama Owusu', 'Female', '2002-02-10', '0240000002', 'ama2@email.com', 'Business Admin', '2026-03-01'),
	(171, 'Kwame Asare', 'Male', '2001-03-12', '0240000003', 'kwame3@email.com', 'Accounting', '2026-03-02'),
	(172, 'Akosua Boateng', 'Female', '2002-04-15', '0240000004', 'akosua4@email.com', 'Marketing', '2026-03-02'),
	(173, 'Kofi Adu', 'Male', '2001-05-11', '0240000005', 'kofi5@email.com', 'Computer Science', '2026-03-03'),
	(174, 'Efua Osei', 'Female', '2002-06-18', '0240000006', 'efua6@email.com', 'Economics', '2026-03-03'),
	(175, 'Yaw Appiah', 'Male', '2001-07-22', '0240000007', 'yaw7@email.com', 'Information Tech', '2026-03-04'),
	(176, 'Abena Frimpong', 'Female', '2002-08-09', '0240000008', 'abena8@email.com', 'Business Admin', '2026-03-04'),
	(177, 'Kojo Antwi', 'Male', '2001-09-14', '0240000009', 'kojo9@email.com', 'Accounting', '2026-03-05'),
	(178, 'Adwoa Nyarko', 'Female', '2002-10-01', '0240000010', 'adwoa10@email.com', 'Marketing', '2026-03-05'),
	(179, 'Samuel Tetteh', 'Male', '2002-02-05', '0240000011', 'samuel11@email.com', 'Computer Science', '2026-03-06'),
	(180, 'Patricia Arthur', 'Female', '2002-03-10', '0240000012', 'patricia12@email.com', 'Economics', '2026-03-06'),
	(181, 'Daniel Addo', 'Male', '2001-04-12', '0240000013', 'daniel13@email.com', 'Accounting', '2026-03-06'),
	(182, 'Grace Owusu', 'Female', '2002-05-15', '0240000014', 'grace14@email.com', 'Business Admin', '2026-03-07'),
	(183, 'Michael Ofori', 'Male', '2001-06-20', '0240000015', 'michael15@email.com', 'Information Tech', '2026-03-07'),
	(184, 'Linda Mensah', 'Female', '2002-07-22', '0240000016', 'linda16@email.com', 'Marketing', '2026-03-08'),
	(185, 'Peter Asante', 'Male', '2001-08-18', '0240000017', 'peter17@email.com', 'Economics', '2026-03-08'),
	(186, 'Janet Boakye', 'Female', '2002-09-25', '0240000018', 'janet18@email.com', 'Computer Science', '2026-03-09'),
	(187, 'Emmanuel Yeboah', 'Male', '2001-10-19', '0240000019', 'emma19@email.com', 'Accounting', '2026-03-09'),
	(188, 'Ruth Opoku', 'Female', '2002-11-11', '0240000020', 'ruth20@email.com', 'Business Admin', '2026-03-10'),
	(189, 'Isaac Amankwah', 'Male', '2001-01-21', '0240000021', 'isaac21@email.com', 'Information Tech', '2026-03-10'),
	(190, 'Mary Badu', 'Female', '2002-02-14', '0240000022', 'mary22@email.com', 'Marketing', '2026-03-11'),
	(191, 'Eric Gyasi', 'Male', '2001-03-17', '0240000023', 'eric23@email.com', 'Computer Science', '2026-03-11'),
	(192, 'Deborah Osei', 'Female', '2002-04-09', '0240000024', 'deb24@email.com', 'Economics', '2026-03-12'),
	(193, 'Patrick Adu', 'Male', '2001-05-13', '0240000025', 'patrick25@email.com', 'Accounting', '2026-03-12'),
	(194, 'Joyce Mensima', 'Female', '2002-06-22', '0240000026', 'joyce26@email.com', 'Business Admin', '2026-03-13'),
	(195, 'George Owusu', 'Male', '2001-07-29', '0240000027', 'george27@email.com', 'Marketing', '2026-03-13'),
	(196, 'Martha Aidoo', 'Female', '2002-08-30', '0240000028', 'martha28@email.com', 'Computer Science', '2026-03-14'),
	(197, 'Richard Asiedu', 'Male', '2001-09-07', '0240000029', 'richard29@email.com', 'Economics', '2026-03-14'),
	(198, 'Esther Koomson', 'Female', '2002-10-18', '0240000030', 'esther30@email.com', 'Accounting', '2026-03-15'),
	(199, 'Stephen Nartey', 'Male', '2001-11-22', '0240000031', 'stephen31@email.com', 'Business Admin', '2026-03-15'),
	(200, 'Gloria Asamoah', 'Female', '2002-12-01', '0240000032', 'gloria32@email.com', 'Marketing', '2026-03-16'),
	(201, 'Joseph Lamptey', 'Male', '2001-03-06', '0240000033', 'joseph33@email.com', 'Computer Science', '2026-03-16'),
	(202, 'Hannah Tetteh', 'Female', '2002-04-11', '0240000034', 'hannah34@email.com', 'Economics', '2026-03-17'),
	(203, 'David Ansah', 'Male', '2001-05-15', '0240000035', 'david35@email.com', 'Accounting', '2026-03-17'),
	(204, 'Beatrice Amoah', 'Female', '2002-06-19', '0240000036', 'bea36@email.com', 'Business Admin', '2026-03-18'),
	(205, 'Kennedy Osei', 'Male', '2001-07-25', '0240000037', 'kennedy37@email.com', 'Marketing', '2026-03-18'),
	(206, 'Victoria Owusu', 'Female', '2002-08-28', '0240000038', 'victoria38@email.com', 'Computer Science', '2026-03-19'),
	(207, 'Felix Boadu', 'Male', '2001-09-14', '0240000039', 'felix39@email.com', 'Economics', '2026-03-19'),
	(208, 'Sandra Mensah', 'Female', '2002-10-30', '0240000040', 'sandra40@email.com', 'Accounting', '2026-03-20'),
	(209, 'Prince Ofori', 'Male', '2001-11-08', '0240000041', 'prince41@email.com', 'Business Admin', '2026-03-20'),
	(210, 'Naana Adjei', 'Female', '2002-12-12', '0240000042', 'naana42@email.com', 'Marketing', '2026-03-21'),
	(211, 'Kelvin Boateng', 'Male', '2001-01-17', '0240000043', 'kelvin43@email.com', 'Computer Science', '2026-03-21'),
	(212, 'Eunice Owusu', 'Female', '2002-02-23', '0240000044', 'eunice44@email.com', 'Economics', '2026-03-22'),
	(213, 'Frank Gyamfi', 'Male', '2001-03-28', '0240000045', 'frank45@email.com', 'Accounting', '2026-03-22'),
	(214, 'John Mensah', 'Male', '2002-01-05', '0240000001', 'john1@email.com', 'Computer Science', '2026-03-01'),
	(215, 'Ama Owusu', 'Female', '2002-02-10', '0240000002', 'ama2@email.com', 'Business Admin', '2026-03-01'),
	(216, 'Kwame Asare', 'Male', '2001-03-12', '0240000003', 'kwame3@email.com', 'Accounting', '2026-03-02'),
	(217, 'Akosua Boateng', 'Female', '2002-04-15', '0240000004', 'akosua4@email.com', 'Marketing', '2026-03-02'),
	(218, 'Kofi Adu', 'Male', '2001-05-11', '0240000005', 'kofi5@email.com', 'Computer Science', '2026-03-03'),
	(219, 'Efua Osei', 'Female', '2002-06-18', '0240000006', 'efua6@email.com', 'Economics', '2026-03-03'),
	(220, 'Yaw Appiah', 'Male', '2001-07-22', '0240000007', 'yaw7@email.com', 'Information Tech', '2026-03-04'),
	(221, 'Abena Frimpong', 'Female', '2002-08-09', '0240000008', 'abena8@email.com', 'Business Admin', '2026-03-04'),
	(222, 'Kojo Antwi', 'Male', '2001-09-14', '0240000009', 'kojo9@email.com', 'Accounting', '2026-03-05'),
	(223, 'Adwoa Nyarko', 'Female', '2002-10-01', '0240000010', 'adwoa10@email.com', 'Marketing', '2026-03-05'),
	(224, 'Samuel Tetteh', 'Male', '2002-02-05', '0240000011', 'samuel11@email.com', 'Computer Science', '2026-03-06'),
	(225, 'Patricia Arthur', 'Female', '2002-03-10', '0240000012', 'patricia12@email.com', 'Economics', '2026-03-06'),
	(226, 'Daniel Addo', 'Male', '2001-04-12', '0240000013', 'daniel13@email.com', 'Accounting', '2026-03-06'),
	(227, 'Grace Owusu', 'Female', '2002-05-15', '0240000014', 'grace14@email.com', 'Business Admin', '2026-03-07'),
	(228, 'Michael Ofori', 'Male', '2001-06-20', '0240000015', 'michael15@email.com', 'Information Tech', '2026-03-07'),
	(229, 'Linda Mensah', 'Female', '2002-07-22', '0240000016', 'linda16@email.com', 'Marketing', '2026-03-08'),
	(230, 'Peter Asante', 'Male', '2001-08-18', '0240000017', 'peter17@email.com', 'Economics', '2026-03-08'),
	(231, 'Janet Boakye', 'Female', '2002-09-25', '0240000018', 'janet18@email.com', 'Computer Science', '2026-03-09'),
	(232, 'Emmanuel Yeboah', 'Male', '2001-10-19', '0240000019', 'emma19@email.com', 'Accounting', '2026-03-09'),
	(233, 'Ruth Opoku', 'Female', '2002-11-11', '0240000020', 'ruth20@email.com', 'Business Admin', '2026-03-10'),
	(234, 'Isaac Amankwah', 'Male', '2001-01-21', '0240000021', 'isaac21@email.com', 'Information Tech', '2026-03-10'),
	(235, 'Mary Badu', 'Female', '2002-02-14', '0240000022', 'mary22@email.com', 'Marketing', '2026-03-11'),
	(236, 'Eric Gyasi', 'Male', '2001-03-17', '0240000023', 'eric23@email.com', 'Computer Science', '2026-03-11'),
	(237, 'Deborah Osei', 'Female', '2002-04-09', '0240000024', 'deb24@email.com', 'Economics', '2026-03-12'),
	(238, 'Patrick Adu', 'Male', '2001-05-13', '0240000025', 'patrick25@email.com', 'Accounting', '2026-03-12'),
	(239, 'Joyce Mensima', 'Female', '2002-06-22', '0240000026', 'joyce26@email.com', 'Business Admin', '2026-03-13'),
	(240, 'George Owusu', 'Male', '2001-07-29', '0240000027', 'george27@email.com', 'Marketing', '2026-03-13'),
	(241, 'Martha Aidoo', 'Female', '2002-08-30', '0240000028', 'martha28@email.com', 'Computer Science', '2026-03-14'),
	(242, 'Richard Asiedu', 'Male', '2001-09-07', '0240000029', 'richard29@email.com', 'Economics', '2026-03-14'),
	(243, 'Esther Koomson', 'Female', '2002-10-18', '0240000030', 'esther30@email.com', 'Accounting', '2026-03-15'),
	(244, 'Stephen Nartey', 'Male', '2001-11-22', '0240000031', 'stephen31@email.com', 'Business Admin', '2026-03-15'),
	(245, 'Gloria Asamoah', 'Female', '2002-12-01', '0240000032', 'gloria32@email.com', 'Marketing', '2026-03-16'),
	(246, 'Joseph Lamptey', 'Male', '2001-03-06', '0240000033', 'joseph33@email.com', 'Computer Science', '2026-03-16'),
	(247, 'Hannah Tetteh', 'Female', '2002-04-11', '0240000034', 'hannah34@email.com', 'Economics', '2026-03-17'),
	(248, 'David Ansah', 'Male', '2001-05-15', '0240000035', 'david35@email.com', 'Accounting', '2026-03-17'),
	(249, 'Beatrice Amoah', 'Female', '2002-06-19', '0240000036', 'bea36@email.com', 'Business Admin', '2026-03-18'),
	(250, 'Kennedy Osei', 'Male', '2001-07-25', '0240000037', 'kennedy37@email.com', 'Marketing', '2026-03-18'),
	(251, 'Victoria Owusu', 'Female', '2002-08-28', '0240000038', 'victoria38@email.com', 'Computer Science', '2026-03-19'),
	(252, 'Felix Boadu', 'Male', '2001-09-14', '0240000039', 'felix39@email.com', 'Economics', '2026-03-19'),
	(253, 'Sandra Mensah', 'Female', '2002-10-30', '0240000040', 'sandra40@email.com', 'Accounting', '2026-03-20'),
	(254, 'Prince Ofori', 'Male', '2001-11-08', '0240000041', 'prince41@email.com', 'Business Admin', '2026-03-20'),
	(255, 'Naana Adjei', 'Female', '2002-12-12', '0240000042', 'naana42@email.com', 'Marketing', '2026-03-21'),
	(256, 'Kelvin Boateng', 'Male', '2001-01-17', '0240000043', 'kelvin43@email.com', 'Computer Science', '2026-03-21'),
	(257, 'Eunice Owusu', 'Female', '2002-02-23', '0240000044', 'eunice44@email.com', 'Economics', '2026-03-22'),
	(258, 'Frank Gyamfi', 'Male', '2001-03-28', '0240000045', 'frank45@email.com', 'Accounting', '2026-03-22');

-- Dumping structure for table hostel_dbms.visitors
CREATE TABLE IF NOT EXISTS `visitors` (
  `visitor_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `visitor_name` varchar(100) DEFAULT NULL,
  `visitor_phone` varchar(20) DEFAULT NULL,
  `visit_date` date DEFAULT NULL,
  `check_in_time` time DEFAULT NULL,
  `check_out_time` time DEFAULT NULL,
  PRIMARY KEY (`visitor_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `visitors_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table hostel_dbms.visitors: ~33 rows (approximately)
DELETE FROM `visitors`;
INSERT INTO `visitors` (`visitor_id`, `student_id`, `visitor_name`, `visitor_phone`, `visit_date`, `check_in_time`, `check_out_time`) VALUES
	(1, 123, 'Dadega Frank', '0245678567', '2026-03-11', '07:25:58', '10:25:14'),
	(2, 121, 'Kimberly', '0234567891', '2026-02-07', '10:27:36', '13:27:47'),
	(3, 123, 'Juliana', '0245617891', '2026-03-07', '07:28:25', '09:29:26'),
	(4, 1, 'Kwesi Mensah', '0245000001', '2026-03-01', '10:00:00', '11:00:00'),
	(5, 2, 'Adjoa Owusu', '0245000002', '2026-03-01', '12:00:00', '13:00:00'),
	(6, 3, 'Kofi Boateng', '0245000003', '2026-03-02', '09:30:00', '10:30:00'),
	(7, 4, 'Ama Osei', '0245000004', '2026-03-02', '14:00:00', '15:00:00'),
	(8, 5, 'Yaw Asante', '0245000005', '2026-03-03', '16:00:00', '17:00:00'),
	(9, 6, 'Efua Adu', '0245000006', '2026-03-03', '11:00:00', '12:00:00'),
	(10, 7, 'Kojo Antwi', '0245000007', '2026-03-04', '10:30:00', '11:30:00'),
	(11, 8, 'Abena Frimpong', '0245000008', '2026-03-04', '13:00:00', '14:00:00'),
	(12, 9, 'Kwame Gyasi', '0245000009', '2026-03-05', '15:00:00', '16:00:00'),
	(13, 10, 'Akosua Nyarko', '0245000010', '2026-03-05', '09:00:00', '10:00:00'),
	(14, 11, 'Daniel Ofori', '0245000011', '2026-03-06', '10:00:00', '11:00:00'),
	(15, 12, 'Grace Badu', '0245000012', '2026-03-06', '12:30:00', '13:30:00'),
	(16, 13, 'Samuel Tetteh', '0245000013', '2026-03-07', '14:00:00', '15:00:00'),
	(17, 14, 'Patricia Arthur', '0245000014', '2026-03-07', '09:30:00', '10:30:00'),
	(18, 15, 'Michael Osei', '0245000015', '2026-03-08', '11:00:00', '12:00:00'),
	(19, 16, 'Linda Mensah', '0245000016', '2026-03-08', '13:30:00', '14:30:00'),
	(20, 17, 'Peter Asare', '0245000017', '2026-03-09', '15:00:00', '16:00:00'),
	(21, 18, 'Janet Owusu', '0245000018', '2026-03-09', '10:30:00', '11:30:00'),
	(22, 19, 'Emmanuel Yeboah', '0245000019', '2026-03-10', '12:00:00', '13:00:00'),
	(23, 20, 'Ruth Opoku', '0245000020', '2026-03-10', '14:30:00', '15:30:00'),
	(24, 21, 'Isaac Amankwah', '0245000021', '2026-03-11', '09:00:00', '10:00:00'),
	(25, 22, 'Mary Badu', '0245000022', '2026-03-11', '11:00:00', '12:00:00'),
	(26, 23, 'Eric Gyasi', '0245000023', '2026-03-12', '13:00:00', '14:00:00'),
	(27, 24, 'Deborah Osei', '0245000024', '2026-03-12', '15:00:00', '16:00:00'),
	(28, 25, 'Patrick Adu', '0245000025', '2026-03-13', '10:30:00', '11:30:00'),
	(29, 26, 'Joyce Mensima', '0245000026', '2026-03-13', '12:00:00', '13:00:00'),
	(30, 27, 'George Owusu', '0245000027', '2026-03-14', '14:00:00', '15:00:00'),
	(31, 28, 'Martha Aidoo', '0245000028', '2026-03-14', '09:30:00', '10:30:00'),
	(32, 29, 'Richard Asiedu', '0245000029', '2026-03-15', '11:00:00', '12:00:00'),
	(33, 30, 'Esther Koomson', '0245000030', '2026-03-15', '13:30:00', '14:30:00');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
