# Class Activity 01 - Operacion puntual

## Titulo

Operacion puntual

## Objetivo

Entender una consulta operativa: una pregunta concreta, pocas filas y estado actual.

En esta actividad vas a ver exactamente una fila con el estado del pedido 1001. La idea no es resumir el negocio, sino leer el estado real de una operacion concreta.

## Pregunta guia

¿Cual es el estado actual del pedido 1001?

## Escenario

Trabaja sobre el mismo mini-sistema de ventas y pedidos de la demo.
Consulta la orden `1001` y observa su estado actual sin convertir la salida en un agregado.

Si estas en Windows, abre el repo en VS Code, entra al devcontainer y corre la actividad desde la terminal integrada del contenedor.
Si limpiaste la pantalla y quieres volver a ver host, puerto o usuario, corre `connection-info`.

## Archivos de trabajo

- `submission.sql`
- `REPORT.md`
- `tests/public/input.sql`
- `tests/public/expected.csv`
- `actual/output.csv`

## Que debe producir

- una sola fila
- lectura puntual
- informacion de orden, cliente, pago y envio

Piensa en esta salida como una "foto" del pedido en este momento.

## Forma esperada de la salida

- `order_id`
- `customer_name`
- `order_status`
- `payment_status`
- `shipment_status`
- `order_total`

## Validacion publica

El archivo `tests/public/expected.csv` define la salida esperada para revisar que tu consulta lee una operacion puntual.

La validacion publica te confirma que la consulta devuelve justo la fila esperada, con las columnas correctas y en el orden correcto.

## Que debe explicar `REPORT.md`

- que consultaste
- que observaste
- por que esa salida es operativa
- una frase breve sobre el estado puntual frente al analisis global

Escribe con tus propias palabras, como si se lo explicaras a alguien que no vio la consulta.

## Flujo recomendado

1. Revisa `../../demo/walkthrough.md`.
2. Revisa `tests/public/input.sql`.
3. Escribe tu solucion en `submission.sql`.
4. Ejecuta `check class-activity-01`.
5. Revisa `actual/output.csv`.
6. Resume tu resultado en `REPORT.md`.

Si trabajas en Windows, haz estos pasos dentro del devcontainer para que el entorno y la base sean exactamente los mismos que usara la validacion.

Si necesitas correrlo fuera del devcontainer, el equivalente es `../../scripts/run-activity.sh class-activity-01` o `..\..\scripts\run-activity.ps1 class-activity-01`.

## Criterio de aceptacion

- la salida debe ser pequena y verificable
- la consulta debe devolver el estado puntual de una orden
- el resultado debe coincidir con el expected publico
