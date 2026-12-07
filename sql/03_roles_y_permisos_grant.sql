-- ============================================================================
-- SENA - REGIONAL DISTRITO CAPITAL | CEET - BOGOTÁ D.C.
-- PROGRAMA: ANÁLISIS Y DESARROLLO DE SOFTWARE (ADSO) - FICHA 228118 (IV TRIM)
-- PROYECTO: SIPRET-CEET (Sistema de Préstamo y Control de Equipos Tecnológicos)
-- ARCHIVO: 03_roles_y_permisos_grant.sql
-- DESCRIPCIÓN: Creación de usuarios de base de datos y asignación granular de
--              privilegios (GRANT / REVOKE) según los 3 roles del sistema.
-- ============================================================================

USE bd_prestamo_equipos;

-- 1. Limpieza previa si los usuarios ya existen en el servidor local
DROP USER IF EXISTS 'admin_sipret'@'localhost';
DROP USER IF EXISTS 'almacen_sipret'@'localhost';
DROP USER IF EXISTS 'usuario_sipret'@'localhost';

-- 2. Creación de los 3 usuarios asociados a cada perfil operativo
CREATE USER 'admin_sipret'@'localhost' IDENTIFIED BY 'AdminSipret2026*';
CREATE USER 'almacen_sipret'@'localhost' IDENTIFIED BY 'AlmacenSipret2026*';
CREATE USER 'usuario_sipret'@'localhost' IDENTIFIED BY 'UsuarioSipret2026*';

-- 3. Asignación de privilegios para Administrador (Control total sobre la BD)
GRANT ALL PRIVILEGES ON bd_prestamo_equipos.* TO 'admin_sipret'@'localhost';

-- 4. Asignación de privilegios para Responsable de Almacén
-- Puede consultar tablas maestras, gestionar préstamos/detalles, registrar
-- devoluciones y actualizar únicamente el estado operativo de los equipos.
GRANT SELECT ON bd_prestamo_equipos.roles TO 'almacen_sipret'@'localhost';
GRANT SELECT ON bd_prestamo_equipos.usuarios TO 'almacen_sipret'@'localhost';
GRANT SELECT ON bd_prestamo_equipos.categorias_equipo TO 'almacen_sipret'@'localhost';
GRANT SELECT, UPDATE (estado_operativo) ON bd_prestamo_equipos.equipos TO 'almacen_sipret'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_prestamo_equipos.prestamos TO 'almacen_sipret'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_prestamo_equipos.detalle_prestamo TO 'almacen_sipret'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_prestamo_equipos.devoluciones TO 'almacen_sipret'@'localhost';

-- 5. Asignación de privilegios para Usuario Solicitante (Aprendiz / Instructor)
-- Solo consulta catálogo disponible y registra nuevas solicitudes de préstamo.
GRANT SELECT ON bd_prestamo_equipos.categorias_equipo TO 'usuario_sipret'@'localhost';
GRANT SELECT ON bd_prestamo_equipos.equipos TO 'usuario_sipret'@'localhost';
GRANT SELECT, INSERT ON bd_prestamo_equipos.prestamos TO 'usuario_sipret'@'localhost';
GRANT SELECT, INSERT ON bd_prestamo_equipos.detalle_prestamo TO 'usuario_sipret'@'localhost';
GRANT SELECT ON bd_prestamo_equipos.devoluciones TO 'usuario_sipret'@'localhost';

-- Aplicar cambios de privilegios en el servidor
FLUSH PRIVILEGES;

-- ============================================================================
-- 6. VERIFICACIÓN DE PRIVILEGIOS ASIGNADOS (SHOW GRANTS)
-- ============================================================================
SHOW GRANTS FOR 'admin_sipret'@'localhost';
SHOW GRANTS FOR 'almacen_sipret'@'localhost';
SHOW GRANTS FOR 'usuario_sipret'@'localhost';
