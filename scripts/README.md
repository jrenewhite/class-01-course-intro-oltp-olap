# Scripts de validacion

Esta carpeta contiene los scripts para levantar el entorno y validar las actividades de la sesion.

## Comandos disponibles

- `session.sh <up|down|reset|seed|psql|test|run|run-all>`: atajo Bash para operar el entorno.
- `session.ps1 <up|down|reset|seed|psql|test|run|run-all>`: atajo PowerShell para operar el entorno.
- `run-activity.sh <activity-name>`: ejecuta una actividad individual desde Bash.
- `run-activity.ps1 <activity-name>`: ejecuta una actividad individual desde PowerShell.
- `run-all.sh`: ejecuta `class-activity-01`, `class-activity-02` y `home-activity` desde Bash.
- `run-all.ps1`: ejecuta las tres actividades desde PowerShell.
- `connection-info`: comando corto dentro del devcontainer para volver a mostrar host, puerto, usuario y password.
- `check <activity-name>`: comando corto dentro del devcontainer para validar una actividad.
- `check all`: comando corto dentro del devcontainer para validar toda la sesion.

## Flujo recomendado

Dentro del devcontainer:

- usa `connection-info`
- usa `check class-activity-01`
- usa `check class-activity-02`
- usa `check home-activity`
- usa `check all`

Fuera del devcontainer:

- usa `session.sh` o `session.ps1` para levantar, resetear o apagar el stack
- usa `run-activity.sh` o `run-activity.ps1` si quieres validar desde host

## Comportamiento

- valida que exista `submission.sql`
- valida que exista el directorio de la actividad
- ejecuta `tests/public/input.sql` cuando exista
- corre `submission.sql` dentro de PostgreSQL
- genera `actual/output.csv`
- compara contra `tests/public/expected.csv` cuando exista
- valida formato basico de CSV cuando no hay expected publico
- soporta `ACTIVITY_TEST_SCOPE=private` si el instructor agrega un expected privado local

## Base de datos por defecto

Si no defines `DATABASE_URL`, el flujo usa:

```txt
postgresql://developer:developer@postgres:5432/advanced_databases
```

## Nota

Pasar las pruebas publicas no significa que la revision completa ya este garantizada.
La revision privada puede usar expected adicional y criterio tecnico del instructor.
