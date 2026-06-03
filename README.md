# Clase 01 - Introduccion al curso + OLTP vs OLAP

Repositorio student-facing de la primera sesion de **Sistemas Avanzados de Bases de Datos**.

## Objetivo

Trabajar una sola historia de datos de ventas y pedidos para distinguir dos tipos de lectura:

- operacion puntual
- analisis agregado

La sesion se apoya en:

- `slides/session.pdf`
- `demo/`
- `activities/`
- `scripts/`
- `diagrams/`

## Que incluye este repo

- `slides/session.pdf`: PDF visible para alumnos.
- `demo/`: esquema, carga y walkthrough del dataset de la sesion.
- `activities/class-activity-01/`: lectura operativa puntual.
- `activities/class-activity-02/`: lectura analitica por categoria.
- `activities/home-activity/`: extension autonoma por segmento.
- `scripts/`: validacion publica y soporte para expected privado futuro.
- `diagrams/`: diagramas publicables de apoyo.
- `docs/evaluation-check.md`: criterio de evaluabilidad de resultados, procedimiento y pregunta oral.

## Flujo de trabajo recomendado

1. Levanta el entorno con `make up`.
2. Recarga el dataset con `make reset` o `make seed`.
3. Sigue `demo/walkthrough.md`.
4. Resuelve `activities/class-activity-01/submission.sql`.
5. Resuelve `activities/class-activity-02/submission.sql`.
6. Resuelve `activities/home-activity/submission.sql`.
7. Revisa tu evidencia en `REPORT.md`.
8. Valida con `make test` o `./scripts/run-all.sh`.

## Comandos utiles

```bash
make up
make reset
make seed
make psql
make test
./scripts/run-activity.sh class-activity-01
./scripts/run-activity.sh class-activity-02
./scripts/run-activity.sh home-activity
./scripts/run-all.sh
```

## Acceso al entorno

La configuracion usa PostgreSQL con:

- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

Con `make psql` entras al contenedor y abres la base lista para la sesion.

## Como correr `make`

Los comandos `make` se ejecutan desde la raiz del repo, por ejemplo:

```bash
cd /workspace/session
make up
```

Si ya abriste el devcontainer en VS Code, normalmente ya estas en la raiz del repo y puedes correrlos directo en la terminal integrada.

### Comandos principales

- `make up`: levanta los contenedores del entorno
- `make reset`: reinicia el entorno y recarga la base desde cero
- `make seed`: vuelve a cargar la semilla del dataset
- `make psql`: abre una sesion interactiva en PostgreSQL
- `make test`: corre la validacion completa de las actividades

### Flujo tipico

```bash
make up
make seed
make psql
```

Si ya estabas trabajando y quieres limpiar el entorno antes de volver a probar:

```bash
make reset
make seed
```

## Desde el devcontainer

Este repo incluye configuracion para abrirse como devcontainer desde VS Code.

### Paso recomendado

1. Abre el repositorio en VS Code.
2. Usa `Dev Containers: Reopen in Container`.
3. Espera a que el servicio `workspace` levante junto con `postgres`.
4. Ya dentro del contenedor, corre los comandos habituales:

```bash
make reset
make seed
make psql
```

### Como saber que estas dentro

- El prompt corre dentro del entorno del curso.
- `make psql` te conecta a la base `advanced_databases`.
- `./scripts/run-activity.sh <activity-name>` valida desde el mismo stack.

### Si prefieres terminal

Una vez abierto el devcontainer, todo el flujo del repo funciona desde ahi mismo.
No necesitas abrir otra terminal externa para trabajar las actividades.

## Que editar

- `activities/*/submission.sql`
- `activities/*/REPORT.md`

## Entregables esperados

- `submission.sql`
- `REPORT.md`
- `actual/output.csv`

Las actividades de clase incluyen `tests/public/expected.csv` para validar la salida publica.
La actividad de casa tiene validacion publica de esquema/formato y puede recibir expected privado en revision del instructor.

## Como leer las pruebas publicas

Pasar las pruebas publicas significa que:

- el script se puede ejecutar dentro del Docker de la sesion,
- la consulta produce salida CSV valida,
- la forma de la salida coincide con el contrato esperado,
- y, cuando existe `expected.csv`, el resultado coincide con ese archivo.

Pasar las pruebas publicas no garantiza que la revision completa ya este resuelta.
La revision del instructor puede usar expected privado, revisar el `REPORT.md` y hacer una pregunta oral breve.

## Regla de evaluacion

Si el script no corre dentro del Docker, la parte de resultados se considera `0/4`.

## IA responsable

La IA esta permitida como apoyo.
El criterio, la validacion y la explicacion tecnica siguen siendo responsabilidad del estudiante.
