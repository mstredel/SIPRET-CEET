-- ============================================================================
-- SENA - REGIONAL DISTRITO CAPITAL | CEET - BOGOTÁ D.C.
-- PROGRAMA: ANÁLISIS Y DESARROLLO DE SOFTWARE (ADSO) - FICHA 228118 (IV TRIM)
-- PROYECTO: SIPRET-CEET (Sistema de Préstamo y Control de Equipos Tecnológicos)
-- ARCHIVO: 02_datos_y_consultas_dml.sql
-- DESCRIPCIÓN: Carga de datos de prueba (12 usuarios, 16 equipos, 10 préstamos),
--              pruebas CRUD y las 4 consultas SQL obligatorias.
-- ============================================================================

USE bd_prestamo_equipos;

-- ============================================================================
-- SECCIÓN A: INSERCIÓN DE DATOS DE PRUEBA (INSERT)
-- ============================================================================

-- 1. Roles del sistema
INSERT INTO roles (nombre_rol, descripcion) VALUES
('Administrador', 'Control total de inventario, usuarios, categorías y reportes gerenciales'),
('Responsable_Almacen', 'Validación de solicitudes, entrega física, recepción y reporte técnico'),
('Usuario_Solicitante', 'Aprendiz o instructor habilitado para consultar catálogo y solicitar equipos');

-- 2. Categorías de equipos
INSERT INTO categorias_equipo (nombre_categoria, descripcion) VALUES
('Portátil', 'Computadores portátiles para desarrollo de software y ofimática'),
('Proyector', 'Proyectores multimedia HDMI/VGA para ambientes de formación'),
('Tableta', 'Tabletas digitales para pruebas de aplicaciones móviles y diseño'),
('Cámara', 'Cámaras fotográficas y de video para producción audiovisual'),
('Kit de Red', 'Kits con router, switch, cableado UTP y ponchadora para prácticas');

-- 3. Usuarios (12 registros)
INSERT INTO usuarios (id_rol, tipo_documento, numero_documento, nombres, apellidos, correo, telefono, password_hash, estado_habilitacion) VALUES
(1, 'CC', '1010100001', 'Carlos Andrés', 'Méndez Rojas', 'cmendez@sena.edu.co', '3101112233', SHA2('AdminCeet2026*', 256), 'Activo'),
(2, 'CC', '1010100002', 'Laura Sofía', 'Gómez Castillo', 'lgomez@sena.edu.co', '3112223344', SHA2('AlmacenCeet01*', 256), 'Activo'),
(2, 'CC', '1010100003', 'Jorge Enrique', 'Pardo Silva', 'jpardo@sena.edu.co', '3123334455', SHA2('AlmacenCeet02*', 256), 'Activo'),
(3, 'CC', '1020304001', 'Moisés', 'Rincón Vargas', 'mrincon@soy.sena.edu.co', '3154445566', SHA2('Aprendiz01*', 256), 'Activo'),
(3, 'CC', '1020304002', 'Natalia Valentina', 'Martínez Carvajal', 'nmartinez@soy.sena.edu.co', '3165556677', SHA2('Aprendiz02*', 256), 'Activo'),
(3, 'TI', '1030405003', 'Juan Sebastián', 'Torres Moreno', 'jtorres@soy.sena.edu.co', '3176667788', SHA2('Aprendiz03*', 256), 'Activo'),
(3, 'CC', '1020304004', 'Camila Andrea', 'López Beltrán', 'clopez@soy.sena.edu.co', '3187778899', SHA2('Aprendiz04*', 256), 'Activo'),
(3, 'CC', '1020304005', 'Diego Alejandro', 'Ramírez Ortiz', 'dramirez@soy.sena.edu.co', '3198889900', SHA2('Aprendiz05*', 256), 'Sancionado'),
(3, 'CC', '79888771', 'Héctor Fabio', 'Suárez Peña', 'hsuarez@sena.edu.co', '3001234567', SHA2('Instructor01*', 256), 'Activo'),
(3, 'CC', '52444332', 'Martha Lucía', 'Cárdenas Díaz', 'mcardenas@sena.edu.co', '3017654321', SHA2('Instructor02*', 256), 'Activo'),
(3, 'CC', '1020304006', 'Andrés Felipe', 'Castro Ruiz', 'acastro@soy.sena.edu.co', '3201119988', SHA2('Aprendiz06*', 256), 'Activo'),
(3, 'CE', '900800701', 'Valeria', 'Montoya Gil', 'vmontoya@soy.sena.edu.co', '3212228877', SHA2('Aprendiz07*', 256), 'Activo');

-- 4. Equipos tecnológicos (16 registros)
INSERT INTO equipos (id_categoria, placa_sena, serial, marca, modelo, especificaciones, estado_operativo, fecha_ingreso) VALUES
(1, 'SENA-CEET-001', 'SN-LEN-88410', 'Lenovo', 'ThinkPad E14 Gen 5', 'Intel Core i7, 16GB RAM, 512GB SSD, Windows 11 Pro', 'Disponible', '2025-02-10'),
(1, 'SENA-CEET-002', 'SN-LEN-88411', 'Lenovo', 'ThinkPad E14 Gen 5', 'Intel Core i7, 16GB RAM, 512GB SSD, Windows 11 Pro', 'Prestado', '2025-02-10'),
(1, 'SENA-CEET-003', 'SN-HP-99201', 'HP', 'ProBook 450 G10', 'Intel Core i5, 16GB RAM, 512GB SSD, Ubuntu/Win11', 'Disponible', '2025-03-15'),
(1, 'SENA-CEET-004', 'SN-HP-99202', 'HP', 'ProBook 450 G10', 'Intel Core i5, 16GB RAM, 512GB SSD, Ubuntu/Win11', 'Prestado', '2025-03-15'),
(1, 'SENA-CEET-005', 'SN-DELL-77101', 'Dell', 'Latitude 5440', 'Intel Core i7, 32GB RAM, 1TB SSD, Docker instalado', 'Disponible', '2025-05-20'),
(2, 'SENA-CEET-006', 'SN-EPS-33101', 'Epson', 'PowerLite X49', '3600 Lúmenes, Resolución XGA, HDMI/VGA + Control', 'Disponible', '2024-11-05'),
(2, 'SENA-CEET-007', 'SN-EPS-33102', 'Epson', 'PowerLite X49', '3600 Lúmenes, Resolución XGA, HDMI/VGA + Maletín', 'Prestado', '2024-11-05'),
(2, 'SENA-CEET-008', 'SN-BENQ-44101', 'BenQ', 'MS560', '4000 Lúmenes, SVGA, Doble HDMI + Cable 3m', 'En Mantenimiento', '2024-09-18'),
(3, 'SENA-CEET-009', 'SN-SAM-55101', 'Samsung', 'Galaxy Tab S9 FE', '10.9 pulgadas, 128GB, S-Pen incluido', 'Disponible', '2025-04-12'),
(3, 'SENA-CEET-010', 'SN-SAM-55102', 'Samsung', 'Galaxy Tab S9 FE', '10.9 pulgadas, 128GB, S-Pen incluido', 'Prestado', '2025-04-12'),
(3, 'SENA-CEET-011', 'SN-APP-66101', 'Apple', 'iPad Air 5ta Gen', 'Chip M1, 256GB, Wi-Fi, Cargador USB-C', 'Disponible', '2025-06-01'),
(4, 'SENA-CEET-012', 'SN-CAN-11201', 'Canon', 'EOS Rebel T7', '24.1 MP, Lente 18-55mm, Memoria SD 64GB, Trípode', 'Disponible', '2024-10-22'),
(4, 'SENA-CEET-013', 'SN-SON-22301', 'Sony', 'Alpha ZV-E10', 'Video 4K, Micrófono direccional, Batería extra', 'Prestado', '2025-01-30'),
(5, 'SENA-CEET-014', 'SN-CIS-88901', 'Cisco', 'Kit CCNA Lab 01', 'Router ISR 4321 + Switch Catalyst 2960 + Cables consola', 'Disponible', '2024-08-14'),
(5, 'SENA-CEET-015', 'SN-CIS-88902', 'Cisco', 'Kit CCNA Lab 02', 'Router ISR 4321 + Switch Catalyst 2960 + Ponchadora', 'Disponible', '2024-08-14'),
(1, 'SENA-CEET-016', 'SN-LEN-88499', 'Lenovo', 'ThinkPad T480', 'Intel Core i5, 8GB RAM (Equipo obsoleto para baja)', 'Dado de Baja', '2021-03-10');

-- 5. Préstamos (10 registros)
INSERT INTO prestamos (id_usuario_solicitante, id_usuario_almacen, fecha_prestamo, fecha_devolucion_estimada, ambiente_destino, estado_prestamo, observaciones_solicitud) VALUES
(4, 2, '2026-11-20 08:00:00', '2026-11-20 12:00:00', 'Ambiente 302 - Desarrollo Software', 'Devuelto', 'Práctica de bases de datos MySQL'),
(5, 2, '2026-11-22 14:00:00', '2026-11-22 18:00:00', 'Ambiente 401 - Redes y Telecom', 'Devuelto', 'Exposición de proyecto formativo'),
(9, 3, '2026-11-25 07:30:00', '2026-11-25 13:00:00', 'Auditorio Principal CEET', 'Devuelto', 'Sustentación trimestre IV'),
(6, 2, '2026-11-28 09:00:00', '2026-11-28 17:00:00', 'Laboratorio Audiovisual 205', 'Devuelto', 'Grabación de video institucional'),
(10, 3, '2026-12-01 08:00:00', '2026-12-01 12:00:00', 'Ambiente 305 - Móviles', 'Devuelto', 'Pruebas de interfaz móvil'),
(8, 2, '2026-12-02 10:00:00', '2026-12-02 16:00:00', 'Ambiente 201 - Electrónica', 'Vencido', 'Préstamo vencido sin entregar - usuario sancionado'),
(4, 2, '2026-12-07 07:30:00', '2026-12-07 13:30:00', 'Ambiente 302 - Desarrollo Software', 'Activo', 'Sustentación Caso de Estudio 2'),
(7, 3, '2026-12-07 08:00:00', '2026-12-07 12:30:00', 'Ambiente 104 - Multimedia', 'Activo', 'Edición de prototipos UI'),
(11, 2, '2026-12-07 09:00:00', '2026-12-07 14:00:00', 'Ambiente 402 - Infraestructura', 'Activo', 'Configuración VLANs'),
(12, 3, '2026-12-04 14:00:00', '2026-12-04 18:00:00', 'Ambiente 203 - Diseño', 'Vencido', 'Pendiente retorno de tableta gráfica');

-- 6. Detalle de préstamos (12 registros)
INSERT INTO detalle_prestamo (id_prestamo, id_equipo, estado_entrega, devuelto) VALUES
(1, 1, 'Óptimo con cargador original', 1),
(1, 6, 'Óptimo con control y cable HDMI', 1),
(2, 3, 'Óptimo', 1),
(3, 12, 'Óptimo con batería al 100%', 1),
(4, 8, 'Óptimo', 1),
(5, 9, 'Óptimo con S-Pen', 1),
(6, 2, 'Óptimo con maletín y cargador', 0),
(7, 4, 'Óptimo con cargador', 0),
(7, 7, 'Óptimo con cable HDMI', 0),
(8, 13, 'Óptimo con memoria 64GB', 0),
(9, 14, 'Óptimo completo', 1),
(10, 10, 'Óptimo con S-Pen', 0);

-- 7. Devoluciones registradas (6 registros)
INSERT INTO devoluciones (id_detalle, id_usuario_recibe, fecha_devolucion_real, estado_fisico_retorno, observaciones_tecnicas) VALUES
(1, 2, '2026-11-20 11:50:00', 'Optimo', 'Equipo y cargador sin novedad'),
(2, 2, '2026-11-20 11:52:00', 'Optimo', 'Lámpara y lente verificados'),
(3, 2, '2026-11-22 17:45:00', 'Optimo', 'Entrega puntual'),
(4, 3, '2026-11-25 12:55:00', 'Con novedad leve', 'Tapa del lente ligeramente rayada, funcionamiento normal'),
(5, 2, '2026-11-28 16:50:00', 'Danado', 'Falla en ventilador interno y sobrecalentamiento; enviado a mantenimiento'),
(6, 3, '2026-12-01 11:58:00', 'Optimo', 'Tableta y S-Pen completos');

-- ============================================================================
-- SECCIÓN B: PRUEBAS CRUD (INSERT, UPDATE, DELETE)
-- ============================================================================

INSERT INTO equipos (id_categoria, placa_sena, serial, marca, modelo, especificaciones, estado_operativo, fecha_ingreso)
VALUES (1, 'SENA-CEET-017', 'SN-ASUS-55017', 'Asus', 'ZenBook 14 OLED', 'Ryzen 7, 16GB RAM, 512GB SSD', 'Disponible', '2026-12-07');

UPDATE equipos
SET especificaciones = 'Ryzen 7, 16GB RAM, 512GB SSD, Windows 11 Pro + Maletín acolchado'
WHERE placa_sena = 'SENA-CEET-017';

DELETE FROM equipos
WHERE placa_sena = 'SENA-CEET-017';

-- ============================================================================
-- SECCIÓN C: CONSULTAS SQL OBLIGATORIAS DE EVALUACIÓN
-- ============================================================================

-- 1. Equipos actualmente en estado 'Disponible', agrupados por categoría
SELECT
    c.nombre_categoria AS Categoria,
    COUNT(e.id_equipo) AS Total_Disponibles,
    GROUP_CONCAT(CONCAT(e.placa_sena, ' (', e.marca, ' ', e.modelo, ')') SEPARATOR ' | ') AS Equipos_Disponibles
FROM equipos e
INNER JOIN categorias_equipo c ON e.id_categoria = c.id_categoria
WHERE e.estado_operativo = 'Disponible'
GROUP BY c.id_categoria, c.nombre_categoria
ORDER BY Total_Disponibles DESC;

-- 2. Préstamos activos o vencidos (JOIN multitabla)
SELECT
    p.id_prestamo AS Nro_Prestamo,
    CONCAT(u.nombres, ' ', u.apellidos) AS Solicitante,
    u.numero_documento AS Documento,
    e.placa_sena AS Codigo_Equipo,
    e.marca AS Marca,
    e.modelo AS Modelo,
    p.ambiente_destino AS Ambiente,
    p.fecha_prestamo AS Fecha_Prestamo,
    p.fecha_devolucion_estimada AS Fecha_Estimada_Devolucion,
    p.estado_prestamo AS Estado_Prestamo
FROM prestamos p
INNER JOIN usuarios u ON p.id_usuario_solicitante = u.id_usuario
INNER JOIN detalle_prestamo dp ON p.id_prestamo = dp.id_prestamo
INNER JOIN equipos e ON dp.id_equipo = e.id_equipo
WHERE p.estado_prestamo IN ('Activo', 'Vencido')
  AND dp.devuelto = 0
ORDER BY p.fecha_devolucion_estimada ASC;

-- 3. Top de equipos y categorías más solicitadas (COUNT, GROUP BY, ORDER BY DESC)
SELECT
    c.nombre_categoria AS Categoria,
    e.placa_sena AS Placa_SENA,
    e.marca AS Marca,
    e.modelo AS Modelo,
    COUNT(dp.id_detalle) AS Veces_Solicitado
FROM detalle_prestamo dp
INNER JOIN equipos e ON dp.id_equipo = e.id_equipo
INNER JOIN categorias_equipo c ON e.id_categoria = c.id_categoria
GROUP BY e.id_equipo, c.nombre_categoria, e.placa_sena, e.marca, e.modelo
ORDER BY Veces_Solicitado DESC, c.nombre_categoria ASC;

-- 4. Simulación completa de devolución (INSERT + UPDATE en transacción)
START TRANSACTION;

INSERT INTO devoluciones (id_detalle, id_usuario_recibe, fecha_devolucion_real, estado_fisico_retorno, observaciones_tecnicas)
VALUES (11, 2, '2026-12-07 13:45:00', 'Optimo', 'Kit Cisco verificado con todos sus cables y fuente de poder');

UPDATE detalle_prestamo SET devuelto = 1 WHERE id_detalle = 11;
UPDATE prestamos SET estado_prestamo = 'Devuelto' WHERE id_prestamo = 9;
UPDATE equipos SET estado_operativo = 'Disponible' WHERE id_equipo = 14;

COMMIT;

-- Verificación del préstamo #9 devuelto:
SELECT p.id_prestamo, p.estado_prestamo, e.placa_sena, e.estado_operativo, d.fecha_devolucion_real, d.estado_fisico_retorno
FROM prestamos p
INNER JOIN detalle_prestamo dp ON p.id_prestamo = dp.id_prestamo
INNER JOIN equipos e ON dp.id_equipo = e.id_equipo
INNER JOIN devoluciones d ON dp.id_detalle = d.id_detalle
WHERE p.id_prestamo = 9;
