# Class Activity 02 - Detalle vs agregacion

## Objetivo

Transformar la misma base en una pregunta analitica y descubrir un tradeoff breve.

## Pregunta guia

Que cambia cuando dejo de mirar una orden y empiezo a mirar el comportamiento de varias?

## Escenario

Usa el mismo mini-sistema de ventas y pedidos de la demo y resume la informacion por categoria de producto.

## Archivos de trabajo

- `submission.sql`
- `REPORT.md`
- `tests/public/input.sql`
- `tests/public/expected.csv`
- `actual/output.csv`

## Que debe producir

- varias filas
- resumen por categoria
- lectura de negocio, no de operacion puntual

## Forma esperada de la salida

- `product_category`
- `orders_count`
- `gross_revenue`

## Validacion publica

El archivo `tests/public/expected.csv` define la salida esperada para revisar que tu consulta ya es analitica.

## Que debe explicar `REPORT.md`

- que cambiaste respecto a la actividad 01
- que tradeoff observaste
- por que la salida ya no es operativa

## Flujo recomendado

1. Confirma que la actividad 01 ya quedó resuelta.
2. Escribe tu solucion en `submission.sql`.
3. Ejecuta `../../scripts/run-activity.sh class-activity-02`.
4. Revisa `actual/output.csv`.
5. Resume el tradeoff en `REPORT.md`.

## Criterio de aceptacion

- la comparacion debe ser clara
- la salida debe estar agregada
- el resultado debe coincidir con el expected publico

