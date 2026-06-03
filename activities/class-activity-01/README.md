# Class Activity 01 - Operacion puntual

## Titulo

Operacion puntual

## Objetivo

Entender una consulta operativa: una pregunta concreta, pocas filas y estado actual.

## Pregunta guia

¿Cual es el estado actual del pedido 1001?

## Escenario

Trabaja sobre el mismo mini-sistema de ventas y pedidos de la demo.
Consulta la orden `1001` y observa su estado actual sin convertir la salida en un agregado.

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

## Forma esperada de la salida

- `order_id`
- `customer_name`
- `order_status`
- `payment_status`
- `shipment_status`
- `order_total`

## Validacion publica

El archivo `tests/public/expected.csv` define la salida esperada para revisar que tu consulta lee una operacion puntual.

## Que debe explicar `REPORT.md`

- que consultaste
- que observaste
- por que esa salida es operativa
- una frase breve sobre el estado puntual frente al analisis global

## Flujo recomendado

1. Revisa `../../demo/walkthrough.md`.
2. Revisa `tests/public/input.sql`.
3. Escribe tu solucion en `submission.sql`.
4. Ejecuta `../../scripts/run-activity.sh class-activity-01`.
5. Revisa `actual/output.csv`.
6. Resume tu resultado en `REPORT.md`.

## Criterio de aceptacion

- la salida debe ser pequena y verificable
- la consulta debe devolver el estado puntual de una orden
- el resultado debe coincidir con el expected publico
