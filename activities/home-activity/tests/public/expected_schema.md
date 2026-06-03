# Expected schema - Home Activity

La salida publica debe ser un CSV basico con estas columnas:

- `customer_segment`
- `confirmed_orders`
- `confirmed_revenue`

## Reglas

- Usa el mismo dataset de la sesion.
- La salida debe poder revisarse con `run-activity.sh`.
- El resultado debe ser una extension autonoma, no una copia literal de la demo.
- La comparacion privada posterior puede usar expected adicional del instructor.

## Orden esperado

- `confirmed_revenue` descendente
- desempate alfabetico por `customer_segment`
