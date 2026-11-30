-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-11-2026 a las 21:26:36
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `estetica_carmin`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `antecedentes`
--

CREATE TABLE `antecedentes` (
  `id_antecedente` int(11) NOT NULL,
  `cedulaCliente` int(11) NOT NULL,
  `id_tipo_antecedente` int(11) DEFAULT NULL,
  `descripcion_antecedente` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `antecedentes`
--

INSERT INTO `antecedentes` (`id_antecedente`, `cedulaCliente`, `id_tipo_antecedente`, `descripcion_antecedente`) VALUES
(52, 20891537, 1, 'Alergia leve a fragancias sintéticas en cremas faciales y sensibilidad tópica al ácido glicólico en concentraciones altas.'),
(53, 20891537, 4, 'Rinoplastia funcional realizada hace 14 meses, completamente cicatrizada y sin complicaciones.'),
(54, 20891537, 3, 'Dermatitis seborreica leve ocasional en zona T y tendencia a la deshidratación cutánea por exposición solar.'),
(55, 20891537, 2, 'Limpiezas faciales profundas bimestrales y dos sesiones de hidratación con ácido hialurónico hace 6 meses.'),
(58, 25843912, 4, 'Extracción de quiste sebáceo pequeño en región malar hace 1 año.'),
(59, 25843912, 3, 'Acné adulto leve de origen hormonal y tendencia a hiperpigmentación postinflamatoria.'),
(60, 25843912, 2, 'Tres sesiones de Dermapen (microneedling) y uso domiciliario de retinoides tópicos suspendido hace 1 mes.'),
(63, 31803567, 1, ''),
(64, 27508163, 1, 'Intolerancia a conservantes (parabenos) y reacción alérgica leve a la lidocaína tópica.'),
(65, 27508163, 3, 'Rosácea grado I controlada, tendencia al enrojecimiento facial ante cambios de temperatura.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre_categoria` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre_categoria`) VALUES
(1, 'General');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `idCita` int(11) NOT NULL,
  `cedulaEsteticista` int(11) DEFAULT NULL,
  `cedulaCliente` int(11) DEFAULT NULL,
  `hora_cita` time NOT NULL,
  `fecha_cita` date NOT NULL,
  `estado_cita` varchar(50) DEFAULT NULL,
  `precioCita` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`idCita`, `cedulaEsteticista`, `cedulaCliente`, `hora_cita`, `fecha_cita`, `estado_cita`, `precioCita`) VALUES
(20, 32687826, 13629401, '09:23:00', '2026-11-29', 'pagada', 49367.00),
(21, 19344534, 20891537, '08:20:00', '2026-12-02', 'finalizada', 29620.20),
(22, 32687826, 13629401, '08:26:00', '2026-11-29', 'pagada', 64177.10),
(23, 19344534, 25843912, '12:00:00', '2026-11-29', 'cancelada', NULL),
(24, 19344534, 20891537, '12:35:00', '2026-11-30', 'cancelada', NULL),
(25, 32687826, 31803567, '14:20:00', '2026-12-09', 'pendiente', NULL),
(26, 19344534, 20891537, '16:21:00', '2026-12-05', 'pendiente', NULL),
(27, 19344534, 20891537, '15:22:00', '2026-12-02', 'pendiente', NULL),
(28, 32687826, 25843912, '09:27:00', '2026-12-02', 'pendiente', NULL),
(29, 19344534, 31803567, '22:19:00', '2026-12-02', 'pendiente', NULL),
(30, 32687826, 13629401, '14:24:00', '2026-12-03', 'pendiente', NULL),
(31, 19344534, 31803567, '12:29:00', '2026-12-04', 'pendiente', NULL),
(32, 32687826, 20891537, '15:25:00', '2027-01-04', 'pendiente', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `cedulaCliente` int(11) NOT NULL,
  `nombreCliente` varchar(100) NOT NULL,
  `fechaNacimiento` date DEFAULT NULL,
  `estadoDirCliente` varchar(100) DEFAULT NULL,
  `municipioDirCliente` varchar(100) DEFAULT NULL,
  `parroquiaDirCliente` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`cedulaCliente`, `nombreCliente`, `fechaNacimiento`, `estadoDirCliente`, `municipioDirCliente`, `parroquiaDirCliente`) VALUES
(13629401, 'Carlos Alberto Peña Montilla', '1978-05-09', 'Lara', 'Palavecino', 'José Gregorio Bastidas'),
(16735890, 'Luis Fernando Rojas Uzcátegui', '1987-02-11', 'Lara', 'Jiménez', 'Juan Bautista Rodríguez'),
(19472605, 'Andrés Eduardo Silva Castellanos', '1988-11-22', 'Lara', 'Simón Planas', 'Sarare'),
(20891537, 'Diego Alejandro Vargas Quintero', '1991-04-11', 'Lara', 'Iribarren', 'Juares'),
(23154728, 'Valeria del Carmen Torres Medina', '1999-11-30', 'Lara', 'Iribarren', 'Concepción'),
(25843912, 'Camila Valentina Mendoza Ríos', '1997-05-14', 'Lara', 'Jiménez', 'José Bernardo Dorante'),
(27508163, 'Mariana Isabel Briceño Sequera', '1998-06-05', 'Lara', 'Urdaneta', 'Xaguas'),
(31803567, 'Juan Carlos Perez Marchan', '2000-06-16', 'Lara', 'Iribarren', 'El Cují');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalleproductoservicio`
--

CREATE TABLE `detalleproductoservicio` (
  `idServicio` int(11) NOT NULL,
  `idProducto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `rendimiento` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalleproductoservicio`
--

INSERT INTO `detalleproductoservicio` (`idServicio`, `idProducto`, `cantidad`, `rendimiento`) VALUES
(7, 9, 1, 10),
(7, 12, 1, 1),
(8, 20, 1, 1),
(10, 8, 1, 1),
(10, 11, 1, 1),
(10, 12, 1, 1),
(10, 13, 1, 1),
(11, 9, 1, 5),
(11, 12, 1, 1),
(11, 13, 1, 1),
(14, 12, 1, 1),
(14, 13, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_citas`
--

CREATE TABLE `detalle_citas` (
  `idServicio` int(11) NOT NULL,
  `idCita` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_citas`
--

INSERT INTO `detalle_citas` (`idServicio`, `idCita`) VALUES
(7, 21),
(7, 23),
(7, 26),
(7, 27),
(7, 32),
(8, 20),
(8, 29),
(10, 22),
(10, 25),
(10, 28),
(10, 30),
(10, 31),
(11, 20),
(11, 27),
(14, 24),
(14, 26);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `idVenta` int(11) NOT NULL,
  `idProducto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precioUnitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_venta`
--

INSERT INTO `detalle_venta` (`idVenta`, `idProducto`, `cantidad`, `precioUnitario`) VALUES
(3, 12, 1, 2962.02),
(3, 13, 1, 4936.70),
(5, 12, 1, 2962.02),
(5, 13, 1, 4936.70),
(6, 12, 1, 2962.02),
(7, 10, 1, 19746.80);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diagnostico`
--

CREATE TABLE `diagnostico` (
  `idDiagnostico` int(11) NOT NULL,
  `cedulaCliente` int(11) NOT NULL,
  `idPiel` int(11) DEFAULT NULL,
  `fecha_diagnostico` date NOT NULL,
  `frente` varchar(255) DEFAULT NULL,
  `nariz` varchar(255) DEFAULT NULL,
  `mejilla_izq` varchar(255) DEFAULT NULL,
  `mejilla_der` varchar(255) DEFAULT NULL,
  `menton` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `diagnostico`
--

INSERT INTO `diagnostico` (`idDiagnostico`, `cedulaCliente`, `idPiel`, `fecha_diagnostico`, `frente`, `nariz`, `mejilla_izq`, `mejilla_der`, `menton`) VALUES
(13, 16735890, 1, '2026-11-29', 'Deshidratación leve, líneas finas', 'Poros cerrados, descamación leve', 'Tirantez, opacidad, piel fina', 'Resequedad, leve rojez', 'Textura áspera, deshidratado'),
(14, 27508163, 2, '2026-11-29', 'Exceso de sebo, brillo', 'Puntos negros, poros dilatados', 'Brillo leve, poros visibles', 'Brillo leve, comedones cerrados', 'Brotes activos, grasa'),
(15, 23154728, 3, '2026-11-29', 'Zona T grasa, brillo', 'Puntos negros, poros dilatados', 'Normal, buena hidratación', 'Normal, leve tirantez', 'Brillo leve, poros visibles');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especialidad`
--

CREATE TABLE `especialidad` (
  `idEspecialidad` int(11) NOT NULL,
  `nombreEspecialidad` varchar(100) NOT NULL,
  `descripcionEspecialidad` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `especialidad`
--

INSERT INTO `especialidad` (`idEspecialidad`, `nombreEspecialidad`, `descripcionEspecialidad`) VALUES
(1, 'Dermatología Cosmética', 'Cuidado estético y tratamientos de afecciones superficiales.'),
(2, 'Tratamientos Faciales Avanzados', 'Especialista en limpiezas profundas, peeling e hidratación.'),
(3, 'Cosmiatría Corporal', 'Tratamientos reductores, reafirmantes y de renovación dérmica corporal.'),
(4, 'Aparatología Estética', 'Manejo de tecnologías como microdermabrasión, radiofrecuencia y fototerapia.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `esteticista`
--

CREATE TABLE `esteticista` (
  `cedulaEsteticista` int(11) NOT NULL,
  `nombreEsteticista` varchar(100) NOT NULL,
  `correoElectronico` varchar(100) DEFAULT NULL,
  `idEspecialidad` int(11) DEFAULT NULL,
  `fechaNacimiento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `esteticista`
--

INSERT INTO `esteticista` (`cedulaEsteticista`, `nombreEsteticista`, `correoElectronico`, `idEspecialidad`, `fechaNacimiento`) VALUES
(19344534, 'Carminis Betancourt', 'carminisbetancourt9@gmail.com', 3, '1989-06-23'),
(32687826, 'Lorena Carrasquero', 'lorepaocarrasquero12@gmail.com', 1, '2006-11-03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodo_pago`
--

CREATE TABLE `metodo_pago` (
  `idMetodoPago` int(11) NOT NULL,
  `nom_MetodoPago` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `metodo_pago`
--

INSERT INTO `metodo_pago` (`idMetodoPago`, `nom_MetodoPago`) VALUES
(1, 'Pago Móvil'),
(2, 'Efectivo'),
(3, 'Zelle'),
(4, 'Transferencia Bancaria');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `moneda`
--

CREATE TABLE `moneda` (
  `id_moneda` int(11) NOT NULL,
  `nombre_moneda` varchar(50) NOT NULL,
  `simbolo` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `moneda`
--

INSERT INTO `moneda` (`id_moneda`, `nombre_moneda`, `simbolo`) VALUES
(1, 'Dólar', '$'),
(2, 'Bolívar', 'Bs'),
(3, 'Euro', '€');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago_venta`
--

CREATE TABLE `pago_venta` (
  `id_pago` int(11) NOT NULL,
  `idVenta` int(11) NOT NULL,
  `idMetodoPago` int(11) DEFAULT NULL,
  `id_moneda` int(11) DEFAULT NULL,
  `monto_pagado` decimal(10,2) NOT NULL,
  `tasa_cobrada` decimal(10,4) NOT NULL,
  `fecha_pago` datetime NOT NULL,
  `referencia` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago_venta`
--

INSERT INTO `pago_venta` (`id_pago`, `idVenta`, `idMetodoPago`, `id_moneda`, `monto_pagado`, `tasa_cobrada`, `fecha_pago`, `referencia`) VALUES
(3, 3, 1, 2, 7898.72, 987.3400, '2026-11-29 11:34:08', '65767576'),
(5, 5, 4, 2, 7898.72, 987.3400, '2026-11-29 11:34:59', '765786'),
(6, 6, 1, 2, 2962.02, 987.3400, '2026-11-29 11:35:00', '8676867'),
(7, 7, 1, 2, 19746.80, 987.3400, '2026-11-29 12:09:01', '45646');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `piel`
--

CREATE TABLE `piel` (
  `idPiel` int(11) NOT NULL,
  `nom_Piel` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `piel`
--

INSERT INTO `piel` (`idPiel`, `nom_Piel`) VALUES
(1, 'Seca'),
(2, 'Grasa'),
(3, 'Mixta'),
(4, 'Sensible'),
(5, 'Acneica'),
(6, 'Madura');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `idProducto` int(11) NOT NULL,
  `nombreProducto` varchar(100) NOT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `precioCosto` decimal(12,0) NOT NULL,
  `precioProducto` decimal(10,2) NOT NULL,
  `idProveedor` int(11) DEFAULT NULL,
  `cantidadActual` decimal(18,6) NOT NULL,
  `id_tipo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`idProducto`, `nombreProducto`, `marca`, `precioCosto`, `precioProducto`, `idProveedor`, `cantidadActual`, `id_tipo`) VALUES
(8, 'Ungüento hidratante con vitaminas A y D', 'health and beyon', 0, 20.00, 6, 28.000000, 3),
(9, 'Limpiador Facial en Gel', 'NaturaDerma Lab', 0, 10.00, 6, 9.700000, 3),
(10, 'Protector Solar Fluido Invisible FPS 50+', 'SolisCare', 0, 20.00, 7, 19.000000, 1),
(11, 'Tónico Exfoliante Concentrado', 'DermaNova', 0, 30.00, 9, 6.000000, 2),
(12, 'Mascarilla DreamBarrier', 'KoraVelvet', 0, 3.00, 9, 33.000000, 3),
(13, 'Agua Micelar Desmaquillante PureCloud', 'Olea Skincare', 0, 5.00, 9, 25.000000, 3),
(15, 'Peeling Químico Renovador', 'DermaNova', 0, 20.00, 8, 6.000000, 2),
(20, 'Peeling Exfoliante Bifásico', 'LuminaSkin', 0, 15.00, 6, 8.000000, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `idProveedor` int(11) NOT NULL,
  `rif` varchar(50) NOT NULL,
  `nombreProveedor` varchar(100) NOT NULL,
  `estadoDirProveedor` varchar(100) DEFAULT NULL,
  `municipioDirProveedor` varchar(100) DEFAULT NULL,
  `parroquiaDirProveedor` varchar(100) DEFAULT NULL,
  `telefono` varchar(12) NOT NULL,
  `correo` varchar(254) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`idProveedor`, `rif`, `nombreProveedor`, `estadoDirProveedor`, `municipioDirProveedor`, `parroquiaDirProveedor`, `telefono`, `correo`) VALUES
(6, 'J-34342344-3', 'BeautyNow', 'Lara', 'Iribarren', 'Catedral', '04143454453', 'BeautyNow@gmail.com'),
(7, 'J-43243242-2', 'CBC Belleza Center', 'Lara', 'Jiménez', 'Cuara', '04247635790', 'CBCBellezaCenter@gmail.com'),
(8, 'J-35477604-6', 'Sofi Medical, C.A', 'Distrito Capital', 'Bolivariano Libertador', 'El Paraíso', '04126564646', 'SofiMedical@gmail.com'),
(9, 'V-14938048-1', 'Distribuidora Lookss, C.A', 'Barinas', 'Barinas', 'San Silvestre', '04165765387', 'DistribuidoraLookssC.A@gmail.com'),
(10, 'J-32389603-4', 'Luce Bella Bqto', 'Lara', 'Iribarren', 'Catedral', '04145340878', 'LuceBellaBqto@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `tipo_usuario` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `tipo_usuario`) VALUES
(1, 'Administrador'),
(2, 'Esteticista'),
(3, 'Cliente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio`
--

CREATE TABLE `servicio` (
  `idServicio` int(11) NOT NULL,
  `nombreServicio` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicio`
--

INSERT INTO `servicio` (`idServicio`, `nombreServicio`, `precio`, `descripcion`) VALUES
(7, 'Limpieza Facial Profunda con Hidratación', 30.00, 'Extracción de impurezas y puntos negros mediante vapor de ozono, seguida de mascarilla calmante y sellado hidratante'),
(8, 'Peeling Químico Renovador', 20.00, 'Aplicación controlada de ácidos dermatológicos para exfoliar capas superficiales de la piel, atenuar manchas y mejorar la textura'),
(10, 'Hidrolipoclasia', 50.00, 'Masaje terapéutico especializado para reducir la retención de líquidos, desinflamar tejidos y mejorar la circulación.'),
(11, 'Radiofrecuencia Facial Reafirmante', 30.00, 'Tratamiento no invasivo con calor controlado que tensa la piel, mejora la flacidez y redefine el óvalo facial'),
(14, 'Dermapen Microneedling Facial', 30.00, 'Terapia de micropunciones que estimula la producción natural de colágeno y elastina para tratar cicatrices de acné y líneas finas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sistema_migraciones`
--

CREATE TABLE `sistema_migraciones` (
  `clave` varchar(64) NOT NULL,
  `aplicada_en` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sistema_migraciones`
--

INSERT INTO `sistema_migraciones` (`clave`, `aplicada_en`) VALUES
('precios_catalogo_usd', '2026-11-27 22:13:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tasa_moneda`
--

CREATE TABLE `tasa_moneda` (
  `id_tasa` int(11) NOT NULL,
  `id_moneda` int(11) NOT NULL,
  `fecha_tasa` date NOT NULL,
  `monto_tasa` decimal(10,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tasa_moneda`
--

INSERT INTO `tasa_moneda` (`id_tasa`, `id_moneda`, `fecha_tasa`, `monto_tasa`) VALUES
(7, 1, '2026-11-29', 989.3400),
(8, 3, '2026-11-29', 1005.0000),
(9, 1, '2026-11-30', 946.3500);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `telefonocliente`
--

CREATE TABLE `telefonocliente` (
  `idTelefonoCliente` int(11) NOT NULL,
  `cedulaCliente` int(11) NOT NULL,
  `numTelefonoCliente` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `telefonocliente`
--

INSERT INTO `telefonocliente` (`idTelefonoCliente`, `cedulaCliente`, `numTelefonoCliente`) VALUES
(12, 31803567, '04144654643'),
(13, 25843912, '04164343244'),
(14, 19472605, '04144354353'),
(15, 16735890, '04128686866'),
(16, 23154728, '04264356880'),
(17, 13629401, '04165759533'),
(18, 27508163, '04146576932'),
(19, 20891537, '04144565644');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `telefonoesteticista`
--

CREATE TABLE `telefonoesteticista` (
  `idTelefonoEsteticista` int(11) NOT NULL,
  `cedulaEsteticista` int(11) NOT NULL,
  `numTelefonoEsteticista` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `telefonoesteticista`
--

INSERT INTO `telefonoesteticista` (`idTelefonoEsteticista`, `cedulaEsteticista`, `numTelefonoEsteticista`) VALUES
(5, 19344534, '04142346865'),
(6, 32687826, '04262467732');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `telefonoproveedor`
--

CREATE TABLE `telefonoproveedor` (
  `idTelefonoProveedor` int(11) NOT NULL,
  `idProveedor` int(11) NOT NULL,
  `numTelefonoProveedor` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_antecedente`
--

CREATE TABLE `tipo_antecedente` (
  `id_tipo_antecedente` int(11) NOT NULL,
  `nom_tipo_antecedente` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_antecedente`
--

INSERT INTO `tipo_antecedente` (`id_tipo_antecedente`, `nom_tipo_antecedente`) VALUES
(1, 'Alergias'),
(2, 'Tratamientos Previos'),
(3, 'Condiciones Médicas'),
(4, 'Cirugías o Procedimientos Recientes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_producto`
--

CREATE TABLE `tipo_producto` (
  `id_tipo` int(11) NOT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `nombre_tipo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_producto`
--

INSERT INTO `tipo_producto` (`id_tipo`, `id_categoria`, `nombre_tipo`) VALUES
(1, 1, 'Venta'),
(2, 1, 'Insumo'),
(3, 1, 'Ambos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `cedula` int(11) NOT NULL,
  `rol` int(11) DEFAULT NULL,
  `usuario` varchar(32) NOT NULL,
  `clave` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`cedula`, `rol`, `usuario`, `clave`) VALUES
(12345678, 1, 'carminis', '1234'),
(23456789, 3, 'nica', '1234'),
(43534543, 3, 'fgdgfdg', 'fdgdfg'),
(87654321, 2, 'gocho', '1234');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `idVenta` int(11) NOT NULL,
  `cedulaCliente` int(11) DEFAULT NULL,
  `fechaCompra` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`idVenta`, `cedulaCliente`, `fechaCompra`) VALUES
(3, 20891537, '2026-11-29 11:33:00'),
(5, 16735890, '2026-11-29 11:34:00'),
(6, 20891537, '2026-11-29 11:35:00'),
(7, 13629401, '2026-11-29 12:08:00');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `antecedentes`
--
ALTER TABLE `antecedentes`
  ADD PRIMARY KEY (`id_antecedente`),
  ADD KEY `cedulaCliente` (`cedulaCliente`),
  ADD KEY `id_tipo_antecedente` (`id_tipo_antecedente`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`idCita`),
  ADD KEY `cedulaEsteticista` (`cedulaEsteticista`),
  ADD KEY `cedulaCliente` (`cedulaCliente`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`cedulaCliente`);

--
-- Indices de la tabla `detalleproductoservicio`
--
ALTER TABLE `detalleproductoservicio`
  ADD PRIMARY KEY (`idServicio`,`idProducto`),
  ADD KEY `idProducto` (`idProducto`);

--
-- Indices de la tabla `detalle_citas`
--
ALTER TABLE `detalle_citas`
  ADD PRIMARY KEY (`idServicio`,`idCita`),
  ADD KEY `idCita` (`idCita`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`idVenta`,`idProducto`),
  ADD KEY `idProducto` (`idProducto`);

--
-- Indices de la tabla `diagnostico`
--
ALTER TABLE `diagnostico`
  ADD PRIMARY KEY (`idDiagnostico`),
  ADD KEY `cedulaCliente` (`cedulaCliente`),
  ADD KEY `idPiel` (`idPiel`);

--
-- Indices de la tabla `especialidad`
--
ALTER TABLE `especialidad`
  ADD PRIMARY KEY (`idEspecialidad`);

--
-- Indices de la tabla `esteticista`
--
ALTER TABLE `esteticista`
  ADD PRIMARY KEY (`cedulaEsteticista`),
  ADD KEY `idEspecialidad` (`idEspecialidad`);

--
-- Indices de la tabla `metodo_pago`
--
ALTER TABLE `metodo_pago`
  ADD PRIMARY KEY (`idMetodoPago`);

--
-- Indices de la tabla `moneda`
--
ALTER TABLE `moneda`
  ADD PRIMARY KEY (`id_moneda`);

--
-- Indices de la tabla `pago_venta`
--
ALTER TABLE `pago_venta`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `idVenta` (`idVenta`),
  ADD KEY `idMetodoPago` (`idMetodoPago`),
  ADD KEY `id_moneda` (`id_moneda`);

--
-- Indices de la tabla `piel`
--
ALTER TABLE `piel`
  ADD PRIMARY KEY (`idPiel`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`idProducto`),
  ADD KEY `idProveedor` (`idProveedor`),
  ADD KEY `fk_producto_tipo` (`id_tipo`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`idProveedor`),
  ADD UNIQUE KEY `rif` (`rif`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `servicio`
--
ALTER TABLE `servicio`
  ADD PRIMARY KEY (`idServicio`);

--
-- Indices de la tabla `sistema_migraciones`
--
ALTER TABLE `sistema_migraciones`
  ADD PRIMARY KEY (`clave`);

--
-- Indices de la tabla `tasa_moneda`
--
ALTER TABLE `tasa_moneda`
  ADD PRIMARY KEY (`id_tasa`),
  ADD KEY `id_moneda` (`id_moneda`);

--
-- Indices de la tabla `telefonocliente`
--
ALTER TABLE `telefonocliente`
  ADD PRIMARY KEY (`idTelefonoCliente`),
  ADD KEY `cedulaCliente` (`cedulaCliente`);

--
-- Indices de la tabla `telefonoesteticista`
--
ALTER TABLE `telefonoesteticista`
  ADD PRIMARY KEY (`idTelefonoEsteticista`),
  ADD KEY `cedulaEsteticista` (`cedulaEsteticista`);

--
-- Indices de la tabla `telefonoproveedor`
--
ALTER TABLE `telefonoproveedor`
  ADD PRIMARY KEY (`idTelefonoProveedor`),
  ADD KEY `idProveedor` (`idProveedor`);

--
-- Indices de la tabla `tipo_antecedente`
--
ALTER TABLE `tipo_antecedente`
  ADD PRIMARY KEY (`id_tipo_antecedente`);

--
-- Indices de la tabla `tipo_producto`
--
ALTER TABLE `tipo_producto`
  ADD PRIMARY KEY (`id_tipo`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`cedula`),
  ADD KEY `rol` (`rol`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`idVenta`),
  ADD KEY `cedulaCliente` (`cedulaCliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `antecedentes`
--
ALTER TABLE `antecedentes`
  MODIFY `id_antecedente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `idCita` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `diagnostico`
--
ALTER TABLE `diagnostico`
  MODIFY `idDiagnostico` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `especialidad`
--
ALTER TABLE `especialidad`
  MODIFY `idEspecialidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `metodo_pago`
--
ALTER TABLE `metodo_pago`
  MODIFY `idMetodoPago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `moneda`
--
ALTER TABLE `moneda`
  MODIFY `id_moneda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `pago_venta`
--
ALTER TABLE `pago_venta`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `piel`
--
ALTER TABLE `piel`
  MODIFY `idPiel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `idProducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `idProveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `servicio`
--
ALTER TABLE `servicio`
  MODIFY `idServicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `tasa_moneda`
--
ALTER TABLE `tasa_moneda`
  MODIFY `id_tasa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `telefonocliente`
--
ALTER TABLE `telefonocliente`
  MODIFY `idTelefonoCliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `telefonoesteticista`
--
ALTER TABLE `telefonoesteticista`
  MODIFY `idTelefonoEsteticista` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `telefonoproveedor`
--
ALTER TABLE `telefonoproveedor`
  MODIFY `idTelefonoProveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `tipo_antecedente`
--
ALTER TABLE `tipo_antecedente`
  MODIFY `id_tipo_antecedente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipo_producto`
--
ALTER TABLE `tipo_producto`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `idVenta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `antecedentes`
--
ALTER TABLE `antecedentes`
  ADD CONSTRAINT `antecedentes_ibfk_1` FOREIGN KEY (`cedulaCliente`) REFERENCES `cliente` (`cedulaCliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `antecedentes_ibfk_2` FOREIGN KEY (`id_tipo_antecedente`) REFERENCES `tipo_antecedente` (`id_tipo_antecedente`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `citas`
--
ALTER TABLE `citas`
  ADD CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`cedulaEsteticista`) REFERENCES `esteticista` (`cedulaEsteticista`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`cedulaCliente`) REFERENCES `cliente` (`cedulaCliente`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalleproductoservicio`
--
ALTER TABLE `detalleproductoservicio`
  ADD CONSTRAINT `detalleproductoservicio_ibfk_1` FOREIGN KEY (`idServicio`) REFERENCES `servicio` (`idServicio`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalleproductoservicio_ibfk_2` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_citas`
--
ALTER TABLE `detalle_citas`
  ADD CONSTRAINT `detalle_citas_ibfk_1` FOREIGN KEY (`idServicio`) REFERENCES `servicio` (`idServicio`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_citas_ibfk_2` FOREIGN KEY (`idCita`) REFERENCES `citas` (`idCita`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detalle_venta` FOREIGN KEY (`idVenta`) REFERENCES `venta` (`idVenta`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `diagnostico`
--
ALTER TABLE `diagnostico`
  ADD CONSTRAINT `diagnostico_ibfk_1` FOREIGN KEY (`cedulaCliente`) REFERENCES `cliente` (`cedulaCliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `diagnostico_ibfk_2` FOREIGN KEY (`idPiel`) REFERENCES `piel` (`idPiel`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `esteticista`
--
ALTER TABLE `esteticista`
  ADD CONSTRAINT `esteticista_ibfk_1` FOREIGN KEY (`idEspecialidad`) REFERENCES `especialidad` (`idEspecialidad`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `pago_venta`
--
ALTER TABLE `pago_venta`
  ADD CONSTRAINT `fk_pago_metodo` FOREIGN KEY (`idMetodoPago`) REFERENCES `metodo_pago` (`idMetodoPago`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pago_moneda` FOREIGN KEY (`id_moneda`) REFERENCES `moneda` (`id_moneda`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pago_venta` FOREIGN KEY (`idVenta`) REFERENCES `venta` (`idVenta`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `fk_producto_tipo` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_producto` (`id_tipo`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`idProveedor`) REFERENCES `proveedor` (`idProveedor`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `tasa_moneda`
--
ALTER TABLE `tasa_moneda`
  ADD CONSTRAINT `fk_tasa_moneda` FOREIGN KEY (`id_moneda`) REFERENCES `moneda` (`id_moneda`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `telefonocliente`
--
ALTER TABLE `telefonocliente`
  ADD CONSTRAINT `telefonocliente_ibfk_1` FOREIGN KEY (`cedulaCliente`) REFERENCES `cliente` (`cedulaCliente`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `telefonoesteticista`
--
ALTER TABLE `telefonoesteticista`
  ADD CONSTRAINT `telefonoesteticista_ibfk_1` FOREIGN KEY (`cedulaEsteticista`) REFERENCES `esteticista` (`cedulaEsteticista`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `telefonoproveedor`
--
ALTER TABLE `telefonoproveedor`
  ADD CONSTRAINT `telefonoproveedor_ibfk_1` FOREIGN KEY (`idProveedor`) REFERENCES `proveedor` (`idProveedor`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `tipo_producto`
--
ALTER TABLE `tipo_producto`
  ADD CONSTRAINT `fk_tipo_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`rol`) REFERENCES `rol` (`id_rol`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `venta`
--
ALTER TABLE `venta`
  ADD CONSTRAINT `fk_venta_cliente` FOREIGN KEY (`cedulaCliente`) REFERENCES `cliente` (`cedulaCliente`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
