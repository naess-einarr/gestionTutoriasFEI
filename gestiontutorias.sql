-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: gestiontutorias
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `asignacion_tutor`
--

DROP TABLE IF EXISTS `asignacion_tutor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asignacion_tutor` (
  `idAsignacion` int NOT NULL AUTO_INCREMENT,
  `idTutor` int NOT NULL,
  `idTutorado` int NOT NULL,
  PRIMARY KEY (`idAsignacion`),
  KEY `fk_asig_tutor` (`idTutor`),
  KEY `fk_asig_tutorado` (`idTutorado`),
  CONSTRAINT `fk_asig_tutor` FOREIGN KEY (`idTutor`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `fk_asig_tutorado` FOREIGN KEY (`idTutorado`) REFERENCES `tutorado` (`idTutorado`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignacion_tutor`
--

LOCK TABLES `asignacion_tutor` WRITE;
/*!40000 ALTER TABLE `asignacion_tutor` DISABLE KEYS */;
INSERT INTO `asignacion_tutor` VALUES (12,9,15),(13,9,50),(15,10,4),(17,10,34),(18,10,26),(20,10,30),(21,10,32),(22,10,51),(23,10,52),(24,10,40),(25,10,35),(27,10,46),(28,10,2),(29,10,39),(30,10,38),(32,10,43),(33,10,41),(34,10,18),(35,11,14),(36,9,22),(37,12,36),(38,9,28),(39,11,12),(40,11,44),(41,7,20),(42,9,1),(43,9,2),(44,9,2),(45,7,3),(46,10,45),(47,9,5),(48,9,42),(49,10,6);
/*!40000 ALTER TABLE `asignacion_tutor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asistencia`
--

DROP TABLE IF EXISTS `asistencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asistencia` (
  `idAsistencia` int NOT NULL AUTO_INCREMENT,
  `idReporteTutoria` int NOT NULL,
  `idTutorado` int NOT NULL,
  `asistio` tinyint(1) DEFAULT '0',
  `enRiesgo` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`idAsistencia`),
  KEY `fk_asist_rep` (`idReporteTutoria`),
  KEY `fk_asist_alum` (`idTutorado`),
  CONSTRAINT `fk_asist_alum` FOREIGN KEY (`idTutorado`) REFERENCES `tutorado` (`idTutorado`),
  CONSTRAINT `fk_asist_rep` FOREIGN KEY (`idReporteTutoria`) REFERENCES `reporte_tutoria` (`idReporteTutoria`)
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asistencia`
--

LOCK TABLES `asistencia` WRITE;
/*!40000 ALTER TABLE `asistencia` DISABLE KEYS */;
INSERT INTO `asistencia` VALUES (97,9,27,1,1),(98,9,28,1,0),(99,9,29,1,0),(100,9,30,1,0),(101,9,31,1,0),(102,9,32,1,0),(103,9,33,1,0),(104,9,34,1,0),(105,9,35,1,0),(106,9,36,1,0),(107,9,37,1,0),(108,9,38,1,0),(109,9,39,1,0),(112,10,27,1,1),(113,10,28,1,1),(114,10,29,1,0),(115,10,30,1,0),(116,10,31,1,0),(117,10,32,1,0),(118,10,33,1,0),(119,10,34,1,0),(120,10,35,1,0),(121,10,36,1,0),(122,10,37,1,0),(123,10,38,1,0),(124,10,39,1,0),(127,11,27,1,1),(128,11,28,1,1),(129,11,29,1,1),(130,11,30,1,0),(131,11,31,1,0),(132,11,32,1,0),(133,11,33,1,0),(134,11,34,1,0),(135,11,35,1,0),(136,11,36,1,0),(137,11,37,1,0),(138,11,38,1,0),(139,11,39,1,0);
/*!40000 ALTER TABLE `asistencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_experiencia_educativa`
--

DROP TABLE IF EXISTS `catalogo_experiencia_educativa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_experiencia_educativa` (
  `idCatalogoEE` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`idCatalogoEE`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_experiencia_educativa`
--

LOCK TABLES `catalogo_experiencia_educativa` WRITE;
/*!40000 ALTER TABLE `catalogo_experiencia_educativa` DISABLE KEYS */;
INSERT INTO `catalogo_experiencia_educativa` VALUES (1,'Principios de Construcción de Software'),(2,'Principios de Diseño de Software'),(3,'Bases de Datos'),(4,'Programación Orientada a Objetos'),(5,'Estructuras de Datos'),(6,'Redes de Computadoras'),(7,'Sistemas Operativos'),(8,'Ingeniería de Requerimientos');
/*!40000 ALTER TABLE `catalogo_experiencia_educativa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_profesor`
--

DROP TABLE IF EXISTS `catalogo_profesor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_profesor` (
  `idCatalogoProfesor` int NOT NULL AUTO_INCREMENT,
  `nombreCompleto` varchar(255) NOT NULL,
  PRIMARY KEY (`idCatalogoProfesor`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_profesor`
--

LOCK TABLES `catalogo_profesor` WRITE;
/*!40000 ALTER TABLE `catalogo_profesor` DISABLE KEYS */;
INSERT INTO `catalogo_profesor` VALUES (1,'Ángel Juan Sánchez García'),(2,'María Karen Cortés Verdín'),(3,'Jorge Octavio Ocharán Hernández'),(4,'Luis Gerardo Montané Jiménez'),(5,'Guillermo Humberto De la Rosa Peñaloza'),(6,'Patricia Martínez Moreno'),(7,'Juan Carlos Pérez Arriaga'),(8,'José Rafael Rojano Cáceres'),(9,'María de los Ángeles Arenas Valdés'),(10,'Rafael Gómez Aguilar'),(11,'Zoylo Roberto Méndez'),(12,'José Juan Muñoz León'),(13,'Fredy Castañeda Sánchez'),(14,'Verónica Bolaños López'),(15,'Octavio Elihú Monterrosa Utrera'),(16,'Lisbeth Hernández González'),(17,'Celia Romero'),(18,'Carmen Mezura Godoy'),(19,'Eduardo Ahumada'),(20,'Virginia Lagunes Barradas');
/*!40000 ALTER TABLE `catalogo_profesor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evidencia`
--

DROP TABLE IF EXISTS `evidencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evidencia` (
  `idEvidencia` int NOT NULL AUTO_INCREMENT,
  `idReporteTutoria` int NOT NULL,
  `nombreArchivo` varchar(255) NOT NULL,
  `archivo` longblob NOT NULL,
  PRIMARY KEY (`idEvidencia`),
  KEY `fk_evidencia_reporte` (`idReporteTutoria`),
  CONSTRAINT `fk_evidencia_reporte` FOREIGN KEY (`idReporteTutoria`) REFERENCES `reporte_tutoria` (`idReporteTutoria`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evidencia`
--

LOCK TABLES `evidencia` WRITE;
/*!40000 ALTER TABLE `evidencia` DISABLE KEYS */;
/*!40000 ALTER TABLE `evidencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horario_tutor`
--

DROP TABLE IF EXISTS `horario_tutor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horario_tutor` (
  `idHorario` int NOT NULL AUTO_INCREMENT,
  `idTutor` int NOT NULL,
  `idSesion` int NOT NULL,
  `horaInicio` time NOT NULL,
  PRIMARY KEY (`idHorario`),
  UNIQUE KEY `uq_tutor_sesion` (`idTutor`,`idSesion`),
  KEY `fk_horario_sesion` (`idSesion`),
  CONSTRAINT `fk_horario_sesion` FOREIGN KEY (`idSesion`) REFERENCES `sesion_tutoria` (`idSesion`),
  CONSTRAINT `fk_horario_tutor` FOREIGN KEY (`idTutor`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horario_tutor`
--

LOCK TABLES `horario_tutor` WRITE;
/*!40000 ALTER TABLE `horario_tutor` DISABLE KEYS */;
/*!40000 ALTER TABLE `horario_tutor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oferta_academica`
--

DROP TABLE IF EXISTS `oferta_academica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oferta_academica` (
  `idOferta` int NOT NULL AUTO_INCREMENT,
  `idProgramaEducativo` int NOT NULL,
  `idCatalogoEE` int NOT NULL,
  `idCatalogoProfesor` int NOT NULL,
  PRIMARY KEY (`idOferta`),
  UNIQUE KEY `uq_asignacion_academica` (`idProgramaEducativo`,`idCatalogoEE`,`idCatalogoProfesor`),
  KEY `fk_oferta_ee` (`idCatalogoEE`),
  KEY `fk_oferta_prof` (`idCatalogoProfesor`),
  CONSTRAINT `fk_oferta_ee` FOREIGN KEY (`idCatalogoEE`) REFERENCES `catalogo_experiencia_educativa` (`idCatalogoEE`),
  CONSTRAINT `fk_oferta_pe` FOREIGN KEY (`idProgramaEducativo`) REFERENCES `programa_educativo` (`idProgramaEducativo`),
  CONSTRAINT `fk_oferta_prof` FOREIGN KEY (`idCatalogoProfesor`) REFERENCES `catalogo_profesor` (`idCatalogoProfesor`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oferta_academica`
--

LOCK TABLES `oferta_academica` WRITE;
/*!40000 ALTER TABLE `oferta_academica` DISABLE KEYS */;
INSERT INTO `oferta_academica` VALUES (20,1,3,6),(19,1,3,20),(23,1,4,7),(21,1,5,4),(22,1,5,19),(11,2,3,18),(13,2,4,5),(9,2,6,11),(10,2,6,13),(12,2,7,12),(1,3,1,1),(2,3,1,3),(4,3,2,1),(3,3,2,2),(6,3,3,18),(5,3,3,20),(8,3,4,4),(7,3,8,2),(18,4,5,19),(14,4,6,11),(15,4,6,15),(16,4,7,12),(17,4,7,16);
/*!40000 ALTER TABLE `oferta_academica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `periodo_escolar`
--

DROP TABLE IF EXISTS `periodo_escolar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `periodo_escolar` (
  `idPeriodo` int NOT NULL AUTO_INCREMENT,
  `fechaInicio` date NOT NULL,
  `fechaFin` date NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idPeriodo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periodo_escolar`
--

LOCK TABLES `periodo_escolar` WRITE;
/*!40000 ALTER TABLE `periodo_escolar` DISABLE KEYS */;
INSERT INTO `periodo_escolar` VALUES (1,'2024-08-01','2025-01-31','AGOSTO 2024 - ENERO 2025'),(2,'2025-02-01','2025-07-31','FEBRERO - JULIO 2025'),(3,'2025-08-01','2026-01-31','AGOSTO 2025 - ENERO 2026'),(4,'2026-02-01','2026-07-31','FEBRERO - JULIO 2026');
/*!40000 ALTER TABLE `periodo_escolar` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_nombre_periodo` BEFORE INSERT ON `periodo_escolar` FOR EACH ROW BEGIN
    DECLARE anio INT;
    DECLARE mes INT;
    SET anio = YEAR(NEW.fechaInicio);
    SET mes = MONTH(NEW.fechaInicio);

    IF mes = 2 THEN 
        SET NEW.nombre = CONCAT('FEBRERO - JULIO ', anio);
    ELSEIF mes = 8 THEN 
        SET NEW.nombre = CONCAT('AGOSTO ', anio, ' - ENERO ', anio + 1);
    ELSE
        SET NEW.nombre = CONCAT('PERIODO ESPECIAL ', anio);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `problematica_academica`
--

DROP TABLE IF EXISTS `problematica_academica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problematica_academica` (
  `idProblematica` int NOT NULL AUTO_INCREMENT,
  `idReporteTutoria` int NOT NULL,
  `idTutorado` int NOT NULL,
  `tipo` enum('ACADEMICA','PERSONAL') NOT NULL,
  `descripcion` text NOT NULL,
  `experienciaEducativa` varchar(150) DEFAULT NULL,
  `nombreProfesor` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`idProblematica`),
  KEY `fk_prob_rep` (`idReporteTutoria`),
  KEY `fk_prob_alum` (`idTutorado`),
  CONSTRAINT `fk_prob_alum` FOREIGN KEY (`idTutorado`) REFERENCES `tutorado` (`idTutorado`),
  CONSTRAINT `fk_prob_rep` FOREIGN KEY (`idReporteTutoria`) REFERENCES `reporte_tutoria` (`idReporteTutoria`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problematica_academica`
--

LOCK TABLES `problematica_academica` WRITE;
/*!40000 ALTER TABLE `problematica_academica` DISABLE KEYS */;
INSERT INTO `problematica_academica` VALUES (16,9,27,'ACADEMICA','Dificultades con la lógica de programación en Fundamentos.','Fundamentos de Programación','Mtra. Solange'),(17,10,28,'ACADEMICA','Reprobó primer parcial de Matemáticas Discretas.','Matemáticas Discretas','Dr. Juan Pérez'),(18,11,29,'PERSONAL','El estudiante manifiesta problemas familiares que afectan su concentración.',NULL,NULL);
/*!40000 ALTER TABLE `problematica_academica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `problematica_seleccionada`
--

DROP TABLE IF EXISTS `problematica_seleccionada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problematica_seleccionada` (
  `idSeleccion` int NOT NULL AUTO_INCREMENT,
  `idReporteGeneral` int NOT NULL,
  `idProblematica` int NOT NULL,
  PRIMARY KEY (`idSeleccion`),
  KEY `fk_sel_rg` (`idReporteGeneral`),
  KEY `fk_sel_prob` (`idProblematica`),
  CONSTRAINT `fk_sel_prob` FOREIGN KEY (`idProblematica`) REFERENCES `problematica_academica` (`idProblematica`),
  CONSTRAINT `fk_sel_rg` FOREIGN KEY (`idReporteGeneral`) REFERENCES `reporte_general` (`idReporteGeneral`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problematica_seleccionada`
--

LOCK TABLES `problematica_seleccionada` WRITE;
/*!40000 ALTER TABLE `problematica_seleccionada` DISABLE KEYS */;
INSERT INTO `problematica_seleccionada` VALUES (14,11,18);
/*!40000 ALTER TABLE `problematica_seleccionada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programa_educativo`
--

DROP TABLE IF EXISTS `programa_educativo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programa_educativo` (
  `idProgramaEducativo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `idJefeCarrera` int DEFAULT NULL,
  `idCoordinador` int DEFAULT NULL,
  PRIMARY KEY (`idProgramaEducativo`),
  KEY `fk_pe_jefe` (`idJefeCarrera`),
  KEY `fk_pe_coord` (`idCoordinador`),
  CONSTRAINT `fk_pe_coord` FOREIGN KEY (`idCoordinador`) REFERENCES `usuario` (`idUsuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_pe_jefe` FOREIGN KEY (`idJefeCarrera`) REFERENCES `usuario` (`idUsuario`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programa_educativo`
--

LOCK TABLES `programa_educativo` WRITE;
/*!40000 ALTER TABLE `programa_educativo` DISABLE KEYS */;
INSERT INTO `programa_educativo` VALUES (1,'Ingeniería en Ciencas de Datos',22,23),(2,'Ingeniería en Sistemas y Tecnologías de la Información',13,14),(3,'Ingeniería de Software',7,9),(4,'Ingeniería de Ciberseguridad e Infraestructura de Computo',21,19);
/*!40000 ALTER TABLE `programa_educativo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reporte_general`
--

DROP TABLE IF EXISTS `reporte_general`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reporte_general` (
  `idReporteGeneral` int NOT NULL AUTO_INCREMENT,
  `idCoordinador` int NOT NULL,
  `idSesion` int NOT NULL,
  `idProgramaEducativo` int NOT NULL,
  `fechaElaboracion` datetime DEFAULT CURRENT_TIMESTAMP,
  `comentariosGenerales` varchar(300) NOT NULL,
  `totalAsistentes` int DEFAULT '0',
  `totalEnRiesgo` int DEFAULT '0',
  `estatus` enum('BORRADOR','ENVIADO','REVISADO') DEFAULT 'BORRADOR',
  PRIMARY KEY (`idReporteGeneral`),
  KEY `fk_rg_coord` (`idCoordinador`),
  KEY `fk_rg_sesion` (`idSesion`),
  KEY `fk_rg_pe` (`idProgramaEducativo`),
  CONSTRAINT `fk_rg_coord` FOREIGN KEY (`idCoordinador`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `fk_rg_pe` FOREIGN KEY (`idProgramaEducativo`) REFERENCES `programa_educativo` (`idProgramaEducativo`),
  CONSTRAINT `fk_rg_sesion` FOREIGN KEY (`idSesion`) REFERENCES `sesion_tutoria` (`idSesion`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reporte_general`
--

LOCK TABLES `reporte_general` WRITE;
/*!40000 ALTER TABLE `reporte_general` DISABLE KEYS */;
INSERT INTO `reporte_general` VALUES (9,9,10,3,'2025-10-15 06:17:04','Se requiere el apoyo de asesorias PAFIS de la experiencia educativa para el tutorado.',13,1,'REVISADO'),(10,9,17,3,'2025-10-16 18:57:41','Se incrementa la atención en tutorados de primer semestre.',13,2,'REVISADO'),(11,9,18,3,'2025-12-17 02:32:59','Se reportan 3 estudiantes en riesgo del programa de Ingeniería de Software. Se requiere canalización psicológica para el caso de Ruben Navarro.',13,3,'BORRADOR');
/*!40000 ALTER TABLE `reporte_general` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reporte_tutoria`
--

DROP TABLE IF EXISTS `reporte_tutoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reporte_tutoria` (
  `idReporteTutoria` int NOT NULL AUTO_INCREMENT,
  `idTutor` int NOT NULL,
  `idSesion` int NOT NULL,
  `idProgramaEducativo` int NOT NULL,
  `descripcionGeneral` varchar(300) DEFAULT NULL,
  `estado` enum('BORRADOR','ENVIADO','REVISADO') DEFAULT 'BORRADOR',
  `fechaEntrega` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idReporteTutoria`),
  KEY `fk_rt_tutor` (`idTutor`),
  KEY `fk_rt_sesion` (`idSesion`),
  KEY `fk_rt_pe` (`idProgramaEducativo`),
  CONSTRAINT `fk_rt_pe` FOREIGN KEY (`idProgramaEducativo`) REFERENCES `programa_educativo` (`idProgramaEducativo`),
  CONSTRAINT `fk_rt_sesion` FOREIGN KEY (`idSesion`) REFERENCES `sesion_tutoria` (`idSesion`),
  CONSTRAINT `fk_rt_tutor` FOREIGN KEY (`idTutor`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reporte_tutoria`
--

LOCK TABLES `reporte_tutoria` WRITE;
/*!40000 ALTER TABLE `reporte_tutoria` DISABLE KEYS */;
INSERT INTO `reporte_tutoria` VALUES (9,9,10,3,'Primera sesión: Se identifica riesgo académico temprano.','ENVIADO','2025-10-17 02:32:57'),(10,9,17,3,'Seguimiento: Se suma un caso de riesgo por inasistencias.','ENVIADO','2025-11-17 02:32:57'),(11,9,18,3,'Tercera sesión. Nuevo caso detectado con problemática personal.','ENVIADO','2025-12-17 02:32:57');
/*!40000 ALTER TABLE `reporte_tutoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `respuesta_reporte_general`
--

DROP TABLE IF EXISTS `respuesta_reporte_general`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `respuesta_reporte_general` (
  `idRespuesta` int NOT NULL AUTO_INCREMENT,
  `idReporteGeneral` int NOT NULL,
  `idUsuarioResponde` int NOT NULL,
  `mensaje` text NOT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idRespuesta`),
  KEY `fk_resp_rg` (`idReporteGeneral`),
  KEY `fk_resp_user` (`idUsuarioResponde`),
  CONSTRAINT `fk_resp_rg` FOREIGN KEY (`idReporteGeneral`) REFERENCES `reporte_general` (`idReporteGeneral`),
  CONSTRAINT `fk_resp_user` FOREIGN KEY (`idUsuarioResponde`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `respuesta_reporte_general`
--

LOCK TABLES `respuesta_reporte_general` WRITE;
/*!40000 ALTER TABLE `respuesta_reporte_general` DISABLE KEYS */;
/*!40000 ALTER TABLE `respuesta_reporte_general` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semestre`
--

DROP TABLE IF EXISTS `semestre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `semestre` (
  `idSemestre` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`idSemestre`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semestre`
--

LOCK TABLES `semestre` WRITE;
/*!40000 ALTER TABLE `semestre` DISABLE KEYS */;
INSERT INTO `semestre` VALUES (1,'1'),(2,'2'),(3,'3'),(4,'4'),(5,'5'),(6,'6'),(7,'7'),(8,'8'),(9,'9'),(10,'10'),(11,'11'),(12,'12');
/*!40000 ALTER TABLE `semestre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sesion_tutoria`
--

DROP TABLE IF EXISTS `sesion_tutoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sesion_tutoria` (
  `idSesion` int NOT NULL AUTO_INCREMENT,
  `idPeriodo` int NOT NULL,
  `idProgramaEducativo` int NOT NULL,
  `numeroSesion` int NOT NULL,
  `fechaSesion` date NOT NULL,
  `estado` enum('ABIERTA','CERRADA') DEFAULT 'ABIERTA',
  PRIMARY KEY (`idSesion`),
  KEY `fk_sesion_periodo` (`idPeriodo`),
  KEY `fk_sesion_pe` (`idProgramaEducativo`),
  CONSTRAINT `fk_sesion_pe` FOREIGN KEY (`idProgramaEducativo`) REFERENCES `programa_educativo` (`idProgramaEducativo`),
  CONSTRAINT `fk_sesion_periodo` FOREIGN KEY (`idPeriodo`) REFERENCES `periodo_escolar` (`idPeriodo`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sesion_tutoria`
--

LOCK TABLES `sesion_tutoria` WRITE;
/*!40000 ALTER TABLE `sesion_tutoria` DISABLE KEYS */;
INSERT INTO `sesion_tutoria` VALUES (10,3,3,1,'2025-12-15','CERRADA'),(11,3,2,1,'2025-12-11','CERRADA'),(12,3,2,2,'2025-12-15','CERRADA'),(13,3,2,3,'2025-12-17','CERRADA'),(14,3,2,4,'2025-12-18','ABIERTA'),(15,3,4,1,'2025-12-15','CERRADA'),(16,3,4,2,'2025-12-17','ABIERTA'),(17,3,3,2,'2025-12-16','CERRADA'),(18,3,3,3,'2025-12-17','ABIERTA');
/*!40000 ALTER TABLE `sesion_tutoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tutorado`
--

DROP TABLE IF EXISTS `tutorado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tutorado` (
  `idTutorado` int NOT NULL AUTO_INCREMENT,
  `matricula` varchar(20) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `apellidoPaterno` varchar(255) NOT NULL,
  `apellidoMaterno` varchar(255) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `idProgramaEducativo` int NOT NULL,
  `idSemestre` int NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `enRiesgo` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`idTutorado`),
  UNIQUE KEY `matricula` (`matricula`),
  KEY `fk_tutorado_pe` (`idProgramaEducativo`),
  KEY `fk_tutorado_semestre` (`idSemestre`),
  CONSTRAINT `fk_tutorado_pe` FOREIGN KEY (`idProgramaEducativo`) REFERENCES `programa_educativo` (`idProgramaEducativo`),
  CONSTRAINT `fk_tutorado_semestre` FOREIGN KEY (`idSemestre`) REFERENCES `semestre` (`idSemestre`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tutorado`
--

LOCK TABLES `tutorado` WRITE;
/*!40000 ALTER TABLE `tutorado` DISABLE KEYS */;
INSERT INTO `tutorado` VALUES (1,'S23014093','Marcos Zenón','Sánchez','','zS23014093@estudiantes.uv.mx',1,1,1,0),(2,'S23014011','Jorge Manuel','Cobos','Castro','zS23014011@estudiantes.uv.mx',1,1,1,0),(3,'S22317478','Beatriz','Hernandez','Gil','zS22317478@estudiantes.uv.mx',1,1,1,0),(4,'S24112906','Carlos','Martinez','Sanz','zS24112906@estudiantes.uv.mx',1,3,1,0),(5,'S24934208','Andrea','Escudero','Sanchez','zS24934208@estudiantes.uv.mx',1,3,1,0),(6,'S22375627','Diego','Garrido','Hernandez','zS22375627@estudiantes.uv.mx',1,3,1,0),(7,'S23809182','Natalia','Gil','Ruiz','zS23809182@estudiantes.uv.mx',1,5,1,0),(8,'S23792863','David','Serrano','Lopez','zS23792863@estudiantes.uv.mx',1,5,1,0),(9,'S21339406','Sofia','Dominguez','Garrido','zS21339406@estudiantes.uv.mx',1,5,1,0),(10,'S21131887','Diego','Gil','Serrano','zS21131887@estudiantes.uv.mx',1,7,1,0),(11,'S21219590','Patricia','Jimenez','Martinez','zS21219590@estudiantes.uv.mx',1,7,1,0),(12,'S21453214','Monica','Morales','Garcia','zS21453214@estudiantes.uv.mx',1,7,1,0),(13,'S22198873','Alberto','Torres','Ortiz','zS22198873@estudiantes.uv.mx',1,9,1,0),(14,'S21457807','Beatriz','Castillo','Ramos','zS21457807@estudiantes.uv.mx',2,1,1,0),(15,'S20842007','Pilar','Iglesias','Marin','zS20842007@estudiantes.uv.mx',2,1,1,0),(16,'S21920671','Patricia','Gomez','Guerrero','zS21920671@estudiantes.uv.mx',2,1,1,0),(17,'S21635068','Patricia','Castro','Jimenez','zS21635068@estudiantes.uv.mx',2,3,1,0),(18,'S23124809','Roberto','Hernandez','Santos','zS23124809@estudiantes.uv.mx',2,3,1,0),(19,'S20851061','Jorge','Rubio','Gutierrez','zS20851061@estudiantes.uv.mx',2,3,1,0),(20,'S22923114','David','Molina','Jimenez','zS22923114@estudiantes.uv.mx',2,5,1,0),(21,'S23616747','Claudia','Cano','Martin','zS23616747@estudiantes.uv.mx',2,5,1,0),(22,'S20786891','Andrea','Ramos','Hernandez','zS20786891@estudiantes.uv.mx',2,5,1,0),(23,'S20163953','Elena','Muñoz','Morales','zS20163953@estudiantes.uv.mx',2,7,1,0),(24,'S22784313','Beatriz','Rubio','Ortiz','zS22784313@estudiantes.uv.mx',2,7,1,0),(25,'S24249686','Ana','Diaz','Garrido','zS24249686@estudiantes.uv.mx',2,7,1,0),(26,'S20841239','Angel','Prieto','Alvarez','zS20841239@estudiantes.uv.mx',2,9,1,0),(27,'S24700791','Julia','Sanz','Diaz','zS24700791@estudiantes.uv.mx',3,1,1,1),(28,'S23777865','Alejandro','Castro','Nuñez','zS23777865@estudiantes.uv.mx',3,1,1,1),(29,'S20529582','Ruben','Navarro','Navarro','zS20529582@estudiantes.uv.mx',3,1,1,1),(30,'S20369309','Patricia','Castillo','Lozano','zS20369309@estudiantes.uv.mx',3,3,1,0),(31,'S23325740','David','Alonso','Morales','zS23325740@estudiantes.uv.mx',3,3,1,0),(32,'S22309079','Marta','Lozano','Martin','zS22309079@estudiantes.uv.mx',3,3,1,0),(33,'S21461072','Jesus','Hernandez','Sanchez','zS21461072@estudiantes.uv.mx',3,5,1,0),(34,'S21573789','Laura','Sanchez','Molina','zS21573789@estudiantes.uv.mx',3,5,1,0),(35,'S22657598','Alejandro','Lopez','Perez','zS22657598@estudiantes.uv.mx',3,5,1,0),(36,'S22733064','Silvia','Garrido','Diaz','zS22733064@estudiantes.uv.mx',3,7,1,0),(37,'S23775679','Alberto','Molina','Castro','zS23775679@estudiantes.uv.mx',3,7,1,0),(38,'S20574910','Raquel','Alvarez','Muñoz','zS20574910@estudiantes.uv.mx',3,6,1,0),(39,'S20562678','Jesus','Gonzalez','Cortes','zS20562678@estudiantes.uv.mx',3,7,1,0),(40,'S24998040','Patricia','Muñoz','Martin','zS24998040@estudiantes.uv.mx',4,9,1,0),(41,'S24539623','Lorena','Morales','Dominguez','zS24539623@estudiantes.uv.mx',4,1,1,0),(42,'S23235062','Juan','Lozano','Suarez','zS23235062@estudiantes.uv.mx',4,1,1,0),(43,'S21732541','Angel','Nuñez','Navarro','zS21732541@estudiantes.uv.mx',4,1,1,0),(44,'S22685231','Fernando','Romero','Rodriguez','zS22685231@estudiantes.uv.mx',4,3,1,0),(45,'S21725464','Silvia','Serrano','Gonzalez','zS21725464@estudiantes.uv.mx',4,3,1,0),(46,'S22895089','Cristina','Dominguez','Garrido','zS22895089@estudiantes.uv.mx',4,3,1,0),(47,'S21626444','Silvia','Prieto','Marin','zS21626444@estudiantes.uv.mx',4,5,1,0),(48,'S20804635','Natalia','Torres','Gonzalez','zS20804635@estudiantes.uv.mx',4,5,1,0),(49,'S22897686','Carmen','Iglesias','Fernandez','zS22897686@estudiantes.uv.mx',4,5,1,0),(50,'S21475562','Marta','Garrido','Alonso','zS21475562@estudiantes.uv.mx',4,7,1,0),(51,'S21155572','Rosa','Cortes','Molina','zS21155572@estudiantes.uv.mx',4,7,1,0),(52,'S20708431','Carlos','Iglesias','Ramos','zS20708431@estudiantes.uv.mx',4,7,1,0),(53,'S23014045','Mario','Montes','','zS23014045@estudiantes.uv.mx',4,9,1,0),(54,'S23025686','Hugo','Morales','','zS23025686@estudiantes.uv.mx',4,9,1,0);
/*!40000 ALTER TABLE `tutorado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `noTrabajador` varchar(20) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `apellidoPaterno` varchar(255) NOT NULL,
  `apellidoMaterno` varchar(255) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `contrasenia` varchar(255) NOT NULL,
  `esAdministrador` tinyint(1) DEFAULT '0',
  `esTutor` tinyint(1) DEFAULT '0',
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`idUsuario`),
  UNIQUE KEY `noTrabajador` (`noTrabajador`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (7,'123456','Jorge Manuel','Cobos','','jorge@uv.mx','$2a$10$YnSMxFHyK6.0S1HBqb4T2ezTflqSnqAyFLxobTP0wnkKYOOt/aLmW',1,0,1),(8,'23456','Marcos','Sanchez','Mendizabal','marcosz@uv.mx','$2a$10$.x8kwRoykoC/bwxzSvfAoutXPI8GSba8mNxUOmqz7NNBeXDdYP5SK',0,1,1),(9,'987654','Ramón','Gomez','Romero','ramongomez@uv.mx','$2a$10$TlB0BzDiMcy4V1KKxT4QC.v7umCknAtpFx3ewwGqu45ME3N8lip/O',0,1,1),(10,'873649','Irma','Reyes','Mendez','irmareyes@uv.mx','$2a$10$3XzZy/Lt9tSTUrt3M/vP1.ltXVLY4qfxw63BcR4ITqJc9USnGCyDq',0,1,1),(11,'817391','Maria','Perez','Rodriguez','mariape@uv.mx','$2a$10$Y/R2a6ikeqcTGKt.jl5S4.U5orgElISg94M8o80JZjM0IXNmMQAjC',0,1,1),(12,'128377','Lizeth','Perez','','lizperez@uv.mx','$2a$10$A1VxzjDrDcbwq/c4pziunOrfydL0vh6Bo1R4pVfNsHghsWFo9bTiC',0,1,1),(13,'567890','Homero','Gomez','Bolaños','homgom@uv.mx','$2a$10$rA5eW6D7K/vxSni8vaOb0ODwN8g.JoUNGxeLLZzgrKkmz.JJL4UIm',0,1,1),(14,'476892','Belinda','Calixto','Benavides','beca@uv.mx','$2a$10$7WS4TwRWZ/s6886B3iVrsuc4ZC1spgHpbGpDVX3XXAtjIUjuLa/hS',0,1,1),(15,'258487','Guillermo','Valdez','Valdez','guille@uv.mx','$2a$10$fFGmu7c7RQPUFwiIYQXWPeUk6pOTk6dA12tVx4nbFxGVNcxKjVfki',1,0,1),(16,'787878','Orlando','Gomez','Valdez','orlag@uv.mx','$2a$10$PcHpOmlYFXdvXM6QQ771hOi4/mkRlMOihjYmvoiWiOH9yAugrogGa',1,1,1),(17,'676767','Ahmed','Buenavista','Rosiles','buenavi@uv.mx','$2a$10$sFNLZkCOP0BWSj8PwybQ8.XHSyDUZ4JIL0PVrxEQq.ZAAcyMa7xMC',0,0,1),(18,'565656','Manuel','Rivera','Gonzalez','manu@uv.mx','$2a$10$hvRhsfsJ5JfRIaeqKy2z3evXGUy1Ulnxex2p2pO9sB1/BoSV6FpQW',0,0,1),(19,'232323','Oliver','Atom','Hernandez','oliatom@uv.mx','$2a$10$2aCMEbSiszoV6uxyiEbGs.MS86A9Gcmyw5uSJexwef5.inLZ9Msj2',0,1,1),(20,'653782','Ramon','Gomez','','ramongo@uv.mx','$2a$10$.HGOnPKmF4HuIbW9ZxgqI.aP7vBZti3sn.mLJeJlWmGinGiJkkXBu',0,0,1),(21,'723846','Prueba','Prueba','Prueba','prueba@uv.mx','$2a$10$hP8ShqF.NaOpsiScDfp8OenqAyJ94.Chdec7faLZ/tWHhb8iiALIa',0,0,1),(22,'345678','dffhgffgjh','jhghjkj','','asteroide@uv.mx','$2a$10$1IZH.n9WGvuEAmF3NjyI7uSmJ5xvcqz6.jgOC69PizyNaM3p4pWCK',0,1,1),(23,'502325','Paola','Palacios','Rivera','soyunhigadote@uv.mx','$2a$10$i7ss9M9sPNS6BJ0vqHzvCedI9.rsKQ1mA41/ZPs6TbVwq.LhPRZGq',0,1,1);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'gestiontutorias'
--

--
-- Dumping routines for database 'gestiontutorias'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-17  4:10:53
