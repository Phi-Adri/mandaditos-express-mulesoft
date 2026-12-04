# Sprint 1
- Estado: cerrado
- Inicio: 2026-11-24
- Fin: 2026-12-04
- Objetivo: Dejar el terreno listo (base de datos, broker con sus canales, contratos en Exchange) y la primera System API, `clientes-sapi`, respondiendo con su prueba MUnit en verde.
- Compromiso inicial: 25 puntos — MDX-001 (2), MDX-002 (3), MDX-003 (3), MDX-004 (3), MDX-005 (3), MDX-006 (5), MDX-008 (3), MDX-049 (3)

Capacidad: 68 bloques (8 días completos + el 27-nov a medio tiempo; sin días no disponibles). Sin velocidad todavía. MDX-049 va de última por el riesgo de la cuenta de prueba (⚠️ CloudHub y políticas); si no se puede, sale sin afectar el objetivo. Si sobra tiempo (sin comprometer): MDX-009 (2), MDX-010 (3), MDX-011 (2), como cambio de alcance.

## Cambios de alcance

## Dailies
### 2026-11-25
- Hice: planificación del sprint 1. MDX-001 hecha (PostgreSQL 17 en Docker, una base por System API, decisión en el README, renombre `Cambio` → `CambioEstado`). MDX-002 en curso: comparación Classic/Artemis con fuentes; los dos brokers en Docker; Studio publica y consume en los dos (criterio 4); mensaje diferido comprobado en Classic (pestaña Scheduled, `AMQ_SCHEDULED_DELAY` en User Properties). Fuera del sprint: Postman arreglado.
- Haré: prueba 3 en Artemis (Delivery delay), prueba 4 (vencido) en los dos, elegir el broker y escribirlo en el README; si alcanza, pasarlo al `docker-compose.yml`. 3 a 4 bloques (inglés de 2 a 3 pm).
- Bloqueos: ninguno
- Bloques: 5 + 0 (24-nov: 4, sin cronómetro, anotados a mano; 25-nov: 1 hasta la daily)

### 2026-11-26
- Hice: MDX-002 hecha (Classic 5.19 elegido, en el README) y MDX-003 hecha (24 colas y 5 temas en `activemq.xml`, vencidos se descartan); commits `MDX-001, MDX-002…` (25-nov 15:20) y `MDX-003…` (25-nov 16:55). Repaso Feynman de ActiveMQ: preguntas 1 a 4 bien; hoy, la 5 (servicio `activemq` del `docker-compose.yml`): `image` y `ports` bien, falta `volumes`.
- Haré: terminar el repaso (`volumes` y pregunta 5), `activemq.xml` por bloques, y volver a MDX-004 (subir `comun.zip` a Design Center y comprobar carpetas y archivos no referenciados). Cuántos bloques: no sabe.
- Bloqueos: ninguno. Nota: muchos bloques cortados por distracciones (temas familiares); hoy el primero se cortó cerca de una hora por el desayuno en familia.
- Bloques: 25-nov por la tarde sin registrar. 26-nov (estimados por la hora del chat): 4 completos + 3 cortados; fuera de 12:12 a 14:14; pausa de 14:49 a 15:37; de 15:37 a 19:00, 2 completos + 3 cortados (huecos sin mensajes de 16:00 a 16:54 y de 18:00 a 18:58: confirmado por ella el 30-nov, sí trabajó, con interrupciones). Total del día: 6 completos + 6 cortados.

### 2026-11-30
- Hice (27-nov, medio tiempo): MDX-004 hecha (`comun` 1.0.0 en Exchange; aviso «non root dependency» aceptado, opción A). MDX-005 hecha (las 6 System con rutas de `exchange_modules`, validadas y publicadas en Exchange). MDX-006 en curso: esqueleto de `clientes-sapi` generado en Studio desde Exchange (workspace `codigo/apis/`) y repaso Feynman del esqueleto (Listener → Router → 400). Commits `8008573` (15:23), `7bd9296` (16:02) y `3e3e953` (16:39).
- Haré: terminar el repaso del esqueleto (las tres casillas: `path="/api/*"`, cómo elige el Router el flujo, qué responde una ruta que no existe) y construir `clientes-sapi` (MDX-006).
- Bloqueos: ninguno.
- Bloques: 27-nov: 3 completos + 2 cortados (estimados a mano, el cronómetro no se vio). Sprint: 14 de 25 puntos.

### 2026-12-01
- Hice (30-nov): repaso Feynman cerrado (esqueleto, `pom.xml`, `mule-artifact.json`, Maven y runtime; entradas nuevas en el glosario). MDX-006: criterio 1 (Listener `/api/v1/*`), criterio 2 (PostgreSQL con propiedades por `${env}` y clave cifrada), C6 decidida (opción A) y criterio de `client_id` (en local da 400). Archivo nuevo `notas-de-mejora.md`. Plan del manejador global armado con `construir-flujo`.
- Haré: pendiente 4 decidido (opción A: `<error-handler ref="global-handle-error"/>` en `main`); construir el manejador global pieza por pieza en Studio y avanzar los criterios 3, 5, 7 y 8 de MDX-006. 3 bloques (fuera de 3:30 a 4 pm).
- Bloqueos: ninguno.
- Bloques: 30-nov: 5 completos + 1 cortado (uno de los completos estimado por ella, sin cronómetro). Sprint: 14 de 25 puntos; quedan 4 días (1 a 4 de diciembre) y faltan MDX-006 (5), MDX-008 (3) y MDX-049 (3).

### 2026-12-02
- Hice (1-dic): MDX-006: manejador de errores global en `common/global-handle-error.xml` referenciado desde `main` (opción A), con ramas 400, 404, 405/406/415 → 400, 501 → 500 y ANY → 500; probado en el GET de clientes (404, correlation ID con y sin encabezado, 500 con Docker apagado). Criterios 5 y 8 hechos (nota «Plantilla de errores» en el README).
- Haré: criterio 3 (rama del 409 con `objeto_actual`) y criterio 7 (MUnit) de MDX-006; commit de lo de ayer. 3 bloques fijos + 2 variables.
- Bloqueos: ninguno. Nota: sin energía eléctrica en la mañana.
- Bloques: 1-dic: 2 completos + 1 cortado (dos anotados a mano). Sprint: 14 de 25 puntos; quedan 3 días (2 a 4 de diciembre) y faltan MDX-006 (5), MDX-008 (3) y MDX-049 (3).

### 2026-12-03
- Hice (2-dic): MDX-006 criterio 3 (rama 409 `MDX:CONFLICTO`, comentada en la plantilla). MDX-008: pruebas MUnit 1 y 2 en verde; flujo del GET de clientes refactorizado con dos Select y Transform (opción B). Commits `441b558` (17:48), `65dc134` (17:48) y `27f01b8` (17:51).
- Haré: completar las pruebas unitarias: MDX-008 prueba 3 (404 de cliente inexistente) y la prueba manual contra Docker; MDX-006 criterio 7 (MUnit del 404, 500 y correlation ID). 5 bloques.
- Bloqueos: ninguno.
- Bloques: 2-dic: 3 completos + 1 cortado (uno de 40 min anotado a mano). Sprint: 14 de 25 puntos; mañana (4-dic) es el último día del sprint y faltan MDX-006 (5), MDX-008 (3) y MDX-049 (3).

## Impedimentos
| # | Desde | Qué bloquea | Historia | Acción siguiente | Estado |
|---|---|---|---|---|---|

## Cierre
### Revisión
- Completado: 25 de 25 puntos
- Objetivo cumplido: sí
- Evidencia: commits 172dbf1 (MDX-001, 002), ce65d63 (003), 8008573 (004), 7bd9296 y 3e3e953 (005), 9defe51, 4fbf445, 441b558 y 7564694 (006), 65dc134, 955026a y ac8c150 (008, MUnit 6/6), 5f1702b (049: clientes-sapi en CloudHub 2.0, 401 sin credenciales y 200 con la app `postman-pruebas`). Lo del 3-dic quedó en los commits; no hubo daily ese día.
- Vuelve al backlog: nada

### Retrospectiva
- Tiempo (de bloques.md, 24-nov al 3-dic): 1.100 min (~18 h 20 min) en 43 bloques, 29 completos y 14 cortados. Equivale a 37 bloques de 56 posibles (66 %; 27-nov y 1-dic a medio tiempo, el 1-dic por cita médica). Promedio ~2 h 25 min por día completo, entre 1,4 h y 4,1 h. Franjas: mañana 71 % completos (poco usada), tarde 14:30–18 73 % (la más constante), 12:00–14:30 almuerzo fijo. ~45 min por punto. Datos con estimaciones a mano; la tarde del 25-nov no quedó registrada.
- Qué funcionó: los bloques de 30 min; ver cuánto tiempo real le dedica al proyecto (2,5 a 3 h por día) le mostró que necesita concentrarse más o dedicar más tiempo. Repasar con preguntas lo estudiado.
- Qué no funcionó: el cronómetro no se veía y no lo arrancaba; distracciones dentro del bloque (Mercado Libre, podcast de fondo); las pausas se usan para oficios y le duelen las manos y la muñeca. Ausencias: cita médica (1-dic, medio día), sin luz (2-dic en la mañana), desayuno en familia (26-nov); 24-nov en la mañana y 30-nov al mediodía sin razón recordada.
- Acciones:
  - [ ] Bloque limpio: cronómetro minimizado a la vista y arrancado antes del primer mensaje (Claude lo recuerda); en el bloque solo la ventana de trabajo, sin podcast ni compras; lo que quiera mirar lo anota y lo ve en la pausa. Dueña: ella.
  - [ ] Pausa activa: los primeros 5 min de cada pausa, estirar manos, muñecas y espalda; luego la pausa es libre. Si el dolor sigue una o dos semanas, ir al médico. Dueña: ella (Claude pregunta en la daily).
