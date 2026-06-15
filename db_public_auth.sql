-- Public perimeter/authentication database
CREATE DATABASE IF NOT EXISTS `db_public_auth` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `db_public_auth`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `contact` (
  `name` varchar(30) NOT NULL,
  `email` text NOT NULL,
  `contact` varchar(10) NOT NULL,
  `message` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `contact` (`name`, `email`, `contact`, `message`) VALUES
('Anu', 'anu@gmail.com', '7896677554', 'Hey Admin'),
(' Viki', 'viki@gmail.com', '9899778865', 'Good Job, Pal'),
('Ananya', 'ananya@gmail.com', '9997888879', 'How can I reach you?'),
('Aakash', 'aakash@gmail.com', '8788979967', 'Love your site'),
('Mani', 'mani@gmail.com', '8977768978', 'Want some coffee?'),
('Karthick', 'karthi@gmail.com', '9898989898', 'Good service'),
('Abbis', 'abbis@gmail.com', '8979776868', 'Love your service'),
('Asiq', 'asiq@gmail.com', '9087897564', 'Love your service. Thank you!'),
('Jane', 'jane@gmail.com', '7869869757', 'I love your service!');

CREATE TABLE `users_auth` (
  `auth_id` int(11) NOT NULL,
  `id_utente` varchar(50) NOT NULL,
  `ruolo` enum('admin','doctor','patient') NOT NULL,
  `email` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `users_auth` (`auth_id`, `id_utente`, `ruolo`, `email`, `password_hash`) VALUES
(1, 'admin', 'admin', 'admin@local', 'admin123'),
(2, 'ashok', 'doctor', 'ashok@gmail.com', 'ashok123'),
(3, 'arun', 'doctor', 'arun@gmail.com', 'arun123'),
(4, 'Dinesh', 'doctor', 'dinesh@gmail.com', 'dinesh123'),
(5, 'Ganesh', 'doctor', 'ganesh@gmail.com', 'ganesh123'),
(6, 'Kumar', 'doctor', 'kumar@gmail.com', 'kumar123'),
(7, 'Amit', 'doctor', 'amit@gmail.com', 'amit123'),
(8, 'Abbis', 'doctor', 'abbis@gmail.com', 'abbis123'),
(9, 'Tiwary', 'doctor', 'tiwary@gmail.com', 'tiwary123'),
(10, '1', 'patient', 'ram@gmail.com', 'ram123'),
(11, '2', 'patient', 'alia@gmail.com', 'alia123'),
(12, '3', 'patient', 'shahrukh@gmail.com', 'shahrukh123'),
(13, '4', 'patient', 'kishansmart0@gmail.com', 'kishan123'),
(14, '5', 'patient', 'gautam@gmail.com', 'gautam123'),
(15, '6', 'patient', 'sushant@gmail.com', 'sushant123'),
(16, '7', 'patient', 'nancy@gmail.com', 'nancy123'),
(17, '8', 'patient', 'kenny@gmail.com', 'kenny123'),
(18, '9', 'patient', 'william@gmail.com', 'william123'),
(19, '10', 'patient', 'peter@gmail.com', 'peter123'),
(20, '11', 'patient', 'shraddha@gmail.com', 'shraddha123');

ALTER TABLE `users_auth`
  ADD PRIMARY KEY (`auth_id`),
  ADD UNIQUE KEY `idx_users_auth_role_user` (`ruolo`,`id_utente`),
  ADD KEY `idx_users_auth_email` (`email`);

ALTER TABLE `users_auth`
  MODIFY `auth_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

COMMIT;
