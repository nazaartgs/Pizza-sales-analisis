import pandas as pd

# Cargar el dataset limpio exportado desde R
df = pd.read_csv("Data/ventas_pizza_limpia.csv")

# Ver nombres exactos de columnas y primeras filas
print("Columnas:", df.columns.tolist())
print(df.head(3))

# Análisis por categoría (ajusta los nombres de columna si en tu CSV están en otro idioma)
resumen_categoria = (
    df.groupby("pizza_category", as_index=False)
    .agg(
        total_unidades=("quantity", "sum"),
        ingresos_totales=("total_price", "sum"),
        ordenes_unicas=("order_id", "nunique"),
    )
    .sort_values(by="ingresos_totales", ascending=False)
)

resumen_categoria["porcentaje_ingresos"] = (
    resumen_categoria["ingresos_totales"]
    / resumen_categoria["ingresos_totales"].sum()
    * 100
).round(2)

print("\n--- Resumen por categoría ---")
print(resumen_categoria.to_string(index=False))