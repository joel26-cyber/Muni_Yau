-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-11-2026 a las 13:24:23
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `muni_yau`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cases`
--

CREATE TABLE `cases` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(100) NOT NULL,
  `area` varchar(100) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `created` datetime DEFAULT current_timestamp(),
  `deadline` date NOT NULL,
  `status` varchar(40) DEFAULT 'Registrado',
  `missing` int(11) DEFAULT 0,
  `observations` int(11) DEFAULT 0,
  `transfers` int(11) DEFAULT 0,
  `resolved` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cases`
--

INSERT INTO `cases` (`id`, `user_id`, `type`, `area`, `subject`, `description`, `created`, `deadline`, `status`, `missing`, `observations`, `transfers`, `resolved`) VALUES
(1, 3, 'Licencia de funcionamiento', 'Desarrollo económico', 'Licencia para bodega familiar El Sol', 'Solicitud de licencia municipal de funcionamiento para establecimiento comercial de abarrotes.', '2026-11-16 13:18:22', '2026-12-01', 'Observado', 2, 2, 1, NULL),
(2, 3, 'Certificado', 'Secretaría general', 'Certificado de posesión urbana', 'Solicitud de certificado de posesión para predio ubicado en Jr. Lima 245.', '2026-11-20 13:18:22', '2026-12-05', 'En revisión', 1, 1, 0, NULL),
(3, 3, 'Reclamo ciudadano', 'Atención ciudadana', 'Falta de alumbrado en parque central', 'Se reportan tres luminarias apagadas en el sector norte del parque.', '2026-11-14 13:18:22', '2026-11-29', 'En proceso', 0, 2, 2, NULL),
(4, 3, 'Constancia municipal', 'Secretaría general', 'Constancia de no adeudo tributario', 'Constancia requerida para trámite notarial de compraventa.', '2026-11-18 13:18:22', '2026-12-03', 'Aprobado', 0, 0, 0, '2026-11-26 13:18:22'),
(5, 4, 'Licencia de construcción', 'Desarrollo urbano', 'Ampliación de segundo nivel vivienda', 'Licencia de edificación modalidad B para ampliación residencial.', '2026-11-12 13:18:22', '2026-11-27', 'En revisión', 3, 2, 2, NULL),
(6, 5, 'Acceso a información pública', 'Secretaría general', 'Copia de ordenanza de limpieza pública', 'Solicitud de copia digital de la ordenanza municipal vigente sobre residuos sólidos.', '2026-11-24 13:18:22', '2026-12-09', 'Registrado', 0, 0, 0, NULL),
(7, 6, 'Solicitud administrativa', 'Atención ciudadana', 'Autorización de uso de losa deportiva', 'Pedido para realizar campeonato vecinal el próximo fin de semana.', '2026-11-17 13:18:22', '2026-12-02', 'Finalizado', 0, 1, 0, '2026-11-25 13:18:22'),
(8, 7, 'Licencia de funcionamiento', 'Desarrollo económico', 'Licencia para cafetería artesanal', 'Apertura de local de cafetería y pastelería en Av. Progreso 118.', '2026-11-10 13:18:22', '2026-11-25', 'Aprobado', 1, 1, 1, '2026-11-27 13:18:22'),
(9, 8, 'Reclamo ciudadano', 'Atención ciudadana', 'Reparación de bache en Av. Grau', 'Bache profundo frente al mercado municipal genera congestión vehicular.', '2026-11-19 13:18:22', '2026-12-04', 'Rechazado', 1, 2, 1, '2026-11-26 13:18:22'),
(10, 4, 'Constancia municipal', 'Secretaría general', 'Constancia de numeración domiciliaria', 'Asignación y constancia oficial de numeración para nuevo inmueble.', '2026-11-15 13:18:22', '2026-11-30', 'Finalizado', 0, 0, 1, '2026-11-24 13:18:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datasets`
--

CREATE TABLE `datasets` (
  `id` int(11) NOT NULL,
  `elapsed` double DEFAULT NULL,
  `remaining` double DEFAULT NULL,
  `backlog` double DEFAULT NULL,
  `missing` double DEFAULT NULL,
  `observations` double DEFAULT NULL,
  `transfers` double DEFAULT NULL,
  `label` tinyint(4) DEFAULT NULL,
  `source` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `datasets`
--

INSERT INTO `datasets` (`id`, `elapsed`, `remaining`, `backlog`, `missing`, `observations`, `transfers`, `label`, `source`) VALUES
(1, 2, 25, 16, 1, 0, 1, 0, 'sintetico'),
(2, 5, -1, 23, 0, 0, 0, 1, 'sintetico'),
(3, 7, 6, 21, 1, 4, 2, 0, 'sintetico'),
(4, 13, 22, 29, 2, 0, 4, 0, 'sintetico'),
(5, 11, 4, 59, 3, 4, 2, 1, 'sintetico'),
(6, 6, 15, 49, 3, 4, 4, 1, 'sintetico'),
(7, 19, -3, 65, 0, 3, 3, 1, 'sintetico'),
(8, 13, 13, 65, 3, 4, 2, 0, 'sintetico'),
(9, 10, 1, 32, 3, 3, 1, 1, 'sintetico'),
(10, 4, 3, 20, 4, 0, 3, 1, 'sintetico'),
(11, 19, 23, 61, 2, 1, 3, 0, 'sintetico'),
(12, 19, 4, 27, 2, 2, 2, 1, 'sintetico'),
(13, 20, 6, 51, 2, 3, 3, 1, 'sintetico'),
(14, 7, -2, 41, 4, 1, 3, 1, 'sintetico'),
(15, 20, 8, 13, 0, 0, 4, 1, 'sintetico'),
(16, 13, 5, 15, 3, 2, 0, 0, 'sintetico'),
(17, 4, 14, 7, 3, 0, 1, 0, 'sintetico'),
(18, 10, 22, 26, 4, 3, 2, 0, 'sintetico'),
(19, 1, 10, 49, 1, 3, 1, 0, 'sintetico'),
(20, 1, 0, 54, 3, 4, 1, 1, 'sintetico'),
(21, 19, 22, 52, 0, 5, 3, 0, 'sintetico'),
(22, 11, 16, 36, 0, 4, 1, 1, 'sintetico'),
(23, 13, 19, 54, 3, 3, 4, 0, 'sintetico'),
(24, 17, 15, 37, 3, 1, 3, 1, 'sintetico'),
(25, 1, 21, 16, 4, 1, 1, 0, 'sintetico'),
(26, 3, 24, 11, 2, 4, 4, 0, 'sintetico'),
(27, 2, 6, 35, 2, 5, 4, 1, 'sintetico'),
(28, 1, 14, 18, 2, 4, 4, 0, 'sintetico'),
(29, 3, 17, 48, 0, 2, 1, 0, 'sintetico'),
(30, 12, 12, 33, 0, 0, 3, 0, 'sintetico'),
(31, 1, 11, 8, 2, 3, 1, 0, 'sintetico'),
(32, 19, 23, 38, 0, 4, 0, 1, 'sintetico'),
(33, 0, 20, 10, 0, 1, 4, 0, 'sintetico'),
(34, 7, 2, 12, 3, 3, 2, 1, 'sintetico'),
(35, 14, 10, 13, 3, 1, 0, 0, 'sintetico'),
(36, 8, -2, 22, 3, 2, 1, 1, 'sintetico'),
(37, 6, 8, 20, 0, 3, 0, 0, 'sintetico'),
(38, 6, 25, 16, 1, 1, 3, 0, 'sintetico'),
(39, 2, 0, 65, 4, 5, 1, 1, 'sintetico'),
(40, 12, 10, 10, 4, 0, 4, 0, 'sintetico'),
(41, 1, 7, 56, 4, 5, 3, 1, 'sintetico'),
(42, 7, 0, 59, 0, 2, 3, 0, 'sintetico'),
(43, 12, 23, 38, 0, 5, 2, 0, 'sintetico'),
(44, 19, 18, 7, 2, 0, 4, 0, 'sintetico'),
(45, 7, 15, 64, 2, 5, 3, 1, 'sintetico'),
(46, 14, 2, 28, 4, 4, 2, 1, 'sintetico'),
(47, 13, 10, 19, 1, 3, 0, 0, 'sintetico'),
(48, 3, 10, 26, 0, 2, 4, 0, 'sintetico'),
(49, 17, 21, 60, 1, 1, 4, 0, 'sintetico'),
(50, 18, 10, 21, 0, 1, 2, 0, 'sintetico'),
(51, 17, 14, 36, 1, 2, 2, 1, 'sintetico'),
(52, 3, 20, 62, 1, 2, 0, 0, 'sintetico'),
(53, 19, 4, 51, 3, 1, 3, 1, 'sintetico'),
(54, 11, 12, 30, 2, 4, 3, 0, 'sintetico'),
(55, 8, 16, 40, 1, 5, 0, 0, 'sintetico'),
(56, 17, 7, 41, 3, 5, 2, 1, 'sintetico'),
(57, 1, 17, 14, 0, 4, 0, 0, 'sintetico'),
(58, 15, 18, 23, 2, 0, 3, 0, 'sintetico'),
(59, 5, 22, 29, 3, 4, 1, 0, 'sintetico'),
(60, 7, 23, 9, 4, 3, 2, 0, 'sintetico'),
(61, 1, 7, 2, 0, 1, 2, 0, 'sintetico'),
(62, 6, 3, 53, 2, 0, 4, 1, 'sintetico'),
(63, 13, 7, 31, 1, 5, 3, 1, 'sintetico'),
(64, 15, -3, 58, 4, 5, 4, 1, 'sintetico'),
(65, 1, 17, 17, 2, 4, 2, 0, 'sintetico'),
(66, 15, 24, 47, 3, 3, 3, 0, 'sintetico'),
(67, 3, 6, 35, 2, 1, 4, 0, 'sintetico'),
(68, 12, 19, 62, 2, 5, 2, 0, 'sintetico'),
(69, 2, 7, 5, 0, 0, 4, 0, 'sintetico'),
(70, 19, 17, 31, 0, 0, 2, 0, 'sintetico'),
(71, 16, -1, 19, 1, 3, 0, 1, 'sintetico'),
(72, 19, 6, 37, 0, 3, 0, 0, 'sintetico'),
(73, 10, 8, 11, 4, 0, 4, 1, 'sintetico'),
(74, 5, 7, 47, 3, 1, 2, 1, 'sintetico'),
(75, 8, 23, 24, 0, 0, 3, 1, 'sintetico'),
(76, 13, 20, 13, 3, 1, 4, 0, 'sintetico'),
(77, 8, 17, 24, 4, 5, 2, 0, 'sintetico'),
(78, 17, 9, 61, 2, 1, 1, 1, 'sintetico'),
(79, 11, 17, 32, 3, 0, 1, 0, 'sintetico'),
(80, 4, 22, 30, 3, 1, 2, 0, 'sintetico'),
(81, 5, 15, 11, 3, 0, 3, 0, 'sintetico'),
(82, 6, 4, 15, 2, 4, 2, 1, 'sintetico'),
(83, 6, 6, 44, 4, 4, 2, 1, 'sintetico'),
(84, 4, 2, 51, 0, 4, 1, 1, 'sintetico'),
(85, 13, 4, 7, 2, 0, 0, 0, 'sintetico'),
(86, 1, 10, 10, 3, 5, 1, 1, 'sintetico'),
(87, 8, 14, 19, 0, 2, 1, 0, 'sintetico'),
(88, 9, 20, 41, 3, 4, 0, 0, 'sintetico'),
(89, 13, 7, 43, 1, 5, 1, 1, 'sintetico'),
(90, 7, 16, 47, 2, 0, 0, 1, 'sintetico'),
(91, 0, 20, 58, 4, 0, 3, 0, 'sintetico'),
(92, 13, 23, 65, 1, 1, 1, 0, 'sintetico'),
(93, 0, 4, 51, 2, 1, 4, 1, 'sintetico'),
(94, 11, 2, 63, 0, 4, 4, 1, 'sintetico'),
(95, 2, 13, 51, 2, 4, 1, 1, 'sintetico'),
(96, 15, 9, 52, 4, 1, 4, 1, 'sintetico'),
(97, 20, 21, 33, 4, 5, 3, 0, 'sintetico'),
(98, 1, 14, 58, 0, 2, 4, 0, 'sintetico'),
(99, 9, 25, 5, 4, 0, 3, 0, 'sintetico'),
(100, 4, 3, 41, 4, 0, 0, 1, 'sintetico'),
(101, 2, 19, 31, 4, 3, 3, 1, 'sintetico'),
(102, 13, 12, 24, 1, 0, 3, 0, 'sintetico'),
(103, 5, 0, 9, 0, 2, 1, 0, 'sintetico'),
(104, 2, 3, 28, 0, 5, 1, 0, 'sintetico'),
(105, 8, 3, 4, 1, 2, 1, 0, 'sintetico'),
(106, 1, 0, 13, 3, 3, 3, 1, 'sintetico'),
(107, 14, 23, 51, 4, 1, 2, 0, 'sintetico'),
(108, 18, 4, 61, 4, 0, 3, 1, 'sintetico'),
(109, 4, 12, 48, 3, 3, 4, 0, 'sintetico'),
(110, 16, 0, 9, 3, 5, 3, 1, 'sintetico'),
(111, 17, 21, 1, 3, 5, 2, 1, 'sintetico'),
(112, 17, 13, 48, 1, 5, 2, 1, 'sintetico'),
(113, 10, 17, 32, 4, 2, 1, 1, 'sintetico'),
(114, 17, 21, 6, 4, 1, 0, 0, 'sintetico'),
(115, 13, 25, 50, 2, 2, 2, 0, 'sintetico'),
(116, 2, 8, 51, 0, 5, 0, 1, 'sintetico'),
(117, 1, -2, 6, 4, 2, 2, 0, 'sintetico'),
(118, 12, -2, 19, 1, 5, 3, 1, 'sintetico'),
(119, 1, 4, 43, 4, 5, 4, 1, 'sintetico'),
(120, 10, 6, 45, 1, 4, 3, 1, 'sintetico'),
(121, 10, 25, 31, 2, 5, 1, 1, 'sintetico'),
(122, 14, 19, 44, 3, 0, 3, 0, 'sintetico'),
(123, 13, 7, 31, 3, 2, 1, 1, 'sintetico'),
(124, 18, 8, 19, 0, 4, 2, 0, 'sintetico'),
(125, 0, 11, 63, 0, 0, 1, 0, 'sintetico'),
(126, 19, 6, 10, 0, 4, 3, 0, 'sintetico'),
(127, 9, 3, 43, 1, 4, 3, 0, 'sintetico'),
(128, 4, 18, 1, 4, 5, 2, 0, 'sintetico'),
(129, 1, 21, 29, 4, 0, 1, 0, 'sintetico'),
(130, 5, -1, 60, 0, 1, 4, 1, 'sintetico'),
(131, 3, 0, 7, 4, 5, 0, 0, 'sintetico'),
(132, 10, 16, 1, 1, 4, 2, 0, 'sintetico'),
(133, 4, 0, 41, 1, 3, 2, 1, 'sintetico'),
(134, 14, 24, 53, 0, 3, 3, 0, 'sintetico'),
(135, 13, 16, 27, 3, 4, 1, 1, 'sintetico'),
(136, 1, 19, 11, 2, 2, 3, 0, 'sintetico'),
(137, 8, 17, 35, 0, 0, 1, 1, 'sintetico'),
(138, 1, 16, 52, 0, 3, 0, 0, 'sintetico'),
(139, 7, 5, 35, 3, 3, 3, 1, 'sintetico'),
(140, 20, 16, 52, 1, 5, 2, 1, 'sintetico'),
(141, 7, 16, 4, 3, 4, 2, 0, 'sintetico'),
(142, 13, 25, 16, 2, 2, 4, 0, 'sintetico'),
(143, 17, 25, 13, 4, 3, 2, 0, 'sintetico'),
(144, 20, 15, 8, 4, 0, 0, 0, 'sintetico'),
(145, 12, 12, 31, 0, 1, 1, 1, 'sintetico'),
(146, 18, 11, 16, 0, 0, 1, 0, 'sintetico'),
(147, 11, 3, 28, 0, 1, 0, 0, 'sintetico'),
(148, 19, 16, 4, 3, 0, 0, 0, 'sintetico'),
(149, 4, 24, 31, 1, 0, 2, 0, 'sintetico'),
(150, 10, 15, 45, 0, 4, 1, 1, 'sintetico'),
(151, 16, 19, 26, 4, 0, 1, 0, 'sintetico'),
(152, 17, 2, 51, 1, 2, 4, 1, 'sintetico'),
(153, 9, 22, 31, 1, 4, 1, 0, 'sintetico'),
(154, 11, 9, 51, 1, 1, 2, 0, 'sintetico'),
(155, 17, 10, 41, 3, 0, 0, 0, 'sintetico'),
(156, 7, 8, 33, 0, 1, 2, 0, 'sintetico'),
(157, 16, 15, 18, 2, 4, 1, 0, 'sintetico'),
(158, 3, 10, 49, 2, 1, 1, 0, 'sintetico'),
(159, 18, 13, 8, 3, 2, 0, 0, 'sintetico'),
(160, 6, 25, 51, 0, 4, 4, 0, 'sintetico'),
(161, 11, 2, 52, 4, 4, 0, 1, 'sintetico'),
(162, 12, 16, 8, 1, 2, 3, 0, 'sintetico'),
(163, 14, 9, 52, 0, 4, 3, 0, 'sintetico'),
(164, 6, 5, 64, 4, 4, 4, 1, 'sintetico'),
(165, 1, 7, 54, 2, 3, 1, 0, 'sintetico'),
(166, 15, 2, 61, 4, 0, 4, 1, 'sintetico'),
(167, 7, -1, 22, 1, 4, 3, 1, 'sintetico'),
(168, 10, 9, 33, 4, 5, 4, 1, 'sintetico'),
(169, 16, 9, 64, 4, 1, 1, 1, 'sintetico'),
(170, 3, -1, 5, 3, 2, 3, 1, 'sintetico'),
(171, 8, 24, 43, 2, 4, 0, 0, 'sintetico'),
(172, 14, 21, 17, 4, 0, 2, 0, 'sintetico'),
(173, 14, 22, 1, 4, 5, 0, 1, 'sintetico'),
(174, 11, 8, 36, 1, 3, 2, 1, 'sintetico'),
(175, 16, 21, 37, 4, 4, 4, 1, 'sintetico'),
(176, 1, 17, 46, 3, 0, 3, 1, 'sintetico'),
(177, 10, 16, 9, 4, 3, 2, 1, 'sintetico'),
(178, 5, 7, 46, 2, 2, 1, 0, 'sintetico'),
(179, 1, -3, 26, 1, 1, 2, 0, 'sintetico'),
(180, 2, 11, 63, 1, 5, 2, 0, 'sintetico'),
(181, 6, 20, 5, 2, 0, 3, 0, 'sintetico'),
(182, 16, -1, 61, 1, 1, 4, 1, 'sintetico'),
(183, 8, 3, 31, 1, 5, 1, 1, 'sintetico'),
(184, 1, 20, 27, 2, 3, 2, 0, 'sintetico'),
(185, 1, -1, 18, 0, 2, 2, 0, 'sintetico'),
(186, 0, 15, 1, 1, 5, 3, 0, 'sintetico'),
(187, 17, 3, 34, 1, 0, 4, 1, 'sintetico'),
(188, 8, 9, 26, 0, 1, 2, 0, 'sintetico'),
(189, 17, 5, 31, 1, 0, 3, 0, 'sintetico'),
(190, 11, 14, 60, 4, 1, 2, 0, 'sintetico'),
(191, 1, -1, 22, 3, 3, 2, 1, 'sintetico'),
(192, 16, 18, 12, 3, 5, 3, 1, 'sintetico'),
(193, 1, 6, 10, 0, 2, 0, 1, 'sintetico'),
(194, 18, 3, 60, 4, 0, 4, 1, 'sintetico'),
(195, 18, 13, 4, 3, 5, 0, 0, 'sintetico'),
(196, 20, 13, 41, 2, 5, 4, 1, 'sintetico'),
(197, 6, 16, 39, 4, 5, 1, 1, 'sintetico'),
(198, 1, 16, 41, 4, 0, 2, 0, 'sintetico'),
(199, 13, 19, 24, 4, 4, 1, 0, 'sintetico'),
(200, 4, 15, 34, 1, 4, 3, 0, 'sintetico'),
(201, 16, 11, 37, 3, 2, 0, 1, 'sintetico'),
(202, 0, 5, 11, 2, 0, 1, 0, 'sintetico'),
(203, 11, 23, 17, 1, 5, 1, 0, 'sintetico'),
(204, 12, 21, 13, 4, 5, 3, 1, 'sintetico'),
(205, 10, 2, 10, 2, 3, 0, 0, 'sintetico'),
(206, 11, 7, 64, 1, 4, 4, 1, 'sintetico'),
(207, 17, 16, 61, 1, 4, 3, 1, 'sintetico'),
(208, 16, 0, 20, 0, 3, 0, 1, 'sintetico'),
(209, 0, 13, 34, 3, 5, 0, 0, 'sintetico'),
(210, 11, 25, 8, 1, 0, 4, 0, 'sintetico'),
(211, 16, 19, 14, 0, 0, 1, 0, 'sintetico'),
(212, 3, 8, 26, 3, 2, 2, 0, 'sintetico'),
(213, 17, 25, 23, 4, 5, 4, 0, 'sintetico'),
(214, 6, -2, 22, 2, 4, 1, 1, 'sintetico'),
(215, 20, 9, 65, 1, 1, 2, 1, 'sintetico'),
(216, 15, 24, 29, 4, 0, 1, 0, 'sintetico'),
(217, 1, 20, 5, 1, 4, 3, 0, 'sintetico'),
(218, 7, 25, 8, 1, 0, 0, 0, 'sintetico'),
(219, 10, -3, 41, 3, 5, 4, 1, 'sintetico'),
(220, 15, 0, 38, 0, 3, 1, 0, 'sintetico'),
(221, 1, 21, 56, 1, 2, 3, 0, 'sintetico'),
(222, 18, 17, 17, 0, 3, 0, 0, 'sintetico'),
(223, 8, 16, 21, 0, 4, 4, 0, 'sintetico'),
(224, 17, 15, 44, 1, 4, 3, 1, 'sintetico'),
(225, 0, 23, 58, 0, 2, 2, 0, 'sintetico'),
(226, 15, 12, 17, 3, 3, 1, 1, 'sintetico'),
(227, 9, 24, 6, 1, 3, 2, 0, 'sintetico'),
(228, 11, 0, 16, 1, 4, 3, 1, 'sintetico'),
(229, 6, 9, 48, 2, 3, 1, 0, 'sintetico'),
(230, 12, 24, 20, 1, 5, 1, 0, 'sintetico'),
(231, 2, 19, 64, 3, 2, 0, 0, 'sintetico'),
(232, 2, 0, 14, 3, 3, 2, 0, 'sintetico'),
(233, 13, 15, 12, 3, 4, 2, 0, 'sintetico'),
(234, 17, 0, 53, 0, 4, 4, 1, 'sintetico'),
(235, 3, 23, 50, 2, 5, 4, 1, 'sintetico'),
(236, 15, 19, 60, 1, 4, 1, 0, 'sintetico'),
(237, 19, 25, 57, 0, 4, 2, 1, 'sintetico'),
(238, 19, 18, 48, 0, 2, 1, 0, 'sintetico'),
(239, 16, 13, 32, 0, 1, 3, 0, 'sintetico'),
(240, 18, 9, 8, 4, 5, 1, 0, 'sintetico'),
(241, 9, 8, 43, 4, 2, 3, 1, 'sintetico'),
(242, 10, 8, 2, 2, 1, 3, 0, 'sintetico'),
(243, 13, -1, 44, 0, 3, 0, 0, 'sintetico'),
(244, 17, 15, 39, 3, 3, 3, 0, 'sintetico'),
(245, 6, 11, 49, 0, 3, 3, 0, 'sintetico'),
(246, 2, 21, 30, 4, 5, 3, 0, 'sintetico'),
(247, 16, 10, 43, 4, 2, 1, 1, 'sintetico'),
(248, 10, 2, 37, 0, 0, 0, 0, 'sintetico'),
(249, 9, -2, 23, 3, 4, 3, 1, 'sintetico'),
(250, 8, 19, 57, 3, 4, 2, 1, 'sintetico'),
(251, 8, 4, 31, 1, 2, 1, 0, 'sintetico'),
(252, 7, 15, 6, 4, 2, 1, 0, 'sintetico'),
(253, 4, 10, 42, 2, 4, 3, 0, 'sintetico'),
(254, 16, 5, 49, 2, 3, 3, 1, 'sintetico'),
(255, 3, 5, 62, 0, 4, 4, 1, 'sintetico'),
(256, 18, 2, 35, 4, 0, 0, 1, 'sintetico'),
(257, 10, 5, 14, 2, 1, 3, 0, 'sintetico'),
(258, 14, 7, 53, 2, 1, 0, 0, 'sintetico'),
(259, 13, 10, 57, 0, 3, 0, 1, 'sintetico'),
(260, 18, 21, 38, 2, 4, 4, 0, 'sintetico'),
(261, 1, 16, 24, 4, 4, 4, 0, 'sintetico'),
(262, 2, 18, 59, 1, 5, 0, 1, 'sintetico'),
(263, 19, 8, 30, 2, 2, 3, 1, 'sintetico'),
(264, 9, 15, 29, 4, 0, 2, 0, 'sintetico'),
(265, 12, 14, 44, 2, 2, 3, 0, 'sintetico'),
(266, 2, 5, 42, 1, 4, 2, 1, 'sintetico'),
(267, 8, 7, 49, 1, 2, 2, 1, 'sintetico'),
(268, 11, 10, 55, 3, 4, 1, 1, 'sintetico'),
(269, 14, 23, 63, 2, 2, 1, 0, 'sintetico'),
(270, 0, 6, 25, 0, 2, 4, 0, 'sintetico'),
(271, 7, 3, 15, 2, 4, 4, 1, 'sintetico'),
(272, 7, 12, 61, 2, 2, 4, 0, 'sintetico'),
(273, 2, 7, 58, 2, 0, 4, 1, 'sintetico'),
(274, 18, 23, 2, 0, 0, 2, 0, 'sintetico'),
(275, 1, 21, 64, 4, 0, 2, 0, 'sintetico'),
(276, 11, -1, 49, 3, 4, 2, 1, 'sintetico'),
(277, 13, 5, 44, 0, 5, 2, 1, 'sintetico'),
(278, 3, 5, 23, 0, 3, 1, 0, 'sintetico'),
(279, 20, 21, 54, 1, 2, 0, 0, 'sintetico'),
(280, 7, 15, 3, 3, 3, 1, 0, 'sintetico'),
(281, 17, 12, 22, 1, 1, 0, 1, 'sintetico'),
(282, 14, 17, 62, 1, 4, 3, 1, 'sintetico'),
(283, 10, 12, 19, 1, 3, 3, 0, 'sintetico'),
(284, 9, 20, 37, 3, 1, 3, 0, 'sintetico'),
(285, 0, 10, 22, 2, 0, 4, 0, 'sintetico'),
(286, 20, -1, 53, 1, 0, 3, 1, 'sintetico'),
(287, 18, -3, 39, 1, 5, 2, 1, 'sintetico'),
(288, 14, 15, 57, 2, 0, 4, 1, 'sintetico'),
(289, 7, 17, 30, 1, 5, 2, 0, 'sintetico'),
(290, 14, 24, 16, 2, 0, 3, 0, 'sintetico'),
(291, 6, 13, 27, 3, 1, 3, 0, 'sintetico'),
(292, 10, 6, 31, 2, 0, 3, 1, 'sintetico'),
(293, 8, 25, 58, 0, 1, 0, 0, 'sintetico'),
(294, 9, 20, 7, 2, 4, 2, 1, 'sintetico'),
(295, 0, 1, 60, 3, 3, 2, 1, 'sintetico'),
(296, 12, 8, 22, 2, 2, 4, 0, 'sintetico'),
(297, 5, -3, 63, 4, 3, 1, 1, 'sintetico'),
(298, 17, -2, 36, 4, 3, 0, 1, 'sintetico'),
(299, 11, 16, 8, 3, 4, 2, 0, 'sintetico'),
(300, 6, 6, 6, 3, 1, 4, 0, 'sintetico'),
(301, 11, -1, 6, 2, 0, 4, 1, 'sintetico'),
(302, 0, 16, 60, 3, 1, 4, 0, 'sintetico'),
(303, 16, 23, 17, 3, 4, 4, 0, 'sintetico'),
(304, 13, 18, 54, 0, 0, 3, 0, 'sintetico'),
(305, 14, 10, 53, 0, 0, 2, 1, 'sintetico'),
(306, 12, 4, 18, 0, 0, 1, 0, 'sintetico'),
(307, 7, 20, 48, 0, 0, 0, 0, 'sintetico'),
(308, 18, 21, 10, 3, 2, 2, 0, 'sintetico'),
(309, 6, 9, 61, 2, 0, 4, 0, 'sintetico'),
(310, 11, 3, 31, 3, 1, 0, 1, 'sintetico'),
(311, 17, 9, 64, 4, 3, 0, 1, 'sintetico'),
(312, 2, 2, 12, 3, 2, 2, 0, 'sintetico'),
(313, 0, 15, 60, 1, 0, 3, 1, 'sintetico'),
(314, 1, 13, 7, 4, 1, 1, 0, 'sintetico'),
(315, 16, 15, 43, 2, 1, 4, 0, 'sintetico'),
(316, 0, 5, 39, 0, 0, 2, 0, 'sintetico'),
(317, 6, 21, 32, 3, 1, 2, 0, 'sintetico'),
(318, 6, 7, 50, 3, 5, 0, 1, 'sintetico'),
(319, 7, 23, 53, 0, 3, 1, 0, 'sintetico'),
(320, 2, 17, 35, 2, 0, 3, 0, 'sintetico'),
(321, 9, -1, 31, 4, 4, 1, 1, 'sintetico'),
(322, 10, 6, 62, 4, 1, 1, 1, 'sintetico'),
(323, 12, 16, 49, 0, 5, 4, 0, 'sintetico'),
(324, 7, 19, 15, 2, 5, 0, 0, 'sintetico'),
(325, 19, 13, 60, 2, 0, 1, 1, 'sintetico'),
(326, 8, 13, 31, 4, 4, 0, 1, 'sintetico'),
(327, 14, 10, 60, 3, 3, 3, 1, 'sintetico'),
(328, 1, 23, 45, 0, 5, 2, 0, 'sintetico'),
(329, 1, 12, 39, 4, 3, 1, 0, 'sintetico'),
(330, 5, 5, 4, 4, 0, 2, 0, 'sintetico'),
(331, 2, 15, 1, 2, 0, 0, 0, 'sintetico'),
(332, 3, 11, 36, 4, 5, 2, 1, 'sintetico'),
(333, 0, 19, 11, 0, 1, 0, 0, 'sintetico'),
(334, 6, 20, 39, 0, 4, 3, 0, 'sintetico'),
(335, 4, 8, 45, 3, 0, 2, 0, 'sintetico'),
(336, 5, -1, 50, 2, 3, 3, 1, 'sintetico'),
(337, 6, 20, 20, 2, 1, 4, 0, 'sintetico'),
(338, 6, -2, 27, 1, 0, 3, 0, 'sintetico'),
(339, 2, 17, 50, 0, 1, 2, 0, 'sintetico'),
(340, 10, 21, 30, 3, 4, 1, 0, 'sintetico'),
(341, 8, 22, 29, 2, 5, 2, 0, 'sintetico'),
(342, 19, 4, 49, 3, 5, 2, 1, 'sintetico'),
(343, 20, 13, 50, 4, 5, 3, 1, 'sintetico'),
(344, 11, 20, 26, 0, 3, 3, 0, 'sintetico'),
(345, 3, 13, 44, 3, 1, 4, 0, 'sintetico'),
(346, 15, -2, 43, 4, 0, 3, 1, 'sintetico'),
(347, 2, 14, 6, 1, 5, 3, 0, 'sintetico'),
(348, 5, 1, 42, 2, 2, 3, 1, 'sintetico'),
(349, 5, 13, 49, 4, 5, 1, 1, 'sintetico'),
(350, 20, 8, 14, 2, 2, 3, 1, 'sintetico'),
(351, 8, 10, 27, 3, 5, 3, 1, 'sintetico'),
(352, 7, 16, 35, 0, 4, 1, 0, 'sintetico'),
(353, 6, 8, 10, 1, 4, 2, 0, 'sintetico'),
(354, 4, 9, 35, 1, 3, 1, 0, 'sintetico'),
(355, 15, 21, 43, 2, 0, 2, 0, 'sintetico'),
(356, 12, 10, 18, 3, 1, 3, 1, 'sintetico'),
(357, 3, 2, 40, 2, 3, 0, 1, 'sintetico'),
(358, 13, -3, 48, 3, 0, 2, 1, 'sintetico'),
(359, 13, 7, 51, 3, 0, 4, 1, 'sintetico'),
(360, 6, 2, 39, 3, 0, 2, 1, 'sintetico'),
(361, 6, 2, 47, 1, 0, 2, 1, 'sintetico'),
(362, 10, 12, 43, 4, 1, 1, 1, 'sintetico'),
(363, 8, 10, 33, 3, 1, 4, 0, 'sintetico'),
(364, 5, 13, 58, 0, 1, 2, 0, 'sintetico'),
(365, 15, 24, 47, 3, 0, 2, 0, 'sintetico'),
(366, 17, 8, 38, 3, 0, 0, 1, 'sintetico'),
(367, 20, 8, 39, 2, 5, 3, 1, 'sintetico'),
(368, 12, -1, 23, 1, 1, 2, 1, 'sintetico'),
(369, 0, 2, 33, 0, 0, 2, 0, 'sintetico'),
(370, 0, 2, 51, 2, 5, 4, 1, 'sintetico'),
(371, 5, 16, 20, 4, 5, 3, 0, 'sintetico'),
(372, 3, -3, 40, 3, 3, 1, 1, 'sintetico'),
(373, 8, 1, 18, 2, 4, 0, 1, 'sintetico'),
(374, 8, 2, 42, 1, 4, 0, 1, 'sintetico'),
(375, 1, 11, 47, 1, 5, 2, 0, 'sintetico'),
(376, 18, 6, 9, 1, 1, 4, 0, 'sintetico'),
(377, 8, 24, 21, 2, 0, 4, 0, 'sintetico'),
(378, 9, -2, 46, 3, 4, 4, 1, 'sintetico'),
(379, 10, 0, 37, 2, 1, 3, 1, 'sintetico'),
(380, 15, -3, 19, 0, 2, 4, 1, 'sintetico'),
(381, 15, 2, 4, 1, 5, 1, 0, 'sintetico'),
(382, 13, 6, 63, 1, 5, 0, 1, 'sintetico'),
(383, 16, 23, 24, 4, 3, 2, 0, 'sintetico'),
(384, 18, 23, 23, 0, 0, 1, 0, 'sintetico'),
(385, 5, 24, 54, 0, 1, 2, 0, 'sintetico'),
(386, 18, 21, 11, 2, 5, 1, 0, 'sintetico'),
(387, 11, 9, 46, 4, 2, 3, 1, 'sintetico'),
(388, 2, -1, 44, 4, 5, 1, 1, 'sintetico'),
(389, 9, 18, 27, 4, 0, 3, 0, 'sintetico'),
(390, 16, 1, 63, 4, 0, 0, 1, 'sintetico'),
(391, 7, 18, 50, 3, 1, 0, 0, 'sintetico'),
(392, 17, 13, 60, 2, 2, 2, 1, 'sintetico'),
(393, 5, 3, 44, 3, 3, 1, 1, 'sintetico'),
(394, 10, 19, 64, 3, 3, 2, 1, 'sintetico'),
(395, 19, -3, 43, 1, 1, 3, 1, 'sintetico'),
(396, 14, 5, 15, 0, 4, 3, 0, 'sintetico'),
(397, 11, 4, 32, 3, 5, 1, 1, 'sintetico'),
(398, 7, 9, 20, 0, 5, 4, 0, 'sintetico'),
(399, 19, -2, 55, 0, 2, 4, 1, 'sintetico'),
(400, 8, 10, 59, 4, 1, 1, 1, 'sintetico'),
(401, 6, 10, 5, 4, 1, 0, 0, 'sintetico'),
(402, 9, 5, 57, 4, 1, 1, 1, 'sintetico'),
(403, 0, 19, 54, 4, 4, 4, 0, 'sintetico'),
(404, 12, 16, 27, 2, 1, 3, 0, 'sintetico'),
(405, 20, 3, 65, 1, 0, 0, 1, 'sintetico'),
(406, 14, 7, 62, 1, 1, 2, 0, 'sintetico'),
(407, 2, 14, 21, 2, 2, 0, 0, 'sintetico'),
(408, 15, 4, 12, 2, 3, 2, 0, 'sintetico'),
(409, 13, 7, 44, 3, 5, 3, 1, 'sintetico'),
(410, 19, 13, 47, 3, 4, 2, 1, 'sintetico'),
(411, 0, 18, 64, 0, 3, 4, 0, 'sintetico'),
(412, 8, 19, 57, 2, 0, 0, 0, 'sintetico'),
(413, 17, 10, 14, 3, 3, 2, 0, 'sintetico'),
(414, 9, 7, 5, 1, 1, 0, 1, 'sintetico'),
(415, 12, 12, 51, 0, 1, 1, 1, 'sintetico'),
(416, 8, 14, 16, 2, 4, 1, 0, 'sintetico'),
(417, 18, 15, 5, 1, 3, 4, 0, 'sintetico'),
(418, 15, 1, 64, 1, 4, 0, 1, 'sintetico'),
(419, 15, 11, 32, 1, 3, 1, 1, 'sintetico'),
(420, 3, 17, 3, 0, 5, 2, 0, 'sintetico'),
(421, 5, -1, 27, 1, 0, 3, 0, 'sintetico'),
(422, 3, 23, 59, 0, 3, 3, 0, 'sintetico'),
(423, 17, 8, 5, 2, 4, 3, 1, 'sintetico'),
(424, 13, 17, 35, 3, 4, 0, 1, 'sintetico'),
(425, 1, 3, 51, 1, 1, 4, 0, 'sintetico'),
(426, 13, 24, 13, 2, 1, 4, 0, 'sintetico'),
(427, 17, 17, 34, 0, 4, 3, 1, 'sintetico'),
(428, 9, -1, 57, 3, 3, 3, 0, 'sintetico'),
(429, 4, 11, 23, 3, 5, 1, 1, 'sintetico'),
(430, 11, 14, 31, 4, 5, 4, 0, 'sintetico'),
(431, 6, 22, 11, 4, 4, 3, 0, 'sintetico'),
(432, 12, 4, 1, 2, 4, 3, 0, 'sintetico'),
(433, 17, -1, 65, 0, 5, 2, 1, 'sintetico'),
(434, 18, 17, 60, 4, 1, 2, 0, 'sintetico'),
(435, 3, 22, 7, 3, 0, 2, 0, 'sintetico'),
(436, 10, 13, 38, 0, 2, 2, 0, 'sintetico'),
(437, 2, 9, 62, 1, 4, 1, 0, 'sintetico'),
(438, 20, 7, 15, 2, 4, 2, 1, 'sintetico'),
(439, 12, 25, 52, 2, 2, 2, 0, 'sintetico'),
(440, 11, 2, 26, 1, 3, 0, 0, 'sintetico'),
(441, 16, 4, 27, 3, 0, 0, 1, 'sintetico'),
(442, 14, 21, 21, 0, 3, 1, 0, 'sintetico'),
(443, 12, -1, 56, 2, 1, 3, 1, 'sintetico'),
(444, 6, -2, 9, 0, 1, 2, 0, 'sintetico'),
(445, 15, -1, 17, 0, 1, 2, 1, 'sintetico'),
(446, 6, 18, 56, 2, 3, 0, 0, 'sintetico'),
(447, 7, 14, 12, 4, 3, 0, 0, 'sintetico'),
(448, 20, 4, 50, 0, 1, 3, 1, 'sintetico'),
(449, 13, 2, 13, 3, 3, 1, 1, 'sintetico'),
(450, 19, 4, 12, 0, 5, 4, 0, 'sintetico'),
(451, 17, 10, 17, 0, 1, 2, 0, 'sintetico'),
(452, 4, 20, 65, 3, 0, 2, 0, 'sintetico'),
(453, 6, 23, 20, 2, 4, 1, 0, 'sintetico'),
(454, 3, 10, 4, 0, 2, 0, 0, 'sintetico'),
(455, 7, 13, 63, 1, 1, 3, 0, 'sintetico'),
(456, 20, 24, 43, 3, 4, 1, 1, 'sintetico'),
(457, 16, 17, 62, 1, 4, 2, 1, 'sintetico'),
(458, 9, 2, 1, 3, 1, 0, 0, 'sintetico'),
(459, 1, 0, 61, 1, 2, 1, 1, 'sintetico'),
(460, 1, 24, 20, 4, 1, 3, 0, 'sintetico'),
(461, 19, 10, 41, 3, 2, 0, 1, 'sintetico'),
(462, 13, -3, 61, 4, 0, 2, 1, 'sintetico'),
(463, 8, 19, 11, 2, 2, 3, 0, 'sintetico'),
(464, 18, 19, 50, 3, 2, 0, 0, 'sintetico'),
(465, 12, 5, 6, 0, 1, 4, 0, 'sintetico'),
(466, 5, 9, 41, 3, 3, 0, 0, 'sintetico'),
(467, 15, 11, 29, 4, 0, 1, 1, 'sintetico'),
(468, 17, 18, 17, 4, 2, 4, 1, 'sintetico'),
(469, 10, 11, 28, 1, 4, 3, 1, 'sintetico'),
(470, 12, 9, 41, 3, 2, 4, 0, 'sintetico'),
(471, 17, -1, 35, 3, 5, 4, 1, 'sintetico'),
(472, 14, -2, 54, 3, 0, 3, 1, 'sintetico'),
(473, 20, 15, 35, 2, 1, 1, 1, 'sintetico'),
(474, 1, 23, 38, 2, 1, 2, 0, 'sintetico'),
(475, 1, 18, 25, 1, 4, 2, 0, 'sintetico'),
(476, 4, 7, 64, 3, 0, 2, 1, 'sintetico'),
(477, 4, 19, 29, 4, 4, 0, 0, 'sintetico'),
(478, 9, -2, 45, 3, 4, 4, 1, 'sintetico'),
(479, 13, 14, 23, 1, 0, 1, 0, 'sintetico'),
(480, 9, 17, 40, 1, 1, 0, 0, 'sintetico'),
(481, 16, 7, 18, 2, 0, 2, 0, 'sintetico'),
(482, 19, 7, 34, 2, 3, 2, 1, 'sintetico'),
(483, 15, 19, 53, 0, 4, 0, 1, 'sintetico'),
(484, 5, 9, 6, 3, 0, 0, 0, 'sintetico'),
(485, 15, 6, 38, 3, 1, 1, 1, 'sintetico'),
(486, 7, 5, 19, 2, 1, 3, 1, 'sintetico'),
(487, 2, 11, 14, 4, 5, 1, 0, 'sintetico'),
(488, 7, 18, 18, 2, 5, 1, 1, 'sintetico'),
(489, 2, 22, 32, 3, 1, 0, 0, 'sintetico'),
(490, 3, 22, 17, 3, 3, 1, 0, 'sintetico'),
(491, 7, 18, 15, 3, 4, 0, 0, 'sintetico'),
(492, 16, 22, 40, 2, 4, 4, 1, 'sintetico'),
(493, 1, 13, 36, 4, 5, 1, 0, 'sintetico'),
(494, 2, 5, 2, 0, 4, 2, 0, 'sintetico'),
(495, 7, 20, 64, 0, 3, 2, 0, 'sintetico'),
(496, 18, 25, 11, 1, 5, 0, 0, 'sintetico'),
(497, 5, 1, 34, 3, 5, 1, 1, 'sintetico'),
(498, 2, 13, 12, 1, 4, 3, 0, 'sintetico'),
(499, 9, 13, 54, 0, 1, 1, 1, 'sintetico'),
(500, 10, 18, 26, 0, 3, 3, 0, 'sintetico'),
(501, 20, 16, 17, 4, 1, 0, 0, 'sintetico'),
(502, 2, 18, 11, 4, 4, 3, 1, 'sintetico'),
(503, 5, 8, 18, 1, 2, 4, 0, 'sintetico'),
(504, 7, 15, 47, 2, 4, 2, 1, 'sintetico'),
(505, 15, 23, 36, 4, 4, 2, 0, 'sintetico'),
(506, 5, -2, 15, 0, 3, 0, 0, 'sintetico'),
(507, 0, 14, 58, 1, 0, 4, 0, 'sintetico'),
(508, 18, 19, 19, 1, 0, 3, 0, 'sintetico'),
(509, 6, 11, 23, 0, 3, 3, 1, 'sintetico'),
(510, 17, 3, 7, 4, 2, 2, 1, 'sintetico'),
(511, 8, 3, 18, 0, 0, 0, 0, 'sintetico'),
(512, 6, 15, 36, 3, 4, 1, 0, 'sintetico'),
(513, 15, 0, 13, 4, 4, 4, 1, 'sintetico'),
(514, 17, 6, 49, 4, 1, 1, 1, 'sintetico'),
(515, 16, 6, 54, 2, 3, 2, 1, 'sintetico'),
(516, 17, 8, 35, 0, 2, 2, 0, 'sintetico'),
(517, 2, 22, 11, 2, 0, 2, 0, 'sintetico'),
(518, 7, 24, 35, 2, 3, 1, 0, 'sintetico'),
(519, 11, 23, 38, 2, 1, 2, 1, 'sintetico'),
(520, 7, 14, 6, 4, 0, 2, 0, 'sintetico'),
(521, 7, 9, 12, 2, 4, 4, 0, 'sintetico'),
(522, 4, 17, 10, 3, 4, 2, 0, 'sintetico'),
(523, 7, 4, 33, 0, 3, 0, 1, 'sintetico'),
(524, 19, 4, 28, 3, 0, 3, 1, 'sintetico'),
(525, 12, 23, 49, 0, 1, 4, 0, 'sintetico'),
(526, 8, 3, 50, 2, 5, 1, 1, 'sintetico'),
(527, 20, 1, 2, 4, 1, 3, 1, 'sintetico'),
(528, 3, 14, 28, 1, 2, 4, 0, 'sintetico'),
(529, 20, 23, 29, 4, 1, 2, 0, 'sintetico'),
(530, 6, 10, 23, 0, 1, 0, 0, 'sintetico'),
(531, 19, 14, 46, 0, 1, 1, 0, 'sintetico'),
(532, 6, 12, 34, 1, 1, 2, 0, 'sintetico'),
(533, 5, 12, 31, 3, 3, 1, 0, 'sintetico'),
(534, 5, -3, 27, 2, 3, 2, 1, 'sintetico'),
(535, 2, 5, 50, 4, 0, 2, 1, 'sintetico'),
(536, 16, -2, 23, 0, 3, 3, 0, 'sintetico'),
(537, 19, 11, 42, 0, 5, 2, 0, 'sintetico'),
(538, 8, 4, 11, 1, 4, 0, 1, 'sintetico'),
(539, 5, 19, 58, 1, 3, 3, 0, 'sintetico'),
(540, 1, 23, 21, 3, 4, 1, 0, 'sintetico'),
(541, 2, 14, 27, 3, 1, 0, 0, 'sintetico'),
(542, 13, 7, 51, 3, 2, 0, 1, 'sintetico'),
(543, 11, -3, 48, 0, 2, 1, 1, 'sintetico'),
(544, 3, 10, 8, 1, 2, 3, 0, 'sintetico'),
(545, 1, 13, 52, 1, 5, 0, 1, 'sintetico'),
(546, 11, 21, 60, 1, 0, 4, 0, 'sintetico'),
(547, 11, 19, 9, 3, 5, 2, 1, 'sintetico'),
(548, 18, 7, 36, 1, 3, 2, 1, 'sintetico'),
(549, 16, 9, 53, 3, 4, 0, 1, 'sintetico'),
(550, 18, 3, 50, 3, 3, 2, 1, 'sintetico'),
(551, 7, 6, 7, 3, 1, 3, 1, 'sintetico'),
(552, 1, -2, 28, 1, 3, 2, 1, 'sintetico'),
(553, 20, 2, 10, 3, 5, 2, 1, 'sintetico'),
(554, 4, 17, 56, 0, 1, 2, 0, 'sintetico'),
(555, 13, 18, 59, 1, 2, 0, 0, 'sintetico'),
(556, 2, 22, 1, 4, 2, 1, 0, 'sintetico'),
(557, 13, 7, 34, 3, 4, 2, 1, 'sintetico'),
(558, 19, 23, 2, 3, 0, 4, 1, 'sintetico'),
(559, 5, 11, 62, 0, 0, 3, 0, 'sintetico'),
(560, 20, -3, 39, 4, 0, 4, 1, 'sintetico'),
(561, 13, 16, 46, 3, 5, 1, 1, 'sintetico'),
(562, 0, 14, 49, 1, 2, 4, 0, 'sintetico'),
(563, 14, 25, 33, 1, 2, 1, 0, 'sintetico'),
(564, 6, 19, 30, 2, 1, 1, 0, 'sintetico'),
(565, 10, 21, 21, 3, 0, 1, 0, 'sintetico'),
(566, 2, 25, 17, 1, 3, 2, 0, 'sintetico'),
(567, 19, 6, 60, 4, 3, 4, 1, 'sintetico'),
(568, 7, -1, 44, 0, 5, 1, 0, 'sintetico'),
(569, 0, 9, 25, 2, 2, 1, 0, 'sintetico'),
(570, 1, 0, 50, 3, 4, 3, 1, 'sintetico'),
(571, 17, 20, 8, 1, 4, 2, 0, 'sintetico'),
(572, 18, 6, 17, 1, 1, 2, 1, 'sintetico'),
(573, 9, 24, 47, 4, 4, 4, 0, 'sintetico'),
(574, 13, 12, 42, 2, 2, 4, 0, 'sintetico'),
(575, 6, 17, 5, 4, 0, 4, 0, 'sintetico'),
(576, 20, 10, 12, 1, 3, 1, 1, 'sintetico'),
(577, 19, 5, 56, 1, 0, 3, 1, 'sintetico'),
(578, 17, 7, 5, 3, 3, 3, 0, 'sintetico'),
(579, 7, 7, 15, 4, 5, 2, 0, 'sintetico'),
(580, 6, -3, 16, 3, 1, 0, 0, 'sintetico'),
(581, 0, 20, 21, 4, 0, 4, 0, 'sintetico'),
(582, 13, 18, 1, 3, 1, 0, 0, 'sintetico'),
(583, 10, 0, 32, 4, 2, 2, 1, 'sintetico'),
(584, 7, 0, 59, 1, 4, 4, 1, 'sintetico'),
(585, 13, 2, 33, 2, 2, 4, 1, 'sintetico'),
(586, 8, 0, 15, 2, 5, 2, 1, 'sintetico'),
(587, 19, 0, 64, 3, 3, 4, 1, 'sintetico'),
(588, 14, 1, 58, 3, 5, 0, 1, 'sintetico'),
(589, 14, 1, 44, 3, 3, 3, 1, 'sintetico'),
(590, 8, 23, 22, 4, 2, 1, 0, 'sintetico'),
(591, 12, 11, 14, 2, 5, 1, 0, 'sintetico'),
(592, 16, 2, 12, 0, 5, 0, 1, 'sintetico'),
(593, 17, 23, 23, 0, 1, 1, 0, 'sintetico'),
(594, 10, 21, 40, 3, 5, 2, 0, 'sintetico'),
(595, 12, 18, 17, 1, 0, 4, 0, 'sintetico'),
(596, 11, 23, 52, 0, 4, 3, 0, 'sintetico'),
(597, 19, 8, 14, 3, 5, 3, 1, 'sintetico'),
(598, 12, 13, 31, 0, 0, 3, 0, 'sintetico'),
(599, 6, 12, 23, 4, 2, 4, 1, 'sintetico'),
(600, 11, 16, 1, 1, 0, 2, 0, 'sintetico'),
(601, 6, 23, 35, 2, 0, 3, 0, 'sintetico'),
(602, 3, 24, 52, 0, 2, 4, 0, 'sintetico'),
(603, 0, 15, 35, 3, 4, 3, 0, 'sintetico'),
(604, 5, 24, 19, 3, 3, 3, 0, 'sintetico'),
(605, 12, 7, 19, 2, 0, 3, 0, 'sintetico'),
(606, 0, 6, 10, 3, 3, 2, 0, 'sintetico'),
(607, 18, 18, 53, 2, 1, 3, 1, 'sintetico'),
(608, 11, 23, 46, 0, 0, 2, 0, 'sintetico'),
(609, 0, 9, 16, 2, 3, 0, 0, 'sintetico'),
(610, 10, 20, 55, 2, 5, 0, 0, 'sintetico'),
(611, 4, 3, 27, 4, 5, 4, 1, 'sintetico'),
(612, 12, 23, 62, 2, 5, 3, 1, 'sintetico'),
(613, 7, 19, 59, 0, 3, 1, 0, 'sintetico'),
(614, 20, 8, 56, 2, 2, 1, 1, 'sintetico'),
(615, 3, 13, 1, 3, 0, 3, 0, 'sintetico'),
(616, 10, 5, 2, 0, 4, 0, 0, 'sintetico'),
(617, 12, 12, 22, 2, 3, 0, 0, 'sintetico'),
(618, 13, 8, 64, 3, 2, 2, 1, 'sintetico'),
(619, 9, -3, 8, 1, 0, 0, 0, 'sintetico'),
(620, 20, 10, 37, 3, 3, 1, 1, 'sintetico'),
(621, 0, 11, 12, 1, 3, 1, 0, 'sintetico'),
(622, 12, -3, 59, 1, 3, 2, 1, 'sintetico'),
(623, 10, 18, 14, 1, 5, 2, 0, 'sintetico'),
(624, 2, 23, 55, 4, 3, 4, 1, 'sintetico'),
(625, 9, 21, 37, 0, 4, 2, 0, 'sintetico'),
(626, 0, 25, 42, 2, 1, 4, 0, 'sintetico'),
(627, 10, 10, 1, 3, 3, 3, 1, 'sintetico'),
(628, 0, 0, 34, 0, 2, 4, 0, 'sintetico'),
(629, 6, 0, 2, 4, 3, 4, 0, 'sintetico'),
(630, 0, 10, 58, 4, 2, 4, 1, 'sintetico'),
(631, 2, 18, 22, 1, 4, 3, 0, 'sintetico'),
(632, 16, 24, 60, 4, 1, 1, 1, 'sintetico'),
(633, 12, 8, 2, 1, 3, 4, 0, 'sintetico'),
(634, 12, -3, 23, 3, 5, 2, 1, 'sintetico'),
(635, 13, 3, 10, 1, 0, 1, 1, 'sintetico'),
(636, 18, 13, 35, 3, 3, 0, 0, 'sintetico'),
(637, 2, 6, 28, 2, 2, 2, 0, 'sintetico'),
(638, 5, 6, 43, 3, 0, 2, 0, 'sintetico'),
(639, 7, 12, 20, 1, 1, 3, 0, 'sintetico'),
(640, 14, 21, 9, 0, 0, 2, 0, 'sintetico'),
(641, 1, -1, 65, 3, 4, 0, 1, 'sintetico'),
(642, 0, -2, 61, 4, 2, 1, 1, 'sintetico'),
(643, 18, 3, 6, 2, 1, 3, 0, 'sintetico'),
(644, 10, 7, 3, 3, 0, 0, 0, 'sintetico'),
(645, 11, -2, 49, 4, 4, 1, 1, 'sintetico'),
(646, 12, 17, 25, 2, 3, 4, 0, 'sintetico'),
(647, 6, 24, 10, 4, 0, 2, 0, 'sintetico'),
(648, 8, 20, 5, 4, 4, 1, 1, 'sintetico'),
(649, 20, 3, 62, 0, 1, 3, 1, 'sintetico'),
(650, 11, 14, 30, 3, 2, 1, 0, 'sintetico'),
(651, 17, 11, 12, 0, 5, 1, 0, 'sintetico'),
(652, 20, 19, 31, 2, 1, 0, 0, 'sintetico'),
(653, 3, 25, 27, 0, 4, 2, 0, 'sintetico'),
(654, 14, 19, 1, 0, 2, 2, 0, 'sintetico'),
(655, 7, 21, 19, 1, 2, 2, 0, 'sintetico'),
(656, 19, 24, 51, 0, 4, 3, 1, 'sintetico'),
(657, 14, -2, 34, 1, 0, 0, 1, 'sintetico'),
(658, 13, 1, 53, 0, 3, 2, 0, 'sintetico'),
(659, 0, 16, 11, 0, 2, 3, 0, 'sintetico'),
(660, 15, 12, 51, 3, 0, 4, 1, 'sintetico'),
(661, 7, 7, 45, 1, 5, 3, 1, 'sintetico'),
(662, 10, 23, 43, 3, 5, 0, 0, 'sintetico'),
(663, 6, 1, 58, 4, 4, 4, 1, 'sintetico'),
(664, 10, 12, 27, 4, 3, 4, 1, 'sintetico'),
(665, 8, 12, 55, 0, 5, 4, 1, 'sintetico'),
(666, 16, -2, 36, 0, 1, 4, 1, 'sintetico'),
(667, 13, 20, 18, 1, 4, 2, 0, 'sintetico'),
(668, 18, 13, 28, 4, 1, 3, 1, 'sintetico'),
(669, 6, 16, 50, 3, 5, 1, 1, 'sintetico'),
(670, 1, -3, 10, 1, 3, 4, 1, 'sintetico'),
(671, 8, 24, 59, 1, 0, 0, 0, 'sintetico'),
(672, 10, -2, 47, 1, 5, 0, 1, 'sintetico'),
(673, 19, 4, 30, 0, 5, 4, 1, 'sintetico'),
(674, 3, 22, 55, 1, 3, 1, 0, 'sintetico'),
(675, 1, 13, 15, 2, 3, 2, 0, 'sintetico'),
(676, 3, 12, 24, 1, 3, 3, 0, 'sintetico'),
(677, 2, -3, 47, 4, 4, 2, 1, 'sintetico'),
(678, 19, 17, 26, 3, 4, 4, 1, 'sintetico'),
(679, 12, 18, 7, 0, 5, 1, 0, 'sintetico'),
(680, 18, 5, 51, 0, 5, 4, 1, 'sintetico'),
(681, 11, -3, 42, 3, 2, 0, 1, 'sintetico'),
(682, 17, 2, 56, 1, 5, 4, 1, 'sintetico'),
(683, 11, 1, 2, 1, 0, 0, 1, 'sintetico'),
(684, 4, 25, 21, 2, 3, 3, 0, 'sintetico'),
(685, 3, 14, 54, 2, 5, 4, 1, 'sintetico'),
(686, 11, 23, 7, 1, 5, 1, 0, 'sintetico'),
(687, 10, 9, 59, 4, 4, 2, 1, 'sintetico'),
(688, 16, 3, 22, 0, 3, 1, 1, 'sintetico'),
(689, 13, 16, 1, 2, 1, 4, 0, 'sintetico'),
(690, 8, 19, 43, 4, 1, 2, 0, 'sintetico'),
(691, 6, -1, 30, 2, 5, 2, 1, 'sintetico'),
(692, 20, 21, 4, 1, 1, 4, 0, 'sintetico'),
(693, 9, 10, 23, 3, 1, 3, 0, 'sintetico'),
(694, 13, 5, 42, 0, 2, 4, 1, 'sintetico'),
(695, 16, 13, 22, 3, 5, 4, 1, 'sintetico'),
(696, 8, 22, 39, 0, 3, 0, 0, 'sintetico'),
(697, 7, 1, 34, 2, 0, 2, 1, 'sintetico'),
(698, 4, 10, 20, 3, 3, 0, 0, 'sintetico'),
(699, 20, 12, 41, 1, 4, 4, 1, 'sintetico'),
(700, 0, 18, 10, 4, 5, 3, 0, 'sintetico'),
(701, 6, -3, 27, 1, 5, 0, 0, 'sintetico'),
(702, 13, 11, 41, 0, 4, 4, 0, 'sintetico'),
(703, 3, 20, 13, 3, 4, 3, 0, 'sintetico'),
(704, 20, 16, 15, 2, 5, 3, 1, 'sintetico'),
(705, 9, -1, 36, 3, 3, 2, 1, 'sintetico'),
(706, 4, 5, 41, 4, 1, 2, 1, 'sintetico'),
(707, 9, 24, 10, 1, 4, 0, 0, 'sintetico'),
(708, 0, -1, 30, 4, 5, 1, 1, 'sintetico'),
(709, 15, 7, 8, 3, 5, 3, 1, 'sintetico'),
(710, 1, 9, 21, 2, 0, 0, 0, 'sintetico'),
(711, 11, 24, 20, 1, 3, 4, 1, 'sintetico'),
(712, 5, 2, 8, 2, 0, 3, 0, 'sintetico'),
(713, 6, 9, 54, 4, 3, 4, 1, 'sintetico'),
(714, 9, 17, 5, 0, 0, 4, 0, 'sintetico'),
(715, 7, 18, 46, 3, 1, 0, 0, 'sintetico'),
(716, 20, 21, 28, 4, 0, 3, 0, 'sintetico'),
(717, 8, 1, 55, 3, 5, 0, 1, 'sintetico'),
(718, 12, 16, 8, 4, 3, 1, 0, 'sintetico'),
(719, 19, 25, 29, 3, 4, 2, 1, 'sintetico'),
(720, 0, -3, 22, 1, 0, 3, 0, 'sintetico'),
(721, 8, 8, 19, 1, 1, 3, 0, 'sintetico'),
(722, 4, 4, 50, 2, 5, 4, 1, 'sintetico'),
(723, 10, -1, 2, 3, 0, 0, 0, 'sintetico'),
(724, 10, 14, 2, 4, 1, 1, 0, 'sintetico'),
(725, 8, -2, 31, 1, 5, 3, 1, 'sintetico'),
(726, 20, 0, 38, 4, 2, 0, 1, 'sintetico'),
(727, 18, 3, 27, 1, 3, 1, 1, 'sintetico'),
(728, 8, 4, 65, 2, 4, 2, 1, 'sintetico'),
(729, 9, 22, 48, 0, 0, 4, 0, 'sintetico'),
(730, 12, 24, 45, 2, 0, 3, 0, 'sintetico'),
(731, 18, -1, 60, 1, 4, 1, 1, 'sintetico'),
(732, 3, 8, 11, 4, 5, 4, 1, 'sintetico'),
(733, 16, 21, 29, 0, 4, 2, 0, 'sintetico'),
(734, 9, 11, 31, 2, 0, 3, 1, 'sintetico'),
(735, 16, 14, 60, 1, 2, 3, 1, 'sintetico'),
(736, 9, 0, 7, 3, 1, 0, 1, 'sintetico'),
(737, 18, 3, 49, 0, 0, 3, 1, 'sintetico'),
(738, 2, -1, 65, 4, 0, 2, 1, 'sintetico'),
(739, 12, 4, 13, 1, 0, 0, 0, 'sintetico'),
(740, 9, 15, 23, 2, 3, 2, 0, 'sintetico'),
(741, 6, 17, 47, 2, 0, 0, 0, 'sintetico'),
(742, 16, 14, 30, 3, 3, 4, 0, 'sintetico'),
(743, 13, 10, 61, 3, 0, 0, 1, 'sintetico'),
(744, 14, 21, 40, 4, 4, 3, 1, 'sintetico'),
(745, 16, 9, 12, 4, 0, 3, 1, 'sintetico'),
(746, 19, 18, 60, 3, 1, 4, 1, 'sintetico'),
(747, 17, 8, 12, 3, 0, 3, 1, 'sintetico'),
(748, 13, 13, 10, 2, 5, 0, 0, 'sintetico'),
(749, 5, 0, 11, 3, 1, 3, 1, 'sintetico'),
(750, 0, 25, 11, 4, 5, 0, 0, 'sintetico'),
(751, 13, 0, 30, 3, 2, 4, 1, 'sintetico'),
(752, 20, 23, 49, 0, 5, 3, 0, 'sintetico'),
(753, 17, 23, 27, 1, 3, 1, 0, 'sintetico'),
(754, 11, 6, 65, 0, 5, 2, 1, 'sintetico'),
(755, 8, 15, 8, 3, 5, 3, 0, 'sintetico'),
(756, 11, 25, 14, 2, 5, 0, 0, 'sintetico'),
(757, 16, 18, 15, 1, 5, 0, 0, 'sintetico'),
(758, 4, 7, 30, 0, 1, 2, 0, 'sintetico'),
(759, 15, 12, 1, 2, 1, 0, 0, 'sintetico'),
(760, 15, 24, 25, 1, 3, 4, 0, 'sintetico'),
(761, 13, 21, 36, 1, 0, 2, 0, 'sintetico'),
(762, 15, 24, 39, 4, 0, 0, 0, 'sintetico'),
(763, 15, 4, 53, 0, 1, 1, 1, 'sintetico'),
(764, 17, 6, 5, 4, 2, 0, 1, 'sintetico'),
(765, 17, 4, 9, 3, 5, 1, 1, 'sintetico'),
(766, 2, 18, 33, 0, 5, 0, 0, 'sintetico'),
(767, 5, 16, 57, 2, 3, 2, 1, 'sintetico'),
(768, 9, 0, 43, 0, 2, 1, 0, 'sintetico'),
(769, 1, 0, 51, 2, 1, 1, 1, 'sintetico'),
(770, 0, 10, 9, 4, 1, 1, 0, 'sintetico'),
(771, 17, 15, 17, 3, 4, 3, 0, 'sintetico'),
(772, 10, -1, 37, 3, 5, 4, 1, 'sintetico'),
(773, 9, 15, 50, 4, 1, 1, 1, 'sintetico'),
(774, 4, 20, 17, 1, 2, 3, 0, 'sintetico'),
(775, 15, 13, 11, 0, 0, 0, 0, 'sintetico'),
(776, 5, 20, 61, 3, 0, 1, 0, 'sintetico'),
(777, 3, 13, 23, 2, 1, 2, 0, 'sintetico'),
(778, 18, -2, 46, 0, 0, 0, 1, 'sintetico'),
(779, 13, -1, 47, 0, 5, 4, 1, 'sintetico'),
(780, 0, 0, 21, 3, 2, 0, 1, 'sintetico'),
(781, 2, 9, 22, 4, 2, 2, 0, 'sintetico'),
(782, 8, 0, 50, 2, 0, 4, 1, 'sintetico'),
(783, 12, 17, 8, 1, 2, 0, 0, 'sintetico'),
(784, 1, 14, 32, 3, 5, 0, 1, 'sintetico'),
(785, 17, 14, 45, 0, 4, 4, 1, 'sintetico'),
(786, 13, 2, 35, 0, 3, 2, 1, 'sintetico'),
(787, 7, 5, 65, 3, 2, 2, 1, 'sintetico'),
(788, 4, 14, 54, 1, 5, 3, 0, 'sintetico'),
(789, 2, 12, 11, 1, 3, 4, 0, 'sintetico'),
(790, 0, 20, 56, 2, 1, 2, 0, 'sintetico'),
(791, 10, 4, 36, 0, 0, 0, 1, 'sintetico'),
(792, 15, 5, 37, 3, 0, 1, 1, 'sintetico'),
(793, 10, 2, 58, 2, 0, 0, 1, 'sintetico'),
(794, 10, -1, 34, 4, 0, 0, 1, 'sintetico'),
(795, 16, 19, 41, 0, 0, 3, 0, 'sintetico'),
(796, 15, 15, 36, 0, 3, 0, 0, 'sintetico'),
(797, 18, 15, 9, 3, 2, 0, 1, 'sintetico'),
(798, 9, 20, 15, 0, 0, 3, 0, 'sintetico'),
(799, 13, 7, 37, 0, 0, 0, 0, 'sintetico'),
(800, 7, -3, 6, 3, 2, 4, 1, 'sintetico'),
(801, 7, 7, 10, 2, 4, 1, 1, 'sintetico'),
(802, 12, 14, 15, 2, 5, 3, 0, 'sintetico'),
(803, 10, 15, 45, 2, 1, 2, 0, 'sintetico'),
(804, 16, 20, 59, 2, 2, 2, 0, 'sintetico'),
(805, 13, 4, 28, 0, 1, 2, 0, 'sintetico'),
(806, 0, 24, 33, 1, 5, 0, 0, 'sintetico'),
(807, 19, 2, 36, 1, 4, 4, 1, 'sintetico'),
(808, 12, -1, 23, 4, 1, 2, 1, 'sintetico'),
(809, 12, 12, 43, 1, 2, 1, 1, 'sintetico'),
(810, 1, 1, 63, 0, 1, 4, 1, 'sintetico'),
(811, 3, 10, 49, 1, 5, 1, 0, 'sintetico'),
(812, 12, -2, 1, 3, 0, 3, 1, 'sintetico'),
(813, 15, 6, 49, 3, 5, 1, 1, 'sintetico'),
(814, 0, -3, 63, 2, 0, 4, 1, 'sintetico'),
(815, 4, 8, 8, 4, 0, 2, 0, 'sintetico'),
(816, 6, 16, 32, 4, 1, 3, 0, 'sintetico'),
(817, 17, 4, 9, 4, 5, 4, 1, 'sintetico'),
(818, 15, 19, 20, 2, 5, 2, 0, 'sintetico'),
(819, 3, 21, 64, 4, 1, 1, 0, 'sintetico'),
(820, 11, -2, 4, 0, 0, 4, 1, 'sintetico'),
(821, 16, 15, 37, 4, 2, 2, 0, 'sintetico'),
(822, 16, 15, 17, 2, 1, 1, 0, 'sintetico'),
(823, 0, 4, 60, 2, 1, 2, 1, 'sintetico'),
(824, 10, 4, 62, 0, 5, 2, 1, 'sintetico'),
(825, 5, 5, 18, 1, 5, 0, 1, 'sintetico'),
(826, 19, 9, 51, 2, 4, 3, 1, 'sintetico'),
(827, 1, 19, 5, 0, 1, 2, 0, 'sintetico'),
(828, 14, 14, 11, 1, 2, 1, 0, 'sintetico'),
(829, 2, 22, 28, 2, 0, 1, 0, 'sintetico'),
(830, 20, 22, 37, 0, 2, 2, 0, 'sintetico'),
(831, 0, 2, 2, 0, 3, 3, 0, 'sintetico'),
(832, 12, 19, 10, 2, 5, 3, 0, 'sintetico'),
(833, 1, 18, 48, 4, 5, 4, 0, 'sintetico'),
(834, 9, 11, 47, 3, 0, 2, 1, 'sintetico'),
(835, 9, 1, 50, 0, 2, 4, 1, 'sintetico'),
(836, 17, 10, 21, 2, 0, 4, 0, 'sintetico'),
(837, 6, 5, 11, 3, 4, 0, 0, 'sintetico'),
(838, 7, 12, 56, 4, 0, 2, 1, 'sintetico'),
(839, 20, 19, 14, 2, 2, 3, 0, 'sintetico'),
(840, 17, 16, 55, 3, 1, 3, 1, 'sintetico'),
(841, 12, 5, 14, 1, 0, 0, 1, 'sintetico'),
(842, 19, 11, 22, 0, 5, 1, 1, 'sintetico'),
(843, 5, 20, 43, 0, 3, 3, 0, 'sintetico'),
(844, 5, 25, 28, 0, 2, 0, 0, 'sintetico'),
(845, 10, 2, 30, 1, 1, 4, 1, 'sintetico'),
(846, 6, 19, 37, 0, 3, 1, 0, 'sintetico'),
(847, 18, 12, 5, 1, 4, 2, 0, 'sintetico'),
(848, 2, 9, 22, 4, 1, 0, 1, 'sintetico'),
(849, 14, 13, 2, 2, 1, 1, 0, 'sintetico'),
(850, 8, 5, 52, 1, 0, 3, 0, 'sintetico'),
(851, 17, 19, 42, 4, 3, 1, 0, 'sintetico'),
(852, 2, 20, 30, 2, 0, 2, 0, 'sintetico'),
(853, 0, 20, 55, 2, 5, 4, 0, 'sintetico'),
(854, 13, 15, 49, 4, 1, 1, 1, 'sintetico'),
(855, 20, 1, 11, 4, 5, 0, 1, 'sintetico'),
(856, 3, 1, 14, 3, 0, 1, 0, 'sintetico'),
(857, 12, 3, 57, 0, 0, 4, 1, 'sintetico'),
(858, 17, 18, 37, 3, 2, 2, 0, 'sintetico'),
(859, 15, 9, 64, 2, 3, 0, 1, 'sintetico'),
(860, 9, 6, 61, 4, 4, 3, 1, 'sintetico'),
(861, 3, 18, 46, 3, 0, 3, 0, 'sintetico'),
(862, 7, 19, 38, 4, 2, 1, 0, 'sintetico'),
(863, 3, -3, 34, 3, 4, 4, 1, 'sintetico'),
(864, 19, 5, 18, 0, 0, 3, 0, 'sintetico'),
(865, 20, 17, 54, 0, 5, 1, 1, 'sintetico'),
(866, 3, -3, 53, 1, 1, 4, 1, 'sintetico'),
(867, 7, 2, 35, 3, 2, 2, 1, 'sintetico'),
(868, 15, 14, 45, 4, 4, 3, 1, 'sintetico'),
(869, 0, 7, 29, 1, 4, 1, 1, 'sintetico'),
(870, 17, 24, 27, 3, 3, 3, 0, 'sintetico'),
(871, 7, 0, 12, 3, 5, 4, 1, 'sintetico'),
(872, 20, 5, 62, 4, 0, 0, 1, 'sintetico'),
(873, 20, 18, 46, 2, 5, 3, 1, 'sintetico'),
(874, 12, 6, 40, 3, 3, 1, 1, 'sintetico'),
(875, 10, 24, 12, 0, 4, 0, 0, 'sintetico'),
(876, 17, 19, 62, 1, 2, 3, 0, 'sintetico'),
(877, 4, 19, 14, 1, 5, 3, 0, 'sintetico'),
(878, 10, -1, 59, 4, 4, 0, 1, 'sintetico'),
(879, 10, 9, 39, 3, 1, 3, 1, 'sintetico'),
(880, 15, 12, 48, 2, 1, 3, 1, 'sintetico'),
(881, 16, 3, 53, 1, 3, 0, 1, 'sintetico'),
(882, 20, 22, 50, 4, 4, 0, 1, 'sintetico'),
(883, 9, 7, 18, 0, 3, 0, 0, 'sintetico'),
(884, 5, 10, 5, 1, 0, 0, 0, 'sintetico'),
(885, 6, 23, 27, 4, 4, 2, 0, 'sintetico'),
(886, 16, 24, 25, 2, 2, 3, 0, 'sintetico'),
(887, 0, 16, 31, 3, 0, 3, 0, 'sintetico'),
(888, 5, 9, 42, 2, 5, 4, 1, 'sintetico'),
(889, 11, 0, 15, 2, 3, 0, 1, 'sintetico'),
(890, 2, 18, 55, 1, 3, 2, 0, 'sintetico'),
(891, 16, 8, 65, 4, 1, 0, 1, 'sintetico'),
(892, 15, 15, 12, 2, 3, 3, 1, 'sintetico'),
(893, 5, 22, 62, 2, 1, 0, 0, 'sintetico'),
(894, 18, 10, 8, 0, 1, 4, 0, 'sintetico'),
(895, 16, 19, 14, 2, 5, 3, 1, 'sintetico'),
(896, 16, -2, 6, 0, 4, 3, 1, 'sintetico'),
(897, 16, -1, 65, 4, 1, 1, 1, 'sintetico'),
(898, 20, 15, 4, 0, 0, 2, 0, 'sintetico'),
(899, 2, 7, 21, 1, 2, 2, 1, 'sintetico'),
(900, 17, 5, 60, 4, 3, 1, 1, 'sintetico'),
(901, 17, 3, 19, 2, 2, 1, 1, 'sintetico'),
(902, 10, 25, 24, 2, 0, 3, 0, 'sintetico'),
(903, 13, 1, 47, 0, 5, 4, 1, 'sintetico'),
(904, 4, 25, 32, 1, 2, 4, 0, 'sintetico'),
(905, 6, 12, 56, 2, 4, 0, 1, 'sintetico'),
(906, 19, 24, 48, 1, 1, 4, 0, 'sintetico'),
(907, 13, 11, 1, 0, 0, 1, 0, 'sintetico'),
(908, 20, 25, 32, 0, 3, 1, 0, 'sintetico'),
(909, 4, 15, 14, 0, 3, 2, 0, 'sintetico'),
(910, 2, 25, 34, 1, 2, 3, 0, 'sintetico'),
(911, 20, 0, 30, 2, 1, 0, 1, 'sintetico'),
(912, 12, 12, 16, 1, 4, 4, 1, 'sintetico'),
(913, 19, 20, 59, 4, 5, 4, 1, 'sintetico'),
(914, 14, 16, 7, 1, 0, 2, 0, 'sintetico'),
(915, 9, 3, 61, 4, 1, 0, 1, 'sintetico'),
(916, 20, 22, 5, 4, 5, 3, 0, 'sintetico'),
(917, 1, 14, 64, 3, 5, 0, 1, 'sintetico'),
(918, 1, 6, 50, 2, 3, 3, 1, 'sintetico'),
(919, 5, 24, 56, 2, 1, 4, 0, 'sintetico'),
(920, 11, 7, 64, 0, 3, 1, 1, 'sintetico'),
(921, 8, 24, 6, 1, 1, 3, 0, 'sintetico'),
(922, 19, 15, 11, 2, 1, 1, 0, 'sintetico'),
(923, 16, 11, 30, 2, 4, 3, 1, 'sintetico'),
(924, 6, 8, 4, 0, 2, 1, 0, 'sintetico'),
(925, 4, -3, 9, 1, 0, 2, 1, 'sintetico'),
(926, 10, 24, 31, 1, 5, 0, 0, 'sintetico'),
(927, 12, 23, 63, 3, 2, 2, 0, 'sintetico'),
(928, 4, 3, 19, 0, 4, 4, 0, 'sintetico'),
(929, 16, 25, 55, 1, 5, 1, 0, 'sintetico'),
(930, 0, 5, 35, 2, 5, 2, 0, 'sintetico'),
(931, 14, 7, 12, 3, 3, 2, 0, 'sintetico'),
(932, 6, 21, 50, 0, 3, 0, 1, 'sintetico'),
(933, 1, 5, 51, 0, 2, 0, 0, 'sintetico'),
(934, 0, 8, 1, 2, 5, 2, 0, 'sintetico'),
(935, 13, 23, 42, 4, 5, 1, 0, 'sintetico'),
(936, 18, 6, 40, 2, 4, 1, 1, 'sintetico'),
(937, 18, 23, 24, 2, 0, 3, 0, 'sintetico'),
(938, 17, 10, 29, 0, 3, 4, 0, 'sintetico'),
(939, 3, 13, 52, 1, 4, 1, 0, 'sintetico'),
(940, 20, 19, 50, 1, 4, 1, 0, 'sintetico'),
(941, 1, 5, 27, 1, 0, 1, 1, 'sintetico'),
(942, 7, 18, 10, 2, 5, 4, 0, 'sintetico'),
(943, 18, 16, 38, 4, 2, 4, 1, 'sintetico'),
(944, 9, 16, 47, 3, 3, 4, 1, 'sintetico'),
(945, 9, 22, 22, 3, 3, 1, 0, 'sintetico'),
(946, 13, 9, 9, 4, 4, 2, 1, 'sintetico'),
(947, 16, 13, 37, 4, 0, 0, 0, 'sintetico'),
(948, 12, 5, 29, 2, 4, 3, 1, 'sintetico'),
(949, 15, 25, 19, 2, 0, 4, 0, 'sintetico'),
(950, 4, -2, 6, 1, 2, 2, 0, 'sintetico'),
(951, 14, 20, 46, 3, 1, 0, 0, 'sintetico'),
(952, 1, -2, 51, 0, 5, 3, 1, 'sintetico'),
(953, 12, 25, 11, 3, 2, 4, 0, 'sintetico'),
(954, 19, 3, 16, 4, 4, 0, 1, 'sintetico'),
(955, 17, -1, 52, 3, 0, 0, 1, 'sintetico'),
(956, 0, 3, 48, 2, 4, 3, 1, 'sintetico'),
(957, 16, 9, 32, 1, 4, 1, 1, 'sintetico'),
(958, 7, 19, 39, 4, 4, 3, 1, 'sintetico'),
(959, 12, 2, 43, 4, 3, 3, 1, 'sintetico'),
(960, 9, 15, 61, 2, 4, 1, 1, 'sintetico'),
(961, 6, 19, 38, 4, 4, 1, 0, 'sintetico'),
(962, 1, 0, 8, 4, 5, 3, 1, 'sintetico'),
(963, 19, 23, 34, 0, 5, 0, 0, 'sintetico'),
(964, 10, 0, 62, 3, 2, 0, 1, 'sintetico'),
(965, 15, 1, 41, 3, 3, 0, 1, 'sintetico'),
(966, 3, 11, 51, 0, 0, 0, 0, 'sintetico'),
(967, 13, 20, 16, 4, 5, 4, 1, 'sintetico'),
(968, 17, 23, 1, 0, 3, 1, 0, 'sintetico'),
(969, 0, 12, 32, 1, 3, 0, 0, 'sintetico'),
(970, 13, 14, 50, 4, 5, 0, 1, 'sintetico'),
(971, 10, 19, 26, 0, 0, 0, 0, 'sintetico'),
(972, 6, 25, 31, 2, 2, 2, 0, 'sintetico'),
(973, 0, 7, 57, 3, 5, 1, 1, 'sintetico'),
(974, 4, 23, 44, 1, 1, 4, 0, 'sintetico'),
(975, 12, -2, 37, 4, 2, 1, 1, 'sintetico'),
(976, 7, -2, 11, 0, 4, 3, 1, 'sintetico'),
(977, 13, -2, 54, 0, 2, 2, 1, 'sintetico'),
(978, 6, 21, 12, 2, 5, 4, 0, 'sintetico'),
(979, 6, 3, 63, 1, 5, 2, 1, 'sintetico'),
(980, 7, 25, 25, 1, 3, 4, 0, 'sintetico'),
(981, 3, -3, 46, 3, 4, 4, 1, 'sintetico'),
(982, 15, -3, 63, 2, 1, 0, 1, 'sintetico'),
(983, 20, 3, 40, 2, 5, 3, 1, 'sintetico'),
(984, 7, 9, 2, 1, 0, 0, 0, 'sintetico'),
(985, 2, 2, 51, 0, 2, 3, 1, 'sintetico'),
(986, 2, 20, 55, 2, 2, 0, 0, 'sintetico'),
(987, 8, 14, 18, 2, 2, 1, 0, 'sintetico'),
(988, 6, 24, 52, 2, 2, 0, 0, 'sintetico'),
(989, 14, 8, 2, 1, 5, 4, 0, 'sintetico'),
(990, 10, 17, 24, 1, 2, 0, 0, 'sintetico'),
(991, 6, 13, 23, 4, 2, 4, 1, 'sintetico'),
(992, 0, 3, 7, 3, 4, 4, 1, 'sintetico'),
(993, 11, 2, 26, 2, 0, 4, 0, 'sintetico'),
(994, 7, 19, 49, 1, 5, 2, 0, 'sintetico'),
(995, 8, 9, 2, 4, 0, 3, 1, 'sintetico'),
(996, 20, 20, 10, 1, 0, 1, 0, 'sintetico'),
(997, 17, 5, 65, 2, 0, 1, 1, 'sintetico'),
(998, 7, 13, 19, 3, 5, 2, 1, 'sintetico'),
(999, 3, -1, 9, 4, 5, 0, 1, 'sintetico'),
(1000, 12, 8, 55, 4, 5, 1, 1, 'sintetico');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `path` varchar(100) DEFAULT NULL,
  `hash` char(64) DEFAULT NULL,
  `created` datetime DEFAULT current_timestamp(),
  `content` longblob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `documents`
--

INSERT INTO `documents` (`id`, `case_id`, `name`, `path`, `hash`, `created`, `content`) VALUES
(1, 1, 'expediente_1.pdf', 'db', '8385a02f174c87f1825a5f135327375d0bcfd8097d21b5d75e47ef013218d3fe', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c202f54797065202f436174616c6f67202f5061676573203220302052203e3e656e646f626a0a322030206f626a3c3c202f54797065202f5061676573202f4b696473205b33203020525d202f436f756e742031203e3e656e646f626a0a332030206f626a3c3c202f54797065202f50616765202f506172656e74203220302052202f4d65646961426f78205b30203020353935203834325d202f5265736f7572636573203c3c202f466f6e74203c3c202f4631203420302052203e3e203e3e202f436f6e74656e7473203520302052203e3e656e646f626a0a342030206f626a3c3c202f54797065202f466f6e74202f53756274797065202f5479706531202f42617365466f6e74202f48656c766574696361202f456e636f64696e67202f57696e416e7369456e636f64696e67203e3e656e646f626a0a352030206f626a3c3c202f4c656e67746820333434203e3e73747265616d0a4254202f46312031322054662035302037363020546420284d554e49434950414c494441442050524f56494e4349414c204445205941552920546a2030202d32302054642028444f43554d454e544f2041444a554e544f20444520455850454449454e5445204558502d30303030312920546a2030202d323020546420285469706f3a204c6963656e6369612064652066756e63696f6e616d69656e746f2920546a2030202d32302054642028417265613a204465736172726f6c6c6f2065636f6ef36d69636f2920546a2030202d323020546420284173756e746f3a204c6963656e636961207061726120626f646567612066616d696c69617220456c20536f6c2920546a2030202d323020546420284665636861206c696d6974653a20323032362d31322d30312920546a2030202d323020546420284172636869766f3a20657870656469656e74655f312e7064662920546a2045540a656e6473747265616d0a656e646f626a0a787265660a3020360a303030303030303030302036353533352066200a30303030303030303039203030303030206e200a30303030303030303536203030303030206e200a30303030303030313131203030303030206e200a30303030303030323335203030303030206e200a30303030303030333330203030303030206e200a747261696c65723c3c202f53697a652036202f526f6f74203120302052203e3e0a7374617274787265660a3732330a2525454f460a),
(2, 2, 'expediente_2.pdf', 'db', '8731ec969f5df556ad4eb4d69983228d95465a94643fd584b284f32aaf9af157', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303032202d20446f6320320a),
(3, 3, 'expediente_3.pdf', 'db', 'e6a4873e876cc2e0da9ad6d5aa8487d1c5ce9beabae3fdbfe73ecb15f7d6f1dd', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303033202d20446f6320330a),
(4, 4, 'expediente_4.pdf', 'db', 'a7a26d1b70524a378c8726d23853a4a344455b304a6b98ab3adb62f49969e717', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303034202d20446f6320340a),
(5, 5, 'expediente_5.pdf', 'db', '33c99b5866bdbfe23a8a42fc34beb83931160e770465abb85a4dd35efe624fc0', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c202f54797065202f436174616c6f67202f5061676573203220302052203e3e656e646f626a0a322030206f626a3c3c202f54797065202f5061676573202f4b696473205b33203020525d202f436f756e742031203e3e656e646f626a0a332030206f626a3c3c202f54797065202f50616765202f506172656e74203220302052202f4d65646961426f78205b30203020353935203834325d202f5265736f7572636573203c3c202f466f6e74203c3c202f4631203420302052203e3e203e3e202f436f6e74656e7473203520302052203e3e656e646f626a0a342030206f626a3c3c202f54797065202f466f6e74202f53756274797065202f5479706531202f42617365466f6e74202f48656c766574696361202f456e636f64696e67202f57696e416e7369456e636f64696e67203e3e656e646f626a0a352030206f626a3c3c202f4c656e67746820333339203e3e73747265616d0a4254202f46312031322054662035302037363020546420284d554e49434950414c494441442050524f56494e4349414c204445205941552920546a2030202d32302054642028444f43554d454e544f2041444a554e544f20444520455850454449454e5445204558502d30303030352920546a2030202d323020546420285469706f3a204c6963656e63696120646520636f6e73747275636369f36e2920546a2030202d32302054642028417265613a204465736172726f6c6c6f20757262616e6f2920546a2030202d323020546420284173756e746f3a20416d706c69616369f36e20646520736567756e646f206e6976656c2076697669656e64612920546a2030202d323020546420284665636861206c696d6974653a20323032362d31312d32372920546a2030202d323020546420284172636869766f3a20657870656469656e74655f352e7064662920546a2045540a656e6473747265616d0a656e646f626a0a787265660a3020360a303030303030303030302036353533352066200a30303030303030303039203030303030206e200a30303030303030303536203030303030206e200a30303030303030313131203030303030206e200a30303030303030323335203030303030206e200a30303030303030333330203030303030206e200a747261696c65723c3c202f53697a652036202f526f6f74203120302052203e3e0a7374617274787265660a3731380a2525454f460a),
(6, 6, 'expediente_6.pdf', 'db', '81b2cdda5d2fcdba4fd57fbb8cc9283f5639fc84b9bab55f2ab61d7c3f2c506b', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303036202d20446f6320360a),
(7, 7, 'expediente_7.pdf', 'db', 'c9772966f3b7990c62c6943d01640b88a5de754d53e6ec6cb874ba13d36d756d', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303037202d20446f6320370a),
(8, 8, 'expediente_8.pdf', 'db', '04994f63f5f8f9bf7b23506e47d650187527d8b28f2a316a2b5d665393548350', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303038202d20446f6320380a),
(9, 9, 'expediente_9.pdf', 'db', '80849a828603ef16498d286066d114bbc5ec106a8bfe61564a275b48be287607', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c3e3e656e646f626a0a747261696c65723c3c3e3e0a2525454f460a2520457870656469656e7465204558502d3030303039202d20446f6320390a),
(10, 10, 'expediente_10.pdf', 'db', 'cbd35e9115696bed75cdc1698173023d3283d88eeff8312f9188c72ff496a651', '2026-11-28 13:18:22', 0x255044462d312e340a312030206f626a3c3c202f54797065202f436174616c6f67202f5061676573203220302052203e3e656e646f626a0a322030206f626a3c3c202f54797065202f5061676573202f4b696473205b33203020525d202f436f756e742031203e3e656e646f626a0a332030206f626a3c3c202f54797065202f50616765202f506172656e74203220302052202f4d65646961426f78205b30203020353935203834325d202f5265736f7572636573203c3c202f466f6e74203c3c202f4631203420302052203e3e203e3e202f436f6e74656e7473203520302052203e3e656e646f626a0a342030206f626a3c3c202f54797065202f466f6e74202f53756274797065202f5479706531202f42617365466f6e74202f48656c766574696361202f456e636f64696e67202f57696e416e7369456e636f64696e67203e3e656e646f626a0a352030206f626a3c3c202f4c656e67746820333338203e3e73747265616d0a4254202f46312031322054662035302037363020546420284d554e49434950414c494441442050524f56494e4349414c204445205941552920546a2030202d32302054642028444f43554d454e544f2041444a554e544f20444520455850454449454e5445204558502d30303031302920546a2030202d323020546420285469706f3a20436f6e7374616e636961206d756e69636970616c2920546a2030202d32302054642028417265613a205365637265746172ed612067656e6572616c2920546a2030202d323020546420284173756e746f3a20436f6e7374616e636961206465206e756d6572616369f36e20646f6d6963696c69617269612920546a2030202d323020546420284665636861206c696d6974653a20323032362d31312d33302920546a2030202d323020546420284172636869766f3a20657870656469656e74655f31302e7064662920546a2045540a656e6473747265616d0a656e646f626a0a787265660a3020360a303030303030303030302036353533352066200a30303030303030303039203030303030206e200a30303030303030303536203030303030206e200a30303030303030313131203030303030206e200a30303030303030323335203030303030206e200a30303030303030333330203030303030206e200a747261696c65723c3c202f53697a652036202f526f6f74203120302052203e3e0a7374617274787265660a3731370a2525454f460a);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `feedback`
--

INSERT INTO `feedback` (`id`, `case_id`, `user_id`, `rating`, `comment`, `created`) VALUES
(1, 1, 3, 4, 'Buena orientación en mesa de partes.', '2026-11-28 13:18:22'),
(2, 2, 3, 5, 'Atención rápida y clara.', '2026-11-28 13:18:22'),
(3, 3, 3, 3, 'Espero pronta solución al reclamo.', '2026-11-28 13:18:22'),
(4, 4, 3, 5, 'Excelente servicio, muy transparente.', '2026-11-28 13:18:22'),
(5, 5, 4, 4, 'Seguimiento claro desde la plataforma.', '2026-11-28 13:18:22'),
(6, 6, 5, 5, 'Fácil de registrar el trámite en línea.', '2026-11-28 13:18:22'),
(7, 7, 6, 5, 'Aprobado a tiempo, muchas gracias.', '2026-11-28 13:18:22'),
(8, 8, 7, 4, 'Buen trato del personal municipal.', '2026-11-28 13:18:22'),
(9, 9, 8, 3, 'Faltó mayor detalle en la respuesta.', '2026-11-28 13:18:22'),
(10, 10, 4, 5, 'Muy conforme con la constancia emitida.', '2026-11-28 13:18:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `history`
--

CREATE TABLE `history` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `actor` int(11) NOT NULL,
  `status` varchar(40) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `history`
--

INSERT INTO `history` (`id`, `case_id`, `actor`, `status`, `note`, `created`) VALUES
(1, 1, 2, 'Observado', 'Actualización de estado: Observado en área Desarrollo económico', '2026-11-16 13:18:22'),
(2, 2, 2, 'En revisión', 'Actualización de estado: En revisión en área Secretaría general', '2026-11-20 13:18:22'),
(3, 3, 2, 'En proceso', 'Actualización de estado: En proceso en área Atención ciudadana', '2026-11-14 13:18:22'),
(4, 4, 2, 'Aprobado', 'Actualización de estado: Aprobado en área Secretaría general', '2026-11-18 13:18:22'),
(5, 5, 2, 'En revisión', 'Actualización de estado: En revisión en área Desarrollo urbano', '2026-11-12 13:18:22'),
(6, 6, 2, 'Registrado', 'Actualización de estado: Registrado en área Secretaría general', '2026-11-24 13:18:22'),
(7, 7, 2, 'Finalizado', 'Actualización de estado: Finalizado en área Atención ciudadana', '2026-11-17 13:18:22'),
(8, 8, 2, 'Aprobado', 'Actualización de estado: Aprobado en área Desarrollo económico', '2026-11-10 13:18:22'),
(9, 9, 2, 'Rechazado', 'Actualización de estado: Rechazado en área Atención ciudadana', '2026-11-19 13:18:22'),
(10, 10, 2, 'Finalizado', 'Actualización de estado: Finalizado en área Secretaría general', '2026-11-15 13:18:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `models`
--

CREATE TABLE `models` (
  `id` int(11) NOT NULL,
  `params` longtext NOT NULL,
  `metrics` longtext NOT NULL,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `models`
--

INSERT INTO `models` (`id`, `params`, `metrics`, `created`) VALUES
(1, '{\"w\":[-0.36240431607974327,0.7696583144804787,-1.436161467891836,0.9004061812822135,0.719249725559352,0.5447226530473969,0.1420686815546111],\"mean\":[9.795,11.18,32.7075,1.9825,2.45125,2.0225],\"std\":[6.00462113709099,8.246520478359345,18.664255778090922,1.4079040272689034,1.7734495869632212,1.3654646645006987]}', '{\"accuracy\":0.835,\"precision\":0.8666666666666667,\"recall\":0.7878787878787878,\"f1\":0.8253968253968254,\"tp\":78,\"tn\":89,\"fp\":12,\"fn\":21,\"train\":800,\"test\":200,\"loss\":[0.69315,0.51734,0.46639,0.44548,0.43512,0.42939,0.426,0.4239,0.42255,0.42166,0.42107,0.42066,0.42039,0.42019,0.42006],\"sources\":[\"sintetico\"]}', '2026-11-28 13:17:36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `message` varchar(255) DEFAULT NULL,
  `seen` tinyint(4) DEFAULT 0,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `case_id`, `message`, `seen`, `created`) VALUES
(1, 3, 1, 'EXP-00001: Estado actual \"Observado\". Revisa el detalle del trámite.', 0, '2026-11-28 13:18:22'),
(2, 3, 2, 'EXP-00002: Estado actual \"En revisión\". Revisa el detalle del trámite.', 0, '2026-11-28 13:18:22'),
(3, 3, 3, 'EXP-00003: Estado actual \"En proceso\". Revisa el detalle del trámite.', 0, '2026-11-28 13:18:22'),
(4, 3, 4, 'EXP-00004: Estado actual \"Aprobado\". Revisa el detalle del trámite.', 1, '2026-11-28 13:18:22'),
(5, 4, 5, 'EXP-00005: Estado actual \"En revisión\". Revisa el detalle del trámite.', 0, '2026-11-28 13:18:22'),
(6, 5, 6, 'EXP-00006: Estado actual \"Registrado\". Revisa el detalle del trámite.', 0, '2026-11-28 13:18:22'),
(7, 6, 7, 'EXP-00007: Estado actual \"Finalizado\". Revisa el detalle del trámite.', 1, '2026-11-28 13:18:22'),
(8, 7, 8, 'EXP-00008: Estado actual \"Aprobado\". Revisa el detalle del trámite.', 1, '2026-11-28 13:18:22'),
(9, 8, 9, 'EXP-00009: Estado actual \"Rechazado\". Revisa el detalle del trámite.', 1, '2026-11-28 13:18:22'),
(10, 4, 10, 'EXP-00010: Estado actual \"Finalizado\". Revisa el detalle del trámite.', 1, '2026-11-28 13:18:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `predictions`
--

CREATE TABLE `predictions` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `model_id` int(11) NOT NULL,
  `probability` double NOT NULL,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `predictions`
--

INSERT INTO `predictions` (`id`, `case_id`, `model_id`, `probability`, `created`) VALUES
(1, 1, 1, 0.39630469190444, '2026-11-28 13:18:22'),
(2, 2, 1, 0.072273761457908, '2026-11-28 13:18:22'),
(3, 3, 1, 0.324337144988, '2026-11-28 13:18:22'),
(4, 4, 1, 0.059209814330111, '2026-11-28 13:18:22'),
(5, 5, 1, 0.80271473822489, '2026-11-28 13:18:22'),
(6, 6, 1, 0.01065115855372, '2026-11-28 13:18:22'),
(7, 7, 1, 0.10375818160135, '2026-11-28 13:18:22'),
(8, 8, 1, 0.63993489957691, '2026-11-28 13:18:22'),
(9, 9, 1, 0.13719969825641, '2026-11-28 13:18:22'),
(10, 10, 1, 0.15363741522771, '2026-11-28 13:18:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `resumes`
--

CREATE TABLE `resumes` (
  `id` int(11) NOT NULL,
  `name` varchar(120) DEFAULT NULL,
  `position` varchar(120) DEFAULT NULL,
  `education` varchar(200) DEFAULT NULL,
  `experience` int(11) DEFAULT NULL,
  `skills` text DEFAULT NULL,
  `review` text DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pendiente',
  `created` datetime DEFAULT current_timestamp(),
  `file_path` varchar(100) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `extracted_text` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `resumes`
--

INSERT INTO `resumes` (`id`, `name`, `position`, `education`, `experience`, `skills`, `review`, `status`, `created`, `file_path`, `file_name`, `extracted_text`) VALUES
(27, 'Valeria Alejandra Mendoza Ríos', 'Analista de Sistemas', 'Ingeniería de Sistemas, título universitario, Universidad Nacional Pedro Ruiz Gallo', 7, 'PHP, MySQL, JavaScript, SQL, seguridad informática, soporte técnico, gestión de, Liderazgo, comunicación efectiva, pensamiento analítico, responsabilidad,', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Valeria_Alejandra_Mendoza_Rios.pdf', 'CV_Valeria_Alejandra_Mendoza_Rios.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Valeria Alejandra Mendoza Ríos\nPuesto: Analista de Sistemas\nFormación: Ingeniería de Sistemas, título universitario, Universidad Nacional Pedro Ruiz Gallo\nExperiencia: 7 años\nHabilidades: PHP, MySQL, JavaScript, SQL, seguridad informática, soporte técnico, gestión de\nsistemas\nResumen profesional: Profesional con experiencia en desarrollo y mantenimiento de sistemas\nmunicipales. Ha implementado soluciones de trámite documentario y control de accesos.\nResidencia: Chiclayo, Lambayeque\nHabilidades blandas: Liderazgo, comunicación efectiva, pensamiento analítico, responsabilidad,\ntrabajo en equipo, adaptación al cambio\nTrayectoria laboral y actividades\nIngeniera de sistemas | Empresa regional de soluciones informáticas | 2022-2026\nDesarrollar módulos web para el registro y seguimiento de expedientes; administrar bases de datos\nMySQL y permisos; documentar incidencias y capacitar a usuarios.\nAnalista de soporte y desarrollo | Consultora tecnológica local | 2019-2022\nMantener aplicaciones institucionales, ejecutar pruebas funcionales, gestionar copias de seguridad y\natender incidencias de usuarios.\nCursos y capacitación\nDesarrollo seguro de aplicaciones web (2024); administración de bases de datos (2023); gestión de\nservicios TI (2022).\nHerramientas y conocimientos adicionales\nGit, Linux, API REST, Excel intermedio, documentación técnica, pruebas funcionales.\nIdiomas: Español nativo; inglés técnico intermedio.\nInformación adicional\nDisponibilidad para participar en procesos de selección y entrevistas. Referencias laborales o\nacadémicas a solicitud, según corresponda.\nDocumento ficticio elaborado exclusivamente para pruebas de software.'),
(28, 'Diego Alonso Salazar Paredes', 'Especialista en Gestión Documental', 'Licenciatura en Administración y maestría en Gestión Pública, Universidad Nacional Mayor', 6, 'gestión documental, trámite documentario, archivo central, digitalización, mesa de partes,, Organización, liderazgo, atención al detalle, comunicación asertiva, ética', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Diego_Alonso_Salazar_Paredes.pdf', 'CV_Diego_Alonso_Salazar_Paredes.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Diego Alonso Salazar Paredes\nPuesto: Especialista en Gestión Documental\nFormación: Licenciatura en Administración y maestría en Gestión Pública, Universidad Nacional Mayor\nde San Marcos\nExperiencia: 6 años\nHabilidades: gestión documental, trámite documentario, archivo central, digitalización, mesa de partes,\ngestión pública\nResumen profesional: Especialista en organización de expedientes y gestión de archivos\ninstitucionales. Ha coordinado procesos de digitalización y seguimiento de documentos en entidades\npúblicas.\nResidencia: Lima, Lima\nHabilidades blandas: Organización, liderazgo, atención al detalle, comunicación asertiva, ética\nprofesional, trabajo en equipo\nTrayectoria laboral y actividades\nCoordinador de archivo | Entidad pública regional | 2023-2026\nOrganizar expedientes físicos y digitales, supervisar inventarios documentales, coordinar transferencias\nal archivo central y elaborar reportes de seguimiento.\nAnalista de trámite documentario | Entidad pública local | 2020-2023\nRegistrar solicitudes, controlar plazos de derivación, verificar expedientes y apoyar la atención de mesa\nde partes.\nCursos y capacitación\nGestión de archivos públicos (2024); digitalización documental (2023); procedimiento administrativo\ngeneral (2022).\nHerramientas y conocimientos adicionales\nExcel avanzado, Word, sistemas de trámite documentario, elaboración de informes, control de\nexpedientes.\nIdiomas: Español nativo; inglés básico.\nInformación adicional\nDisponibilidad para participar en procesos de selección y entrevistas. Referencias laborales o\nacadémicas a solicitud, según corresponda.\nDocumento ficticio elaborado exclusivamente para pruebas de software.'),
(29, 'Camila Fernanda Torres Vásquez', 'Técnico de Atención Ciudadana', 'Título técnico en Administración de Empresas', 3, 'Microsoft Excel, Microsoft Word, registro de documentos, atención al público, Puntualidad, empatía, organización, responsabilidad, comunicación interpersonal', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Camila_Fernanda_Torres_Vasquez.pdf', 'CV_Camila_Fernanda_Torres_Vasquez.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Camila Fernanda Torres Vásquez\nPuesto: Técnico de Atención Ciudadana\nFormación: Título técnico en Administración de Empresas\nExperiencia: 3 años\nHabilidades: Microsoft Excel, Microsoft Word, registro de documentos, atención al público\nResumen profesional: Técnica con experiencia en apoyo administrativo y atención de consultas en una\nempresa de servicios. Busca aplicar sus conocimientos a la orientación ciudadana.\nResidencia: Trujillo\nHabilidades blandas: Puntualidad, empatía, organización, responsabilidad, comunicación interpersonal\nTrayectoria laboral y actividades\nAsistente administrativa | Empresa de servicios comerciales | 2024-2026: registrar solicitudes, actualizar\nhojas de cálculo y apoyar informes.\nAuxiliar de oficina | Negocio de servicios local | 2023-2024: atender consultas telefónicas, ordenar\narchivos y registrar comprobantes.\nCursos y capacitación\nExcel intermedio (2025); atención al cliente (2024); redacción comercial (2023)\nHerramientas y conocimientos adicionales\nExcel, Word\nLogros y aportes\nMantuvo actualizados los registros de solicitudes.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(30, 'Luis Eduardo Castillo Huamán', 'Analista de Sistemas', 'Egresado de Ingeniería de Software con Inteligencia Artificial, SENATI', 2, 'PHP, MySQL, HTML, soporte técnico, Aprendizaje continuo, trabajo en equipo, resolución de problemas, perseverancia,', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Luis_Eduardo_Castillo_Huaman.pdf', 'CV_Luis_Eduardo_Castillo_Huaman.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Luis Eduardo Castillo Huamán\nPuesto: Analista de Sistemas\nFormación: Egresado de Ingeniería de Software con Inteligencia Artificial, SENATI\nExperiencia: 2 años\nHabilidades: PHP, MySQL, HTML, soporte técnico\nResumen profesional: Egresado con experiencia en soporte informático y desarrollo de aplicaciones\nbásicas. Ha colaborado en sistemas internos y consultas de bases de datos en el sector privado.\nResidencia: Chiclayo, Lambayeque\nHabilidades blandas: Aprendizaje continuo, trabajo en equipo, resolución de problemas, perseverancia,\nresponsabilidad, adaptabilidad\nTrayectoria laboral y actividades\nAuxiliar de desarrollo | Empresa de software local | 2025-2026\nApoyar la implementación de formularios PHP, realizar consultas MySQL, corregir errores sencillos y\nejecutar pruebas de interfaz.\nPracticante de soporte informático | Empresa comercial | 2024-2025\nInstalar aplicaciones, configurar equipos y registrar incidencias bajo supervisión.\nCursos y capacitación\nFundamentos de Git (2025); desarrollo web básico (2024); introducción a bases de datos (2024).\nHerramientas y conocimientos adicionales\nCSS, JavaScript básico, Git básico, Windows, herramientas ofimáticas.\nIdiomas: Español nativo; inglés técnico básico.\nInformación adicional\nDisponibilidad para participar en procesos de selección y entrevistas. Referencias laborales o\nacadémicas a solicitud, según corresponda.\nDocumento ficticio elaborado exclusivamente para pruebas de software.'),
(31, 'Renato Miguel Flores Quispe', 'Especialista en Gestión Documental', 'Secundaria completa y curso básico de gastronomía', 1, 'preparación de alimentos, limpieza, inventario de insumos, trabajo en equipo, Puntualidad, colaboración, tolerancia a la presión, disciplina, disposición para', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Renato_Miguel_Flores_Quispe.pdf', 'CV_Renato_Miguel_Flores_Quispe.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Renato Miguel Flores Quispe\nPuesto: Especialista en Gestión Documental\nFormación: Secundaria completa y curso básico de gastronomía\nExperiencia: 1 años\nHabilidades: preparación de alimentos, limpieza, inventario de insumos, trabajo en equipo\nResumen profesional: Cuenta con experiencia como ayudante de cocina en un restaurante local.\nBusca incorporarse al sector público y aprender funciones de oficina.\nResidencia: Piura, Piura\nHabilidades blandas: Puntualidad, colaboración, tolerancia a la presión, disciplina, disposición para\naprender, responsabilidad\nTrayectoria laboral y actividades\nAyudante de cocina | Restaurante local | 2025-2026\nPreparar ingredientes, limpiar estaciones de trabajo, ordenar utensilios y apoyar el conteo de insumos de\ncocina.\nActividades complementarias\nApoyar ocasionalmente en la preparación de alimentos para eventos familiares; sin experiencia formal\nadicional.\nCursos y capacitación\nManipulación higiénica de alimentos (2025); cocina básica (2024).\nHerramientas y conocimientos adicionales\nPreparación de alimentos, uso de utensilios de cocina, control básico de insumos. Manejo elemental de\nherramientas digitales.\nIdiomas: Español nativo.\nInformación adicional\nDisponibilidad para participar en procesos de selección y entrevistas. Referencias laborales o\nacadémicas a solicitud, según corresponda.\nDocumento ficticio elaborado exclusivamente para pruebas de software.'),
(32, 'Andrea Milagros Rojas Medina', 'Técnico de Atención Ciudadana', 'Estudiante de Diseño Gráfico, instituto de educación superior tecnológica', 0, 'ilustración digital, Adobe Photoshop, edición de imágenes, composición visual, Creatividad, paciencia, escucha activa, adaptabilidad, responsabilidad,', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Andrea_Milagros_Rojas_Medina.pdf', 'CV_Andrea_Milagros_Rojas_Medina.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Andrea Milagros Rojas Medina\nPuesto: Técnico de Atención Ciudadana\nFormación: Estudiante de Diseño Gráfico, instituto de educación superior tecnológica\nExperiencia: 0 años\nHabilidades: ilustración digital, Adobe Photoshop, edición de imágenes, composición visual\nResumen profesional: Estudiante sin experiencia laboral formal, con proyectos académicos de diseño.\nTiene interés en iniciar su trayectoria laboral en una entidad municipal.\nResidencia: Cajamarca, Cajamarca\nHabilidades blandas: Creatividad, paciencia, escucha activa, adaptabilidad, responsabilidad,\ncolaboración\nTrayectoria laboral y actividades\nSin experiencia laboral formal\nActualmente cursa estudios técnicos y busca su primera oportunidad laboral.\nProyectos académicos | Instituto de educación superior | 2025-2026\nDiseñar afiches, editar fotografías y preparar composiciones visuales para trabajos de clase; presentar\npropuestas gráficas en equipo.\nCursos y capacitación\nIntroducción a Photoshop (2025); fundamentos de diseño visual (2025).\nHerramientas y conocimientos adicionales\nCanva, Photoshop básico, dibujo digital, edición de imágenes y teoría del color.\nIdiomas: Español nativo; inglés básico.\nInformación adicional\nDisponibilidad para participar en procesos de selección y entrevistas. Referencias laborales o\nacadémicas a solicitud, según corresponda.\nDocumento ficticio elaborado exclusivamente para pruebas de software.'),
(33, 'Mariana Lucía Paredes León', 'Especialista en Gestión Documental', 'Técnica en Administración de Archivos', 3, 'registro de expedientes, digitalización, Excel, archivo físico, Organización, precisión, colaboración, responsabilidad', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Mariana_Lucia_Paredes_Leon.pdf', 'CV_Mariana_Lucia_Paredes_Leon.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Mariana Lucía Paredes León\nPuesto: Especialista en Gestión Documental\nFormación: Técnica en Administración de Archivos\nExperiencia: 3 años\nHabilidades: registro de expedientes, digitalización, Excel, archivo físico\nResumen profesional: Técnica con experiencia en organización de documentos y registro de\nsolicitudes. Busca ampliar sus conocimientos de gestión pública.\nResidencia: Lima\nHabilidades blandas: Organización, precisión, colaboración, responsabilidad\nTrayectoria laboral y actividades\nAuxiliar de archivo | Empresa de servicios | 2023-2026: clasificar expedientes, escanear documentos,\nactualizar inventarios y atender solicitudes internas.\nCursos y capacitación\nArchivo digital (2025); Excel intermedio (2024)\nHerramientas y conocimientos adicionales\nExcel, Word, escáner documental\nLogros y aportes\nActualizó el inventario de expedientes de su área.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(34, 'Jorge Antonio Carrasco Vega', 'Ingeniero Civil', 'Título universitario en Ingeniería Civil', 7, 'AutoCAD, licencias de construcción, normativa urbanística, supervisión de obras, informes, Liderazgo, criterio técnico, comunicación, planificación', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Jorge_Antonio_Carrasco_Vega.pdf', 'CV_Jorge_Antonio_Carrasco_Vega.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Jorge Antonio Carrasco Vega\nPuesto: Ingeniero Civil\nFormación: Título universitario en Ingeniería Civil\nExperiencia: 7 años\nHabilidades: AutoCAD, licencias de construcción, normativa urbanística, supervisión de obras, informes\ntécnicos, RNE\nResumen profesional: Ingeniero con experiencia en revisión de expedientes técnicos y supervisión de\ninfraestructura. Ha participado en evaluación de proyectos urbanos y control de obra.\nResidencia: Huancayo\nHabilidades blandas: Liderazgo, criterio técnico, comunicación, planificación\nTrayectoria laboral y actividades\nIngeniero de proyectos | Consultora de infraestructura | 2022-2026: revisar planos, metrados y\nexpedientes de obra; elaborar informes técnicos.\nSupervisor de obra | Constructora regional | 2019-2022: verificar avances, calidad y cumplimiento de\nespecificaciones.\nCursos y capacitación\nReglamento Nacional de Edificaciones (2025); gestión de obras (2024)\nHerramientas y conocimientos adicionales\nAutoCAD, Civil 3D, Excel\nLogros y aportes\nImplementó listas de verificación para revisión de planos.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(35, 'Paola Isabel Medina Chávez', 'Ingeniero Civil', 'Bachiller en Ingeniería Civil', 2, 'AutoCAD, metrados, Excel, dibujo técnico, Atención al detalle, aprendizaje continuo, trabajo en equipo', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Paola_Isabel_Medina_Chavez.pdf', 'CV_Paola_Isabel_Medina_Chavez.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Paola Isabel Medina Chávez\nPuesto: Ingeniero Civil\nFormación: Bachiller en Ingeniería Civil\nExperiencia: 2 años\nHabilidades: AutoCAD, metrados, Excel, dibujo técnico\nResumen profesional: Bachiller con experiencia de apoyo en elaboración de planos y presupuestos. Ha\ntrabajado bajo supervisión de ingenieros responsables.\nResidencia: Ayacucho\nHabilidades blandas: Atención al detalle, aprendizaje continuo, trabajo en equipo\nTrayectoria laboral y actividades\nAsistente de oficina técnica | Constructora local | 2024-2026: actualizar planos, calcular metrados y\norganizar documentación de obra.\nCursos y capacitación\nAutoCAD intermedio (2025); presupuestos de obra (2024)\nHerramientas y conocimientos adicionales\nAutoCAD, Excel\nLogros y aportes\nPreparó formatos de control de metrados.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(36, 'Miguel Ángel Vera Soto', 'Ingeniero Civil', 'Secundaria completa y curso de electricidad básica', 1, 'instalación de luminarias, mantenimiento básico, uso de herramientas, Disciplina, puntualidad, cooperación', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Miguel_Angel_Vera_Soto.pdf', 'CV_Miguel_Angel_Vera_Soto.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Miguel Ángel Vera Soto\nPuesto: Ingeniero Civil\nFormación: Secundaria completa y curso de electricidad básica\nExperiencia: 1 año\nHabilidades: instalación de luminarias, mantenimiento básico, uso de herramientas\nResumen profesional: Auxiliar de mantenimiento con experiencia en tareas operativas. Busca iniciar\nuna trayectoria en proyectos de infraestructura sin formación en ingeniería.\nResidencia: Ica\nHabilidades blandas: Disciplina, puntualidad, cooperación\nTrayectoria laboral y actividades\nAyudante de mantenimiento | Taller de servicios | 2025-2026: organizar herramientas, apoyar\ninstalaciones sencillas y mantener áreas de trabajo.\nCursos y capacitación\nElectricidad básica (2025)\nHerramientas y conocimientos adicionales\nHerramientas manuales, multímetro básico\nLogros y aportes\nMantuvo organizado el inventario de herramientas.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(37, 'Rosa Elena Aguilar Rivas', 'Técnico de Atención Ciudadana', 'Título técnico en Administración Pública', 6, 'atención al ciudadano, gestión de solicitudes, mesa de partes, ofimática, orientación de, Empatía, escucha activa, comunicación asertiva, resolución de conflictos', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Rosa_Elena_Aguilar_Rivas.pdf', 'CV_Rosa_Elena_Aguilar_Rivas.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Rosa Elena Aguilar Rivas\nPuesto: Técnico de Atención Ciudadana\nFormación: Título técnico en Administración Pública\nExperiencia: 6 años\nHabilidades: atención al ciudadano, gestión de solicitudes, mesa de partes, ofimática, orientación de\ntrámites, registro de reclamos\nResumen profesional: Profesional técnica con experiencia atendiendo usuarios y orientando trámites\ninstitucionales. Conoce el registro y seguimiento de solicitudes.\nResidencia: Lima\nHabilidades blandas: Empatía, escucha activa, comunicación asertiva, resolución de conflictos\nTrayectoria laboral y actividades\nTécnica de atención | Entidad pública local | 2022-2026: orientar usuarios, registrar reclamos y derivar\nsolicitudes.\nAuxiliar de atención | Centro de servicios | 2020-2022: atender consultas y actualizar registros.\nCursos y capacitación\nAtención ciudadana (2025); gestión de reclamos (2024)\nHerramientas y conocimientos adicionales\nWord, Excel, sistemas de mesa de partes\nLogros y aportes\nOrganizó preguntas frecuentes para orientar a usuarios.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(38, 'Alonso Martín Ramos Díaz', 'Analista de Licencias y Fiscalización', 'Título universitario en Administración y diplomado en Gestión Pública', 6, 'licencias de funcionamiento, fiscalización, inspecciones, procedimientos administrativos,, Ética profesional, criterio analítico, negociación, organización', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Alonso_Martin_Ramos_Diaz.pdf', 'CV_Alonso_Martin_Ramos_Diaz.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Alonso Martín Ramos Díaz\nPuesto: Analista de Licencias y Fiscalización\nFormación: Título universitario en Administración y diplomado en Gestión Pública\nExperiencia: 6 años\nHabilidades: licencias de funcionamiento, fiscalización, inspecciones, procedimientos administrativos,\ninformes técnicos, gestión pública\nResumen profesional: Administrador con experiencia en evaluación de expedientes de licencias y\napoyo a fiscalización comercial. Conoce procedimientos administrativos y seguimiento de observaciones.\nResidencia: Arequipa\nHabilidades blandas: Ética profesional, criterio analítico, negociación, organización\nTrayectoria laboral y actividades\nAnalista de licencias | Entidad pública local | 2022-2026: revisar solicitudes, verificar requisitos y emitir\ninformes.\nAsistente de fiscalización | Entidad local | 2020-2022: apoyar inspecciones y registrar actas.\nCursos y capacitación\nProcedimiento administrativo (2025); fiscalización municipal (2024)\nHerramientas y conocimientos adicionales\nExcel, Word, sistemas de expedientes\nLogros y aportes\nEstandarizó formatos de revisión documental.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(39, 'Luciana Beatriz Ponce Salas', 'Analista de Licencias y Fiscalización', 'Egresada de Administración de Empresas', 3, 'Excel, registro de solicitudes, atención comercial, elaboración de reportes, Responsabilidad, comunicación, organización, adaptabilidad', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Luciana_Beatriz_Ponce_Salas.pdf', 'CV_Luciana_Beatriz_Ponce_Salas.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Luciana Beatriz Ponce Salas\nPuesto: Analista de Licencias y Fiscalización\nFormación: Egresada de Administración de Empresas\nExperiencia: 3 años\nHabilidades: Excel, registro de solicitudes, atención comercial, elaboración de reportes\nResumen profesional: Egresada con experiencia en apoyo administrativo y revisión básica de\ndocumentos comerciales. Interesada en especializarse en licencias y fiscalización.\nResidencia: Trujillo\nHabilidades blandas: Responsabilidad, comunicación, organización, adaptabilidad\nTrayectoria laboral y actividades\nAsistente administrativa | Empresa comercial | 2023-2026: registrar solicitudes, revisar documentos de\nproveedores y elaborar reportes de ventas.\nCursos y capacitación\nExcel intermedio (2025); gestión administrativa (2024)\nHerramientas y conocimientos adicionales\nExcel, Word\nLogros y aportes\nOrganizó registros comerciales para consultas internas.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(40, 'Bruno Esteban Silva Núñez', 'Analista de Licencias y Fiscalización', 'Estudiante técnico de Producción Audiovisual', 0, 'edición de video, fotografía, manejo de cámara, diseño básico, Creatividad, colaboración, paciencia', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Bruno_Esteban_Silva_Nunez.pdf', 'CV_Bruno_Esteban_Silva_Nunez.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Bruno Esteban Silva Núñez\nPuesto: Analista de Licencias y Fiscalización\nFormación: Estudiante técnico de Producción Audiovisual\nExperiencia: 0 años\nHabilidades: edición de video, fotografía, manejo de cámara, diseño básico\nResumen profesional: Estudiante sin experiencia laboral formal con proyectos académicos\naudiovisuales. Busca su primera oportunidad de trabajo.\nResidencia: Piura\nHabilidades blandas: Creatividad, colaboración, paciencia\nTrayectoria laboral y actividades\nProyectos académicos | 2025-2026: grabar y editar videos educativos, coordinar materiales y presentar\ntrabajos grupales.\nCursos y capacitación\nEdición de video (2025)\nHerramientas y conocimientos adicionales\nDaVinci Resolve, Canva\nLogros y aportes\nCompletó un proyecto audiovisual grupal.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.'),
(41, 'Fabiola Andrea Cruz Montes', 'Analista de Sistemas', 'Estudiante técnica de Estilismo y Cosmetología', 1, 'atención comercial, organización de insumos, técnicas de belleza, agenda de citas, Empatía, puntualidad, colaboración, disposición para aprender', NULL, 'Pendiente', '2026-11-30 07:04:55', 'CV_Fabiola_Andrea_Cruz_Montes.pdf', 'CV_Fabiola_Andrea_Cruz_Montes.pdf', 'CURRÍCULUM VITAE\nPostulación a la Municipalidad Provincial de Yau\nNombre: Fabiola Andrea Cruz Montes\nPuesto: Analista de Sistemas\nFormación: Estudiante técnica de Estilismo y Cosmetología\nExperiencia: 1 año\nHabilidades: atención comercial, organización de insumos, técnicas de belleza, agenda de citas\nResumen profesional: Auxiliar de salón con experiencia en atención comercial y organización de\nmateriales. Interesada en aprender herramientas digitales, sin experiencia en programación.\nResidencia: Chiclayo\nHabilidades blandas: Empatía, puntualidad, colaboración, disposición para aprender\nTrayectoria laboral y actividades\nAuxiliar de salón | Negocio local | 2025-2026: coordinar citas, ordenar productos y apoyar la atención a\nclientes.\nCursos y capacitación\nAtención al cliente (2025); cosmetología básica (2024)\nHerramientas y conocimientos adicionales\nAgenda digital, aplicaciones de mensajería\nLogros y aportes\nOrganizó el registro de citas del negocio.\nInformación adicional\nIdiomas: español. Disponibilidad: jornada completa. Referencias: a solicitud.\nPerfil ficticio para pruebas de software.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `settings`
--

CREATE TABLE `settings` (
  `k` varchar(50) NOT NULL,
  `v` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `settings`
--

INSERT INTO `settings` (`k`, `v`) VALUES
('resume_ml', '1'),
('resume_model', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','worker','citizen') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`) VALUES
(1, 'Administrador', 'admin@muniyau.pe', '$2y$10$MIKSZ2HNhmiAoumBq8OXP.kgp/Oj6fEGuvP9iyDJbLPshKh0U7lCy', 'admin'),
(2, 'Trabajador', 'trabajador@muniyau.pe', '$2y$10$BRuszuawrbYuE2VK49M9suKnU4XUjpnsBDOUZ0y5zIw26nItns5VK', 'worker'),
(3, 'Ciudadano', 'ciudadano@muniyau.pe', '$2y$10$Ns04FBaQ3h30VcYKNNPpE.wnPTcE8mVzdwHfvca73bfSVTlytIMny', 'citizen'),
(4, 'María Quispe Huamán', 'maria.quispe@muniyau.pe', '$2y$10$LQeV0je3hVmyXi/WByNp2OOO70qqdVDUjwqKe7MODJZBpNXKAhOX2', 'citizen'),
(5, 'Carlos Mendoza Rojas', 'carlos.mendoza@muniyau.pe', '$2y$10$n58ZOalb5heXkEb7lTlns.A4dxgkCiYkFyyYXFNBg0L.wi3X690JS', 'citizen'),
(6, 'Lucía Paredes Flores', 'lucia.paredes@muniyau.pe', '$2y$10$AkdJ23MGSnYh5GAjIc4KlO7A9ZwZtnSOwqTcGnIm.GJ3mPq5WPXCu', 'citizen'),
(7, 'Jorge Salazar Vega', 'jorge.salazar@muniyau.pe', '$2y$10$KQkvEfknUFyIcs.fcssg5elNsmSd0LX4MWNAUfjjIZR1tgqe5ySUW', 'citizen'),
(8, 'Rosa Chávez Torres', 'rosa.chavez@muniyau.pe', '$2y$10$UPSuhvNbqzK4KbnI79md5eqhujn.ThXMaFyQ0DnfPoxnMmSdeZgKi', 'citizen'),
(9, 'Diego Ramos Castillo', 'diego.ramos@muniyau.pe', '$2y$10$BBn/emfpgqvfcjgT6JoQOO7a9ihHLEzsPpPx.8kdvbe/v1tQbCY8q', 'worker'),
(10, 'Elena Vargas Cruz', 'elena.vargas@muniyau.pe', '$2y$10$y1T1A292gMF6pj2wvXtv0ekLc6l56Gna7Z80a4bu6ekQ7ZfHFQ.5K', 'worker');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cases`
--
ALTER TABLE `cases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `area` (`area`,`status`);

--
-- Indices de la tabla `datasets`
--
ALTER TABLE `datasets`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_id` (`case_id`,`hash`);

--
-- Indices de la tabla `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_id` (`case_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `history`
--
ALTER TABLE `history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_id` (`case_id`),
  ADD KEY `actor` (`actor`);

--
-- Indices de la tabla `models`
--
ALTER TABLE `models`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `case_id` (`case_id`);

--
-- Indices de la tabla `predictions`
--
ALTER TABLE `predictions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_id` (`case_id`),
  ADD KEY `model_id` (`model_id`);

--
-- Indices de la tabla `resumes`
--
ALTER TABLE `resumes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`k`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cases`
--
ALTER TABLE `cases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `datasets`
--
ALTER TABLE `datasets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1001;

--
-- AUTO_INCREMENT de la tabla `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `history`
--
ALTER TABLE `history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `models`
--
ALTER TABLE `models`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `predictions`
--
ALTER TABLE `predictions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `resumes`
--
ALTER TABLE `resumes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cases`
--
ALTER TABLE `cases`
  ADD CONSTRAINT `cases_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Filtros para la tabla `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`);

--
-- Filtros para la tabla `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`),
  ADD CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Filtros para la tabla `history`
--
ALTER TABLE `history`
  ADD CONSTRAINT `history_ibfk_1` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`),
  ADD CONSTRAINT `history_ibfk_2` FOREIGN KEY (`actor`) REFERENCES `users` (`id`);

--
-- Filtros para la tabla `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`);

--
-- Filtros para la tabla `predictions`
--
ALTER TABLE `predictions`
  ADD CONSTRAINT `predictions_ibfk_1` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`),
  ADD CONSTRAINT `predictions_ibfk_2` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
