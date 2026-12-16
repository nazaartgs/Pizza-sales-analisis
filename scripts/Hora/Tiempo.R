readRDS("Data/ventas_pizza_limpia.rds")
ventas_pizza <- readRDS("Data/ventas_pizza_limpia.rds")


#Cálculo de hora pico en donde entran más pedidos

str(ventas_pizza$hora)

pedidos_hora <- aggregate(quantity ~ hora, data = ventas_pizza, FUN = sum)
ingresos_hora <- aggregate(total_price ~ hora, data = ventas_pizza, FUN = sum)

resumen_hora <- merge(pedidos_hora, ingresos_hora, by = "hora")

resumen_hora_ordenado <- resumen_hora[order(-resumen_hora$quantity), ]
resumen_hora_ordenado

#Días de la semana con más pedidos e ingresos

ventas_pizza$dia_semana <- weekdays(ventas_pizza$order_date)

pedidos_dia <- aggregate(quantity ~ dia_semana, data = ventas_pizza, FUN = sum)
ingresos_dia <- aggregate(total_price ~ dia_semana, data = ventas_pizza, FUN = sum)

resumen_dia <- merge(pedidos_dia, ingresos_dia, by = "dia_semana")

resumen_dia_ordenado <- resumen_dia[order(-resumen_dia$quantity), ]
resumen_dia_ordenado

#Cálculo de las 10 fechas con más ventas en todo el año

pedidos_fecha <- aggregate(quantity ~ order_date, data = ventas_pizza, FUN = sum)
ingresos_fecha <- aggregate(total_price ~ order_date, data = ventas_pizza, FUN = sum)

resumen_fecha <- merge(pedidos_fecha, ingresos_fecha, by = "order_date")

resumen_fecha_ordenado <- resumen_fecha[order(-resumen_fecha$quantity), ]
head(resumen_fecha_ordenado, 10)