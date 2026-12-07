-- ============================================================================
-- SENA - REGIONAL DISTRITO CAPITAL | CEET - BOGOTÁ D.C.
-- PROGRAMA: ANÁLISIS Y DESARROLLO DE SOFTWARE (ADSO) - FICHA 228118 (IV TRIM)
-- PROYECTO: SIPRET-CEET (Sistema de Préstamo y Control de Equipos Tecnológicos)
-- ARCHIVO: 01_estructura_ddl.sql
-- DESCRIPCIÓN: Creación de la base de datos bd_prestamo_equipos, tablas,
--              llaves primarias, llaves foráneas, restricciones e índices.
-- ============================================================================

DROP DATABASE IF EXISTS bd_prestamo_equipos;
CREATE DATABASE bd_prestamo_equipos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bd_prestamo_equipos;

-- 1. Tabla: roles
CREATE TABLE roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(40) NOT NULL UNIQUE,
    descripcion VARCHAR(150) NULL
) ENGINE=InnoDB;

-- 2. Tabla: usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_rol INT NOT NULL,
    tipo_documento ENUM('CC', 'TI', 'CE', 'PPT') NOT NULL DEFAULT 'CC',
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    correo VARCHAR(120) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    estado_habilitacion ENUM('Activo', 'Sancionado') NOT NULL DEFAULT 'Activo',
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_rol FOREIGN KEY (id_rol)
        REFERENCES roles(id_rol)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 3. Tabla: categorias_equipo
CREATE TABLE categorias_equipo (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(60) NOT NULL UNIQUE,
    descripcion VARCHAR(150) NULL
) ENGINE=InnoDB;

-- 4. Tabla: equipos
CREATE TABLE equipos (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    placa_sena VARCHAR(30) NOT NULL UNIQUE,
    serial VARCHAR(50) NOT NULL UNIQUE,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(60) NOT NULL,
    especificaciones TEXT NULL,
    estado_operativo ENUM('Disponible', 'Prestado', 'En Mantenimiento', 'Dado de Baja')
        NOT NULL DEFAULT 'Disponible',
    fecha_ingreso DATE NOT NULL,
    CONSTRAINT fk_equipos_categoria FOREIGN KEY (id_categoria)
        REFERENCES categorias_equipo(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. Tabla: prestamos
CREATE TABLE prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario_solicitante INT NOT NULL,
    id_usuario_almacen INT NOT NULL,
    fecha_prestamo DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_devolucion_estimada DATETIME NOT NULL,
    ambiente_destino VARCHAR(60) NOT NULL,
    estado_prestamo ENUM('Activo', 'Devuelto', 'Vencido') NOT NULL DEFAULT 'Activo',
    observaciones_solicitud TEXT NULL,
    CONSTRAINT fk_prestamos_solicitante FOREIGN KEY (id_usuario_solicitante)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_prestamos_almacen FOREIGN KEY (id_usuario_almacen)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_fechas_prestamo CHECK (fecha_devolucion_estimada > fecha_prestamo)
) ENGINE=InnoDB;

-- 6. Tabla: detalle_prestamo
CREATE TABLE detalle_prestamo (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    id_equipo INT NOT NULL,
    estado_entrega VARCHAR(50) NOT NULL DEFAULT 'Óptimo',
    devuelto TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT fk_detalle_prestamo FOREIGN KEY (id_prestamo)
        REFERENCES prestamos(id_prestamo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_detalle_equipo FOREIGN KEY (id_equipo)
        REFERENCES equipos(id_equipo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT uq_prestamo_equipo UNIQUE (id_prestamo, id_equipo)
) ENGINE=InnoDB;

-- 7. Tabla: devoluciones
CREATE TABLE devoluciones (
    id_devolucion INT AUTO_INCREMENT PRIMARY KEY,
    id_detalle INT NOT NULL UNIQUE,
    id_usuario_recibe INT NOT NULL,
    fecha_devolucion_real DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado_fisico_retorno ENUM('Optimo', 'Con novedad leve', 'Danado') NOT NULL,
    observaciones_tecnicas TEXT NULL,
    CONSTRAINT fk_devoluciones_detalle FOREIGN KEY (id_detalle)
        REFERENCES detalle_prestamo(id_detalle)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_devoluciones_usuario FOREIGN KEY (id_usuario_recibe)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 8. Índices de optimización
CREATE INDEX idx_equipos_estado ON equipos(estado_operativo);
CREATE INDEX idx_equipos_marca ON equipos(marca);
CREATE INDEX idx_prestamos_estado ON prestamos(estado_prestamo);
CREATE INDEX idx_prestamos_fecha_est ON prestamos(fecha_devolucion_estimada);
CREATE INDEX idx_usuarios_estado ON usuarios(estado_habilitacion);
