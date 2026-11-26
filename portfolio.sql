-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: gateway01.sa-east-1.prod.aws.tidbcloud.com:4000
-- Tiempo de generación: 25-11-2026 a las 19:36:21
-- Versión del servidor: 8.0.11-TiDB-v8.5.3-serverless
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `portfolio`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proyectos`
--

CREATE TABLE `proyectos` (
  `idproyecto` int NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `imagen` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orden` int DEFAULT '0',
  `visible` tinyint(1) DEFAULT '1',
  `creado_en` timestamp DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `proyectos`
--

INSERT INTO `proyectos` (`idproyecto`, `nombre`, `categoria`, `url`, `imagen`, `orden`, `visible`, `creado_en`) VALUES
(2, 'UNICEN', NULL, 'https://unicen.edu.ar/', 'imagenes/unicen.jfif', 0, 1, '2026-11-05 20:54:44'),
(3, 'Municipalidad de Bragado', NULL, 'https://www.bragado.gov.ar/', 'imagenes/municipalidad.jfif', 0, 1, '2026-11-05 20:54:44'),
(4, 'Olivo', NULL, 'https://olivocaferesto.com.ar/', 'imagenes/olivo.png', 0, 1, '2026-11-05 21:06:04'),
(5, 'JM Inmobiliaria', NULL, 'https://jm-inmobiliaria.netlify.app/', 'imagenes/inmobiliaria.png', 0, 1, '2026-11-05 21:06:04'),
(6, 'Le Utthe', NULL, 'https://www.leutthe.com/', 'imagenes/leutthe.png', 0, 1, '2026-11-05 21:14:40'),
(7, 'AcerBrag', NULL, 'https://www.acerbrag.com/', 'imagenes/acerbrag.png', 0, 1, '2026-11-05 21:14:40'),
(8, 'Bragado TV', NULL, 'https://www.bragadotv.com.ar/', 'imagenes/bragadotv.png', 0, 1, '2026-11-05 21:19:39'),
(9, 'Bragado Informa', NULL, 'https://www.bragadoinforma.com.ar/', 'imagenes/bragadoinforma.jfif', 0, 1, '2026-11-05 21:19:39'),
(10, 'Mercado Libre', NULL, 'https://www.mercadolibre.com.ar/', 'imagenes/mercadolibre.png', 0, 1, '2026-11-05 21:23:14');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `idusuario` int NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mail` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `celular` bigint NOT NULL DEFAULT '0',
  `consulta` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `leido` tinyint(1) DEFAULT '0',
  `creado_en` timestamp DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`idusuario`, `nombre`, `mail`, `celular`, `consulta`, `leido`, `creado_en`) VALUES
(1, 'Josefina Muro', 'josefinamuro1@gmail.com', 2658965, 'hey', 0, '2026-11-10 20:36:51'),
(2, 'Josefina Muro', 'josefinamuro19@gmail.com', 2342458595, 'njndkndsxlzm', 0, '2026-11-12 20:26:03'),
(4, 'JOSEFINA', 'jdihdsai@gmail.com', 2342157456, 'hhhhhhhhhhhhhhhhhhhhiaaaaaaaaaaaaaaaa;nnnnnnnnnnnnnnnnnnnnnnnnnnnnnneeeeeeeeeeeeeeeeeeeeeeeeeelllllllllllllllllllllllllllllfffffffffffffffffffff0000000000000000', 0, '2026-11-12 21:06:15'),
(5, 'Josefina Muro', 'josefinamuro19@gmail.com', 2361133552, 'jnkl', 0, '2026-11-12 21:16:53'),
(6, 'Josefina Muro', 'josefinamuro19@gmail.com', 265896566984, 'cv.,kjhugyfdtsdfhjkk', 1, '2026-11-12 21:17:26'),
(7, 'jo', 'josefinamuro19@gmail.com', 2354422555, 'jklllll', 0, '2026-11-16 19:59:20'),
(8, 'Josefina Muro', 'josefinamuro19@gmail.com', 55555450, 'hvuihj[p.', 0, '2026-11-18 19:38:18'),
(30008, 'marta', 'jjjjj@gmail.com', 2342589663, 'jdiiwfoqjODP[AKP', 0, '2026-11-18 19:47:06'),
(60008, 'jose', 'jkkj@gmail.com', 2342415698, 'vyyg', 0, '2026-11-24 14:56:52');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `proyectos`
--
ALTER TABLE `proyectos`
  ADD PRIMARY KEY (`idproyecto`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idusuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `proyectos`
--
ALTER TABLE `proyectos`
  MODIFY `idproyecto` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30011;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idusuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90008;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
