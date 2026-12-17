suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(knitr)
})

ruta_datos <- if (file.exists("Data/ventas_pizza_limpia.csv")) {
  "Data/ventas_pizza_limpia.csv"
} else {
  "../Data/ventas_pizza_limpia.csv"
}

datos <- read.csv(ruta_datos)

resumen_tam <- datos |>
  dplyr::group_by(pizza_size) |>
  dplyr::summarise(
    total_unidades = sum(quantity, na.rm = TRUE),
    ingresos_totales = sum(total_price, na.rm = TRUE),
    ordenes_unicas = dplyr::n_distinct(order_id),
    .groups = "drop"
  ) |>
  dplyr::mutate(
    porcentaje_ingresos = round(ingresos_totales / sum(ingresos_totales) * 100, 2)
  ) |>
  dplyr::arrange(dplyr::desc(ingresos_totales))

print(
  knitr::kable(
    resumen_tam,
    col.names = c("Tamaño", "Unidades vendidas", "Ingresos totales", "Órdenes únicas", "% Ingresos"),
    digits = 2,
    caption = "Resumen de ventas por tamaño de pizza"
  )
)

print(
  ggplot2::ggplot(
    resumen_tam,
    ggplot2::aes(x = stats::reorder(pizza_size, ingresos_totales), y = ingresos_totales)
  ) +
    ggplot2::geom_col(fill = "#2c3e50") +
    ggplot2::coord_flip() +
    ggplot2::labs(
      title = "Ingresos totales por tamaño de pizza",
      x = "Tamaño",
      y = "Ingresos totales"
    ) +
    ggplot2::theme_minimal()
)