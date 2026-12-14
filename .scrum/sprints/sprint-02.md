# Sprint 2
- Estado: activo
- Inicio: 2026-12-07
- Fin: 2026-12-21
- Objetivo: `tiendas-sapi` con sus 8 endpoints construidos y MUnit en verde, y `catalogo-sapi` arrancada.
- Compromiso inicial: 25 puntos — MDX-009 (2), MDX-011 (2), MDX-010 (3), MDX-012 (3), MDX-013 (3), MDX-014 (2), MDX-015 (2), MDX-016 (2), MDX-017 (3), MDX-018 (3)

Capacidad: 60 bloques (10 días hábiles × 6 bloques en una sola ventana; festivo el 8-dic; el 16-dic cita en la mañana, se trabaja en la tarde). Velocidad de referencia: 25 (sprint 1). MDX-011 va antes que MDX-010 por ser la más parecida a la de clientes. En MDX-009 los scripts SQL los escribe ella (repaso del 4-dic: `IF NOT EXISTS` y `ON CONFLICT` por fijar). Riesgo: en el sprint 1, MDX-006 y MDX-008 (8 puntos) tomaron unos 4 días; ahora se reutiliza la plantilla. Si se aprieta, salen primero MDX-017 y MDX-018 (no afectan el objetivo); si sobra tiempo, MDX-019 en adelante como cambio de alcance. Acciones de la retro del sprint 1: bloque limpio y pausa activa.

## Cambios de alcance

## Dailies
### 2026-12-09
- Hice (7-dic; el 8 fue festivo): MDX-009 (tablas `cadenas` y `tiendas`, script escrito por ella), MDX-011 y MDX-010 hechas, con sus MUnit en verde (3 y 7), subidas a GitHub (commits `63da3e1`, `8d14e62` y el de MDX-010). Se trabajó todo el día.
- Haré: 3 historias: MDX-012 (POST /tiendas), MDX-013 (PATCH /tiendas/{id_tienda}) y MDX-014 (GET /cadenas/{id_cadena}); 8 puntos.
- Bloqueos: disponibilidad: sin niñera, empieza tarde (impedimento 1).
- Bloques: 7-dic: 8 bloques, unos 4 h (de la bitácora de la sesión 37). Sprint: 7 de 25 puntos; quedan 9 días hábiles (9 al 21-dic) y 18 puntos.
### 2026-12-10
- Hice (9-dic): MDX-012 (POST /tiendas) hecha, con sus pruebas (5 MUnit nuevas, 12 en la API) y la prueba manual; commit `8f4f53b`. También el refactor de los GET a `implementation/tienda.xml` con una suite MUnit por subflujo (commit `7229b2d`). MDX-013 y MDX-014 no alcanzaron.
- Haré: 3 historias: MDX-013 (PATCH /tiendas/{id_tienda}), MDX-014 (GET /cadenas/{id_cadena}) y la siguiente de tiendas-sapi.
- Bloqueos: ninguno nuevo. El impedimento 1 sigue abierto.
- Bloques: 9-dic: 6 bloques, unos 3 h (de la bitácora de la sesión 38). Sprint: 10 de 25 puntos; quedan 8 días hábiles (10 al 21-dic) y 15 puntos.
### 2026-12-11
- Hice (10-dic): MDX-013 (PATCH /tiendas), MDX-014 (GET /cadenas/{id_cadena}) y MDX-015 (POST /cadenas) hechas, con MUnit en verde y commits. MDX-016 (PATCH /cadenas) a la mitad: pruebas en verde, falta revisión y commit.
- Haré: terminar MDX-016 (revisión del código y commit). Con ella queda `tiendas-sapi` completa.
- Bloqueos: ninguno nuevo; hoy solo 3 o 4 bloques. El impedimento 1 sigue abierto.
- Bloques: 10-dic: 7 bloques completos, 3 h 30 min (de `bloques.md`). Sprint: 17 de 25 puntos; quedan 7 días hábiles (11 al 21-dic) y 8 puntos (MDX-016, 017, 018). Vamos adelantadas.
### 2026-12-14
- Hice (11-dic): MDX-016 hecha (commit `95a5fc4`; `tiendas-sapi` completa). MDX-017 iniciada: proyecto generado y script `db/catalogo/01-tablas.sql` escrito por ella; quedó a mitad de las pruebas del script.
- Haré: terminar MDX-017 (datos de prueba, repaso del script, pendientes de configuración) e iniciar MDX-018 (GET /productos).
- Bloqueos: ninguno nuevo. Hoy clase de inglés a las 15:00 (recordatorios programados para el 14, 15, 16 y 17-dic). El impedimento 1 sigue abierto.
- Bloques: 11-dic: 4 completos y 1 cortado, unos 2 h 16 min (de `bloques.md`). Sprint: 19 de 25 puntos; quedan 6 días hábiles (14 al 21-dic) y 6 puntos (MDX-017, 018).

## Impedimentos
| # | Desde | Qué bloquea | Historia | Acción siguiente | Estado |
|---|---|---|---|---|---|
| 1 | 2026-12-09 | Disponibilidad: sin niñera, empieza tarde; menos bloques en el día | Todas (ritmo del sprint) | Usar la ventana que quede con bloques limpios; si al cierre del día faltan bloques, mover MDX-017 y MDX-018 fuera primero (no afectan el objetivo) | abierto |

## Cierre
