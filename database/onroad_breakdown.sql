-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2023 at 05:39 AM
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
-- Database: `onroad_breakdown`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `ID` int(10) NOT NULL,
  `AdminName` varchar(200) DEFAULT NULL,
  `UserName` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Address` varchar(200) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `AdminRegdate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Address`, `Email`, `Password`, `AdminRegdate`) VALUES
(1, 'Admin', 'admin', 5689784592, 'H-911, Vihar Soraj Nagar New Delhi-110011', 'admin@gmail.com', 'admin123', '2020-07-09 11:58:35');

-- --------------------------------------------------------

--
-- Table structure for table `tblarea`
--

CREATE TABLE `tblarea` (
  `ID` int(10) NOT NULL,
  `cityid` int(11) DEFAULT NULL,
  `area` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblarea`
--

INSERT INTO `tblarea` (`ID`, `cityid`, `area`, `CreationDate`) VALUES
(1, 1, 'Ramnagar', '2023-03-06 04:28:03');

-- --------------------------------------------------------

--
-- Table structure for table `tblbankdetail`
--

CREATE TABLE `tblbankdetail` (
  `ID` int(10) NOT NULL,
  `IFSCCode` varchar(200) DEFAULT NULL,
  `MICRCode` varchar(200) DEFAULT NULL,
  `BankName` varchar(200) DEFAULT NULL,
  `Address` varchar(200) DEFAULT NULL,
  `StateID` int(5) DEFAULT NULL,
  `CityID` int(5) DEFAULT NULL,
  `Branch` varchar(200) DEFAULT NULL,
  `PhoneNumber` bigint(10) DEFAULT NULL,
  `BranchCode` varchar(200) DEFAULT NULL,
  `ZipCode` int(10) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbankdetail`
--

INSERT INTO `tblbankdetail` (`ID`, `IFSCCode`, `MICRCode`, `BankName`, `Address`, `StateID`, `CityID`, `Branch`, `PhoneNumber`, `BranchCode`, `ZipCode`, `CreationDate`) VALUES
(1, 'PUNB12456', 'PUNB12456', '1', 'hkjhrehrkh4t3a', 5, 2, 'kjhkjhkjhkj', 9789789798, 'hjkj900', 123456, '2021-09-19 05:39:55'),
(2, 'BARB0MERDEL', '250012007', '3', 'Vikash Plaza, Sri Ram Palace, Near Naveen Mandi, Delhi Road, Meerut, Uttar Pradesh- 250 002.', 5, 2, 'Delhi Road Br Meerut U P', 1800223344, 'MERDEL', 250, '2021-09-19 05:44:24'),
(3, 'BARB0MEEGAR', '250012009', '3', 'Bank Of Baroda, 75-1, Mangal Pandey, Nagar Garh Road, Meerut, Uttar Pradesh- 250002.', 5, 2, 'Garh Road Meerut Up', 0, 'MEEGAR', 250002, '2021-09-19 05:46:35'),
(4, 'BARB0DBMCTY', '250012013', '3', '449 Budhana Gate Opp Ismailgirls Degree College Meerut (up) Meerut Meerut Uttar Pradesh 250002', 5, 2, 'Meerut City', 1800223344, 'DBMCTY ', 250002, '2021-09-19 05:50:14'),
(5, 'SBIN000391', 'NA', '2', 'PB NO 6 Bhopal Bairagarh Bhopal MP 462031', 6, 3, '3 EME Centre bhopal', 1457896541, '000391', 462031, '2021-09-19 05:55:15'),
(6, 'ICICI000123', 'NA', '7', 'ABC Street', 13, 9, 'ICICI Bangalore', 1236547896, '8544', 500015, '2021-09-21 17:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `tblbrand`
--

CREATE TABLE `tblbrand` (
  `ID` int(10) NOT NULL,
  `brandname` varchar(200) DEFAULT NULL,
  `shortname` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbrand`
--

INSERT INTO `tblbrand` (`ID`, `brandname`, `shortname`, `CreationDate`) VALUES
(1, 'Honda', 'H', '2023-03-06 03:43:53'),
(2, 'Hero', 'hero', '2023-03-06 03:44:49');

-- --------------------------------------------------------

--
-- Table structure for table `tblcity`
--

CREATE TABLE `tblcity` (
  `ID` int(10) NOT NULL,
  `city` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcity`
--

INSERT INTO `tblcity` (`ID`, `city`, `CreationDate`) VALUES
(1, 'Coimbatore', '2023-03-06 04:01:11');

-- --------------------------------------------------------

--
-- Table structure for table `tblfeedback`
--

CREATE TABLE `tblfeedback` (
  `ID` int(10) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `feedback` text NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblfeedback`
--

INSERT INTO `tblfeedback` (`ID`, `name`, `email`, `feedback`) VALUES
(1, 'Honda', 'H', 'hbdjhb'),
(2, 'Hero', 'hero', 'smfksnm'),
(3, 'Sample', 'ats.banu@gmail.com', 'bghjbgihjbhju'),
(4, 'John', 'webdeveloper05.ats@gmail.com', 'bghjbgihjbhju'),
(5, 'John', 'webdeveloper05.ats@gmail.com', 'bghjbgihjbhju');

-- --------------------------------------------------------

--
-- Table structure for table `tblmechanic`
--

CREATE TABLE `tblmechanic` (
  `ID` int(10) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mobile` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `specialist` varchar(255) DEFAULT NULL,
  `mdesc` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmechanic`
--

INSERT INTO `tblmechanic` (`ID`, `name`, `CreationDate`, `mobile`, `city`, `area`, `address`, `type`, `specialist`, `mdesc`) VALUES
(2, 'Test2', '2023-03-06 07:27:01', '9942178898', 'Coimbatore', 'Ramanathapuram', 'ewfr', 'Two Wheeler', 'Honda', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblspare`
--

CREATE TABLE `tblspare` (
  `ID` int(10) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mobile` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `specialist` varchar(255) DEFAULT NULL,
  `mdesc` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblspare`
--

INSERT INTO `tblspare` (`ID`, `name`, `CreationDate`, `mobile`, `city`, `area`, `address`, `type`, `specialist`, `mdesc`) VALUES
(2, 'Test2', '2023-03-06 07:27:01', '9942178898', 'Coimbatore', 'Ramanathapuram', 'ewfr', 'Two Wheeler', 'Honda', NULL),
(3, 'admin', '2023-12-04 08:34:10', '9874563214', 'Coimbatore', 'ramnagar', '32/34 sastri street cross', 'Tyer,headlight.mirror', 'tyre', 'sample');

-- --------------------------------------------------------

--
-- Table structure for table `tbltowing`
--

CREATE TABLE `tbltowing` (
  `ID` int(10) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mobile` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `specialist` varchar(255) DEFAULT NULL,
  `mdesc` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbltowing`
--

INSERT INTO `tbltowing` (`ID`, `name`, `CreationDate`, `mobile`, `city`, `area`, `address`, `type`, `specialist`, `mdesc`) VALUES
(2, 'Test2', '2023-03-06 07:27:01', '9942178898', 'Coimbatore', 'Ramanathapuram', 'ewfr', 'Two Wheeler', 'Honda', NULL),
(3, 'admin', '2023-12-04 08:34:10', '9874563214', 'Coimbatore', 'ramnagar', '32/34 sastri street cross', 'Tyer,headlight.mirror', 'tyre', 'sample'),
(4, 'Sample', '2023-12-04 08:43:43', '9874563214', 'Coimbatore', 'ramnagar', '32/34 sastri street cross', 'Four Wheeler,two wheeler and auto', 'Four wheeler', 'Pellow,Bedsheet');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `ID` int(10) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `mobile` bigint(10) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `type` int(5) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `name`, `mobile`, `email`, `password`, `type`, `RegDate`) VALUES
(1, 'Test1', 9942133944, 'test@gmail.com', '123456', 1, '2023-03-06 08:28:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblarea`
--
ALTER TABLE `tblarea`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblbankdetail`
--
ALTER TABLE `tblbankdetail`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblbrand`
--
ALTER TABLE `tblbrand`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblcity`
--
ALTER TABLE `tblcity`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblfeedback`
--
ALTER TABLE `tblfeedback`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblmechanic`
--
ALTER TABLE `tblmechanic`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblspare`
--
ALTER TABLE `tblspare`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbltowing`
--
ALTER TABLE `tbltowing`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblarea`
--
ALTER TABLE `tblarea`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbankdetail`
--
ALTER TABLE `tblbankdetail`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblbrand`
--
ALTER TABLE `tblbrand`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblcity`
--
ALTER TABLE `tblcity`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblfeedback`
--
ALTER TABLE `tblfeedback`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblmechanic`
--
ALTER TABLE `tblmechanic`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblspare`
--
ALTER TABLE `tblspare`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbltowing`
--
ALTER TABLE `tbltowing`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
