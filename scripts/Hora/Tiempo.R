ruta_rds <- if (file.exists("Data/ventas_pizza_limpia.rds")) {
  "Data/ventas_pizza_limpia.rds"
} else {
  "../Data/ventas_pizza_limpia.rds"
}

ventas_pizza <- readRDS(ruta_rds)

library(ggplot2)

ruta_rds <- if (file.exists("Data/ventas_pizza_limpia.rds")) {
  "Data/ventas_pizza_limpia.rds"
} else {
  "../Data/ventas_pizza_limpia.rds"
}

ventas_pizza <- readRDS(ruta_rds)

# 1. Horas del día
pedidos_hora <- aggregate(quantity ~ hora, data = ventas_pizza, FUN = sum)
ingresos_hora <- aggregate(total_price ~ hora, data = ventas_pizza, FUN = sum)
resumen_hora <- merge(pedidos_hora, ingresos_hora, by = "hora")
resumen_hora_cron <- resumen_hora[order(as.numeric(as.character(resumen_hora$hora))), ]
resumen_hora_cron$hora_etiqueta <- factor(
  resumen_hora_cron$hora,
  levels = resumen_hora_cron$hora
)

grafico_horas <- ggplot(
  data = resumen_hora_cron,
  mapping = aes(x = hora_etiqueta, y = total_price)
) +
  geom_col(fill = "#2c3e50") +
  labs(
    title = "Ingresos totales por hora del día",
    x = "Hora",
    y = "Ingresos totales"
  ) +
  theme_minimal()

# 2. Días de la semana
ventas_pizza$dia_semana <- weekdays(ventas_pizza$order_date)
pedidos_dia <- aggregate(quantity ~ dia_semana, data = ventas_pizza, FUN = sum)
ingresos_dia <- aggregate(total_price ~ dia_semana, data = ventas_pizza, FUN = sum)
resumen_dia <- merge(pedidos_dia, ingresos_dia, by = "dia_semana")
resumen_dia_ordenado <- resumen_dia[order(-resumen_dia$total_price), ]
resumen_dia_ordenado$dia_etiqueta <- factor(
  resumen_dia_ordenado$dia_semana,
  levels = resumen_dia_ordenado$dia_semana
)

grafico_dias <- ggplot(
  data = resumen_dia_ordenado,
  mapping = aes(x = dia_etiqueta, y = total_price)
) +
  geom_col(fill = "#2c3e50") +
  labs(
    title = "Ingresos totales por día de la semana",
    x = "Día de la semana",
    y = "Ingresos totales"
  ) +
  theme_minimal()

# 3. Top 10 fechas con mayores ingresos
pedidos_fecha <- aggregate(quantity ~ order_date, data = ventas_pizza, FUN = sum)
ingresos_fecha <- aggregate(total_price ~ order_date, data = ventas_pizza, FUN = sum)
resumen_fecha <- merge(pedidos_fecha, ingresos_fecha, by = "order_date")
top10_fechas <- head(resumen_fecha[order(-resumen_fecha$total_price), ], 10)
top10_fechas$fecha_etiqueta <- factor(
  as.character(top10_fechas$order_date),
  levels = rev(as.character(top10_fechas$order_date))
)

grafico_fechas <- ggplot(
  data = top10_fechas,
  mapping = aes(x = fecha_etiqueta, y = total_price)
) +
  geom_col(fill = "#2c3e50") +
  coord_flip() +
  labs(
    title = "Top 10 fechas con mayores ingresos",
    x = "Fecha",
    y = "Ingresos totales"
  ) +
  theme_minimal()