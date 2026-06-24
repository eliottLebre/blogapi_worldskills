-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 24 juin 2026 à 16:01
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
-- Base de données : `blogapi`
--

-- --------------------------------------------------------

--
-- Structure de la table `category`
--

CREATE TABLE `category` (
  `ID` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `update_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `category`
--

INSERT INTO `category` (`ID`, `name`, `description`, `created_at`, `update_at`) VALUES
(1, 'sport', 'tous les blogs qui sont en lien avec le sport.', '2026-06-23 13:16:59', '2026-06-23 13:17:51'),
(2, 'lifestyle', 'Des blogs de lifestyle.', '2026-06-23 13:16:59', '2026-06-23 13:17:51'),
(3, 'food', 'Ici on parle bouf !', '2026-06-24 14:12:00', '2026-06-24 12:12:00');

-- --------------------------------------------------------

--
-- Structure de la table `comment`
--

CREATE TABLE `comment` (
  `ID` int(10) UNSIGNED NOT NULL,
  `post_id` int(10) UNSIGNED NOT NULL,
  `author_name` varchar(50) NOT NULL,
  `author_email` varchar(50) NOT NULL,
  `content` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `update_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `comment`
--

INSERT INTO `comment` (`ID`, `post_id`, `author_name`, `author_email`, `content`, `created_at`, `update_at`) VALUES
(1, 1, 'vavou', 'vavou@gmail.com', 'J\'adore faire du sport ! Merci pour ce super blog.', '2026-06-23 13:21:36', '2026-06-23 13:23:10'),
(2, 1, 'vavou', 'vavou@gmail.com', 'Super merci pour les conseils !', '2026-06-24 11:27:57', '2026-06-24 09:28:34'),
(4, 1, 'Eliott', 'eliottlebre@gmail.com', 'Trop nul pas besions de ca pour faire du sport', '2026-06-24 14:08:44', '2026-06-24 12:08:44');

-- --------------------------------------------------------

--
-- Structure de la table `post`
--

CREATE TABLE `post` (
  `ID` int(10) UNSIGNED NOT NULL,
  `tite` varchar(50) NOT NULL,
  `content` varchar(255) DEFAULT NULL,
  `status` enum('draft','publish') NOT NULL DEFAULT 'draft',
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `update_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `published_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `post`
--

INSERT INTO `post` (`ID`, `tite`, `content`, `status`, `user_id`, `category_id`, `created_at`, `update_at`, `published_at`) VALUES
(1, 'Le sport pour les nuls', 'On va découvrir le sport de manière ludique.', 'draft', 2, 1, '2026-06-23 13:19:00', '2026-06-23 13:21:14', NULL),
(2, 'La semaine de 4 heures', 'Ce livre est une véritables perte de temps', 'draft', 4, 2, '2026-06-23 13:19:00', '2026-06-23 13:21:14', NULL),
(3, 'Recette de gateau chocolat', 'J\'ai tester une nouvelle recette de gateau au chocolat qui est formidable', 'draft', 1, 3, '2026-06-24 14:14:13', '2026-06-24 12:14:13', NULL);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `posts_category`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `posts_category` (
`post_id` int(10) unsigned
,`tite` varchar(50)
,`content` varchar(255)
,`status` enum('draft','publish')
,`user_id` int(10) unsigned
,`published_at` datetime
,`category_id` int(10) unsigned
,`name` varchar(50)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `post_comments`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `post_comments` (
`post_id` int(10) unsigned
,`tite` varchar(50)
,`post_content` varchar(255)
,`status` enum('draft','publish')
,`user_id` int(10) unsigned
,`published_at` datetime
,`comment_id` int(10) unsigned
,`author_name` varchar(50)
,`comment_content` varchar(255)
,`created_at` datetime
);

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `ID` int(10) UNSIGNED NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Visiteur','Utilisateur','Editeur','Admin') NOT NULL DEFAULT 'Visiteur',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`ID`, `firstname`, `lastname`, `email`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Eliott', 'Lebre', 'eliottlebre@gmail.com', '1a1dc91c907325c69271ddf0c944bc72', 'Admin', '2026-06-23 13:12:55', '2026-06-23 13:15:24'),
(2, 'Célia', 'Monami', 'monamicelia@gmail.com', '1a1dc91c907325c69271ddf0c944bc72', 'Editeur', '2026-06-23 13:12:55', '2026-06-23 13:15:24'),
(3, 'John', 'Doe', 'johndoe@gmail.com', '1a1dc91c907325c69271ddf0c944bc72', 'Visiteur', '2026-06-23 13:15:27', '2026-06-23 13:16:29'),
(4, 'patrick', 'bruel', 'bruelpatrick@gmail.com', '1a1dc91c907325c69271ddf0c944bc72', 'Utilisateur', '2026-06-23 13:15:27', '2026-06-23 13:16:29');

-- --------------------------------------------------------

--
-- Structure de la vue `posts_category`
--
DROP TABLE IF EXISTS `posts_category`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `posts_category`  AS SELECT `post`.`ID` AS `post_id`, `post`.`tite` AS `tite`, `post`.`content` AS `content`, `post`.`status` AS `status`, `post`.`user_id` AS `user_id`, `post`.`published_at` AS `published_at`, `category`.`ID` AS `category_id`, `category`.`name` AS `name` FROM (`post` left join `category` on(`post`.`category_id` = `category`.`ID`)) ;

-- --------------------------------------------------------

--
-- Structure de la vue `post_comments`
--
DROP TABLE IF EXISTS `post_comments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `post_comments`  AS SELECT `post`.`ID` AS `post_id`, `post`.`tite` AS `tite`, `post`.`content` AS `post_content`, `post`.`status` AS `status`, `post`.`user_id` AS `user_id`, `post`.`published_at` AS `published_at`, `comment`.`ID` AS `comment_id`, `comment`.`author_name` AS `author_name`, `comment`.`content` AS `comment_content`, `comment`.`created_at` AS `created_at` FROM (`post` left join `comment` on(`post`.`ID` = `comment`.`post_id`)) ;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`ID`);

--
-- Index pour la table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`ID`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `category`
--
ALTER TABLE `category`
  MODIFY `ID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `comment`
--
ALTER TABLE `comment`
  MODIFY `ID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `post`
--
ALTER TABLE `post`
  MODIFY `ID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `ID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
