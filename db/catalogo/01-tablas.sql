-- MDX-017: tablas de catalogo-sapi
-- tres tablas: productos, producto_tiendas, cargas . Primero productos, porque producto_tiendas apunta a ella.
-- Se puede correr varias veces: si la tabla ya existe, no hace nada.
-- Cómo se corre (desde la carpeta codigo, con Docker encendido):
--   cmd /c "docker exec -i mandaditos-db-postgres psql -U catalogo_sapi -d catalogo < db\catalogo\01-tablas.sql"
--   (con cmd y <, el archivo llega tal cual en UTF-8; con Get-Content | de PowerShell 5.1 las tildes llegan como ?)

CREATE SEQUENCE IF NOT EXISTS seq_producto START WITH 100; --empiezan en 100 para no chocar con los datos de prueba.
CREATE SEQUENCE IF NOT EXISTS seq_carga START WITH 100; --empiezan en 100 para no chocar con los datos de prueba.



CREATE TABLE IF NOT EXISTS productos (
  id_producto  VARCHAR(20)  PRIMARY KEY, -- ej. pdto-12
  nombre VARCHAR(200)  NOT NULL,
  descripcion VARCHAR(500)  NOT NULL,
  imagen VARCHAR(1000), 
  precio INTEGER NOT NULL CHECK (precio >= 0),
  id_en_cadena VARCHAR(100) ,
  id_cadena VARCHAR(20),
  clave VARCHAR(50) UNIQUE,
  UNIQUE (id_cadena, id_en_cadena)
);

CREATE TABLE IF NOT EXISTS producto_tiendas (
  id_tienda  VARCHAR(20) NOT NULL ,  
  id_producto  VARCHAR(20) REFERENCES productos (id_producto),
  agotado boolean NOT NULL default false,
  estado  VARCHAR(50) NOT NULL DEFAULT 'activo' CHECK (estado IN ( 'activo', 'inactivo')),
   PRIMARY KEY (id_producto, id_tienda)
);

CREATE TABLE IF NOT EXISTS cargas (
  id_carga VARCHAR(20)  PRIMARY KEY, -- ej. carga-12 
  id_tienda VARCHAR(20) NOT NULL,
  estado VARCHAR(50) NOT NULL DEFAULT 'revisando' CHECK (estado IN ('revisando', 'rechazada', 'lista', 'procesando', 'terminada', 'interrumpida')),
  filas integer default 0,
  problemas JSONB NOT NULL DEFAULT '[]',
  avisos JSONB NOT NULL DEFAULT '[]',
  creada TIMESTAMP NOT NULL DEFAULT (now() AT TIME ZONE 'America/Bogota') 

);

