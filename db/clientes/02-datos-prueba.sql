-- MDX-008, criterio 4: el cliente de prueba cli-12, igual al ejemplo del contrato (clientes-sapi.raml).
-- Se puede correr varias veces: si la fila ya existe, no hace nada (ON CONFLICT DO NOTHING).
-- Correr después de 01-tablas.sql:
--   cmd /c "docker exec -i mandaditos-db-postgres psql -U clientes_sapi -d clientes < db\clientes\02-datos-prueba.sql"
--   (con cmd y <, el archivo llega tal cual en UTF-8; con Get-Content | de PowerShell 5.1 las tildes llegan como ?)

INSERT INTO clientes (id_cliente, nombre, telefono, correo)
VALUES ('cli-12', 'Laura Gómez', '3001234567', 'laura@correo.com')
ON CONFLICT (id_cliente) DO NOTHING;

INSERT INTO direcciones (id_direccion, id_cliente, texto)
VALUES ('dir-1', 'cli-12', 'Cra 7 # 45-10')
ON CONFLICT (id_direccion) DO NOTHING;
