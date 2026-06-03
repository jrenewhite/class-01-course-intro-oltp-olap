# Evaluation Check - Class 01

Este archivo explica como se evalua la parte de resultados de las actividades de la clase 01.

## Que se puede validar automaticamente

- que `submission.sql` corre dentro del Docker de la sesion
- que la salida se genera como CSV
- que el formato coincide con el esperado publico
- que `tests/public/expected.csv` coincide cuando existe

## Que requiere revision del `REPORT.md`

- si el alumno explica bien que consulto
- si identifica el cambio entre lectura operativa y lectura analitica
- si describe un tradeoff con sus propias palabras
- si la conclusion breve corresponde a la salida obtenida

## Que requiere pregunta oral o revision del instructor

- si el alumno distingue operacion puntual de analisis agregado
- si entiende por que la salida es util para el negocio
- si puede explicar con claridad su criterio tecnico
- si el caso necesita una validacion privada adicional

## Conexion con la calificacion

- `4 pts`: resultados
- `2 pts`: procedimiento
- `2 pts`: pregunta o seguimiento oral

## Evidencia que debe revisar el instructor

- `submission.sql`
- `actual/output.csv`
- `REPORT.md`
- si aplica, la respuesta oral breve del alumno

## Regla importante

Si el script no corre dentro del Docker de la sesion, la parte de resultados se considera `0/4`.
