# Class Activity 02 - Lectura analitica por categoria

## Titulo

Lectura analitica por categoria

## Objetivo

Entender una consulta analitica: agrupacion, suma y comparacion entre grupos.

Aqui vas a cambiar de una pregunta puntual a una vista de negocio. En vez de mirar una sola orden, vas a resumir el ingreso por categoria para ver patrones entre grupos.

## Pregunta guia

¿Cuanto ingreso genero cada categoria de producto en ordenes no canceladas?

## Escenario

Usa el mismo mini-sistema de ventas y pedidos de la demo y resume la informacion por categoria de producto.

Si estas en Windows, usa el devcontainer de VS Code y corre la actividad desde la terminal integrada del contenedor. Asi el resultado sera igual al de la validacion.
Si limpiaste la pantalla y quieres volver a ver host, puerto o usuario, corre `connection-info`.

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

Cada fila representa una categoria distinta y el numero que importa aqui es el ingreso total generado por esa categoria.

## Forma esperada de la salida

- `category`
- `orders_count`
- `gross_revenue`

## Validacion publica

El archivo `tests/public/expected.csv` define la salida esperada para revisar que tu consulta ya es analitica.

La validacion publica te confirma que agrupaste bien, excluiste las ordenes canceladas y ordenaste la salida como se pide.

## Que debe explicar `REPORT.md`

- que cambiaste respecto a la actividad 01
- que tradeoff observaste
- por que la salida ya no es operativa

La idea es que expliques la diferencia entre una consulta de detalle y una consulta de comparacion entre grupos.

## Flujo recomendado

1. Confirma que la actividad 01 ya quedó resuelta.
2. Revisa `tests/public/input.sql`.
3. Escribe tu solucion en `submission.sql`.
4. Ejecuta `check class-activity-02`.
5. Revisa `actual/output.csv`.
6. Resume el tradeoff en `REPORT.md`.

Si trabajas en Windows, mantente dentro del devcontainer para que el stack sea exactamente el mismo al correr la validacion.

Si necesitas correrlo fuera del devcontainer, el equivalente es `../../scripts/run-activity.sh class-activity-02` o `..\..\scripts\run-activity.ps1 class-activity-02`.

## Criterio de aceptacion

- la comparacion debe ser clara
- la salida debe estar agregada
- el resultado debe coincidir con el expected publico
