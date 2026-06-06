# Walkthrough de la sesion

## Objetivo

Usar un solo mini-sistema de ventas y pedidos para mostrar la diferencia entre una pregunta operativa puntual y una lectura analitica agregada.

## Antes de empezar

1. Levanta el entorno con `./scripts/session.sh up` o `.\scripts\session.ps1 up`.
2. Carga la semilla con `./scripts/session.sh seed` o `.\scripts\session.ps1 seed`.
3. Abre la base con `./scripts/session.sh psql` o `.\scripts\session.ps1 psql`.
4. Confirma que `slides/01-course-intro-oltp-olap.pdf` esta disponible para el grupo.

## 1) Recorre el dataset

Primero muestra que el sistema existe y que las tablas principales estan disponibles.

```sql
\dt
SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS orders FROM orders;
SELECT COUNT(*) AS products FROM products;
```

### Lo que debe observar el alumno

- hay un solo dominio
- las tablas estan relacionadas
- el dataset es pequeno pero suficiente para comparar lectura puntual y agregacion

## 2) Demostracion operativa

Consulta una orden especifica para leer su estado actual.

```sql
SELECT
  o.order_id,
  c.full_name AS customer_name,
  o.status AS order_status,
  p.payment_status,
  s.shipment_status,
  o.order_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN payments p ON p.order_id = o.order_id
JOIN shipments s ON s.order_id = o.order_id
WHERE o.order_id = 1001;
```

### Lo que debe observar el alumno

- una sola fila
- estado puntual
- lectura de operacion, no de negocio global

## 3) Demostracion analitica

Ahora cambia la pregunta al nivel agregado.

```sql
SELECT
  pr.category AS category,
  COUNT(DISTINCT o.order_id) AS orders_count,
  SUM(oi.line_total) AS gross_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products pr ON pr.product_id = oi.product_id
WHERE o.status <> 'cancelled'
GROUP BY pr.category
ORDER BY gross_revenue DESC, pr.category;
```

### Lo que debe observar el alumno

- varias filas
- resumen por categoria
- lectura de negocio, no de orden individual

## 4) Transicion a actividades

Explica que el mismo entorno sigue vivo para las actividades guiadas y la actividad de casa.

- `class-activity-01`: lectura operativa puntual
- `class-activity-02`: resumen analitico sobre el mismo dataset
- `home-activity`: primera extension autonoma

## Verificacion minima

- la base responde
- las tablas existen
- la consulta puntual devuelve una fila
- la consulta agregada devuelve varias filas

## Notas para el instructor

- no narrar la sintaxis linea por linea
- insistir en el cambio de pregunta, no en el cambio de herramienta
- si alguien pregunta por indices o optimizacion, guardar eso para mas adelante
