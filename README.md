# Clase 01 - Introduccion al curso + OLTP vs OLAP

Repositorio student-facing de la primera sesion de **Sistemas Avanzados de Bases de Datos**.

## Objetivo

Trabajar una sola historia de datos de ventas y pedidos para distinguir dos tipos de lectura:

- operacion puntual
- analisis agregado

La sesion se apoya en:

- `slides/01-course-intro-oltp-olap.pdf`
- `demo/`
- `activities/`
- `scripts/`
- `diagrams/`

## Que incluye este repo

- `slides/01-course-intro-oltp-olap.pdf`: PDF visible para alumnos.
- `demo/`: esquema, carga y walkthrough del dataset de la sesion.
- `activities/class-activity-01/`: lectura operativa puntual.
- `activities/class-activity-02/`: lectura analitica por categoria.
- `activities/home-activity/`: extension autonoma por segmento.
- `scripts/`: validacion publica y soporte para expected privado futuro.
- `diagrams/`: diagramas publicables de apoyo.
- `docs/evaluation-check.md`: criterio de evaluabilidad de resultados, procedimiento y pregunta oral.

## Flujo de trabajo recomendado

1. Si estas fuera del devcontainer, levanta el entorno con `./scripts/session.sh up` o `.\scripts\session.ps1 up`.
2. Si ya estas dentro del devcontainer, no necesitas `up`: el stack ya deberia estar arriba.
3. Revisa los datos de conexion con `connection-info` si acabas de abrir terminal o si limpiaste la pantalla.
4. Sigue `demo/walkthrough.md`.
5. Resuelve `activities/class-activity-01/submission.sql`.
6. Resuelve `activities/class-activity-02/submission.sql`.
7. Resuelve `activities/home-activity/submission.sql`.
8. Revisa tu evidencia en `REPORT.md`.
9. Valida con `check class-activity-01`, `check class-activity-02`, `check home-activity` o `check all`.

## Si estas en Windows

La forma mas sencilla es trabajar desde VS Code con el devcontainer abierto.

### Requisitos

- Docker Desktop instalado y activo
- VS Code instalado
- Extensión `Dev Containers`

### Flujo recomendado

1. Abre este repositorio en VS Code.
2. Ejecuta `Dev Containers: Reopen in Container`.
3. Espera a que termine de levantar `postgres` y `workspace`.
4. Abre una terminal integrada dentro del contenedor.
5. Usa las extensiones instaladas automaticamente del devcontainer:
   - PostgreSQL
   - Rainbow CSV
   - PowerShell
   - Markdown All in One
   - Docker
6. Ejecuta los comandos del repo desde ahi.
7. Si la extension de PostgreSQL falla, abre `http://localhost:8080` en tu navegador y usa Adminer como cliente web.

### Importante

- No corras las actividades desde una terminal de Windows fuera del contenedor.
- Dentro del devcontainer, todo el stack ya esta listo para usar.
- Si ves el prompt dentro del contenedor, ya estas en el lugar correcto.
- Cada terminal nueva debe mostrar automaticamente los datos de conexion.
- Si limpiaste la pantalla, puedes volver a verlos con `connection-info`.
- Si la extension JDBC o PostgreSQL no conecta, usa el cliente web en `http://localhost:8080`.

## Comandos utiles dentro del devcontainer

```bash
connection-info
check class-activity-01
check class-activity-02
check home-activity
check all
```

## Comandos utiles fuera del devcontainer

```bash
./scripts/session.sh up
./scripts/session.sh reset
./scripts/session.sh seed
./scripts/session.sh psql
./scripts/session.sh test
./scripts/run-activity.sh class-activity-01
./scripts/run-activity.sh class-activity-02
./scripts/run-activity.sh home-activity
./scripts/run-all.sh
```

PowerShell en Windows:

```powershell
.\scripts\session.ps1 up
.\scripts\session.ps1 reset
.\scripts\session.ps1 seed
.\scripts\session.ps1 psql
.\scripts\session.ps1 test
.\scripts\run-activity.ps1 class-activity-01
.\scripts\run-activity.ps1 class-activity-02
.\scripts\run-activity.ps1 home-activity
.\scripts\run-all.ps1
```

## Acceso al entorno

La configuracion usa PostgreSQL con:

- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

Dentro del devcontainer o desde otra terminal del stack:

- host: `postgres`
- port: `5432`

Desde Windows o cualquier cliente fuera del contenedor:

- host: `localhost`
- port: `5432`

Con `./scripts/session.sh psql` o `.\scripts\session.ps1 psql` abres la base lista para la sesion desde fuera del devcontainer.

## Cliente web opcional

Tambien tienes un cliente web en:

- `http://localhost:8080`

Si abres Adminer, usa estos datos:

- sistema: `PostgreSQL`
- servidor: `postgres`
- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

En el flujo normal de clase, la opcion mas simple es abrir `http://localhost:8080` desde tu navegador y usar:

- sistema: `PostgreSQL`
- servidor: `postgres`
- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

## Desde Windows

La forma mas sencilla es usar VS Code con Docker Desktop y correr los scripts desde PowerShell.

### Flujo recomendado

1. Abre el repositorio en VS Code.
2. Usa `Dev Containers: Reopen in Container`.
3. Trabaja y valida desde la terminal integrada del contenedor con `connection-info` y `check`.
4. Usa PowerShell en Windows solo si vas a levantar o reiniciar el stack desde fuera del contenedor.

### Atajo mental

- Bash: `./scripts/session.sh up`
- PowerShell: `.\scripts\session.ps1 up`

### Si estas en el devcontainer

El flujo normal ya no requiere `up`.
Lo comun es:

- `connection-info`
- `check class-activity-01`
- `check class-activity-02`
- `check home-activity`
- `check all`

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
