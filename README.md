# Clase 01 - Introduccion al curso + OLTP vs OLAP

Repositorio student-facing de la primera sesion de **Sistemas Avanzados de Bases de Datos**.

## Objetivo

Trabajar una sola historia de datos de ventas y pedidos para ver dos cargas distintas:

- lectura operativa puntual
- lectura analitica agregada

La sesion se apoya en:

- `slides/session.pdf`
- `demo/`
- `activities/`
- `scripts/`
- `diagrams/`

## Que incluye este repo

- `slides/session.pdf`: PDF visible para alumnos.
- `demo/`: esquema, carga y walkthrough del dataset de la sesion.
- `activities/class-activity-01/`: primera actividad guiada.
- `activities/class-activity-02/`: segunda actividad guiada.
- `activities/home-activity/`: extension autonoma para casa.
- `scripts/`: validacion publica y soporte para expected privado.
- `diagrams/`: diagramas publicables de apoyo.

## Flujo de trabajo

1. Levanta el entorno.
2. Carga o recarga la semilla del dataset.
3. Sigue `demo/walkthrough.md`.
4. Resuelve `class-activity-01`.
5. Resuelve `class-activity-02`.
6. Cierra con `home-activity`.
7. Valida con `make test` o con `./scripts/run-all.sh`.

## Comandos utiles

```bash
make up
make seed
make psql
make test
make reset
```

## Acceso al entorno

La configuracion usa PostgreSQL con:

- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

Con `make psql` entras al contenedor y abres la base lista para la sesion.

## Entregables esperados

- `submission.sql`
- `REPORT.md`
- `actual/output.csv`

Las actividades de clase incluyen `tests/public/expected.csv` para validar la salida publica.
La actividad de casa esta preparada para validacion privada posterior, pero no publica expected privado.

## Nota importante

Pasar las pruebas publicas no garantiza pasar la evaluacion completa.
Las pruebas publicas verifican ejecucion, formato y una parte de la salida.
La revision del instructor puede usar expected privado y criterio tecnico adicional.

## IA responsable

La IA esta permitida como apoyo.
El criterio, la validacion y la explicacion tecnica siguen siendo responsabilidad del estudiante.

