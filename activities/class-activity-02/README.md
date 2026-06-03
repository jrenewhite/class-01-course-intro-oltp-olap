# Class Activity 02 - Lectura analitica por categoria

## Titulo

Lectura analitica por categoria

## Objetivo

Entender una consulta analitica: agrupacion, suma y comparacion entre grupos.

## Pregunta guia

¿Cuanto ingreso genero cada categoria de producto en ordenes no canceladas?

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

- `category`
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
2. Revisa `tests/public/input.sql`.
3. Escribe tu solucion en `submission.sql`.
4. Ejecuta `../../scripts/run-activity.sh class-activity-02`.
5. Revisa `actual/output.csv`.
6. Resume el tradeoff en `REPORT.md`.

## Criterio de aceptacion

- la comparacion debe ser clara
- la salida debe estar agregada
- el resultado debe coincidir con el expected publico
