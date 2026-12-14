ventas_pizza <- read.csv("Data/pizza_sales.csv")
str(ventas_pizza)
ventas_pizza$order_date <- as.Date(ventas_pizza$order_date, format = "%d/%m/%Y")
str(ventas_pizza)
str(ventas_pizza$order_date)
sum(is.na(ventas_pizza$order_date))
ventas_pizza <- read.csv("Data/pizza_sales.csv")
str(ventas_pizza$order_date)
ventas_pizza$order_date <- as.Date(ventas_pizza$order_date, format = "%m/%d/%Y")
sum(is.na(ventas_pizza$order_date))
ventas_pizza <- read.csv("Data/pizza_sales.csv")
head(unique(ventas_pizza$order_date), 20)
fechas_limpias <- as.Date(ventas_pizza$order_date, format = "%m/%d/%Y")
faltantes <- is.na(fechas_limpias)
fechas_limpias[faltantes] <- as.Date(ventas_pizza$order_date[faltantes], format = "%d-%m-%Y")

ventas_pizza$order_date <- fechas_limpias
sum(is.na(ventas_pizza$order_date))
head(unique(ventas_pizza$order_time), 15)
sum(is.na(ventas_pizza$order_time))
ventas_pizza$fecha_hora <- as.POSIXct(
  paste(ventas_pizza$order_date, ventas_pizza$order_time),
  format = "%Y-%m-%d %H:%M:%S"
)
ventas_pizza$hora <- as.numeric(sub(":.*", "", ventas_pizza$order_time))

sum(is.na(ventas_pizza$fecha_hora))
sum(is.na(ventas_pizza$hora))


unique(ventas_pizza$pizza_size)
unique(ventas_pizza$pizza_category)
sum(is.na(ventas_pizza$pizza_size))
sum(is.na(ventas_pizza$pizza_category))

ventas_pizza$pizza_size <- factor(
  ventas_pizza$pizza_size,
  levels = c("S", "M", "L", "XL", "XXL")
)
ventas_pizza$pizza_category <- factor(ventas_pizza$pizza_category)

str(ventas_pizza)
colSums(is.na(ventas_pizza))

saveRDS(ventas_pizza, "Data/ventas_pizza_limpia.rds")

ventas_pizza <- readRDS("Data/ventas_pizza_limpia.rds")
str(ventas_pizza)


