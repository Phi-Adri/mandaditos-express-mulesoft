-- MDX-008: tablas de clientes-sapi (base "clientes").
-- Decisión de ella (2026-12-02, opción B): dos tablas, una para el cliente y otra para sus direcciones.
-- Se puede correr varias veces: si la tabla ya existe, no hace nada.
-- Cómo se corre (desde la carpeta codigo, con Docker encendido):
--   cmd /c "docker exec -i mandaditos-db-postgres psql -U clientes_sapi -d clientes < db\clientes\01-tablas.sql"
--   (con cmd y <, el archivo llega tal cual en UTF-8; con Get-Content | de PowerShell 5.1 las tildes llegan como ?)

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente  VARCHAR(20)  PRIMARY KEY,      -- ej. cli-12 (regla 13: prefijo + guion + número)
    nombre      VARCHAR(100) NOT NULL,
    telefono    VARCHAR(20)  NOT NULL,         -- lo usa WhatsApp (decisión 39)
    correo      VARCHAR(100) NOT NULL          -- adonde sale el resumen del pedido (decisión 50)
);

CREATE TABLE IF NOT EXISTS direcciones (
    id_direccion VARCHAR(20)  PRIMARY KEY,     -- ej. dir-1
    id_cliente   VARCHAR(20)  NOT NULL REFERENCES clientes (id_cliente),  -- interna: de quién es la fila; no sale en la respuesta
    texto        VARCHAR(200) NOT NULL
);
