-- ================================
-- SISTEMA DE GESTIÓN DE CINE
-- SENA ADSO17
-- ================================

CREATE DATABASE IF NOT EXISTS gestion_cine;
USE gestion_cine;

-- Tabla de usuarios
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    rol ENUM('admin', 'cliente') DEFAULT 'cliente',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de películas
CREATE TABLE peliculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT,
    duracion INT NOT NULL,
    genero VARCHAR(50),
    clasificacion VARCHAR(10),
    imagen_url VARCHAR(255),
    trailer_url VARCHAR(255),
    estado ENUM('activa', 'inactiva') DEFAULT 'activa'
);

-- Tabla de funciones
CREATE TABLE funciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pelicula_id INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    sala VARCHAR(50) DEFAULT 'Sala 1',
    precio DECIMAL(10,2) NOT NULL,
    estado ENUM('disponible', 'cancelada') DEFAULT 'disponible',
    FOREIGN KEY (pelicula_id) REFERENCES peliculas(id)
);

-- Tabla de asientos (se precargan 150)
CREATE TABLE asientos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL,
    fila CHAR(1) NOT NULL,
    columna INT NOT NULL,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
);

-- Tabla de tiquetes
CREATE TABLE tiquetes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    usuario_id INT,
    funcion_id INT NOT NULL,
    fecha_compra TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    estado ENUM('activo', 'usado', 'cancelado') DEFAULT 'activo',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (funcion_id) REFERENCES funciones(id)
);

-- Tabla detalle de tiquete
CREATE TABLE detalle_tiquete (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tiquete_id INT NOT NULL,
    asiento_id INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (tiquete_id) REFERENCES tiquetes(id),
    FOREIGN KEY (asiento_id) REFERENCES asientos(id),
    UNIQUE (funcion_id, asiento_id)  -- evita sobreventa
);

-- Precargar los 150 asientos (filas A-J, 15 columnas)
INSERT INTO asientos (numero, fila, columna) VALUES
(1,'A',1),(2,'A',2),(3,'A',3),(4,'A',4),(5,'A',5),
(6,'A',6),(7,'A',7),(8,'A',8),(9,'A',9),(10,'A',10),
(11,'A',11),(12,'A',12),(13,'A',13),(14,'A',14),(15,'A',15),
(16,'B',1),(17,'B',2),(18,'B',3),(19,'B',4),(20,'B',5),
(21,'B',6),(22,'B',7),(23,'B',8),(24,'B',9),(25,'B',10),
(26,'B',11),(27,'B',12),(28,'B',13),(29,'B',14),(30,'B',15),
(31,'C',1),(32,'C',2),(33,'C',3),(34,'C',4),(35,'C',5),
(36,'C',6),(37,'C',7),(38,'C',8),(39,'C',9),(40,'C',10),
(41,'C',11),(42,'C',12),(43,'C',13),(44,'C',14),(45,'C',15),
(46,'D',1),(47,'D',2),(48,'D',3),(49,'D',4),(50,'D',5),
(51,'D',6),(52,'D',7),(53,'D',8),(54,'D',9),(55,'D',10),
(56,'D',11),(57,'D',12),(58,'D',13),(59,'D',14),(60,'D',15),
(61,'E',1),(62,'E',2),(63,'E',3),(64,'E',4),(65,'E',5),
(66,'E',6),(67,'E',7),(68,'E',8),(69,'E',9),(70,'E',10),
(71,'E',11),(72,'E',12),(73,'E',13),(74,'E',14),(75,'E',15),
(76,'F',1),(77,'F',2),(78,'F',3),(79,'F',4),(80,'F',5),
(81,'F',6),(82,'F',7),(83,'F',8),(84,'F',9),(85,'F',10),
(86,'F',11),(87,'F',12),(88,'F',13),(89,'F',14),(90,'F',15),
(91,'G',1),(92,'G',2),(93,'G',3),(94,'G',4),(95,'G',5),
(96,'G',6),(97,'G',7),(98,'G',8),(99,'G',9),(100,'G',10),
(101,'G',11),(102,'G',12),(103,'G',13),(104,'G',14),(105,'G',15),
(106,'H',1),(107,'H',2),(108,'H',3),(109,'H',4),(110,'H',5),
(111,'H',6),(112,'H',7),(113,'H',8),(114,'H',9),(115,'H',10),
(116,'H',11),(117,'H',12),(118,'H',13),(119,'H',14),(120,'H',15),
(121,'I',1),(122,'I',2),(123,'I',3),(124,'I',4),(125,'I',5),
(126,'I',6),(127,'I',7),(128,'I',8),(129,'I',9),(130,'I',10),
(131,'I',11),(132,'I',12),(133,'I',13),(134,'I',14),(135,'I',15),
(136,'J',1),(137,'J',2),(138,'J',3),(139,'J',4),(140,'J',5),
(141,'J',6),(142,'J',7),(143,'J',8),(144,'J',9),(145,'J',10),
(146,'J',11),(147,'J',12),(148,'J',13),(149,'J',14),(150,'J',15);