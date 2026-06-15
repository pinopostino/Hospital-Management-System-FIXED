-- Operational/administrative hospital database
CREATE DATABASE IF NOT EXISTS `db_hms_ops` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `db_hms_ops`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `appointmenttb` (
  `pid` int(11) NOT NULL,
  `ID` int(11) NOT NULL,
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `contact` varchar(10) NOT NULL,
  `doctor` varchar(30) NOT NULL,
  `docFees` int(5) NOT NULL,
  `appdate` date NOT NULL,
  `apptime` time NOT NULL,
  `userStatus` int(5) NOT NULL,
  `doctorStatus` int(5) NOT NULL,
  `payment` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `appointmenttb` (`pid`, `ID`, `fname`, `lname`, `gender`, `email`, `contact`, `doctor`, `docFees`, `appdate`, `apptime`, `userStatus`, `doctorStatus`) VALUES
(4, 1, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Ganesh', 550, '2020-02-14', '10:00:00', 1, 0),
(4, 2, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Dinesh', 700, '2020-02-28', '10:00:00', 0, 1),
(4, 3, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Amit', 1000, '2020-02-19', '03:00:00', 0, 1),
(11, 4, 'Shraddha', 'Kapoor', 'Female', 'shraddha@gmail.com', '9768946252', 'ashok', 500, '2020-02-29', '20:00:00', 1, 1),
(4, 5, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Dinesh', 700, '2020-02-28', '12:00:00', 1, 1),
(4, 6, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Ganesh', 550, '2020-02-26', '15:00:00', 0, 1),
(2, 8, 'Alia', 'Bhatt', 'Female', 'alia@gmail.com', '8976897689', 'Ganesh', 550, '2020-03-21', '10:00:00', 1, 1),
(5, 9, 'Gautam', 'Shankararam', 'Male', 'gautam@gmail.com', '9070897653', 'Ganesh', 550, '2020-03-19', '20:00:00', 1, 0),
(4, 10, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Ganesh', 550, '0000-00-00', '14:00:00', 1, 0),
(4, 11, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Dinesh', 700, '2020-03-27', '15:00:00', 1, 1),
(9, 12, 'William', 'Blake', 'Male', 'william@gmail.com', '8683619153', 'Kumar', 800, '2020-03-26', '12:00:00', 1, 1),
(9, 13, 'William', 'Blake', 'Male', 'william@gmail.com', '8683619153', 'Tiwary', 450, '2020-03-26', '14:00:00', 1, 1);

CREATE TABLE `doctb` (
  `username` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL DEFAULT '',
  `spec` varchar(50) NOT NULL DEFAULT '',
  `docFees` int(10) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `doctb` (`username`, `email`, `spec`, `docFees`) VALUES
('ashok', 'ashok@gmail.com', 'General', 500),
('arun', 'arun@gmail.com', 'Cardiologist', 600),
('Dinesh', 'dinesh@gmail.com', 'General', 700),
('Ganesh', 'ganesh@gmail.com', 'Pediatrician', 550),
('Kumar', 'kumar@gmail.com', 'Pediatrician', 800),
('Amit', 'amit@gmail.com', 'Cardiologist', 1000),
('Abbis', 'abbis@gmail.com', 'Neurologist', 1500),
('Tiwary', 'tiwary@gmail.com', 'Pediatrician', 450);

CREATE TABLE `patreg` (
  `pid` int(11) NOT NULL,
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `contact` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `patreg` (`pid`, `fname`, `lname`, `gender`, `email`, `contact`) VALUES
(1, 'Ram', 'Kumar', 'Male', 'ram@gmail.com', '9876543210'),
(2, 'Alia', 'Bhatt', 'Female', 'alia@gmail.com', '8976897689'),
(3, 'Shahrukh', 'khan', 'Male', 'shahrukh@gmail.com', '8976898463'),
(4, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464'),
(5, 'Gautam', 'Shankararam', 'Male', 'gautam@gmail.com', '9070897653'),
(6, 'Sushant', 'Singh', 'Male', 'sushant@gmail.com', '9059986865'),
(7, 'Nancy', 'Deborah', 'Female', 'nancy@gmail.com', '9128972454'),
(8, 'Kenny', 'Sebastian', 'Male', 'kenny@gmail.com', '9809879868'),
(9, 'William', 'Blake', 'Male', 'william@gmail.com', '8683619153'),
(10, 'Peter', 'Norvig', 'Male', 'peter@gmail.com', '9609362815'),
(11, 'Shraddha', 'Kapoor', 'Female', 'shraddha@gmail.com', '9768946252');

ALTER TABLE `appointmenttb`
  ADD PRIMARY KEY (`ID`);

ALTER TABLE `patreg`
  ADD PRIMARY KEY (`pid`);

ALTER TABLE `appointmenttb`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

ALTER TABLE `patreg`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

COMMIT;
