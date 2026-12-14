# Mandaditos Express — Prototipo de integración en MuleSoft

Prototipo en **Mule 4 (Anypoint Studio)** de **Mandaditos Express**, una app ficticia de domicilios multi-tienda (restaurantes, farmacias y supermercados, tanto tiendas de barrio como cadenas).

Es un ejercicio de aprendizaje de los **estilos de integración** y de los **patrones de integración empresarial (EIP)** de Hohpe & Woolf. Primero se diseñó todo el negocio, los flujos y los contratos (RAML), y este repositorio es la **fase de construcción**.

> Estado: **en construcción**. Se empieza por las System APIs.

## Arquitectura

- **API-led connectivity** para organizar las piezas en tres capas:
  - **Experience**: la puerta de cada pantalla o tercero (app del cliente, portal de tiendas, app del repartidor, cadenas). Traducen y no deciden nada del negocio.
  - **Process**: la lógica del negocio. `gestionar-pedido-papi` es el **Process Manager** que orquesta el pedido.
  - **System**: cada una es dueña de su base de datos.
- **Comunicación mixta**:
  - **Eventos** por un broker de mensajes (colas y temas, JMS).
  - **Llamadas directas** HTTP (RPC).
- La compensación (devoluciones cuando una tienda no cumple) sigue la idea de **Saga**.

### Las 15 APIs

| Capa | API | Puerto local |
|---|---|---|
| System | `clientes-sapi` | 8081 |
| System | `tiendas-sapi` | 8082 |
| System | `catalogo-sapi` | 8083 |
| System | `pedidos-sapi` | 8084 |
| System | `pagos-sapi` | 8085 |
| System | `logistica-sapi` | 8086 |
| Process | `gestionar-catalogo-papi` | 8087 |
| Process | `realizar-pedido-papi` | 8088 |
| Process | `gestionar-pedido-papi` | 8089 |
| Process | `gestionar-tienda-papi` | 8090 |
| Process | `gestionar-repartidor-papi` | 8091 |
| Experience | `app-cliente-eapi` | 8092 |
| Experience | `portal-tiendas-eapi` | 8093 |
| Experience | `cadenas-eapi` | 8094 |
| Experience | `app-repartidor-eapi` | 8095 |

Todas responden en `http://localhost:{puerto}/api/v1`.

### Patrones que se aplican

Canal punto a punto, publicación-suscripción, identificador de correlación, idempotencia (receptor idempotente), mensajes desordenados (secuencia), divisor, agregador, enrutador por contenido, enriquecedor, traductor de mensajes, modelo canónico, expiración de mensaje, cola de mensajes muertos, Process Manager, Wire Tap, bus de control, Detour y Claim Check.

## Tecnología

| Qué | Con qué |
|---|---|
| Runtime y desarrollo | Mule 4, Anypoint Studio |
| Contratos | RAML 1.0, publicados en Anypoint Exchange |
| Mensajería | ActiveMQ Classic 5.19 en Docker (local) |
| Pruebas | MUnit |
| Base de datos | PostgreSQL en Docker |
| Pasarela de pago | API mock (se simula MercadoPago) |

### Base de datos (MDX-001)

- **PostgreSQL**, porque separa de verdad las bases de cada API (no deja consultar entre bases distintas) y guarda en `jsonb` las listas que se leen enteras.
- **Un solo contenedor con una base de datos por System API**, cada una con su propio usuario: `clientes`, `tiendas`, `catalogo`, `pedidos`, `pagos` y `logistica`. Cada API solo se conecta a la suya.
- **Listas dentro de un objeto:** columna `jsonb` si la lista se lee y se reemplaza entera y nunca se filtra por algo de adentro (ejemplo: el `horario` de la Tienda); tabla aparte (uno a muchos) si se filtra o se busca por algo de adentro, o se agregan filas una a una (ejemplos: el `historial` de la Parte y las `tiendas` de un Producto).

### Broker de mensajes (MDX-002)

- **ActiveMQ Classic 5.19** (imagen `apache/activemq-classic:5.19.2`), elegido tras probar Classic y Artemis: conexión propia en Mule («ActiveMQ Connection», JMS 1.1), las alarmas programadas se ven en la consola (pestaña Scheduled) y no deja errores al redesplegar.
- **Mensaje diferido** (alarmas de 5 y 2 min): el broker necesita `schedulerSupport="true"`, y el Publish de Mule pone el retraso en *User Properties* con `output application/java` y `{AMQ_SCHEDULED_DELAY: <milisegundos>}`. El campo *Delivery delay* del Publish no sirve con Classic (es de JMS 2.0).
- **Mensaje vencido:** por defecto Classic lo manda a `ActiveMQ.DLQ`; para descartarlo hay que configurar `processExpired="false"`.
- **Solo para local.** En la nube el broker vive aparte de CloudHub; está por decidir (historia MDX-050).

### Plantilla de errores (MDX-006)

Todas las APIs responden sus errores con el mismo cuerpo `Error` (`codigo`, `mensaje`, `correlacion`). La plantilla vive en `clientes-sapi`, en `src/main/mule/common/global-handle-error.xml`.

| Error | Código | `codigo` | `mensaje` |
|---|---|---|---|
| `APIKIT:BAD_REQUEST` | 400 | `solicitud-invalida` | el de APIkit (`error.description`) |
| `APIKIT:NOT_FOUND` (ruta que no existe) y `MDX:NO_ENCONTRADO` (la ruta existe pero el dato no; lo lanza el flujo con Raise Error) | 404 | `no-encontrado` | texto fijo; el log dice cuál de los dos tipos fue |
| `APIKIT:METHOD_NOT_ALLOWED`, `NOT_ACCEPTABLE`, `UNSUPPORTED_MEDIA_TYPE` | 400 | `solicitud-invalida` | texto fijo |
| `APIKIT:NOT_IMPLEMENTED` | 500 | `error-interno` | texto fijo |
| `MDX:CONFLICTO` (lo lanza el flujo con Raise Error) | 409 | `conflicto` | la descripción del Raise Error; agrega `objeto_actual` solo si existe `vars.objetoActual` |
| `ANY` (cualquier otro: base de datos caída, etc.) | 500 | `error-interno` | texto fijo; la causa solo va al log |

El 401 no está en la plantilla: en local, si faltan `client_id` o `client_secret`, APIkit responde 400; el 401 lo da API Manager (MDX-049).

**Cómo se agrega a una API nueva:**

1. Copiar `common/global-handle-error.xml` de `clientes-sapi` a `src/main/mule/common/` de la API nueva.
2. En el flujo `main`, borrar el `<error-handler>` completo que trae el esqueleto y poner en su lugar `<error-handler ref="global-handle-error"/>` (se hace editando el XML).
3. No tocar el `http:error-response` del Listener: ya responde con `vars.httpStatus` y `payload`, que deja listos el manejador.
4. Los flujos de las rutas no llevan manejador propio: así su error sube a `main`. Si uno lo lleva, ese decide primero.
5. En `global-config.xml`, antes de `configuration-properties`, agregar `<global-property name="env" value="dev" />`. Es solo para que el editor (DataSense) resuelva `${env}`; al correr manda el `-Denv` de los VM arguments.
6. La rama del 409 viene **comentada** en la plantilla (antes de `ANY`). Se descomenta solo en las APIs que tienen endpoints con 409: si queda activa sin que ningún Raise Error lance `MDX:CONFLICTO`, la app no compila (`Could not find error 'MDX:CONFLICTO'`, comprobado el 2026-12-02; decisión de ella: opción A). Para usarla, el flujo de la ruta: (a) si el objeto pudo cambiar antes (regla 4b), lo guarda en `vars.objetoActual`; (b) lanza un **Raise Error** con Type `MDX:CONFLICTO` y una Description para una persona. Si la regla es otra (por ejemplo, tienda sin productos), solo el paso (b).
7. La rama 404 atiende también `MDX:NO_ENCONTRADO` (2026-12-03). Pasa lo mismo que con el 409: si ningún Raise Error de la API lanza ese tipo, la app no compila. Si la API no tiene un GET por id que pueda no encontrar el dato, dejar la rama solo con `APIKIT:NOT_FOUND`. Ejemplo en `clientes-sapi`: Choice `#[isEmpty(vars.cliente)]` → Raise Error `MDX:NO_ENCONTRADO`.
8. En `global-config.xml`, en el `apikit:config`, poner `queryParamsStrictValidation="true"` (en Studio: «Query params strict validation»). Sin eso, APIkit deja pasar un query parameter con un nombre que no está en el RAML (`?id_tiendas=`) y lo ignora; con eso responde 400 `solicitud-invalida`. Decisión de ella (2026-12-14), en todas las APIs. **No** activar `headersStrictValidation`: Postman y los navegadores mandan encabezados que no están en el contrato (`User-Agent`, `Accept`…).
**Cómo se prueba** (con `client_id` y `client_secret` cualquiera):

- Ruta que no existe → 404 con el cuerpo `Error`.
- Con `X-Correlation-ID: prueba-001` → `prueba-001` en el cuerpo y en el log (campo `event:` y nuestro Logger). Sin el encabezado, Mule genera uno.
- 409 (con un Raise Error `MDX:CONFLICTO` temporal en el flujo del GET): sin `vars.objetoActual` → cuerpo sin `objeto_actual`; con un Set Variable `objetoActual` antes → el cuerpo lo trae. Log: WARN `409 conflicto | correlacion: … | <descripción>`.
- Base de datos apagada (Docker parado) → 500 `error-interno`; el log trae la causa real (por ejemplo, `Connection to localhost:5432 refused`).

**Avisos esperados (no son fallas):**

- DataSense marca «Couldn't find configuration property value for key ${secure.key}». Se deja así: la llave de cifrado no se escribe en el proyecto.
- Por cada error salen dos entradas en el log: el bloque ERROR de Mule (`logException="true"`, como viene) y la línea de nuestro Logger.

## Estructura del repositorio

```
codigo/
  README.md
  .scrum/            seguimiento del trabajo (backlog, sprints, historial)
  apis/              workspace de Anypoint Studio con todos los proyectos (su configuración no se sube a git)
    <api>/           un proyecto de Studio por API (se agregan a medida que se construyen)
```

## Contratos

Los RAML de las 15 APIs y sus fragments comunes (tipos, seguridad, encabezados, respuestas de error y ejemplos) se publican en **Anypoint Exchange**, y el esqueleto de cada proyecto se genera desde ahí. Reglas comunes a todas las APIs:

- Seguridad por aplicación con `client_id` y `client_secret`.
- Encabezado `X-Correlation-ID` en cada llamada, para seguir un pedido en los logs.
- Errores 400, 401, 404 y 500 en todo endpoint, con una sola estructura `Error`. El 409 devuelve el objeto actual cuando una condición no se cumple.
- Fechas en ISO 8601 en hora de Colombia, sin desfase (`2026-10-15T14:59:55`).

## Cómo correrlo

> Se completa a medida que se construye: la base de datos, el broker y el orden en que se levantan las apps.

1. Clonar el repositorio e importar cada proyecto en Anypoint Studio.
2. Levantar el broker de mensajes en local.
3. Correr cada API desde Studio. Cada una usa su puerto de la tabla de arriba.
4. Correr las pruebas: `mvn test` dentro de cada proyecto.

**En local**, cada API corre con estos VM arguments: `-Denv=dev`, `-Dsecure.key=…` y `-Danypoint.platform.gatekeeper=disabled`. El último hace falta porque la app tiene API Autodiscovery: sin él, el Gatekeeper responde 503 mientras la app no logre conectarse con API Manager, y en local nunca se conecta.

### En la nube (MDX-049)

- **CloudHub 2.0**, Shared Space US East (Ohio), canal Edge. El Listener usa `${http.port}`, que lo pone la plataforma. El `https://` de la URL pública lo pone CloudHub; la app sigue escuchando en HTTP.
- **Base de datos:** Clever Cloud, plan DEV gratis. Un add-on PostgreSQL por System API, con 5 conexiones cada uno. Las tablas se crean con los mismos scripts de `db/`, pasándole a `psql` la Connection URI del add-on.
- **Properties en Runtime Manager:** `env=qa`, `secure.key`, `anypoint.platform.client_id` y `anypoint.platform.client_secret` (los del entorno, en Access Management > Environments). El Gatekeeper no se desactiva allá.
- **Seguridad:** API Manager con la política Client ID Enforcement. Si faltan las credenciales o son falsas, responde 401 con su propio cuerpo (`{"error": …}`), no con la estructura `Error`.
- Las credenciales se guardan en `.env`, que no se sube. Los nombres de las claves están en `.env.example`.

## Cómo se trabaja

El trabajo se organiza con Scrum en `.scrum/`, en sprints de 10 días hábiles. Cada historia se construye en ciclos rojo-verde con MUnit, y los commits llevan el ID de la historia (`MDX-008: ...`).
