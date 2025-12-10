-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 17, 2025 at 04:43 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_fanchive`
--

-- --------------------------------------------------------

--
-- Table structure for table `usuarios_fanfics`
--

DROP TABLE IF EXISTS `usuarios_fanfics`;
CREATE TABLE IF NOT EXISTS `usuarios_fanfics` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `nome` varchar(150) NOT NULL,
  `autor` varchar(120) NOT NULL,
  `capitulos` int UNSIGNED NOT NULL DEFAULT '0',
  `capitulos_lidos` int UNSIGNED NOT NULL DEFAULT '0',
  `status` enum('TERMINADA','EM_ANDAMENTO','LISTA_DE_LEITURA') NOT NULL DEFAULT 'LISTA_DE_LEITURA',
  `sinopse` varchar(500) DEFAULT NULL,
  `url_site` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuario_fanfic` (`usuario_id`,`nome`,`autor`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `usuarios_fanfics`
--

INSERT INTO `usuarios_fanfics` (`id`, `usuario_id`, `nome`, `autor`, `capitulos`, `capitulos_lidos`, `status`, `sinopse`, `url_site`) VALUES
(1, 1, 'Naruto x Shadow x Darth Vader', 'GoonerTRON000', 12, 1, 'EM_ANDAMENTO', 'Despite defeating Madara and winning the fourth ninja war, the Uchiha performs a kamikaze attack to kill both of them, forcing Kurama to perform a forbidden jutsu that sends him and Naruto to another dimension. Upon reaching there, Naruto meets Sonic the Hedgehog and friends, together they protect the world from the evil ambitions of Dr. Eggman.', 'youtube.com'),
(2, 2, 'Naruto x Shadow x Darth Vader', 'GoonerTRON000', 12, 12, 'TERMINADA', 'Despite defeating Madara and winning the fourth ninja war, the Uchiha performs a kamikaze attack to kill both of them, forcing Kurama to perform a forbidden jutsu that sends him and Naruto to another dimension. Upon reaching there, Naruto meets Sonic the Hedgehog and friends, together they protect the world from the evil ambitions of Dr. Eggman.', 'youtube.com'),
(3, 1, 'SuperBats uma nova esperança', 'Alan Miller', 1, 1, 'TERMINADA', 'lorem ipsum dolor sit amen', 'AO3');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `usuarios_fanfics`
--
ALTER TABLE `usuarios_fanfics`
  ADD CONSTRAINT `fk_uf_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
