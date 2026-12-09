--MDX-011, tiendas_sapi, base tiendas.
--cmd /c "docker exec -i mandaditos-db-postgres psql -U tiendas_sapi -d tiendas < db\tiendas\02-datos-prueba.sql"
INSERT INTO cadenas (id_cadena, nombre, contacto_nombre, contacto_telefono, flujo_traductor)
VALUES ('cad-1', 'Farmacias Salud', 'Soporte Farmacias Salud', '6015551234', 'traducir-farmacias-salud')
ON CONFLICT (id_cadena) DO NOTHING;

INSERT INTO tiendas (id_tienda, nombre, direccion, horario, estado)
VALUES ('tie-1', 'Panadería La Esquina', 'Calle 10 # 5-20',
        '[{"dia": "lunes", "apertura": "06:00", "cierre": "20:00"}, {"dia": "sabado", "apertura": "07:00", "cierre": "14:00"}]',
        'abierta')
ON CONFLICT (id_tienda) DO NOTHING;

INSERT INTO tiendas (id_tienda, nombre, direccion, horario, id_cadena, id_en_cadena)
VALUES ('tie-2', 'Farmacias Salud Centro', 'Av. Principal # 20-15',
        '[{"dia": "lunes", "apertura": "08:00", "cierre": "22:00"}]',
        'cad-1', 'SUC-014')
ON CONFLICT (id_tienda) DO NOTHING;

INSERT INTO tiendas (id_tienda, nombre, direccion, horario, estado)
VALUES ('tie-3', 'Tienda Don Pepe', 'Carrera 15 # 8-30',
        '[{"dia": "lunes", "apertura": "06:00", "cierre": "20:00"}, {"dia": "sabado", "apertura": "07:00", "cierre": "14:00"}]',
        'abierta')
ON CONFLICT (id_tienda) DO NOTHING;


