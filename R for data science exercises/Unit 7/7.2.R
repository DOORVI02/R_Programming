
library(ggplot2)

ggplot(person_data, aes(x = weight, y = height, color = sex)) +
  geom_point(size = 3) +
  scale_color_manual(values = c("female" = "pink", "male" = "lightblue")) +
  labs(
    title = "Weight vs Height by Sex",
    x = "Weight (kg)",
    y = "Height (cm)",
    color = "Sex"
  ) +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))
