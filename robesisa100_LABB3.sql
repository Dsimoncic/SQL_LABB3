-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Värd: localhost:3306
-- Tid vid skapande: 20 okt 2025 kl 08:14
-- Serverversion: 10.6.22-MariaDB-0ubuntu0.22.04.1
-- PHP-version: 8.1.2-1ubuntu2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databas: `robesisa100_LABB3`
--

-- --------------------------------------------------------

--
-- Tabellstruktur `game`
--

CREATE TABLE `game` (
  `GAMEID` int(2) NOT NULL,
  `Title` varchar(28) NOT NULL,
  `Genre` varchar(21) NOT NULL,
  `Developer` varchar(19) NOT NULL,
  `Releasedate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumpning av Data i tabell `game`
--

INSERT INTO `game` (`GAMEID`, `Title`, `Genre`, `Developer`, `Releasedate`) VALUES
(1, 'The Witcher 3: Wild Hunt', 'RPG+Adventure', 'CD Projekt Red', '2015-05-19'),
(2, 'Elden Ring', 'RPG+Action', 'FromSoftware', '2022-02-25'),
(3, 'Cyberpunk 2077', 'RPG+Sci-Fi', 'CD Projekt Red', '2021-12-28'),
(4, 'Minecraft', 'Sandbox+Survival', 'Mojang Studios', '2011-11-18'),
(5, 'Call of Duty: Modern Warfare', 'Shooter+Action', 'Infinity Ward', '2019-10-25'),
(6, 'Stardew Valley', 'Simulation+RPG', 'ConcernedApe', '2016-02-26'),
(7, 'Fortnite', 'Battle Royale+Shooter', 'Epic Games', '2017-07-25'),
(8, 'Red Dead Redemption 2', 'Action+Adventure', 'Rockstar Games', '2019-11-05'),
(9, 'Horizon Zero Dawn', 'RPG+Action', 'Guerrilla Games', '2017-02-28'),
(10, 'God of War', 'Action+Mythology', 'Santa Monica Studio', '2005-03-22');

-- --------------------------------------------------------

--
-- Tabellstruktur `genre`
--

CREATE TABLE `genre` (
  `GenreID` varchar(21) NOT NULL,
  `Subgenre1` varchar(13) DEFAULT NULL,
  `Subgenre2` varchar(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumpning av Data i tabell `genre`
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
-- Tabellstruktur `item`
--

CREATE TABLE `item` (
  `ITEMID` int(3) NOT NULL,
  `Itemname` varchar(17) NOT NULL,
  `Itemdescription` varchar(57) DEFAULT NULL,
  `Gameid` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumpning av Data i tabell `item`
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
-- Tabellstruktur `player`
--

CREATE TABLE `player` (
  `PLAYERID` int(2) NOT NULL,
  `Username` varchar(15) NOT NULL,
  `Level` int(2) DEFAULT NULL,
  `Joindate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumpning av Data i tabell `player`
--

INSERT INTO `player` (`PLAYERID`, `Username`, `Level`, `Joindate`) VALUES
(1, 'ShadowHunter', 73, '2021-05-18'),
(2, 'DragonSlayer', 12, '2021-02-27'),
(3, 'CyberNinja', 76, '2021-09-01'),
(4, 'PixelFarmer', 39, '2021-08-30'),
(5, 'WarriorPrincess', 33, '2022-09-30'),
(6, 'StealthSniper', 11, '2022-08-11'),
(7, 'TechSavvyGamer', 20, '2021-11-28'),
(8, 'EliteGamer92', 48, '2021-08-21'),
(9, 'EpicWarrior89', 79, '2022-04-20'),
(10, 'DarkAssassin', 5, '2022-08-09');

-- --------------------------------------------------------

--
-- Tabellstruktur `playerinventory`
--

CREATE TABLE `playerinventory` (
  `PLAYERID` int(2) NOT NULL,
  `ITEMID` int(3) NOT NULL,
  `Itemname` varchar(17) NOT NULL,
  `Qty` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumpning av Data i tabell `playerinventory`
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
-- Tabellstruktur `transactions`
--

CREATE TABLE `transactions` (
  `TRANSACTIONID` int(4) NOT NULL,
  `Qty` int(2) NOT NULL,
  `ItemID` int(3) NOT NULL,
  `PlayerreceivedID` int(2) NOT NULL,
  `PlayersendID` int(2) NOT NULL,
  `Transactiondate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumpning av Data i tabell `transactions`
--

INSERT INTO `transactions` (`TRANSACTIONID`, `Qty`, `ItemID`, `PlayerreceivedID`, `PlayersendID`, `Transactiondate`) VALUES
(1027, 2, 214, 3, 9, '2024-01-20'),
(1056, 3, 125, 1, 9, '2024-05-11'),
(1103, 2, 242, 2, 10, '2024-07-11'),
(1132, 3, 617, 4, 9, '2024-05-11'),
(1133, 1, 541, 6, 10, '2024-01-03'),
(1234, 1, 204, 9, 2, '2021-12-05'),
(1360, 3, 704, 4, 6, '2023-03-06'),
(1397, 3, 338, 5, 3, '2024-05-11'),
(1466, 2, 858, 10, 1, '2024-07-11'),
(1467, 3, 195, 3, 4, '2023-03-06'),
(1489, 4, 381, 4, 5, '2023-04-16'),
(1517, 4, 716, 10, 2, '2024-03-15'),
(1606, 3, 381, 10, 4, '2023-03-06'),
(1785, 4, 323, 1, 9, '2024-03-15'),
(1812, 1, 541, 7, 5, '2024-01-03'),
(1991, 2, 323, 3, 7, '2024-07-11'),
(2055, 4, 859, 6, 4, '2023-04-16'),
(2136, 4, 214, 2, 9, '2023-04-16'),
(2262, 3, 130, 5, 1, '2024-01-18'),
(2454, 3, 833, 9, 1, '2023-03-28'),
(2771, 2, 125, 5, 8, '2024-01-20'),
(2833, 3, 125, 4, 3, '2023-03-06'),
(2917, 4, 189, 8, 7, '2023-04-16'),
(3273, 4, 765, 6, 1, '2024-03-15'),
(3302, 3, 704, 10, 1, '2024-05-11'),
(3412, 4, 303, 4, 6, '2024-03-15'),
(3642, 1, 242, 7, 8, '2024-01-03'),
(3719, 4, 294, 10, 9, '2023-04-16'),
(3774, 2, 859, 1, 9, '2024-07-11'),
(3775, 4, 328, 10, 7, '2023-04-16'),
(3806, 3, 189, 2, 3, '2024-01-18'),
(3827, 4, 541, 5, 9, '2024-04-04'),
(3917, 3, 338, 10, 4, '2024-05-11'),
(4024, 3, 765, 9, 10, '2023-03-28'),
(4049, 4, 214, 9, 3, '2024-03-15'),
(4111, 2, 130, 4, 6, '2024-07-11'),
(4300, 4, 792, 1, 8, '2024-03-15'),
(4306, 2, 303, 4, 10, '2024-07-11'),
(4330, 3, 854, 3, 2, '2023-03-06'),
(4349, 3, 381, 5, 2, '2023-03-28'),
(4483, 1, 792, 10, 8, '2024-01-03'),
(4692, 4, 189, 1, 6, '2024-03-15'),
(4698, 3, 214, 2, 3, '2023-03-28'),
(4792, 3, 132, 5, 1, '2024-01-18'),
(5058, 3, 125, 7, 9, '2024-01-18'),
(5093, 2, 214, 1, 8, '2024-01-20'),
(5137, 3, 532, 5, 8, '2023-03-06'),
(5155, 1, 381, 6, 5, '2024-01-03'),
(5175, 4, 214, 3, 6, '2024-03-15'),
(5303, 3, 704, 10, 2, '2024-05-11'),
(5409, 1, 658, 3, 9, '2024-01-03'),
(5421, 4, 242, 6, 9, '2023-04-16'),
(5718, 1, 858, 5, 4, '2024-02-09'),
(5883, 4, 132, 5, 2, '2023-04-16'),
(5922, 1, 792, 7, 8, '2024-01-03'),
(6202, 3, 765, 5, 8, '2023-03-06'),
(6369, 3, 294, 8, 1, '2024-01-18'),
(6394, 4, 859, 3, 2, '2023-04-16'),
(6522, 2, 674, 3, 7, '2024-07-11'),
(6584, 1, 125, 4, 1, '2024-01-03'),
(6645, 1, 833, 1, 7, '2024-02-09'),
(6652, 3, 704, 2, 9, '2024-05-11'),
(6733, 3, 242, 5, 5, '2023-03-06'),
(6837, 2, 294, 5, 9, '2024-07-11'),
(6933, 2, 130, 9, 1, '2024-01-20'),
(7001, 3, 323, 6, 5, '2023-03-06'),
(7060, 4, 462, 4, 7, '2024-03-15'),
(7083, 2, 674, 4, 3, '2024-07-11'),
(7120, 1, 130, 5, 1, '2024-02-09'),
(7181, 1, 462, 9, 5, '2024-01-03'),
(7221, 3, 617, 8, 1, '2024-01-18'),
(7235, 2, 189, 3, 1, '2024-07-11'),
(7305, 3, 195, 1, 9, '2024-05-11'),
(7401, 3, 350, 4, 3, '2024-01-18'),
(7561, 4, 704, 1, 2, '2024-03-15'),
(7637, 3, 214, 2, 6, '2024-05-11'),
(7651, 4, 716, 10, 1, '2023-04-16'),
(7671, 3, 195, 3, 8, '2023-03-06'),
(8089, 1, 774, 1, 7, '2024-02-09'),
(8565, 3, 532, 9, 8, '2023-03-06'),
(8607, 3, 859, 3, 9, '2023-03-28'),
(8884, 4, 774, 1, 4, '2024-03-15'),
(9147, 3, 125, 7, 4, '2023-03-06'),
(9149, 1, 242, 6, 3, '2024-01-03'),
(9197, 4, 381, 1, 3, '2024-03-15'),
(9261, 1, 754, 7, 6, '2024-01-03'),
(9436, 1, 130, 4, 1, '2024-02-09'),
(9536, 3, 658, 9, 6, '2023-03-28'),
(9668, 4, 195, 1, 9, '2023-04-16'),
(9707, 2, 381, 8, 9, '2024-07-11'),
(9763, 3, 125, 6, 1, '2023-03-28'),
(9854, 4, 127, 6, 8, '2024-03-15'),
(9894, 1, 774, 4, 6, '2024-02-09');

--
-- Index för dumpade tabeller
--

--
-- Index för tabell `game`
--
ALTER TABLE `game`
  ADD PRIMARY KEY (`GAMEID`),
  ADD KEY `GenreID` (`Genre`);

--
-- Index för tabell `genre`
--
ALTER TABLE `genre`
  ADD PRIMARY KEY (`GenreID`);

--
-- Index för tabell `item`
--
ALTER TABLE `item`
  ADD PRIMARY KEY (`ITEMID`),
  ADD KEY `Gameid+` (`Gameid`);

--
-- Index för tabell `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`PLAYERID`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- Index för tabell `playerinventory`
--
ALTER TABLE `playerinventory`
  ADD PRIMARY KEY (`PLAYERID`,`ITEMID`),
  ADD KEY `Item+` (`ITEMID`);

--
-- Index för tabell `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`TRANSACTIONID`),
  ADD KEY `ItemID+` (`ItemID`),
  ADD KEY `Received+` (`PlayerreceivedID`),
  ADD KEY `Send+` (`PlayersendID`);

--
-- Restriktioner för dumpade tabeller
--

--
-- Restriktioner för tabell `game`
--
ALTER TABLE `game`
  ADD CONSTRAINT `GenreID` FOREIGN KEY (`Genre`) REFERENCES `genre` (`GenreID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restriktioner för tabell `item`
--
ALTER TABLE `item`
  ADD CONSTRAINT `Gameid+` FOREIGN KEY (`Gameid`) REFERENCES `game` (`GAMEID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restriktioner för tabell `playerinventory`
--
ALTER TABLE `playerinventory`
  ADD CONSTRAINT `Item+` FOREIGN KEY (`ITEMID`) REFERENCES `item` (`ITEMID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Player+` FOREIGN KEY (`PLAYERID`) REFERENCES `player` (`PLAYERID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restriktioner för tabell `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `ItemID+` FOREIGN KEY (`ItemID`) REFERENCES `item` (`ITEMID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Received+` FOREIGN KEY (`PlayerreceivedID`) REFERENCES `player` (`PLAYERID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Send+` FOREIGN KEY (`PlayersendID`) REFERENCES `player` (`PLAYERID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
