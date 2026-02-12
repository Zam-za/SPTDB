-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2025 at 07:25 PM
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
-- Database: `sptdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `adopter`
--

CREATE TABLE `adopter` (
  `adopterId` int(10) UNSIGNED NOT NULL,
  `extraAdult` tinyint(1) NOT NULL,
  `homeCheck` date NOT NULL,
  `adoptionPayment` decimal(4,2) NOT NULL,
  `centerSelection` varchar(255) NOT NULL DEFAULT 'None',
  `caregiverId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Generalized entity for those on animal care temp/long term';

--
-- Dumping data for table `adopter`
--

INSERT INTO `adopter` (`adopterId`, `extraAdult`, `homeCheck`, `adoptionPayment`, `centerSelection`, `caregiverId`) VALUES
(1, 0, '2025-10-01', 50.00, 'None', 21),
(2, 1, '2025-10-05', 75.00, 'None', 22),
(3, 0, '2025-10-10', 60.00, 'None', 23);

-- --------------------------------------------------------

--
-- Table structure for table `adoptionapplication`
--

CREATE TABLE `adoptionapplication` (
  `adoptionAppId` int(10) UNSIGNED NOT NULL,
  `feePayment` tinyint(1) NOT NULL,
  `interviewDate` datetime NOT NULL,
  `adoptionDate` date NOT NULL,
  `adopterId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Application created by an adopting user';

--
-- Dumping data for table `adoptionapplication`
--

INSERT INTO `adoptionapplication` (`adoptionAppId`, `feePayment`, `interviewDate`, `adoptionDate`, `adopterId`) VALUES
(1, 0, '0000-00-00 00:00:00', '0000-00-00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `adoptioncentre`
--

CREATE TABLE `adoptioncentre` (
  `centreId` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(80) NOT NULL,
  `city` varchar(100) NOT NULL,
  `county` varchar(100) NOT NULL,
  `postcode` varchar(30) NOT NULL,
  `phoneNumber` varchar(20) NOT NULL,
  `staffId` int(10) UNSIGNED NOT NULL,
  `caregiverId` int(10) UNSIGNED NOT NULL,
  `animalId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='The centre where staff work, animals held, caregivers care';

--
-- Dumping data for table `adoptioncentre`
--

INSERT INTO `adoptioncentre` (`centreId`, `name`, `address`, `city`, `county`, `postcode`, `phoneNumber`, `staffId`, `caregiverId`, `animalId`) VALUES
(1, 'North Shelter', '10 High St', 'London', 'Greater London', 'N1 1AA', '02070000001', 1, 21, 21),
(2, 'East Paw Centre', '20 River Rd', 'Manchester', 'Lancashire', 'M1 1BB', '02070000002', 2, 22, 22),
(3, 'South Rescue Home', '5 Hill Rd', 'Birmingham', 'West Midlands', 'B1 2CC', '02070000003', 3, 23, 23),
(4, 'North Shelter Overflow', '12 Overflow Rd', 'London', 'Greater London', 'N1 2AB', '02070000011', 1, 21, 21),
(5, 'East Paw Overflow', '22 Overflow St', 'Manchester', 'Lancashire', 'M1 2BC', '02070000012', 2, 22, 22),
(6, 'South Rescue Overflow', '6 Overflow Ln', 'Birmingham', 'West Midlands', 'B1 3CD', '02070000013', 3, 24, 26),
(7, 'Central Holding Unit', '44 Centre Way', 'Leeds', 'West Yorkshire', 'LS1 4EF', '02070000014', 4, 25, 27),
(8, 'Feline Care Unit', '9 Cat Close', 'London', 'Greater London', 'N2 5GH', '02070000015', 5, 28, 28),
(9, 'Dog Recovery Unit', '31 Kennel Row', 'Liverpool', 'Merseyside', 'L1 6IJ', '02070000016', 6, 29, 29),
(10, 'General Shelter Hall', '77 Animal Rd', 'Bristol', 'Avon', 'BS1 7KL', '02070000017', 7, 30, 30);

-- --------------------------------------------------------

--
-- Table structure for table `animal`
--

CREATE TABLE `animal` (
  `animalId` int(10) UNSIGNED NOT NULL,
  `breed` varchar(80) NOT NULL,
  `age` tinyint(3) UNSIGNED NOT NULL,
  `gender` char(1) NOT NULL,
  `livingRequirements` text NOT NULL,
  `height` float UNSIGNED NOT NULL,
  `weight` float UNSIGNED NOT NULL,
  `scientificName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(60) NOT NULL,
  `heldLocation` varchar(80) NOT NULL,
  `caregiverId` int(10) UNSIGNED NOT NULL,
  `centreId` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='The animal to be held by a centre or adopter/fosterer';

--
-- Dumping data for table `animal`
--

INSERT INTO `animal` (`animalId`, `breed`, `age`, `gender`, `livingRequirements`, `height`, `weight`, `scientificName`, `name`, `heldLocation`, `caregiverId`, `centreId`) VALUES
(21, 'German Shepherd', 3, 'M', 'Needs yard', 60, 30, 'Canis lupus familiaris', 'Rex', 'Kennel A', 21, 9),
(22, 'Labrador', 2, 'F', 'Good with families', 55, 28, 'Canis lupus familiaris', 'Bella', 'Kennel B', 22, 1),
(23, 'Siamese', 4, 'M', 'Indoor cat', 25, 6, 'Felis catus', 'Milo', 'Cattery A', 23, 8),
(24, 'Maine Coon', 5, 'F', 'Large home space', 40, 9, 'Felis catus', 'Luna', 'Cattery B', 24, 8),
(25, 'Beagle', 1, 'M', 'Energetic', 40, 15, 'Canis lupus familiaris', 'Buddy', 'Kennel C', 25, 1),
(26, 'Husky', 3, 'F', 'Active lifestyle', 55, 20, 'Canis lupus familiaris', 'Nala', 'Kennel D', 26, 3),
(27, 'Golden Retriever', 6, 'M', 'Calm home', 60, 32, 'Canis lupus familiaris', 'Rocky', 'Kennel E', 27, 3),
(28, 'Persian', 2, 'F', 'Quiet home', 30, 5, 'Felis catus', 'Chloe', 'Cattery C', 28, 8),
(29, 'Doberman', 4, 'M', 'Experienced owner', 70, 35, 'Canis lupus familiaris', 'Ace', 'Kennel F', 29, 9),
(30, 'Pug', 3, 'F', 'Indoor dog', 30, 8, 'Canis lupus familiaris', 'Poppy', 'Kennel G', 30, 10);

-- --------------------------------------------------------

--
-- Table structure for table `animalprocess`
--

CREATE TABLE `animalprocess` (
  `processId` int(10) UNSIGNED NOT NULL,
  `stage` enum('Stray','Rescued','Sheltered','Fostered','Adopted') NOT NULL DEFAULT 'Stray',
  `releaseDate` datetime NOT NULL,
  `entryDate` datetime NOT NULL,
  `animalId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Which stage of adoption is the pet a part of ';

--
-- Dumping data for table `animalprocess`
--

INSERT INTO `animalprocess` (`processId`, `stage`, `releaseDate`, `entryDate`, `animalId`) VALUES
(1, 'Rescued', '2025-01-05 12:00:00', '2024-12-25 09:00:00', 21),
(2, 'Sheltered', '2025-02-10 13:30:00', '2025-01-20 10:00:00', 22),
(3, 'Fostered', '2025-03-15 15:45:00', '2025-02-28 11:00:00', 23),
(4, 'Rescued', '2025-03-12 14:20:00', '2025-02-28 09:45:00', 24),
(5, 'Sheltered', '2025-04-05 16:10:00', '2025-03-10 11:30:00', 25),
(6, 'Fostered', '2025-06-18 13:00:00', '2025-05-22 10:15:00', 26),
(7, 'Adopted', '2025-08-01 15:40:00', '2025-07-10 09:05:00', 27),
(8, 'Stray', '2025-01-18 12:30:00', '2025-01-05 08:50:00', 28),
(9, 'Rescued', '2025-02-25 17:25:00', '2025-02-05 07:30:00', 29),
(10, 'Sheltered', '2025-05-30 14:55:00', '2025-04-28 13:20:00', 30),
(11, 'Rescued', '2025-03-12 14:20:00', '2025-02-28 09:45:00', 24),
(12, 'Sheltered', '2025-04-05 16:10:00', '2025-03-10 11:30:00', 25),
(13, 'Fostered', '2025-06-18 13:00:00', '2025-05-22 10:15:00', 26),
(14, 'Adopted', '2025-08-01 15:40:00', '2025-07-10 09:05:00', 27),
(15, 'Stray', '2025-01-18 12:30:00', '2025-01-05 08:50:00', 28),
(16, 'Rescued', '2025-02-25 17:25:00', '2025-02-05 07:30:00', 29),
(17, 'Sheltered', '2025-05-30 14:55:00', '2025-04-28 13:20:00', 30);

-- --------------------------------------------------------

--
-- Table structure for table `campaign`
--

CREATE TABLE `campaign` (
  `campaignId` int(10) UNSIGNED NOT NULL,
  `goalAmount` decimal(8,2) UNSIGNED DEFAULT NULL,
  `campaignDescription` longtext NOT NULL DEFAULT '\'No Description Provided\'',
  `campaignTitle` varchar(30) NOT NULL,
  `startDate` date NOT NULL COMMENT 'When the campaign had been hosted',
  `endDate` date NOT NULL COMMENT 'When the hosting ends',
  `campaignStatus` tinyint(1) NOT NULL COMMENT 'IsActive(1) or NotActive(0)',
  `goalProgress` decimal(8,2) NOT NULL,
  `contributorId` int(10) UNSIGNED NOT NULL,
  `staffId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Hosted by a volunteer or an employee';

--
-- Dumping data for table `campaign`
--

INSERT INTO `campaign` (`campaignId`, `goalAmount`, `campaignDescription`, `campaignTitle`, `startDate`, `endDate`, `campaignStatus`, `goalProgress`, `contributorId`, `staffId`) VALUES
(1, 5000.00, 'Raising funds for new kennels', 'Kennel Upgrade', '2025-01-01', '2025-06-01', 1, 1250.00, 1, 5),
(2, 3000.00, 'Medical supplies for injured animals', 'Animal Medical Aid', '2025-03-10', '2025-08-10', 1, 850.00, 2, 8),
(3, 10000.00, 'Community adoption awareness event', 'Adopt & Save Lives', '2025-05-01', '2025-12-01', 0, 4000.00, 3, 10),
(4, 2000.00, 'Raising funds for abandoned kittens', 'Kittens First', '2018-03-01', '2018-07-01', 0, 2500.00, 4, 2),
(5, 1500.00, 'Community outreach for pet safety', 'Safe Paws 2019', '2019-05-10', '2019-10-10', 0, 100.00, 5, 3),
(6, 5000.00, 'Emergency rescue fund during winter storms', 'Winter Rescue Ops', '2020-12-01', '2021-03-01', 0, 8900.00, 6, 7),
(7, 8000.00, 'Awareness event for senior pets', 'Senior Pet Care', '2021-04-15', '2021-09-15', 0, 3200.00, 7, 9),
(8, 10000.00, 'Medical treatment for rescued stray dogs', 'Stray Dog Medical Drive', '2022-01-20', '2022-06-30', 0, 12050.00, 8, 4),
(9, 2500.00, 'Local event to promote cat adoption', 'Cats Come Home', '2023-03-05', '2023-09-01', 0, 2200.00, 9, 6),
(10, 7000.00, 'Shelter renovation for improved capacity', 'Shelter Renew', '2024-02-01', '2024-12-01', 1, 5400.00, 10, 1),
(11, 9000.00, 'Long-term sustainability project for shelter', 'Future Paw Support', '2026-04-01', '2026-12-01', 1, 11000.00, 3, 8),
(12, 4000.00, 'Volunteer-led weekend adoption drive', 'Weekend Adoptathon', '2025-06-01', '2025-09-01', 1, 950.00, 1, 11),
(13, 2500.00, 'Fundraiser for emergency medical care', 'Emergency Vet Fund', '2025-04-15', '2025-08-15', 1, 1800.00, 2, 12),
(14, 6000.00, 'Community outreach and awareness for senior pets', 'Senior Pet Weekend', '2025-05-10', '2025-10-10', 0, 3100.00, 3, 13);

-- --------------------------------------------------------

--
-- Table structure for table `caregiver`
--

CREATE TABLE `caregiver` (
  `caregiverId` int(10) UNSIGNED NOT NULL,
  `petPreference` varchar(255) NOT NULL,
  `homeEnv` text NOT NULL,
  `approvalDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp() COMMENT 'The date when the pet and now fosterer/owner have a approved status',
  `approvalStatus` tinyint(1) NOT NULL,
  `animalId` int(10) UNSIGNED DEFAULT NULL,
  `Id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Those giving care to animals under either foster or adoption';

--
-- Dumping data for table `caregiver`
--

INSERT INTO `caregiver` (`caregiverId`, `petPreference`, `homeEnv`, `approvalDate`, `approvalStatus`, `animalId`, `Id`) VALUES
(21, 'Dogs', 'Quiet home', '2025-11-20 22:12:32', 1, 21, 1),
(22, 'Cats', 'Indoor apartment', '2025-11-20 22:12:32', 1, 22, 2),
(23, 'Dogs', 'Large yard', '2025-11-20 22:12:32', 1, 23, 3),
(24, 'Cats', 'Calm home', '2025-11-20 22:12:32', 1, 24, 4),
(25, 'Dogs', 'Family environment', '2025-11-20 22:12:32', 1, 25, 5),
(26, 'Dogs', 'Active lifestyle', '2025-11-20 22:12:32', 1, 26, 6),
(27, 'Cats', 'Quiet home', '2025-11-20 22:12:32', 1, 27, 7),
(28, 'Dogs', 'Experienced handler', '2025-11-20 22:12:32', 1, 28, 8),
(29, 'Cats', 'Indoor/outdoor', '2025-11-20 22:12:32', 1, 29, 9),
(30, 'Dogs', 'Small apartment OK', '2025-11-20 22:12:32', 1, 30, 10);

-- --------------------------------------------------------

--
-- Table structure for table `contributor`
--

CREATE TABLE `contributor` (
  `contributorId` int(10) UNSIGNED NOT NULL,
  `preferredContact` enum('Email','SMS','Post','Other') NOT NULL DEFAULT 'Other' COMMENT 'The best contact method of a contributor',
  `contactUpdates` tinyint(1) NOT NULL,
  `campaignId` int(10) UNSIGNED NOT NULL,
  `Id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='A contributor supporting a hosted campaign or fundraising';

--
-- Dumping data for table `contributor`
--

INSERT INTO `contributor` (`contributorId`, `preferredContact`, `contactUpdates`, `campaignId`, `Id`) VALUES
(1, 'Email', 1, 0, 11),
(2, 'SMS', 0, 0, 12),
(3, 'Post', 1, 0, 13),
(4, 'Email', 1, 0, 14),
(5, 'Other', 0, 0, 15),
(6, 'Email', 1, 1, 1),
(7, 'SMS', 0, 1, 2),
(8, 'Post', 1, 1, 3),
(9, 'Email', 1, 1, 4),
(10, 'Other', 0, 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `donation`
--

CREATE TABLE `donation` (
  `donationId` int(10) UNSIGNED NOT NULL,
  `paymentMethod` enum('VISA','MASTERCARD','APPLE PAY','GOOGLE PAY','PAYPAL') NOT NULL,
  `donationFrequency` enum('Weekly','Monthly','Yearly','Custom') NOT NULL DEFAULT 'Custom',
  `giftAid` tinyint(1) NOT NULL COMMENT 'Gift aid gives charities and communities an extra 0.25 pence per £1 donated ',
  `donationAmount` decimal(8,2) UNSIGNED NOT NULL,
  `paymentStatus` tinyint(1) NOT NULL COMMENT 'Whether the payment went through or not ',
  `paymentDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `currency` char(3) NOT NULL DEFAULT 'GBP',
  `donatorId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='The donation entity that''s created by the donator';

--
-- Dumping data for table `donation`
--

INSERT INTO `donation` (`donationId`, `paymentMethod`, `donationFrequency`, `giftAid`, `donationAmount`, `paymentStatus`, `paymentDate`, `currency`, `donatorId`) VALUES
(1, 'VISA', 'Monthly', 1, 25.00, 1, '2025-11-20 21:47:31', 'GBP', 1),
(2, 'PAYPAL', 'Custom', 0, 50.00, 1, '2025-11-20 21:47:31', 'GBP', 2),
(3, 'MASTERCARD', 'Yearly', 1, 120.00, 1, '2025-11-20 21:47:31', 'GBP', 3),
(4, 'APPLE PAY', 'Weekly', 0, 10.00, 1, '2025-11-20 21:47:31', 'GBP', 4),
(5, 'GOOGLE PAY', 'Custom', 1, 75.00, 1, '2025-11-20 21:47:31', 'GBP', 5),
(6, 'VISA', 'Monthly', 1, 30.00, 1, '2025-11-20 21:47:31', 'GBP', 6),
(7, 'PAYPAL', 'Custom', 0, 55.00, 1, '2025-11-20 21:47:31', 'GBP', 7),
(8, 'MASTERCARD', 'Yearly', 1, 200.00, 1, '2025-11-20 21:47:31', 'GBP', 8),
(9, 'GOOGLE PAY', 'Custom', 1, 100.00, 1, '2025-11-20 21:47:31', 'GBP', 9),
(10, 'VISA', 'Weekly', 0, 15.00, 1, '2025-11-20 21:47:31', 'GBP', 10);

-- --------------------------------------------------------

--
-- Table structure for table `donor`
--

CREATE TABLE `donor` (
  `donatorId` int(10) UNSIGNED NOT NULL,
  `contributorId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='A donating partner ';

--
-- Dumping data for table `donor`
--

INSERT INTO `donor` (`donatorId`, `contributorId`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employeeId` int(10) UNSIGNED NOT NULL COMMENT 'The identification for a long term contracted employee',
  `salary` decimal(5,2) UNSIGNED NOT NULL,
  `jobTitle` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` enum('Animal Care','Medical Clinic','Rescue Team','Animal Evaluation','Animal Training','Volunteer Management','Staff Management','Campaign Fundraising','Marketing And Engagement','None') NOT NULL DEFAULT 'None' COMMENT 'Which department they work for',
  `joinDate` date NOT NULL,
  `leaveDate` date NOT NULL,
  `SSN` char(9) NOT NULL COMMENT 'Social Security Number of the employee',
  `staffId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employeeId`, `salary`, `jobTitle`, `department`, `joinDate`, `leaveDate`, `SSN`, `staffId`) VALUES
(1, 999.99, 'Animal Technician', 'Animal Care', '2022-05-01', '0000-00-00', '123456789', 5),
(2, 999.99, 'Veterinary Surgeon', 'Medical Clinic', '2021-03-15', '0000-00-00', '987654321', 8),
(3, 999.99, 'Kennel Assistant', 'Animal Care', '2023-01-20', '0000-00-00', '111223333', 9);

-- --------------------------------------------------------

--
-- Table structure for table `fosterer`
--

CREATE TABLE `fosterer` (
  `fostererId` int(10) UNSIGNED NOT NULL,
  `contractDate` date NOT NULL COMMENT 'date contract was made ',
  `contractType` enum('GFCA (General Foster Care Agreement)','TCA (Temporary Custody Agreement','FTAA (Foster To Adopt Agreement)','EFA (Emergency Foster Agreement)','NDA (Non-Disclosure Agreement)','MCAA (Medical Care Authorization Agreement)','None') NOT NULL DEFAULT 'None' COMMENT 'The different types of legal contracts with their respective uses',
  `fosterStatus` tinyint(1) NOT NULL COMMENT 'If fostering is taking place or not',
  `caregiverId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fosterer`
--

INSERT INTO `fosterer` (`fostererId`, `contractDate`, `contractType`, `fosterStatus`, `caregiverId`) VALUES
(1, '2025-09-01', 'GFCA (General Foster Care Agreement)', 1, 24),
(2, '2025-09-15', 'TCA (Temporary Custody Agreement', 1, 25),
(3, '2025-10-01', 'EFA (Emergency Foster Agreement)', 0, 26);

-- --------------------------------------------------------

--
-- Table structure for table `fosteringapplication`
--

CREATE TABLE `fosteringapplication` (
  `fosterAppId` int(10) UNSIGNED NOT NULL,
  `fosterStartDate` date NOT NULL,
  `fosterEndDate` date NOT NULL,
  `fostererId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fosteringapplication`
--

INSERT INTO `fosteringapplication` (`fosterAppId`, `fosterStartDate`, `fosterEndDate`, `fostererId`) VALUES
(1, '2025-09-05', '2025-11-05', 1),
(2, '2025-09-20', '2025-12-20', 2),
(3, '2025-10-03', '2025-12-03', 3);

-- --------------------------------------------------------

--
-- Table structure for table `medicalhistory`
--

CREATE TABLE `medicalhistory` (
  `medicalId` int(10) UNSIGNED NOT NULL,
  `procedureDetails` text NOT NULL DEFAULT 'Enter Procedure Details Here...',
  `animalId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='the details of the procedure ';

--
-- Dumping data for table `medicalhistory`
--

INSERT INTO `medicalhistory` (`medicalId`, `procedureDetails`, `animalId`) VALUES
(1, 'Vaccinated and microchipped', 21),
(2, 'Treated for flea infestation', 22),
(3, 'Dental cleaning and checkup', 23);

-- --------------------------------------------------------

--
-- Table structure for table `person`
--

CREATE TABLE `person` (
  `Id` int(11) UNSIGNED NOT NULL COMMENT 'Generalized Id of the person entities',
  `name` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `phoneNumber` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateOfBirth` date NOT NULL,
  `age` int(11) NOT NULL,
  `title` char(5) NOT NULL,
  `address` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Generalized entity for the person entities ';

--
-- Dumping data for table `person`
--

INSERT INTO `person` (`Id`, `name`, `phoneNumber`, `dateOfBirth`, `age`, `title`, `address`) VALUES
(1, 'John Carter', '07123456780', '1990-03-12', 34, 'Mr', '12 Oak Street'),
(2, 'Sarah Williams', '07233412890', '1985-09-20', 39, 'Ms', '44 Pine Road'),
(3, 'Michael Johnson', '07011223344', '1999-07-01', 25, 'Mr', '8 Brookside'),
(4, 'Emily Davis', '07555678901', '1995-12-10', 29, 'Ms', '22 Elm Avenue'),
(5, 'Daniel Thomas', '07999887766', '2000-05-06', 24, 'Mr', '1 Queen Street'),
(6, 'Sophia Brown', '07455443322', '1993-11-18', 31, 'Ms', '9 Meadow Lane'),
(7, 'Jacob Wilson', '07366889955', '1988-02-28', 36, 'Mr', '5 Hillcrest'),
(8, 'Olivia Taylor', '07123411223', '1997-01-20', 27, 'Ms', '31 Willow Drive'),
(9, 'Ethan Martin', '07098765432', '2001-06-14', 23, 'Mr', '77 Maple Court'),
(10, 'Ava Anderson', '07654329871', '1994-04-07', 30, 'Ms', '18 Birch Street'),
(11, 'Henry Roberts', '07129876543', '1992-08-11', 32, 'Mr', '40 Kings Road'),
(12, 'Grace Harris', '07322165789', '1998-03-30', 26, 'Ms', '2 Cherry Way'),
(13, 'Leo Wright', '07544322112', '1987-07-15', 37, 'Mr', '99 Oakridge'),
(14, 'Ella Scott', '07890234567', '2002-10-09', 22, 'Ms', '54 Spring Road'),
(15, 'Liam Walker', '07733445566', '1996-01-17', 28, 'Mr', '6 Bridge End'),
(16, 'John Doe', '07123456701', '1985-01-01', 39, 'Mr', '12 Oak St'),
(17, 'Sarah Smith', '07123456702', '1990-03-12', 34, 'Ms', '39 Pine Rd'),
(18, 'Ali Khan', '07123456703', '1992-07-22', 32, 'Mr', '88 Maple Ave'),
(19, 'Emily Jones', '07123456704', '1988-06-10', 36, 'Ms', '5 Birch Close'),
(20, 'Daniel Reed', '07123456705', '1995-11-30', 29, 'Mr', '44 Elm St'),
(21, 'Sophia Patel', '07123456706', '1987-09-19', 37, 'Ms', '27 Cedar Way'),
(22, 'Marcus Lee', '07123456707', '1993-12-05', 31, 'Mr', '90 Willow Rd'),
(23, 'Hannah Green', '07123456708', '1999-02-14', 25, 'Ms', '76 Poplar Dr'),
(24, 'Jacob Wright', '07123456709', '1994-04-18', 30, 'Mr', '21 Chestnut Ln'),
(25, 'Natalie Brown', '07123456710', '1991-08-02', 33, 'Ms', '11 Fir St'),
(26, 'John Doe', '07123456701', '1985-01-01', 39, 'Mr', '12 Oak St'),
(27, 'Sarah Smith', '07123456702', '1990-03-12', 34, 'Ms', '39 Pine Rd'),
(28, 'Ali Khan', '07123456703', '1992-07-22', 32, 'Mr', '88 Maple Ave'),
(29, 'Emily Jones', '07123456704', '1988-06-10', 36, 'Ms', '5 Birch Close'),
(30, 'Daniel Reed', '07123456705', '1995-11-30', 29, 'Mr', '44 Elm St'),
(31, 'Sophia Patel', '07123456706', '1987-09-19', 37, 'Ms', '27 Cedar Way'),
(32, 'Marcus Lee', '07123456707', '1993-12-05', 31, 'Mr', '90 Willow Rd'),
(33, 'Hannah Green', '07123456708', '1999-02-14', 25, 'Ms', '76 Poplar Dr'),
(34, 'Jacob Wright', '07123456709', '1994-04-18', 30, 'Mr', '21 Chestnut Ln'),
(35, 'Natalie Brown', '07123456710', '1991-08-02', 33, 'Ms', '11 Fir St'),
(36, 'Zoe Parker', '07123456711', '1992-02-15', 33, 'Ms', '10 Willow Close'),
(37, 'Tom Hughes', '07123456712', '1988-11-03', 37, 'Mr', '3 River Bank'),
(38, 'Priya Shah', '07123456713', '1996-07-22', 29, 'Ms', '45 Cedar Grove');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staffId` int(11) UNSIGNED NOT NULL COMMENT 'identification number for staff',
  `role` enum('DBAdmin','Staff Manager','Assistant Manager','Animal Groomer','Animal Records Manager','Animal Caretaker','Foster Coordinator','Front Desk Staff FS','Kennel Assistant','Animal Inspector','Vet Assistant','Vetinarian','Report Staff') NOT NULL,
  `Id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Generalized Entity for staff members ';

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staffId`, `role`, `Id`) VALUES
(1, 'DBAdmin', 1),
(2, 'Animal Caretaker', 2),
(3, 'Vet Assistant', 3),
(4, 'Animal Groomer', 4),
(5, 'Staff Manager', 5),
(6, 'Front Desk Staff FS', 6),
(7, 'Animal Inspector', 7),
(8, 'Vetinarian', 8),
(9, 'Kennel Assistant', 9),
(10, 'Report Staff', 10),
(11, 'Animal Caretaker', 36),
(12, 'Front Desk Staff FS', 37),
(13, 'Animal Records Manager', 38);

-- --------------------------------------------------------

--
-- Table structure for table `support`
--

CREATE TABLE `support` (
  `supportId` int(10) UNSIGNED NOT NULL,
  `supportedCampaign` varchar(255) NOT NULL,
  `mediaPlatform(s)` enum('X/Twitter','Snapchat','Instagram','Facebook','Tiktok','Other') NOT NULL DEFAULT 'Other',
  `likes` int(10) UNSIGNED NOT NULL,
  `comments` int(10) UNSIGNED NOT NULL,
  `shares` int(10) UNSIGNED NOT NULL,
  `communityEvent(s)` varchar(255) NOT NULL,
  `supporterId` int(10) UNSIGNED NOT NULL,
  `campaignId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='The support provided by the supporter';

--
-- Dumping data for table `support`
--

INSERT INTO `support` (`supportId`, `supportedCampaign`, `mediaPlatform(s)`, `likes`, `comments`, `shares`, `communityEvent(s)`, `supporterId`, `campaignId`) VALUES
(1, 'Kennel Upgrade Campaign', 'Instagram', 142, 19, 8, 'Local Adoption Fair', 1, 1),
(2, 'Animal Medical Aid', 'Facebook', 311, 44, 21, 'Fundraising Marathon', 2, 2),
(3, 'Adopt & Save Lives', 'Tiktok', 1290, 76, 55, 'Community Awareness Meetup', 3, 3),
(15, 'Kittens First', 'Instagram', 220, 34, 18, 'Adoption Pop-up', 4, 4),
(16, 'Safe Paws 2019', 'Facebook', 540, 67, 33, 'Safety Workshop', 5, 5),
(17, 'Winter Rescue Ops', 'X/Twitter', 310, 42, 22, 'Winter Drive', 6, 6),
(18, 'Senior Pet Care', 'Instagram', 480, 55, 29, 'Senior Pet Meetup', 7, 7),
(19, 'Stray Dog Medical Drive', 'Facebook', 720, 88, 47, 'Medical Aid Event', 8, 8),
(20, 'Cats Come Home', 'Tiktok', 150, 19, 12, 'Cat Adoption Day', 9, 9),
(21, 'Shelter Renew', 'Instagram', 390, 48, 26, 'Shelter Open House', 10, 10),
(22, 'Future Paw Support', 'Facebook', 510, 63, 35, 'Sustainability Forum', 11, 11),
(23, 'Weekend Adoptathon', 'Tiktok', 250, 30, 14, 'Weekend Fair', 12, 12),
(24, 'Emergency Vet Fund', 'Instagram', 680, 71, 40, 'Vet Support Rally', 13, 13),
(25, 'Senior Pet Weekend', 'Facebook', 430, 50, 27, 'Senior Outreach', 14, 14);

-- --------------------------------------------------------

--
-- Table structure for table `supporter`
--

CREATE TABLE `supporter` (
  `supporterId` int(10) UNSIGNED NOT NULL,
  `contributorId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Support provided outside of standardized donations';

--
-- Dumping data for table `supporter`
--

INSERT INTO `supporter` (`supporterId`, `contributorId`) VALUES
(4, 1),
(14, 1),
(15, 1),
(25, 1),
(5, 2),
(16, 2),
(6, 3),
(17, 3),
(7, 4),
(18, 4),
(8, 5),
(19, 5),
(1, 6),
(9, 6),
(20, 6),
(2, 7),
(10, 7),
(21, 7),
(3, 8),
(11, 8),
(22, 8),
(12, 9),
(23, 9),
(13, 10),
(24, 10);

-- --------------------------------------------------------

--
-- Table structure for table `vaccination`
--

CREATE TABLE `vaccination` (
  `vaccinationId` int(10) UNSIGNED NOT NULL,
  `vaccinationType` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `vaccineDate` datetime NOT NULL,
  `animalId` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='The vaccination that the animal has recently undergone';

--
-- Dumping data for table `vaccination`
--

INSERT INTO `vaccination` (`vaccinationId`, `vaccinationType`, `vaccineDate`, `animalId`) VALUES
(1, 'Rabies', '2025-08-01 10:00:00', 21),
(2, 'Parvovirus', '2025-08-05 11:30:00', 22),
(3, 'Feline Distemper', '2025-08-10 09:45:00', 23);

-- --------------------------------------------------------

--
-- Table structure for table `volunteer`
--

CREATE TABLE `volunteer` (
  `volunteerId` int(10) UNSIGNED NOT NULL COMMENT 'Identification for the volunteer staff',
  `contractStart` date NOT NULL,
  `contractExpiry` date NOT NULL,
  `contributedHours` decimal(5,2) UNSIGNED DEFAULT NULL,
  `tempDepartment` enum('Campaign Fundraising','Animal Care','Rescue Team','Animal Training','Marketing and Engagement','None') NOT NULL DEFAULT 'None' COMMENT 'Which department they can temporarily be a part of',
  `staffId` int(10) UNSIGNED NOT NULL COMMENT 'foreign key from staffId'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Workers that aid the centre but without a standard salary';

--
-- Dumping data for table `volunteer`
--

INSERT INTO `volunteer` (`volunteerId`, `contractStart`, `contractExpiry`, `contributedHours`, `tempDepartment`, `staffId`) VALUES
(1, '2025-01-10', '2025-12-10', 120.50, 'Animal Care', 3),
(2, '2025-04-01', '2025-10-01', 60.00, 'Campaign Fundraising', 4),
(3, '2025-02-20', '2025-08-20', 80.25, 'Animal Training', 6),
(4, '2025-03-01', '2025-12-31', 95.75, 'Animal Care', 11),
(5, '2025-05-15', '2025-11-15', 45.00, 'Campaign Fundraising', 12),
(6, '2025-02-10', '2025-09-10', 130.25, 'Marketing and Engagement', 13);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `adopter`
--
ALTER TABLE `adopter`
  ADD PRIMARY KEY (`adopterId`),
  ADD KEY `fk_caregiver_adopter` (`caregiverId`);

--
-- Indexes for table `adoptionapplication`
--
ALTER TABLE `adoptionapplication`
  ADD PRIMARY KEY (`adoptionAppId`),
  ADD KEY `fk__adopter_adoptapp` (`adopterId`);

--
-- Indexes for table `adoptioncentre`
--
ALTER TABLE `adoptioncentre`
  ADD PRIMARY KEY (`centreId`),
  ADD KEY `fk_staff_adoptioncentre` (`staffId`),
  ADD KEY `fk_caregiver_adoptioncentre` (`caregiverId`),
  ADD KEY `fk_animal_adoptioncentre` (`animalId`);

--
-- Indexes for table `animal`
--
ALTER TABLE `animal`
  ADD PRIMARY KEY (`animalId`),
  ADD KEY `fk_caregiver_animal` (`caregiverId`),
  ADD KEY `fk_animal_centre` (`centreId`);

--
-- Indexes for table `animalprocess`
--
ALTER TABLE `animalprocess`
  ADD PRIMARY KEY (`processId`),
  ADD KEY `fk_animal_animalprocess` (`animalId`);

--
-- Indexes for table `campaign`
--
ALTER TABLE `campaign`
  ADD PRIMARY KEY (`campaignId`),
  ADD KEY `fk_contributor_campaign` (`contributorId`),
  ADD KEY `fk_staff_campaign` (`staffId`);

--
-- Indexes for table `caregiver`
--
ALTER TABLE `caregiver`
  ADD PRIMARY KEY (`caregiverId`),
  ADD KEY `fk_animal_caregiver` (`animalId`),
  ADD KEY `fk_person_caregiver` (`Id`);

--
-- Indexes for table `contributor`
--
ALTER TABLE `contributor`
  ADD PRIMARY KEY (`contributorId`),
  ADD KEY `fk_person_contributor` (`Id`);

--
-- Indexes for table `donation`
--
ALTER TABLE `donation`
  ADD PRIMARY KEY (`donationId`),
  ADD KEY `fk_donator_donation` (`donatorId`);

--
-- Indexes for table `donor`
--
ALTER TABLE `donor`
  ADD PRIMARY KEY (`donatorId`),
  ADD KEY `fk_contributor_donor` (`contributorId`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employeeId`),
  ADD KEY `fk_staff_employee` (`staffId`);

--
-- Indexes for table `fosterer`
--
ALTER TABLE `fosterer`
  ADD PRIMARY KEY (`fostererId`),
  ADD KEY `fk_caregiver_fosterer` (`caregiverId`);

--
-- Indexes for table `fosteringapplication`
--
ALTER TABLE `fosteringapplication`
  ADD PRIMARY KEY (`fosterAppId`),
  ADD KEY `fk_fosterer_fosteringapp` (`fostererId`);

--
-- Indexes for table `medicalhistory`
--
ALTER TABLE `medicalhistory`
  ADD PRIMARY KEY (`medicalId`),
  ADD KEY `fk_animal_medicalhistory` (`animalId`);

--
-- Indexes for table `person`
--
ALTER TABLE `person`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staffId`),
  ADD KEY `fk_person_staff` (`Id`);

--
-- Indexes for table `support`
--
ALTER TABLE `support`
  ADD PRIMARY KEY (`supportId`),
  ADD KEY `fk_supporter_support` (`supporterId`),
  ADD KEY `fk_campaign_support` (`campaignId`);

--
-- Indexes for table `supporter`
--
ALTER TABLE `supporter`
  ADD PRIMARY KEY (`supporterId`),
  ADD KEY `fk_contributor_supporter` (`contributorId`);

--
-- Indexes for table `vaccination`
--
ALTER TABLE `vaccination`
  ADD PRIMARY KEY (`vaccinationId`),
  ADD KEY `fk_animal_vaccination` (`animalId`);

--
-- Indexes for table `volunteer`
--
ALTER TABLE `volunteer`
  ADD PRIMARY KEY (`volunteerId`),
  ADD KEY `fk_staff_volunteer` (`staffId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `adopter`
--
ALTER TABLE `adopter`
  MODIFY `adopterId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `adoptionapplication`
--
ALTER TABLE `adoptionapplication`
  MODIFY `adoptionAppId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `adoptioncentre`
--
ALTER TABLE `adoptioncentre`
  MODIFY `centreId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `animal`
--
ALTER TABLE `animal`
  MODIFY `animalId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `animalprocess`
--
ALTER TABLE `animalprocess`
  MODIFY `processId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `campaign`
--
ALTER TABLE `campaign`
  MODIFY `campaignId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `caregiver`
--
ALTER TABLE `caregiver`
  MODIFY `caregiverId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `contributor`
--
ALTER TABLE `contributor`
  MODIFY `contributorId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `donation`
--
ALTER TABLE `donation`
  MODIFY `donationId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `donor`
--
ALTER TABLE `donor`
  MODIFY `donatorId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `employeeId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'The identification for a long term contracted employee', AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fosterer`
--
ALTER TABLE `fosterer`
  MODIFY `fostererId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fosteringapplication`
--
ALTER TABLE `fosteringapplication`
  MODIFY `fosterAppId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `medicalhistory`
--
ALTER TABLE `medicalhistory`
  MODIFY `medicalId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `person`
--
ALTER TABLE `person`
  MODIFY `Id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Generalized Id of the person entities', AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staffId` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'identification number for staff', AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `support`
--
ALTER TABLE `support`
  MODIFY `supportId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `supporter`
--
ALTER TABLE `supporter`
  MODIFY `supporterId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `vaccination`
--
ALTER TABLE `vaccination`
  MODIFY `vaccinationId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `volunteer`
--
ALTER TABLE `volunteer`
  MODIFY `volunteerId` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Identification for the volunteer staff', AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `adoptioncentre`
--
ALTER TABLE `adoptioncentre`
  ADD CONSTRAINT `fk_animal_adoptioncentre` FOREIGN KEY (`animalId`) REFERENCES `animal` (`animalId`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_caregiver_adoptioncentre` FOREIGN KEY (`caregiverId`) REFERENCES `caregiver` (`caregiverId`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_staff_adoptioncentre` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `animal`
--
ALTER TABLE `animal`
  ADD CONSTRAINT `fk_animal_centre` FOREIGN KEY (`centreId`) REFERENCES `adoptioncentre` (`centreId`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_caregiver_animal` FOREIGN KEY (`caregiverId`) REFERENCES `caregiver` (`caregiverId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `animalprocess`
--
ALTER TABLE `animalprocess`
  ADD CONSTRAINT `fk_animal_animalprocess` FOREIGN KEY (`animalId`) REFERENCES `animal` (`animalId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `campaign`
--
ALTER TABLE `campaign`
  ADD CONSTRAINT `campaign_ibfk_1` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_contributor_campaign` FOREIGN KEY (`contributorId`) REFERENCES `contributor` (`contributorId`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_staff_campaign` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `caregiver`
--
ALTER TABLE `caregiver`
  ADD CONSTRAINT `fk_animal_caregiver` FOREIGN KEY (`animalId`) REFERENCES `animal` (`animalId`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_person_caregiver` FOREIGN KEY (`Id`) REFERENCES `person` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contributor`
--
ALTER TABLE `contributor`
  ADD CONSTRAINT `fk_person_contributor` FOREIGN KEY (`Id`) REFERENCES `person` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `donation`
--
ALTER TABLE `donation`
  ADD CONSTRAINT `fk_donator_donation` FOREIGN KEY (`donatorId`) REFERENCES `donor` (`donatorId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `donor`
--
ALTER TABLE `donor`
  ADD CONSTRAINT `fk_contributor_donor` FOREIGN KEY (`contributorId`) REFERENCES `contributor` (`contributorId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_staff_employee` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fosterer`
--
ALTER TABLE `fosterer`
  ADD CONSTRAINT `fk_caregiver_fosterer` FOREIGN KEY (`caregiverId`) REFERENCES `caregiver` (`caregiverId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fosteringapplication`
--
ALTER TABLE `fosteringapplication`
  ADD CONSTRAINT `fk_fosterer_fosteringapp` FOREIGN KEY (`fostererId`) REFERENCES `fosterer` (`fostererId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `medicalhistory`
--
ALTER TABLE `medicalhistory`
  ADD CONSTRAINT `fk_animal_medicalhistory` FOREIGN KEY (`animalId`) REFERENCES `animal` (`animalId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `fk_person_staff` FOREIGN KEY (`Id`) REFERENCES `person` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `support`
--
ALTER TABLE `support`
  ADD CONSTRAINT `fk_supporter_support` FOREIGN KEY (`supporterId`) REFERENCES `supporter` (`supporterId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `supporter`
--
ALTER TABLE `supporter`
  ADD CONSTRAINT `fk_contributor_supporter` FOREIGN KEY (`contributorId`) REFERENCES `contributor` (`contributorId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vaccination`
--
ALTER TABLE `vaccination`
  ADD CONSTRAINT `fk_animal_vaccination` FOREIGN KEY (`animalId`) REFERENCES `animal` (`animalId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `volunteer`
--
ALTER TABLE `volunteer`
  ADD CONSTRAINT `fk_staff_volunteer` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `volunteer_ibfk_1` FOREIGN KEY (`staffId`) REFERENCES `staff` (`staffId`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
