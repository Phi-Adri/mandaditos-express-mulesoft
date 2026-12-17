# Sprint 2
- Estado: activo
- Inicio: 2026-12-07
- Fin: 2026-12-21
- Objetivo: `tiendas-sapi` con sus 8 endpoints construidos y MUnit en verde, y `catalogo-sapi` arrancada.
- Compromiso inicial: 25 puntos — MDX-009 (2), MDX-011 (2), MDX-010 (3), MDX-012 (3), MDX-013 (3), MDX-014 (2), MDX-015 (2), MDX-016 (2), MDX-017 (3), MDX-018 (3)

Capacidad: 60 bloques (10 días hábiles × 6 bloques en una sola ventana; festivo el 8-dic; el 16-dic cita en la mañana, se trabaja en la tarde). Velocidad de referencia: 25 (sprint 1). MDX-011 va antes que MDX-010 por ser la más parecida a la de clientes. En MDX-009 los scripts SQL los escribe ella (repaso del 4-dic: `IF NOT EXISTS` y `ON CONFLICT` por fijar). Riesgo: en el sprint 1, MDX-006 y MDX-008 (8 puntos) tomaron unos 4 días; ahora se reutiliza la plantilla. Si se aprieta, salen primero MDX-017 y MDX-018 (no afectan el objetivo); si sobra tiempo, MDX-019 en adelante como cambio de alcance. Acciones de la retro del sprint 1: bloque limpio y pausa activa.

## Cambios de alcance
- 2026-12-15: entra MDX-019 (GET /productos/{id_producto}, 2 puntos). Razón: el compromiso de 25 puntos se cumplió el 14-dic y quedan días del sprint; decisión de ella en la daily. No cambia el objetivo.
- 2026-12-16: entra MDX-020 (POST /productos, 5 puntos). Razón: MDX-019 terminada y quedan días; decisión de ella. No cambia el objetivo.
- 2026-12-17: entra MDX-021 (PATCH /productos/{id_producto}, 2 puntos). Razón: MDX-020 terminada y quedan días; decisión de ella en la daily. No cambia el objetivo.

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
### 2026-12-15
- Hice (14-dic): MDX-017 hecha (datos de prueba reescritos, repaso del script 9 de 9) y MDX-018 hecha (GET /productos, 6 MUnit en verde). `queryParamsStrictValidation="true"` en todas las System; MUnit de `clientes-sapi` y `tiendas-sapi` en verde tras el cambio; commits `9f80348` y `5f18f97`.
- Haré: MDX-019 (GET /productos/{id_producto}), como cambio de alcance.
- Bloqueos: de tiempo: hoy está con sus hijos, no más de 3 bloques. Cabe dentro del impedimento 1 (disponibilidad).
- Bloques: 14-dic: en `bloques.md` solo hay 1 bloque completo (14:24–14:54, 30 min); el resto del día no se cronometró. Sprint: 25 de 25 puntos (compromiso cumplido); con MDX-019, 25 de 27; quedan 5 días hábiles (15 al 21-dic).
### 2026-12-17
- Hice (15 y 16-dic): MDX-019 (GET /productos/{id_producto}) hecha (commit `c5109e7`) y MDX-020 (POST /productos) hecha (5 MUnit en verde y prueba manual). El 16 tuvo poco espacio y otras cosas que hacer; no miró el cronómetro todo el tiempo.
- Haré: MDX-021 (PATCH /productos/{id_producto}), como cambio de alcance.
- Bloqueos: de tiempo: hoy 3 bloques seguros. Cabe dentro del impedimento 1 (disponibilidad).
- Bloques: 15-dic: ninguno en `bloques.md`. 16-dic: 2 bloques completos (14:36–15:39, 1 h). Sprint: 32 de 32 puntos hechos (25 del compromiso + MDX-019 y MDX-020); con MDX-021, 32 de 34; quedan 3 días hábiles (17, 18 y 21-dic).
- Al cierre del día: MDX-021 hecha (4 MUnit en verde, Postman con `pdto-5`). Sprint: 34 de 34 puntos.

## Impedimentos
| # | Desde | Qué bloquea | Historia | Acción siguiente | Estado |
|---|---|---|---|---|---|
| 1 | 2026-12-09 | Disponibilidad: sin niñera, empieza tarde; menos bloques en el día | Todas (ritmo del sprint) | Usar la ventana que quede con bloques limpios; si al cierre del día faltan bloques, mover MDX-017 y MDX-018 fuera primero (no afectan el objetivo) | abierto |

## Cierre
