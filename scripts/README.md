# Scripts de validacion

Esta carpeta contiene los scripts para validar las actividades de la sesion.

## Comandos disponibles

- `run-activity.sh <activity-name>`: ejecuta una actividad individual.
- `run-all.sh`: ejecuta `class-activity-01`, `class-activity-02` y `home-activity`.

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

Passing public tests no significa que la revision completa ya este garantizada.
La revision privada puede usar expected adicional y criterio tecnico del instructor.

