-- MDX-017: datos de prueba de catalogo-sapi, base catalogo.
-- Se corre después de 01-tablas.sql (desde la carpeta codigo, con Docker encendido):
--   cmd /c "docker exec -i mandaditos-db-postgres psql -U catalogo_sapi -d catalogo < db\catalogo\02-datos-prueba.sql"
-- Se puede correr varias veces: ON CONFLICT ... DO NOTHING salta la fila si ya está.
-- Los id_tienda e id_cadena son los de db/tiendas/02-datos-prueba.sql (otra base: aquí solo se guarda el id, sin REFERENCES).
--   tie-1 Panadería La Esquina (barrio) · tie-2 Farmacias Salud Centro (sucursal de cad-1) · tie-3 Tienda Don Pepe (barrio)
-- Los id van por debajo de 100 (las secuencias empiezan en 100).
--
-- Qué caso cubre cada producto (para las pruebas de MDX-018 y MDX-019):
--   pdto-1 Pan            tie-1, activo y disponible         -> caso normal
--   pdto-2 Pan integral   tie-1, agotado                     -> agotado = true
--   pdto-3 Croissant      tie-1, inactivo                    -> ?id_tienda=tie-1 también lo trae (decisión 2026-11-19)
--   pdto-4 Acetaminofén   tie-2, producto de cadena          -> ?id_cadena=cad-1&id_en_cadena=SKU-0451
--   pdto-5 Leche          tie-1 y tie-3, salió de una carga  -> un producto en dos tiendas; tiene clave

-- 1. productos (primero, porque producto_tiendas apunta a esta tabla)
INSERT INTO productos (id_producto, nombre, descripcion, imagen, precio)
VALUES ('pdto-1', 'Pan', 'Pan fresco del día', 'https://ejemplo.com/img/pan.jpg', 2500)
ON CONFLICT (id_producto) DO NOTHING;

INSERT INTO productos (id_producto, nombre, descripcion, precio)
VALUES ('pdto-2', 'Pan integral', 'Pan integral tajado', 4000)
ON CONFLICT (id_producto) DO NOTHING;

INSERT INTO productos (id_producto, nombre, descripcion, precio)
VALUES ('pdto-3', 'Croissant', 'Croissant de mantequilla', 3000)
ON CONFLICT (id_producto) DO NOTHING;

INSERT INTO productos (id_producto, nombre, descripcion, precio, id_cadena, id_en_cadena)
VALUES ('pdto-4', 'Acetaminofén', 'Caja de 10 tabletas de 500 mg', 7500, 'cad-1', 'SKU-0451')
ON CONFLICT (id_producto) DO NOTHING;

INSERT INTO productos (id_producto, nombre, descripcion, precio, clave)
VALUES ('pdto-5', 'Leche', 'Bolsa de 1 litro', 4500, 'carga-1-2')
ON CONFLICT (id_producto) DO NOTHING;

-- 2. producto_tiendas (la lista tiendas de cada producto: una fila por par producto + tienda)
--    agotado y estado tienen DEFAULT (false y 'activo'): solo se escriben cuando cambian.
INSERT INTO producto_tiendas (id_producto, id_tienda)
VALUES ('pdto-1', 'tie-1')
ON CONFLICT (id_producto, id_tienda) DO NOTHING;

INSERT INTO producto_tiendas (id_producto, id_tienda, agotado)
VALUES ('pdto-2', 'tie-1', true)
ON CONFLICT (id_producto, id_tienda) DO NOTHING;

INSERT INTO producto_tiendas (id_producto, id_tienda, estado)
VALUES ('pdto-3', 'tie-1', 'inactivo')
ON CONFLICT (id_producto, id_tienda) DO NOTHING;

INSERT INTO producto_tiendas (id_producto, id_tienda)
VALUES ('pdto-4', 'tie-2')
ON CONFLICT (id_producto, id_tienda) DO NOTHING;

INSERT INTO producto_tiendas (id_producto, id_tienda)
VALUES ('pdto-5', 'tie-1'),
       ('pdto-5', 'tie-3')
ON CONFLICT (id_producto, id_tienda) DO NOTHING;

-- 3. cargas (el ticket del Excel, Claim Check)
--    carga-1: terminada sin problemas (de ella salió pdto-5, fila 2).
--    carga-2: rechazada, con la fila mala en problemas (jsonb).
INSERT INTO cargas (id_carga, id_tienda, estado, filas, creada)
VALUES ('carga-1', 'tie-1', 'terminada', 1, '2026-12-01T09:30:00')
ON CONFLICT (id_carga) DO NOTHING;

INSERT INTO cargas (id_carga, id_tienda, estado, filas, problemas, creada)
VALUES ('carga-2', 'tie-3', 'rechazada', 3,
        '[{"fila": 3, "motivo": "Falta el precio"}]',
        '2026-12-02T10:15:00')
ON CONFLICT (id_carga) DO NOTHING;
