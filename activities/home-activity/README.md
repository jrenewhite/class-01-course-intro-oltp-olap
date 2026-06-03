# Home Activity - Ingreso confirmado por segmento

## Titulo

Ingreso confirmado por segmento

## Objetivo

Extender el patron analitico de clase a una pregunta nueva.

## Pregunta guia

¿Que segmentos de clientes generan mayor ingreso confirmado?

## Escenario

Trabaja sobre el mismo mini-sistema de ventas y pedidos.
Resume la informacion por segmento de cliente y deja claro el criterio que elegiste.

## Archivos de trabajo

- `submission.sql`
- `REPORT.md`
- `tests/public/expected_schema.md`
- `actual/output.csv`

## Que debe producir

- un CSV basico y revisable
- una extension mas abierta que las actividades de clase
- una reflexion corta en `REPORT.md`

## Forma esperada de la salida

Se espera una tabla con columnas:

- `customer_segment`
- `confirmed_orders`
- `confirmed_revenue`

## Validacion publica

La validacion publica comprueba que tu salida corre, tiene formato CSV basico y respeta el esquema esperado.

## Validacion privada conceptual

El instructor puede comparar tu salida con expected privado en una revision posterior.
No se publica ese expected privado en el repo student-facing.

## Que debe explicar `REPORT.md`

- que pregunta resolviste
- por que es analitica
- que decision podria tomar el negocio con esa salida
- que tradeoff observaste
- que validarias antes de confiar en el resultado

## Como prepara la practica evaluada de la semana 2

- te acostumbra a entregar `submission.sql`
- te acostumbra a producir `actual/output.csv`
- te acostumbra a escribir una reflexion tecnica corta
- deja listo el estilo de trabajo de la practica evaluada

## Flujo recomendado

1. Escribe tu solucion en `submission.sql`.
2. Ejecuta `../../scripts/run-activity.sh home-activity`.
3. Revisa `actual/output.csv`.
4. Documenta tu razonamiento en `REPORT.md`.

## Criterio de aceptacion

- la extension debe ser posible sobre el mismo stack
- la evidencia debe ser revisable
- debe existir una conclusion corta del alumno
