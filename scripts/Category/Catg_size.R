readRDS("Data/ventas_pizza_limpia.rds")
ventas_pizza <- readRDS("Data/ventas_pizza_limpia.rds")

names(ventas_pizza)

pedidos_categoria <- aggregate(quantity ~ pizza_category, data = ventas_pizza, FUN = sum)
ingresos_categoria <- aggregate(total_price ~ pizza_category, data = ventas_pizza, FUN = sum)

resumen_categoria <- merge(pedidos_categoria, ingresos_categoria, by = "pizza_category")
resumen_categoria

pedidos_tamano <- aggregate(quantity ~ pizza_size, data = ventas_pizza, FUN = sum)
ingresos_tamano <- aggregate(total_price ~ pizza_size, data = ventas_pizza, FUN = sum)

resumen_tamano <- merge(pedidos_tamano, ingresos_tamano, by = "pizza_size")
resumen_tamano