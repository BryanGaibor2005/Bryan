library(ggplot2)

# Datos
joyeria_data <- data.frame(
  tipo = factor(c("Aretes", "Cadenas", "Anillos", "Pulseras", "Dijes"),
                levels = c("Aretes", "Cadenas", "Anillos", "Pulseras", "Dijes")),
  ventas = c(350, 480, 520, 300, 250)
)

# ---------------------------
# GRAFICO DE BARRAS
# ---------------------------
ggplot(joyeria_data, aes(x = tipo, y = ventas)) +
  geom_bar(stat = "identity", fill = "#3399FF") +
  geom_text(aes(label = ventas), vjust = -0.5, size = 4) +
  labs(
    title = "Ventas Totales por Tipo de Joyería",
    x = "Tipo de Joyería",
    y = "Ventas Totales"
  ) +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))


