# TL;DR

Si ya estas dentro del devcontainer, el stack ya deberia estar arriba.

1. Revisa los datos de conexion:

```bash
connection-info
```

2. Lee la guia de la demo:

- `demo/walkthrough.md`

3. Completa las actividades:

- `activities/class-activity-01/README.md`
- `activities/class-activity-02/README.md`
- `activities/home-activity/README.md`

4. Valida una actividad:

```bash
check class-activity-01
check class-activity-02
check home-activity
```

5. Valida todo:

```bash
check all
```

Si la extension de PostgreSQL falla, abre:

```txt
http://localhost:8080
```

Y entra con:

- sistema: `PostgreSQL`
- servidor: `postgres`
- usuario: `developer`
- password: `developer`
- base: `advanced_databases`

Si estas fuera del devcontainer y necesitas levantar o resetear el stack:

```bash
./scripts/session.sh up
./scripts/session.sh reset
```

PowerShell en Windows:

```powershell
.\scripts\session.ps1 up
.\scripts\session.ps1 reset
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
- En Windows, el flujo recomendado es VS Code + devcontainer + terminal integrada.
