-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jul 17, 2025 at 05:23 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Event and Accommodation Booking`
--

-- --------------------------------------------------------

--
-- Table structure for table `Accommodation`
--

CREATE TABLE `Accommodation` (
  `AccommodationID` int(11) NOT NULL,
  `Deposit` decimal(10,2) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Accommodation`
--

INSERT INTO `Accommodation` (`AccommodationID`, `Deposit`, `Location`) VALUES
(401, 250.00, 'Block A – Sea View'),
(402, 200.00, 'Block B – Garden View'),
(403, 300.00, 'Block C – Private Villas'),
(404, 180.00, 'Block D – Budget Room'),
(405, 350.00, 'Block E – Penthouse Suite'),
(406, 100.00, 'Block F – Hostel Dormitory'),
(407, 100.00, 'Block G – Shared Dorm'),
(408, 100.00, 'Block H – Youth Hostel'),
(409, 55.00, 'Zone G – Tent Site'),
(410, 60.00, 'Zone H – Riverside Camp');

-- --------------------------------------------------------

--
-- Table structure for table `AccommodationBooking`
--

CREATE TABLE `AccommodationBooking` (
  `BookingID` int(11) NOT NULL,
  `AccommodationID` int(11) DEFAULT NULL,
  `CheckinDate` date DEFAULT NULL,
  `CheckoutDate` date DEFAULT NULL,
  `TotalPersonWillBeStaying` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `AccommodationBooking`
--

INSERT INTO `AccommodationBooking` (`BookingID`, `AccommodationID`, `CheckinDate`, `CheckoutDate`, `TotalPersonWillBeStaying`) VALUES
(702, 402, '2025-10-02', '2025-10-04', 2),
(703, 403, '2025-10-01', '2025-10-03', 2),
(801, 401, '2025-10-03', '2025-10-05', 3),
(804, 404, '2025-10-04', '2025-10-06', 4),
(905, 405, '2025-10-05', '2025-10-07', 5);

-- --------------------------------------------------------

--
-- Table structure for table `Activities`
--

CREATE TABLE `Activities` (
  `ActivityID` int(11) NOT NULL,
  `ActivityName` varchar(100) DEFAULT NULL,
  `ActivityType` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Activities`
--

INSERT INTO `Activities` (`ActivityID`, `ActivityName`, `ActivityType`) VALUES
(1001, 'Mount Adventure', 'Hiking'),
(1002, 'Show Quest', 'Land'),
(1003, 'Type Quest', 'Aerial'),
(1004, 'Case Quest', 'Aerial'),
(1005, 'Discussion Quest', 'Land');

-- --------------------------------------------------------

--
-- Table structure for table `Booking`
--

CREATE TABLE `Booking` (
  `BookingID` int(11) NOT NULL,
  `Customer_ID` int(11) NOT NULL,
  `BookingDate` date DEFAULT NULL,
  `BookingTime` time DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `BookingStatus` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Booking`
--

INSERT INTO `Booking` (`BookingID`, `Customer_ID`, `BookingDate`, `BookingTime`, `Amount`, `BookingStatus`) VALUES
(702, 3, '2025-10-02', '11:00:00', 400.00, 'Confirmed'),
(703, 25, '2025-10-01', '09:30:00', 600.00, 'Pending'),
(801, 1, '2025-10-03', '10:00:00', 850.00, 'Confirmed'),
(804, 15, '2025-10-04', '14:00:00', 720.00, 'Confirmed'),
(905, 28, '2025-10-05', '13:00:00', 300.00, 'Cancelled');

--
-- Triggers `Booking`
--
DELIMITER $$
CREATE TRIGGER `trg_insert_feedback_after_booking` AFTER INSERT ON `Booking` FOR EACH ROW INSERT INTO Feedback (Customer_ID, Rating, Comment)
VALUES (NEW.Customer_ID, 0, NULL)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `CampingGround`
--

CREATE TABLE `CampingGround` (
  `TentNumber` int(11) NOT NULL,
  `TentSize` varchar(50) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Capacity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `CampingGround`
--

INSERT INTO `CampingGround` (`TentNumber`, `TentSize`, `Price`, `Capacity`) VALUES
(901, 'Small (2-Person)', 60.00, 2),
(902, 'Medium (4-Person)', 80.00, 4),
(903, 'Large (6-Person)', 100.00, 6),
(904, 'Riverside Deluxe (2-Person)', 90.00, 2),
(905, 'Family Tent (5-Person)', 110.00, 5);

-- --------------------------------------------------------

--
-- Table structure for table `Customer`
--

CREATE TABLE `Customer` (
  `Customer_ID` int(11) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `EmailAddress` varchar(100) NOT NULL,
  `CustomerPhoneNumber` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Customer`
--

INSERT INTO `Customer` (`Customer_ID`, `First_Name`, `Last_Name`, `EmailAddress`, `CustomerPhoneNumber`) VALUES
(1, 'Alice', 'Tan', 'alice.tan@gmail.com', '0123456789'),
(2, 'Adeline', 'Chang', 'Adeline123@gmail.com', '0123456788'),
(3, 'Alicia', 'Chan', 'Alicia13@gmail.com', '0123456787'),
(4, 'Bob', 'Lee', 'Bob12@gmail.com', '0123456786'),
(5, 'Bruce', 'Chia', 'Bruce@gmail.com', '0123456785'),
(6, 'Bryan', 'Lam', 'Bryan99@gmail.com', '0123456784'),
(7, 'Carl', 'Chan', 'Carl3@gmail.com', '0123456783'),
(8, 'Carol', 'Tan', 'Carol1@gmail.com', '0123456782'),
(9, 'Caroline', 'Chen', 'Caroline3@gmail.com', '0123456781'),
(10, 'Donk', 'Tan', 'Donk@gmail.com', '0123456780'),
(11, 'Desmond', 'Lim', 'Desmond@gmail.com', '0123456779'),
(12, 'Derick', 'Chia', 'Derick9@gmail.com', '0123456778'),
(13, 'Ershen', 'Chia', 'Ershen@gmail.com', '0123456777'),
(14, 'Esmond', 'Lee', 'Esmond1@gmail.com', '0123456776'),
(15, 'Ester', 'Chong', 'Ester11@gmail.com', '0123456775'),
(16, 'Fish', 'Tan', 'Fish@gmail.com', '0123456774'),
(17, 'Flower', 'Lee', 'Flower1@gmail.com', '0123456773'),
(18, 'Fireboy', 'Lim', 'Fireboy2@gmail.com', '0123456772'),
(19, 'Garfield', 'Lee', 'Garfield98@gmail.com', '0123456771'),
(20, 'Giselle', 'Tan', 'Giselle88@gmail.com', '0123456770'),
(21, 'Gangster', 'Pom', 'Gangster78@gmail.com', '0123456769'),
(22, 'Herman', 'Tee', 'Herman12@gmail.com', '0123456768'),
(23, 'Hello', 'Tan', 'Hello22@gmail.com', '0123456767'),
(24, 'Hiii', 'Lim', 'Hiii12@gmail.com', '0123456766'),
(25, 'Iris', 'Chia', 'Iris122@gmail.com', '0123456765'),
(26, 'Iman', 'Ooi', 'Iman12@gmail.com', '0123456764'),
(27, 'Irene', 'Tan', 'Irene33@gmail.com', '0123456763'),
(28, 'Jeslyn', 'Ang', 'Jeslyn88@gmail.com', '0123456762'),
(29, 'Jerelyn', 'Ong', 'Jerelyn@gmail.com', '0123456761'),
(30, 'Jaydon', 'Lim', 'Jaydon12@gmail.com', '0123456760'),
(101, 'Sarah', 'Lim', 'sarah.lim@example.com', '012333345');

-- --------------------------------------------------------

--
-- Table structure for table `Event`
--

CREATE TABLE `Event` (
  `EventID` int(11) NOT NULL,
  `EventName` varchar(100) DEFAULT NULL,
  `EventTheme` varchar(100) DEFAULT NULL,
  `EventDate` date DEFAULT NULL,
  `EventTime` time DEFAULT NULL,
  `EventStatus` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Event`
--

INSERT INTO `Event` (`EventID`, `EventName`, `EventTheme`, `EventDate`, `EventTime`, `EventStatus`) VALUES
(101, 'Forest Survival', 'Adventure', '2025-10-01', '09:00:00', 'Scheduled'),
(102, 'Rainforest Music Fest', 'Cultural', '2025-11-12', '18:00:00', 'Scheduled'),
(103, 'Beach Music Night', 'Entertainment', '2025-10-05', '19:00:00', 'Scheduled'),
(104, 'Fire Dance Show', 'Entertainment', '2025-10-07', '21:00:00', 'Scheduled'),
(105, 'Poolside DJ Party', 'Music', '2025-10-09', '18:00:00', 'Scheduled'),
(106, 'Birthday Bash', 'Fun & Games', '2025-10-10', '14:00:00', 'Confirmed'),
(107, 'Team Retreat', 'Corporate Bonding', '2025-12-01', '09:00:00', 'Pending'),
(108, 'Engagement Night', 'Elegant', '2025-08-18', '17:00:00', 'Confirmed');

-- --------------------------------------------------------

--
-- Table structure for table `Facility`
--

CREATE TABLE `Facility` (
  `FacilityID` int(11) NOT NULL,
  `FacilityName` varchar(100) DEFAULT NULL,
  `Time` time DEFAULT NULL,
  `Capacity` int(11) DEFAULT NULL,
  `HourlyRate` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Facility`
--

INSERT INTO `Facility` (`FacilityID`, `FacilityName`, `Time`, `Capacity`, `HourlyRate`) VALUES
(201, 'BBQ Pit', '18:00:00', 6, 100.00),
(202, 'Conference Hall', '09:00:00', 50, 200.00),
(203, 'Function Lawn', '16:00:00', 80, 150.00),
(204, 'Private Cabana', '15:00:00', 10, 120.00),
(205, 'Game Room', '14:00:00', 20, 90.00);

-- --------------------------------------------------------

--
-- Table structure for table `FacilityBooking`
--

CREATE TABLE `FacilityBooking` (
  `BookingID` int(11) NOT NULL,
  `FacilityID` int(11) DEFAULT NULL,
  `DateToUse` date DEFAULT NULL,
  `Duration` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `FacilityBooking`
--

INSERT INTO `FacilityBooking` (`BookingID`, `FacilityID`, `DateToUse`, `Duration`) VALUES
(702, 202, '2025-10-03', 2),
(703, 203, '2025-10-06', 4),
(801, 201, '2025-10-04', 3),
(804, 204, '2025-10-07', 1),
(905, 205, '2025-10-08', 2);

-- --------------------------------------------------------

--
-- Table structure for table `Feedback`
--

CREATE TABLE `Feedback` (
  `Feedback_ID` int(11) NOT NULL,
  `Customer_ID` int(11) NOT NULL,
  `Rating` int(11) NOT NULL,
  `Comment` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Feedback`
--

INSERT INTO `Feedback` (`Feedback_ID`, `Customer_ID`, `Rating`, `Comment`) VALUES
(1, 3, 5, 'Amazing stay! The staff was very friendly and helpful.'),
(2, 7, 4, 'Clean facilities and nice environment.'),
(3, 12, 3, 'It was okay, but the room was a bit noisy at night.'),
(4, 15, 5, 'Loved the mountain adventure and BBQ night!'),
(5, 21, 4, 'Smooth booking process and comfortable beds.');

-- --------------------------------------------------------

--
-- Table structure for table `Hostel`
--

CREATE TABLE `Hostel` (
  `HostelID` int(11) NOT NULL,
  `RoomType` varchar(50) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Capacity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Hostel`
--

INSERT INTO `Hostel` (`HostelID`, `RoomType`, `Price`, `Capacity`) VALUES
(801, 'Mixed Dormitory', 80.00, 6),
(802, 'Female Dormitory', 85.00, 4),
(803, 'Male Dormitory', 85.00, 4),
(804, 'Private Room - Shared Bath', 120.00, 2),
(805, 'Private Room - Ensuite', 150.00, 2);

-- --------------------------------------------------------

--
-- Table structure for table `Hotel`
--

CREATE TABLE `Hotel` (
  `HotelRoomNumber` int(11) NOT NULL,
  `RoomType` varchar(50) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Capacity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Hotel`
--

INSERT INTO `Hotel` (`HotelRoomNumber`, `RoomType`, `Price`, `Capacity`) VALUES
(701, 'Deluxe Sea View', 600.00, 3),
(702, 'Garden Twin Room', 400.00, 2),
(703, 'Private Villa', 800.00, 4),
(704, 'Family Suite', 750.00, 5),
(705, 'Standard Room', 300.00, 2);

-- --------------------------------------------------------

--
-- Table structure for table `Payment`
--

CREATE TABLE `Payment` (
  `TransactionID` int(11) NOT NULL,
  `BookingID` int(11) DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `PaymentDate` date DEFAULT NULL,
  `PaymentTime` time DEFAULT NULL,
  `PaymentMethod` varchar(30) DEFAULT NULL,
  `PaymentStatus` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Payment`
--

INSERT INTO `Payment` (`TransactionID`, `BookingID`, `Amount`, `PaymentDate`, `PaymentTime`, `PaymentMethod`, `PaymentStatus`) VALUES
(901, 801, 850.00, '2025-10-03', '10:10:00', 'CreditCard', 'Paid'),
(902, 702, 400.00, '2025-10-02', '11:10:00', 'Cash', 'Paid'),
(903, 703, 600.00, '2025-10-01', '09:40:00', 'CreditCard', 'Pending'),
(904, 804, 720.00, '2025-10-04', '14:20:00', 'CreditCard', 'Paid'),
(905, 905, 300.00, '2025-10-05', '13:10:00', 'CreditCard', 'Refunded');

-- --------------------------------------------------------

--
-- Table structure for table `PrivateEvent`
--

CREATE TABLE `PrivateEvent` (
  `EventID` int(11) NOT NULL,
  `NumberOfParticipants` int(11) DEFAULT NULL,
  `Fees` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `PrivateEvent`
--

INSERT INTO `PrivateEvent` (`EventID`, `NumberOfParticipants`, `Fees`) VALUES
(106, 25, 1500.00),
(107, 40, 3200.00),
(108, 50, 2800.00);

-- --------------------------------------------------------

--
-- Table structure for table `PrivateEventBooking`
--

CREATE TABLE `PrivateEventBooking` (
  `BookingID` int(11) NOT NULL,
  `EventID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `PrivateEventBooking`
--

INSERT INTO `PrivateEventBooking` (`BookingID`, `EventID`) VALUES
(801, 106),
(702, 107),
(703, 108);

-- --------------------------------------------------------

--
-- Table structure for table `PublicEvent`
--

CREATE TABLE `PublicEvent` (
  `EventID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `PublicEvent`
--

INSERT INTO `PublicEvent` (`EventID`) VALUES
(101),
(102),
(103),
(104),
(105);

-- --------------------------------------------------------

--
-- Table structure for table `Ticket`
--

CREATE TABLE `Ticket` (
  `TicketID` int(11) NOT NULL,
  `EventID` int(11) DEFAULT NULL,
  `TicketPrice` decimal(10,2) DEFAULT NULL,
  `TicketStatus` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Ticket`
--

INSERT INTO `Ticket` (`TicketID`, `EventID`, `TicketPrice`, `TicketStatus`) VALUES
(601, 101, 50.00, 'Sold'),
(602, 101, 50.00, 'Sold'),
(603, 101, 50.00, 'Sold'),
(604, 102, 30.00, 'Available'),
(605, 103, 45.00, 'Available'),
(606, 104, 35.00, 'Available'),
(607, 105, 60.00, 'Sold'),
(608, 105, 60.00, 'Sold'),
(609, 105, 60.00, 'Available'),
(610, 105, 60.00, 'Available');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_privateeventbookings`
-- (See below for the actual view)
--
CREATE TABLE `view_privateeventbookings` (
`BookingID` int(11)
,`First_Name` varchar(50)
,`Last_Name` varchar(50)
,`EventName` varchar(100)
,`NumberOfParticipants` int(11)
,`Fees` decimal(10,2)
,`BookingDate` date
,`Amount` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Structure for view `view_privateeventbookings`
--
DROP TABLE IF EXISTS `view_privateeventbookings`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `event and accommodation booking`.`view_privateeventbookings`  AS SELECT `b`.`BookingID` AS `BookingID`, `c`.`First_Name` AS `First_Name`, `c`.`Last_Name` AS `Last_Name`, `e`.`EventName` AS `EventName`, `pe`.`NumberOfParticipants` AS `NumberOfParticipants`, `pe`.`Fees` AS `Fees`, `b`.`BookingDate` AS `BookingDate`, `b`.`Amount` AS `Amount` FROM ((((`event and accommodation booking`.`privateeventbooking` `peb` join `event and accommodation booking`.`booking` `b` on(`peb`.`BookingID` = `b`.`BookingID`)) join `event and accommodation booking`.`customer` `c` on(`b`.`Customer_ID` = `c`.`Customer_ID`)) join `event and accommodation booking`.`privateevent` `pe` on(`peb`.`EventID` = `pe`.`EventID`)) join `event and accommodation booking`.`event` `e` on(`pe`.`EventID` = `e`.`EventID`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Accommodation`
--
ALTER TABLE `Accommodation`
  ADD PRIMARY KEY (`AccommodationID`);

--
-- Indexes for table `AccommodationBooking`
--
ALTER TABLE `AccommodationBooking`
  ADD PRIMARY KEY (`BookingID`),
  ADD KEY `AccommodationID` (`AccommodationID`);

--
-- Indexes for table `Activities`
--
ALTER TABLE `Activities`
  ADD PRIMARY KEY (`ActivityID`);

--
-- Indexes for table `Booking`
--
ALTER TABLE `Booking`
  ADD PRIMARY KEY (`BookingID`),
  ADD KEY `Customer_ID` (`Customer_ID`);

--
-- Indexes for table `CampingGround`
--
ALTER TABLE `CampingGround`
  ADD PRIMARY KEY (`TentNumber`);

--
-- Indexes for table `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`Customer_ID`),
  ADD UNIQUE KEY `EmailAddress` (`EmailAddress`);

--
-- Indexes for table `Event`
--
ALTER TABLE `Event`
  ADD PRIMARY KEY (`EventID`);

--
-- Indexes for table `Facility`
--
ALTER TABLE `Facility`
  ADD PRIMARY KEY (`FacilityID`);

--
-- Indexes for table `FacilityBooking`
--
ALTER TABLE `FacilityBooking`
  ADD PRIMARY KEY (`BookingID`),
  ADD KEY `FacilityID` (`FacilityID`);

--
-- Indexes for table `Feedback`
--
ALTER TABLE `Feedback`
  ADD PRIMARY KEY (`Feedback_ID`),
  ADD KEY `Customer_ID` (`Customer_ID`);

--
-- Indexes for table `Hostel`
--
ALTER TABLE `Hostel`
  ADD PRIMARY KEY (`HostelID`);

--
-- Indexes for table `Hotel`
--
ALTER TABLE `Hotel`
  ADD PRIMARY KEY (`HotelRoomNumber`);

--
-- Indexes for table `Payment`
--
ALTER TABLE `Payment`
  ADD PRIMARY KEY (`TransactionID`),
  ADD KEY `BookingID` (`BookingID`);

--
-- Indexes for table `PrivateEvent`
--
ALTER TABLE `PrivateEvent`
  ADD PRIMARY KEY (`EventID`);

--
-- Indexes for table `PrivateEventBooking`
--
ALTER TABLE `PrivateEventBooking`
  ADD PRIMARY KEY (`BookingID`),
  ADD KEY `EventID` (`EventID`);

--
-- Indexes for table `PublicEvent`
--
ALTER TABLE `PublicEvent`
  ADD PRIMARY KEY (`EventID`);

--
-- Indexes for table `Ticket`
--
ALTER TABLE `Ticket`
  ADD PRIMARY KEY (`TicketID`),
  ADD KEY `EventID` (`EventID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Booking`
--
ALTER TABLE `Booking`
  MODIFY `BookingID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=906;

--
-- AUTO_INCREMENT for table `Customer`
--
ALTER TABLE `Customer`
  MODIFY `Customer_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT for table `Feedback`
--
ALTER TABLE `Feedback`
  MODIFY `Feedback_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `Payment`
--
ALTER TABLE `Payment`
  MODIFY `TransactionID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=906;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `AccommodationBooking`
--
ALTER TABLE `AccommodationBooking`
  ADD CONSTRAINT `accommodationbooking_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`),
  ADD CONSTRAINT `accommodationbooking_ibfk_2` FOREIGN KEY (`AccommodationID`) REFERENCES `Accommodation` (`AccommodationID`);

--
-- Constraints for table `Booking`
--
ALTER TABLE `Booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `Customer` (`Customer_ID`);

--
-- Constraints for table `FacilityBooking`
--
ALTER TABLE `FacilityBooking`
  ADD CONSTRAINT `facilitybooking_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`),
  ADD CONSTRAINT `facilitybooking_ibfk_2` FOREIGN KEY (`FacilityID`) REFERENCES `Facility` (`FacilityID`);

--
-- Constraints for table `Feedback`
--
ALTER TABLE `Feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `Customer` (`Customer_ID`);

--
-- Constraints for table `Payment`
--
ALTER TABLE `Payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`);

--
-- Constraints for table `PrivateEvent`
--
ALTER TABLE `PrivateEvent`
  ADD CONSTRAINT `privateevent_ibfk_1` FOREIGN KEY (`EventID`) REFERENCES `Event` (`EventID`);

--
-- Constraints for table `PrivateEventBooking`
--
ALTER TABLE `PrivateEventBooking`
  ADD CONSTRAINT `privateeventbooking_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`),
  ADD CONSTRAINT `privateeventbooking_ibfk_2` FOREIGN KEY (`EventID`) REFERENCES `PrivateEvent` (`EventID`);

--
-- Constraints for table `PublicEvent`
--
ALTER TABLE `PublicEvent`
  ADD CONSTRAINT `publicevent_ibfk_1` FOREIGN KEY (`EventID`) REFERENCES `Event` (`EventID`);

--
-- Constraints for table `Ticket`
--
ALTER TABLE `Ticket`
  ADD CONSTRAINT `ticket_ibfk_1` FOREIGN KEY (`EventID`) REFERENCES `PublicEvent` (`EventID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
