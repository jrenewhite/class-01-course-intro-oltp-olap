# Reporte - Class Activity 02

## Resultado

La consulta resume el ingreso agrupando todas las líneas de venta por su tipo de producto, sumando el dinero total generado y contando las órdenes para cada una de las cinco categorías, excluyendo las ventas canceladas.

## Evidencia

- **Que cambiaste respecto a la actividad 01:** A diferencia de la actividad 1 donde realizamos una consulta operativa (`WHERE order_id = 1001` en una sola tabla), pasamos a una consulta analítica que une tres tablas (`orders`, `order_items`, `products`) usando `JOIN` y colapsa las filas en grupos mediante `GROUP BY pr.category`.
- **Que categoria aparecio primero y por que:** Apareció primero la categoría **`services`** porque tiene el `gross_revenue` más alto ($3,000.00) y la consulta tiene la instrucción `ORDER BY gross_revenue DESC`, que ordena la cantidad de mayor a menor ingreso.
- **Que monto o conteo te ayudo a comparar grupos:** El monto `gross_revenue` (suma de los totales) y el conteo `orders_count` (total de órdenes). De esta forma es más fácil visualizar que `services` genera muchísimo más dinero ($3,000.00) que `accessories`, la cual tiene más órdenes pero genera muchísimo menos dinero ($355.00 contra $3,000.00).

## Observaciones

- **Que tradeoff observaste:** Se ganó **visión estratégica y de negocio** (ahora sabemos qué categoría es la más rentable para tomar decisiones en el futuro), pero a cambio de un **mayor costo de procesamiento** (la base de datos ahora tiene que escanear y procesar el histórico de múltiples tablas en lugar de buscar un solo registro).
- **Por que la salida ya no es operativa:** Porque ya no sirve para el día a día del negocio (no muestra datos para saber si un cliente específico ya pagó o el estado de envío para ver si su paquete ya fue enviado o sigue pendiente). Ahora es una salida analítica (OLAP) que muestra un resumen histórico enfocado en la toma de decisiones.
