#Histogram
install.packages("ggplot2")
library(ggplot2)
head(data)
ggplot(data,
       aes(x = `Total MPs`)) +
  geom_histogram(
    binwidth = 2,
    fill = "steelblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Total MPs",
    x = "Total MPs (particles individual⁻¹)",
    y = "Frequency"
  ) +
  theme_classic()