-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 13, 2026 at 04:41 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dontono_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `categoria`, `stock`, `imagen`, `imagen2`) VALUES
(1, 'Martillo', 'Martillo de acero resistente', 10.50, 'Herramientas', 20, 'hammer.jpg', NULL),
(2, 'Tornillo', 'Tornillo para madera', 0.25, 'Construcción', 200, 'screw.jpg', NULL),
(3, 'Llave Spanner', 'Llave ajustable', 15.00, 'Herramientas', 15, 'spanner.jpg', NULL),
(4, 'Woodburning Pen', 'Herramienta para grabado en madera', 25.00, 'Herramientas', 10, 'woodburning pen.jpg', NULL),
(5, 'Llave Wrench', 'Llave inglesa resistente', 18.00, 'Herramientas', 12, 'wrench.jpg', NULL),
(0, 'llave', 'lorem ipsum', 19.99, 'Herramienta', 3, 'wrench.jpg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sucursales`
--

CREATE TABLE `sucursales` (
  `sucursalesID` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ubicacion` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sucursales`
--

INSERT INTO `sucursales` (`sucursalesID`, `nombre`, `ubicacion`, `descripcion`, `imagen`) VALUES
(1, 'Ferretería Don Toño - Las Cañas', 'San Salvador, Colonia Escalón', 'Sucursal principal ubicada en el corazón de la capital.', 'sansalvador.webp'),
(2, 'Ferretería Don Toño - Las Colinas', 'Santa Tecla, La Libertad', 'Sucursal moderna con área de exhibición de maquinaria.', 'santatecla.webp'),
(3, 'Ferretería Don Toño - Las Champitas', 'Soyapango, San Salvador', 'Sucursal estratégica para clientes de la zona oriente.', 'soyapango.jpg'),
(4, 'Ferretería Don Toño - Los Sánchez', 'San Miguel, Barrio San Francisco', 'Sucursal con gran inventario de materiales eléctricos.', 'sanmiguel.webp'),
(5, 'Ferretería Don Toño - Los Campos', 'Santa Ana, Colonia El Palmar', 'Sucursal con enfoque en carpintería y herramientas.', 'santaana.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `usuarioID` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `correo` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','usuario') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`usuarioID`, `nombre`, `correo`, `password`, `rol`) VALUES
(3, 'mirian', 'josue.morales2025@adoc.superate.org.sv', '$2y$10$pXp23uUsgJL8iu4T3mamAecXA/VvVoZqw7n1nzb7RPqhEBDqRMqLi', 'usuario'),
(6, 'mirian', 'adrian.torres2025@adoc.superate.org.sv', '$2y$10$dfw4pF3KkhkQwtyMi/9izuyN4sTawT/ClZ.tHhYmNzLa3AgHZOby2', 'usuario'),
(7, 'mirian', 'adrian2025@adoc.superate.org.sv', '$2y$10$uRZp/fEpvj/mswiG0yKzB.iYwETjpp68Zk3zRFaQZ9TzKZ0tiI65G', 'usuario'),
(9, 'mirian', 'adrian2025@adoc.superate.org', '$2y$10$93odcZp77Dqe1QN9y7h6D.KfT6jaGnf5JiZ3ptd7rZbFkg5zJkwyG', 'usuario'),
(10, 'mirian', 'mirian@gmail.com', '$2y$10$xYlHHudp5Qdcs2sTAedGrukZ7.Cmt2YrFjBUsTGwZqttEB4Sdass6', 'usuario'),
(11, 'mirian', 'mirian1@gmail.com', '$2y$10$b7Ius9zf5Dq1TmY6VG4m2uEanawuVj1ndmdcPqGqrAZitBqnvTBTi', 'usuario'),
(12, 'Admin Don Toño', 'andmin@gmail.com', '$2y$10$b7Ius9zf5Dq1TmY6VG4m2uEanawuVj1ndmdcPqGqrAZitBqnvTBTi', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sucursales`
--
ALTER TABLE `sucursales`
  ADD PRIMARY KEY (`sucursalesID`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuarioID`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sucursales`
--
ALTER TABLE `sucursales`
  MODIFY `sucursalesID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuarioID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
