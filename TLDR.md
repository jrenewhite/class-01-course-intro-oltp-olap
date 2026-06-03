# TL;DR

1. Levanta o recarga el entorno:

```bash
make up
make reset
```

2. Carga la semilla de la sesion:

```bash
make seed
```

3. Entra a PostgreSQL si quieres explorar:

```bash
make psql
```

4. Lee la guia de la demo:

- `demo/walkthrough.md`

5. Completa las actividades:

- `activities/class-activity-01/README.md`
- `activities/class-activity-02/README.md`
- `activities/home-activity/README.md`

6. Valida una actividad:

```bash
./scripts/run-activity.sh class-activity-01
./scripts/run-activity.sh class-activity-02
./scripts/run-activity.sh home-activity
```

7. Valida todo:

```bash
make test
./scripts/run-all.sh
```

## Que editar

- `activities/*/submission.sql`
- `activities/*/REPORT.md`

## Que entregar

- salida CSV generada en `activities/*/actual/output.csv`
- reporte breve en `REPORT.md`

## Recordatorio

- Las pruebas publicas no garantizan la evaluacion completa.
- No uses otro stack para cada actividad.
- No publiques notas privadas del instructor ni expected privado.
- Si el script no corre dentro del Docker, la parte de resultados vale `0/4`.
