-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 18 mai 2026 à 17:48
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `meteobdd`
--

-- --------------------------------------------------------

--
-- Structure de la table `meteo`
--

CREATE TABLE `meteo` (
  `id` int(11) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `temperature` int(200) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `meteo`
--

INSERT INTO `meteo` (`id`, `nom`, `temperature`, `date`) VALUES
(1, 'bien', 165, '2026-05-18'),
(2, 'bien', 165, '2026-05-18'),
(3, 'bien', 165, '2026-05-18'),
(4, 'bien', 165, '2026-05-18'),
(5, 'bien', 165, '2026-05-18'),
(6, 'bien', 165, '2026-05-18'),
(7, 'bien', 165, '2026-05-18'),
(8, 'bien', 165, '2026-05-18'),
(9, 'bien', 165, '2026-05-18'),
(10, '', 0, '2026-05-18'),
(11, '', 0, '2026-05-18'),
(12, 'bien', 165, '2026-05-18'),
(13, '', 0, '2026-05-18'),
(14, '', 0, '2026-05-18'),
(15, '', 0, '2026-05-18'),
(16, '', 0, '2026-05-18'),
(17, '', 0, '2026-05-18'),
(18, '', 0, '2026-05-18'),
(19, 'efjgi', 456, '2026-05-18'),
(20, 'efjgi', 456, '2026-05-18'),
(21, 'efjgi', 456, '2026-05-18'),
(22, 'efjgi', 456, '2026-05-18'),
(23, 'efjgi', 456, '2026-05-18'),
(24, 'efjgi', 456, '2026-05-18'),
(25, 'efjgi', 456, '2026-05-18'),
(26, 'efjgi', 456, '2026-05-18'),
(27, 'efjgi', 456, '2026-05-18'),
(28, 'efjgi', 456, '2026-05-18'),
(29, 'efjgi', 456, '2026-05-18');

-- --------------------------------------------------------

--
-- Structure de la table `ville`
--

CREATE TABLE `ville` (
  `id` int(11) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `Id_Meteo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `meteo`
--
ALTER TABLE `meteo`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `ville`
--
ALTER TABLE `ville`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_idMeteo` (`Id_Meteo`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `meteo`
--
ALTER TABLE `meteo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT pour la table `ville`
--
ALTER TABLE `ville`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `ville`
--
ALTER TABLE `ville`
  ADD CONSTRAINT `FK_idMeteo` FOREIGN KEY (`Id_Meteo`) REFERENCES `meteo` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
