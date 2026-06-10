# Reporte - Home Activity

## Resultado

El segmento de clientes que generó el mayor ingreso confirmado fue `enterprise`, acumulando un total de $1,395.00 a través de 2 órdenes confirmadas.

## Evidencia

- **Que pregunta resolviste:** Resolví la pregunta guía: ¿Qué segmentos de clientes generan mayor ingreso confirmado? Identificando el comportamiento de compras de los tres perfiles de la empresa (`enterprise`, `smb` y `consumer`).
- **Que salida observaste:** Se imprimió la salida de tres filas donde `enterprise` lidera con una ganancia de $1,395.00 (2 órdenes), muy cerca de `smb` con $1,275.00 (2 órdenes) y finalmente `consumer` con $825.00 (2 órdenes).
- **Que columna te ayudo a comparar segmentos:** La columna `confirmed_revenue` (que calcula el `SUM(p.amount)`), ya que aunque todos los segmentos empataron con exactamente 2 órdenes en la columna `confirmed_orders`, el monto de ganancia real fue el que marcó la diferencia para que se ordenaran de mayor a menor.

## Observaciones

- **Que decision podria tomar el negocio con esa salida:** El negocio debería priorizar los esfuerzos comerciales y de marketing hacia los segmentos `enterprise` y `smb`, dado que sus órdenes son mucho más altas y rentables. Podría valer la pena revisar por qué el segmento `consumer` está dejando tan poco dinero por pedido y evaluar un ajuste de precios o de estrategia.
- **Que tradeoff observaste:** Se ganó **visión estratégica sobre el valor del cliente** para saber dónde invertir el presupuesto del negocio, pero a cambio de asumir un **mayor costo de cómputo**, ya que el motor SQL tuvo que escanear, unir tres tablas JOIN y agrupar todo el histórico en lugar de traer un dato operativo rápido.
- **Que validarias antes de confiar en el resultado:** Validaría que no existan órdenes canceladas o devoluciones posteriores en la tabla `orders` cuyos pagos se hayan quedado registrados como `'confirmed'`. También confirmaría que los datos correspondan a un rango de tiempo específico (como el mes o año en curso), ya que traer datos de años anteriores no sería lo mejor debido a que las tendencias y los gustos de los consumidores suelen cambiar constantemente.

## Uso de IA

- **Herramientas utilizadas:** Se utilizó asistencia de Inteligencia Artificial (IA).
- **En qué ayudó:** Se usó para la revisión sintáctica de las consultas SQL, la estructuración y corrección ortográfica del reporte en formato Markdown, y para validar la lógica del flujo de trabajo con Git. La interpretación de los datos del negocio y las conclusiones estratégicas no fueron creadas con IA.