-- MDX-009: tablas de tiendas-sapi (base "tiendas").
-- Dos tablas: cadenas (la empresa) y tiendas (cada sucursal o tienda de barrio). Primero cadenas, porque tiendas apunta a ella.
-- Se puede correr varias veces: si la tabla ya existe, no hace nada.
-- Cómo se corre (desde la carpeta codigo, con Docker encendido):
--   cmd /c "docker exec -i mandaditos-db-postgres psql -U tiendas_sapi -d tiendas < db\tiendas\01-tablas.sql"
--   (con cmd y <, el archivo llega tal cual en UTF-8; con Get-Content | de PowerShell 5.1 las tildes llegan como ?)

--Una secuencia es un contador que vive dentro de la base. Cada vez que le pides el siguiente número con nextval(...), te da uno nuevo y nunca repite, aunque dos gerentes creen una tienda en el mismo segundo.
--Pedirle un número y pegarle el prefijo SELECT 'tur-' || nextval('seq_turnos');  donde va la query
CREATE SEQUENCE IF NOT EXISTS seq_cadena START WITH 100; --empiezan en 100 para no chocar con los datos de prueba.
CREATE SEQUENCE IF NOT EXISTS seq_tienda START WITH 100; --empiezan en 100 para no chocar con los datos de prueba.


CREATE TABLE IF NOT EXISTS cadenas (
    id_cadena   VARCHAR(20)  PRIMARY KEY,      -- ej. cad-12 (regla 13: prefijo + guion + número)
    nombre      VARCHAR(100) NOT NULL,
    contacto_nombre    VARCHAR(100)  NOT NULL,
    contacto_telefono     VARCHAR(50)  NOT NULL,
    flujo_traductor      VARCHAR(100) NOT NULL
    
);

CREATE TABLE IF NOT EXISTS tiendas (
    id_tienda  VARCHAR(20)  PRIMARY KEY,      -- ej. tie-12 (regla 13: prefijo + guion + número)
    nombre      VARCHAR(100) NOT NULL,
    direccion    VARCHAR(100)  NOT NULL,  
    horario      JSONB NOT NULL,
    estado VARCHAR(10) NOT NULL DEFAULT 'cerrada' CHECK (estado IN ('abierta', 'cerrada', 'pausada')), --hace lo mismo que enum pero con la opcion de poder correrlo dos veces por estar dentro del if not exist de create table
    id_cadena   VARCHAR(20) REFERENCES cadenas (id_cadena),
    id_en_cadena    VARCHAR(100) --Es el código con que el sistema de la cadena llama a esa sucursal (SUC-014), y ese sistema está fuera de Mandaditos. No hay ninguna tabla nuestra a la cual apuntar.
);

