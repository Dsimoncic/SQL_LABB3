-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 17, 2025 at 02:01 PM
-- Server version: 10.4.31-MariaDB-1:10.4.31+maria~ubu1804
-- PHP Version: 7.2.24-0ubuntu0.18.04.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `davisimo100_LABB3`
--

-- --------------------------------------------------------

--
-- Table structure for table `game`
--

CREATE TABLE `game` (
  `GAMEID` int(2) NOT NULL,
  `Releasedate` varchar(10) DEFAULT NULL,
  `Title` varchar(28) NOT NULL,
  `Genre` varchar(21) NOT NULL,
  `Developer` varchar(19) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `game`
--

INSERT INTO `game` (`GAMEID`, `Releasedate`, `Title`, `Genre`, `Developer`) VALUES
(1, '19/05/2015', 'The Witcher 3: Wild Hunt', 'RPG+Adventure', 'CD Projekt Red'),
(2, '25/02/2022', 'Elden Ring', 'RPG+Action', 'FromSoftware'),
(3, '28/12/2021', 'Cyberpunk 2077', 'RPG+Sci-Fi', 'CD Projekt Red'),
(4, '18/11/2011', 'Minecraft', 'Sandbox+Survival', 'Mojang Studios'),
(5, '25/10/2019', 'Call of Duty: Modern Warfare', 'Shooter+Action', 'Infinity Ward'),
(6, '26/02/2016', 'Stardew Valley', 'Simulation+RPG', 'ConcernedApe'),
(7, '25/07/2017', 'Fortnite', 'Battle Royale+Shooter', 'Epic Games'),
(8, '05/11/2019', 'Red Dead Redemption 2', 'Action+Adventure', 'Rockstar Games'),
(9, '28/02/2017', 'Horizon Zero Dawn', 'RPG+Action', 'Guerrilla Games'),
(10, '22/03/2005', 'God of War', 'Action+Mythology', 'Santa Monica Studio');

-- --------------------------------------------------------

--
-- Table structure for table `genre`
--

CREATE TABLE `genre` (
  `GenreID` varchar(21) NOT NULL,
  `Subgenre1` varchar(13) DEFAULT NULL,
  `Subgenre2` varchar(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `genre`
--

INSERT INTO `genre` (`GenreID`, `Subgenre1`, `Subgenre2`) VALUES
('Action+Adventure', 'Action', 'Adventure'),
('Action+Mythology', 'Action', 'Mythology'),
('Battle Royale+Shooter', 'Battle Royale', 'Shooter'),
('RPG+Action', 'RPG', 'Action'),
('RPG+Adventure', 'RPG', 'Adventure'),
('RPG+Sci-Fi', 'RPG', 'Sci-Fi'),
('Sandbox+Survival', 'Sandbox', 'Survival'),
('Shooter+Action', 'Shooter', 'Action'),
('Simulation+RPG', 'Simulation', 'RPG');

-- --------------------------------------------------------

--
-- Table structure for table `item`
--

CREATE TABLE `item` (
  `ITEMID` int(3) NOT NULL,
  `Itemname` varchar(17) NOT NULL,
  `Itemdescription` varchar(57) DEFAULT NULL,
  `Gameid` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `item`
--

INSERT INTO `item` (`ITEMID`, `Itemname`, `Itemdescription`, `Gameid`) VALUES
(125, 'Potion of Swallow', 'A healing potion that restores vitality.', 1),
(127, 'Ancient Seed', 'A rare seed with mysterious origins.', 6),
(130, 'Grenade', 'An explosive device for area damage.', 5),
(132, 'Assault Rifle', 'A versatile weapon used in various combat scenarios.', 5),
(155, 'Spartan Shield', 'Provides defense against attacks.', 10),
(189, 'Shield', 'Defensive equipment that blocks incoming attacks.', 4),
(195, 'Sniper Rifle', 'A long-range weapon for precise shooting.', 5),
(196, 'Lasso', 'A tool used for capturing animals and foes.', 8),
(199, 'Horse Saddle', 'Provides comfort and control when riding.', 8),
(204, 'Hacking Device', 'A device used for infiltrating secure systems.', 3),
(214, 'Crossbow', 'A ranged weapon ideal for hunting and combat.', 1),
(242, 'Crimson Flask', 'A flask that restores health points.', 2),
(294, 'Revolver', 'A classic handgun with deadly precision.', 8),
(303, 'Medkit', 'A first-aid kit that restores health.', 7),
(323, 'Body Armor', 'Protective gear that reduces physical damage.', 5),
(328, 'Golden Seed', 'A rare seed that enhances flask potency.', 2),
(338, 'Hoe', 'A farming tool used to till soil.', 6),
(350, 'Magic Staff', 'A staff infused with magical powers.', 2),
(381, 'Greatsword', 'A massive blade wielded by skilled warriors.', 2),
(462, 'Sling', 'Launches explosive projectiles.', 9),
(520, 'Focus Device', 'A scanning tool that reveals enemy weaknesses.', 9),
(532, 'Enchanted Book', 'A magical tome that can upgrade equipment.', 4),
(533, 'Trap', 'Used to immobilize enemies.', 9),
(541, 'Bow and Arrow', 'A versatile ranged weapon for hunting machines.', 9),
(578, 'Healing Potion', 'Restores health points instantly.', 9),
(617, 'Watering Can', 'A can used to water crops.', 6),
(658, 'Diamond Sword', 'A powerful sword made from precious diamonds.', 4),
(674, 'Assault Rifle', 'A versatile weapon used in various combat scenarios.', 7),
(704, 'Golden Apple', 'An enchanted fruit that grants powerful effects.', 4),
(716, 'Fishing Rod', 'A tool used for catching fish.', 6),
(754, 'Silver Sword', 'A blade designed to slay mythical creatures.', 1),
(765, 'Rocket Launcher', 'A heavy weapon that fires explosive rockets.', 7),
(774, 'Health Tonic', 'Restores health during combat.', 8),
(789, 'Rage Stone', 'Grants temporary invincibility and strength.', 10),
(792, 'Body Armor', 'Protective gear that reduces physical damage.', 3),
(833, 'Shield Potion', 'A potion that grants temporary shield protection.', 7),
(846, 'Blades of Chaos', 'Dual blades that burn with fiery wrath.', 10),
(854, 'Smart Pistol', 'A high-tech pistol with auto-targeting capabilities.', 3),
(858, 'Nano Wire', 'A high-tech wire used for combat and hacking.', 3),
(859, 'Griffin Armor', 'Armor crafted from griffin hide offering high protection.', 1),
(984, 'Leviathan Axe', 'A powerful axe imbued with frost magic.', 10);

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `PLAYERID` int(2) NOT NULL,
  `Username` varchar(15) NOT NULL,
  `Level` int(2) DEFAULT NULL,
  `Joindate` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`PLAYERID`, `Username`, `Level`, `Joindate`) VALUES
(1, 'ShadowHunter', 73, '18/05/2021'),
(2, 'DragonSlayer', 12, '27/02/2021'),
(3, 'CyberNinja', 76, '01/09/2021'),
(4, 'PixelFarmer', 39, '30/08/2021'),
(5, 'WarriorPrincess', 33, '30/09/2022'),
(6, 'StealthSniper', 11, '11/08/2022'),
(7, 'TechSavvyGamer', 20, '28/11/2021'),
(8, 'EliteGamer92', 48, '21/08/2021'),
(9, 'EpicWarrior89', 79, '20/04/2022'),
(10, 'DarkAssassin', 5, '09/08/2022');

-- --------------------------------------------------------

--
-- Table structure for table `playerinventory`
--

CREATE TABLE `playerinventory` (
  `PLAYERID` int(2) NOT NULL,
  `ITEMID` int(3) NOT NULL,
  `Itemname` varchar(17) NOT NULL,
  `Qty` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `playerinventory`
--

INSERT INTO `playerinventory` (`PLAYERID`, `ITEMID`, `Itemname`, `Qty`) VALUES
(1, 617, 'Watering Can', 1),
(1, 658, 'Diamond Sword', 3),
(1, 859, 'Griffin Armor', 2),
(2, 125, 'Potion of Swallow', 5),
(2, 195, 'Sniper Rifle', 3),
(2, 242, 'Crimson Flask', 3),
(2, 765, 'Rocket Launcher', 4),
(3, 189, 'Shield', 2),
(3, 541, 'Bow and Arrow', 2),
(3, 674, 'Assault Rifle', 4),
(3, 704, 'Golden Apple', 5),
(4, 125, 'Potion of Swallow', 3),
(4, 204, 'Hacking Device', 3),
(4, 323, 'Body Armor', 4),
(4, 858, 'Nano Wire', 4),
(5, 294, 'Revolver', 2),
(5, 328, 'Golden Seed', 1),
(5, 338, 'Hoe', 4),
(5, 462, 'Sling', 1),
(6, 130, 'Grenade', 5),
(6, 381, 'Greatsword', 1),
(6, 754, 'Silver Sword', 2),
(6, 833, 'Shield Potion', 4),
(7, 214, 'Crossbow', 4),
(7, 303, 'Medkit', 1),
(7, 323, 'Body Armor', 3),
(8, 350, 'Magic Staff', 1),
(8, 704, 'Golden Apple', 3),
(8, 716, 'Fishing Rod', 1),
(8, 859, 'Griffin Armor', 3),
(9, 130, 'Grenade', 2),
(9, 214, 'Crossbow', 1),
(9, 532, 'Enchanted Book', 3),
(9, 674, 'Assault Rifle', 5),
(9, 854, 'Smart Pistol', 2),
(10, 127, 'Ancient Seed', 2),
(10, 328, 'Golden Seed', 3),
(10, 774, 'Health Tonic', 1);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `TRANSACTIONID` int(4) NOT NULL,
  `Transactiondate` varchar(10) NOT NULL,
  `Qty` int(2) NOT NULL,
  `ItemID` int(3) NOT NULL,
  `PlayerreceivedID` int(2) NOT NULL,
  `PlayersendID` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`TRANSACTIONID`, `Transactiondate`, `Qty`, `ItemID`, `PlayerreceivedID`, `PlayersendID`) VALUES
(1027, '20/01/2024', 2, 214, 3, 9),
(1056, '11/05/2024', 3, 125, 1, 9),
(1103, '11/07/2024', 2, 242, 2, 10),
(1132, '11/05/2024', 3, 617, 4, 9),
(1133, '03/01/2024', 1, 541, 6, 10),
(1234, '05/12/2021', 1, 204, 9, 2),
(1360, '06/03/2023', 3, 704, 4, 6),
(1397, '11/05/2024', 3, 338, 5, 3),
(1466, '11/07/2024', 2, 858, 10, 1),
(1467, '06/03/2023', 3, 195, 3, 4),
(1489, '16/04/2023', 4, 381, 4, 5),
(1517, '15/03/2024', 4, 716, 10, 2),
(1606, '06/03/2023', 3, 381, 10, 4),
(1785, '15/03/2024', 4, 323, 1, 9),
(1812, '03/01/2024', 1, 541, 7, 5),
(1991, '11/07/2024', 2, 323, 3, 7),
(2055, '16/04/2023', 4, 859, 6, 4),
(2136, '16/04/2023', 4, 214, 2, 9),
(2262, '18/01/2024', 3, 130, 5, 1),
(2454, '28/03/2023', 3, 833, 9, 1),
(2771, '20/01/2024', 2, 125, 5, 8),
(2833, '06/03/2023', 3, 125, 4, 3),
(2917, '16/04/2023', 4, 189, 8, 7),
(3273, '15/03/2024', 4, 765, 6, 1),
(3302, '11/05/2024', 3, 704, 10, 1),
(3412, '15/03/2024', 4, 303, 4, 6),
(3642, '03/01/2024', 1, 242, 7, 8),
(3719, '16/04/2023', 4, 294, 10, 9),
(3774, '11/07/2024', 2, 859, 1, 9),
(3775, '16/04/2023', 4, 328, 10, 7),
(3806, '18/01/2024', 3, 189, 2, 3),
(3827, '04/04/2024', 4, 541, 5, 9),
(3917, '11/05/2024', 3, 338, 10, 4),
(4024, '28/03/2023', 3, 765, 9, 10),
(4049, '15/03/2024', 4, 214, 9, 3),
(4111, '11/07/2024', 2, 130, 4, 6),
(4300, '15/03/2024', 4, 792, 1, 8),
(4306, '11/07/2024', 2, 303, 4, 10),
(4330, '06/03/2023', 3, 854, 3, 2),
(4349, '28/03/2023', 3, 381, 5, 2),
(4483, '03/01/2024', 1, 792, 10, 8),
(4692, '15/03/2024', 4, 189, 1, 6),
(4698, '28/03/2023', 3, 214, 2, 3),
(4792, '18/01/2024', 3, 132, 5, 1),
(5058, '18/01/2024', 3, 125, 7, 9),
(5093, '20/01/2024', 2, 214, 1, 8),
(5137, '06/03/2023', 3, 532, 5, 8),
(5155, '03/01/2024', 1, 381, 6, 5),
(5175, '15/03/2024', 4, 214, 3, 6),
(5303, '11/05/2024', 3, 704, 10, 2),
(5409, '03/01/2024', 1, 658, 3, 9),
(5421, '16/04/2023', 4, 242, 6, 9),
(5718, '09/02/2024', 1, 858, 5, 4),
(5883, '16/04/2023', 4, 132, 5, 2),
(5922, '03/01/2024', 1, 792, 7, 8),
(6202, '06/03/2023', 3, 765, 5, 8),
(6369, '18/01/2024', 3, 294, 8, 1),
(6394, '16/04/2023', 4, 859, 3, 2),
(6522, '11/07/2024', 2, 674, 3, 7),
(6584, '03/01/2024', 1, 125, 4, 1),
(6645, '09/02/2024', 1, 833, 1, 7),
(6652, '11/05/2024', 3, 704, 2, 9),
(6733, '06/03/2023', 3, 242, 5, 5),
(6837, '11/07/2024', 2, 294, 5, 9),
(6933, '20/01/2024', 2, 130, 9, 1),
(7001, '06/03/2023', 3, 323, 6, 5),
(7060, '15/03/2024', 4, 462, 4, 7),
(7083, '11/07/2024', 2, 674, 4, 3),
(7120, '09/02/2024', 1, 130, 5, 1),
(7181, '03/01/2024', 1, 462, 9, 5),
(7221, '18/01/2024', 3, 617, 8, 1),
(7235, '11/07/2024', 2, 189, 3, 1),
(7305, '11/05/2024', 3, 195, 1, 9),
(7401, '18/01/2024', 3, 350, 4, 3),
(7561, '15/03/2024', 4, 704, 1, 2),
(7637, '11/05/2024', 3, 214, 2, 6),
(7651, '16/04/2023', 4, 716, 10, 1),
(7671, '06/03/2023', 3, 195, 3, 8),
(8089, '09/02/2024', 1, 774, 1, 7),
(8565, '06/03/2023', 3, 532, 9, 8),
(8607, '28/03/2023', 3, 859, 3, 9),
(8884, '15/03/2024', 4, 774, 1, 4),
(9147, '06/03/2023', 3, 125, 7, 4),
(9149, '03/01/2024', 1, 242, 6, 3),
(9197, '15/03/2024', 4, 381, 1, 3),
(9261, '03/01/2024', 1, 754, 7, 6),
(9436, '09/02/2024', 1, 130, 4, 1),
(9536, '28/03/2023', 3, 658, 9, 6),
(9668, '16/04/2023', 4, 195, 1, 9),
(9707, '11/07/2024', 2, 381, 8, 9),
(9763, '28/03/2023', 3, 125, 6, 1),
(9854, '15/03/2024', 4, 127, 6, 8),
(9894, '09/02/2024', 1, 774, 4, 6);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `game`
--
ALTER TABLE `game`
  ADD PRIMARY KEY (`GAMEID`),
  ADD KEY `GenreID` (`Genre`);

--
-- Indexes for table `genre`
--
ALTER TABLE `genre`
  ADD PRIMARY KEY (`GenreID`);

--
-- Indexes for table `item`
--
ALTER TABLE `item`
  ADD PRIMARY KEY (`ITEMID`),
  ADD KEY `Gameid+` (`Gameid`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`PLAYERID`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- Indexes for table `playerinventory`
--
ALTER TABLE `playerinventory`
  ADD PRIMARY KEY (`PLAYERID`,`ITEMID`),
  ADD KEY `Item+` (`ITEMID`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`TRANSACTIONID`),
  ADD KEY `ItemID+` (`ItemID`),
  ADD KEY `Received+` (`PlayerreceivedID`),
  ADD KEY `Send+` (`PlayersendID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `game`
--
ALTER TABLE `game`
  ADD CONSTRAINT `GenreID` FOREIGN KEY (`Genre`) REFERENCES `genre` (`GenreID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `item`
--
ALTER TABLE `item`
  ADD CONSTRAINT `Gameid+` FOREIGN KEY (`Gameid`) REFERENCES `game` (`GAMEID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `playerinventory`
--
ALTER TABLE `playerinventory`
  ADD CONSTRAINT `Item+` FOREIGN KEY (`ITEMID`) REFERENCES `item` (`ITEMID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Player+` FOREIGN KEY (`PLAYERID`) REFERENCES `player` (`PLAYERID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `ItemID+` FOREIGN KEY (`ItemID`) REFERENCES `item` (`ITEMID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Received+` FOREIGN KEY (`PlayerreceivedID`) REFERENCES `player` (`PLAYERID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Send+` FOREIGN KEY (`PlayersendID`) REFERENCES `player` (`PLAYERID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
