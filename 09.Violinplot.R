#Violin Plot
ggplot(data,
       aes(x = Station,
           y = `Total MPs`,
           fill = Station)) +
  geom_violin(trim = FALSE) +
  geom_boxplot(width = 0.15,
               fill = "white") +
  labs(
    title = "Distribution of Total MPs by Station",
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()