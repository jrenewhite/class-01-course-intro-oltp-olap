# Home Activity - Ingreso confirmado por segmento

## Titulo

Ingreso confirmado por segmento

## Objetivo

Extender el patron analitico de clase a una pregunta nueva.

Esta es tu primera extension autonoma: ya no solo repites la demostracion, sino que planteas una salida util para un segmento de clientes.

## Pregunta guia

¿Que segmentos de clientes generan mayor ingreso confirmado?

## Escenario

Trabaja sobre el mismo mini-sistema de ventas y pedidos.
Resume la informacion por segmento de cliente y deja claro el criterio que elegiste.

Si estas en Windows, abre el repo en VS Code, entra al devcontainer y trabaja desde la terminal integrada. Ese es el flujo mas simple y menos propenso a errores.
Si limpiaste la pantalla y quieres volver a ver host, puerto o usuario, corre `connection-info`.

## Archivos de trabajo

- `submission.sql`
- `REPORT.md`
- `tests/public/expected_schema.md`
- `actual/output.csv`

## Que debe producir

- un CSV basico y revisable
- una extension mas abierta que las actividades de clase
- una reflexion corta en `REPORT.md`

La salida debe poder leerse como una recomendacion o una pista de negocio, no como una captura literal de la demo.

## Forma esperada de la salida

Se espera una tabla con columnas:

- `customer_segment`
- `confirmed_orders`
- `confirmed_revenue`

## Validacion publica

La validacion publica comprueba que tu salida corre, tiene formato CSV basico y respeta el esquema esperado.

Esto significa que la forma de la tabla esta bien y que el script pudo ejecutarse dentro del stack de la sesion.

## Validacion privada conceptual

El instructor puede comparar tu salida con expected privado en una revision posterior.
No se publica ese expected privado en el repo student-facing.

Por eso el criterio importante aqui no es solo "me dio CSV", sino "la pregunta y el criterio tienen sentido".

## Que debe explicar `REPORT.md`

- que pregunta resolviste
- por que es analitica
- que decision podria tomar el negocio con esa salida
- que tradeoff observaste
- que validarias antes de confiar en el resultado

Piensa en ese reporte como un mini devblog tecnico: explicacion breve, observacion concreta y una conclusion que tenga sentido.

## Como prepara la practica evaluada de la semana 2

- te acostumbra a entregar `submission.sql`
- te acostumbra a producir `actual/output.csv`
- te acostumbra a escribir una reflexion tecnica corta
- deja listo el estilo de trabajo de la practica evaluada

La meta es que cuando llegue la practica evaluada, ya no te resulte raro el formato de trabajo.

## Flujo recomendado

1. Escribe tu solucion en `submission.sql`.
2. Ejecuta `check home-activity`.
3. Revisa `actual/output.csv`.
4. Documenta tu razonamiento en `REPORT.md`.

Si trabajas en Windows, haz todo esto dentro del devcontainer para evitar diferencias entre tu maquina y la validacion.

Si necesitas correrlo fuera del devcontainer, el equivalente es `../../scripts/run-activity.sh home-activity` o `..\..\scripts\run-activity.ps1 home-activity`.

## Criterio de aceptacion

- la extension debe ser posible sobre el mismo stack
- la evidencia debe ser revisable
- debe existir una conclusion corta del alumno
