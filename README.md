# SIPRET-CEET — Sistema de Préstamo y Control de Equipos Tecnológicos

Proyecto formativo desarrollado para el **Centro de Electricidad, Electrónica y Telecomunicaciones (CEET) — SENA Regional Distrito Capital**, orientado a sistematizar el inventario, préstamo, devolución y control operativo de equipos tecnológicos (portátiles, proyectores, tabletas, cámaras y kits de red).

## 📋 Información Académica
* **Programa:** Análisis y Desarrollo de Software (ADSO)
* **Ficha:** 228118 — IV Trimestre
* **Autor:** Moisés Rincón Vargas
* **Motor de Base de Datos:** MySQL 8.0 / MariaDB (`InnoDB`, `utf8mb4`)

## 📁 Estructura del Repositorio
* `README.md`: Documentación general del proyecto.
* `docs/`: Especificación IEEE 830, Diccionario de Datos, Evidencias SQL, Mockups y Roles `GRANT`.
* `modelos/`: Modelo Entidad-Relación (MER) normalizado en 3FN.
* `mockups/`: Prototipos visuales de interfaz de usuario (UI).
* `sql/`: Scripts ejecutables (`01_estructura_ddl.sql`, `02_datos_y_consultas_dml.sql`, `03_roles_y_permisos_grant.sql`).

## 🗄️ Arquitectura de la Base de Datos (`bd_prestamo_equipos`)
Consta de **7 tablas normalizadas en 3FN**:
1. `roles`: Perfiles operativos (`Administrador`, `Responsable_Almacen`, `Usuario_Solicitante`).
2. `usuarios`: Registro de aprendices, instructores y personal de almacén con control de estado (`Activo` / `Sancionado`).
3. `categorias_equipo`: Clasificación del inventario tecnológico.
4. `equipos`: Inventario maestro identificado por `placa_sena` y `serial` únicos.
5. `prestamos`: Encabezado de cada solicitud con ambiente de destino y fechas de control.
6. `detalle_prestamo`: Resolución de la relación N:M entre préstamos y equipos.
7. `devoluciones`: Acta técnica de recepción física y diagnóstico de retorno (`Optimo`, `Con novedad leve`, `Danado`).

## 🚀 Orden de Ejecución en MySQL Workbench
1. `sql/01_estructura_ddl.sql` — Crea la base de datos `bd_prestamo_equipos`, tablas, llaves e índices.
2. `sql/02_datos_y_consultas_dml.sql` — Inserta datos de prueba, ejecuta pruebas CRUD y valida las 4 consultas obligatorias.
3. `sql/03_roles_y_permisos_grant.sql` — Crea los usuarios (`admin_sipret`, `almacen_sipret`, `usuario_sipret`) y asigna permisos granulares (`GRANT`).

## 🎨 Prototipos de Interfaz (Figma)
* [Ver prototipos interactivos en Figma](https://www.figma.com/design/N6w5py5ZH2Mrspe9JXYMny/Sin-t%C3%ADtulo?node-id=0-1&t=EA59O67uaCoPvSlc-1)