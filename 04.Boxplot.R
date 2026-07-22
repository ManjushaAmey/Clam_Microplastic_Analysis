#Boxplot Total MPs
library(ggplot2)

ggplot2(data,
       aes(x = Station,
           y = Total MPs,
           fill = Station)) +
  geom_boxplot(width = 0.6) +
  geom_jitter(width = 0.15, size = 2, alpha = 0.8) +
  labs(
    title = "Total Microplastic Abundance by Station",
    x = "Sampling Station",
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()
#Boxplot for Fibres
ggplot(data,
       aes(x = Station,
           y = Fibres,
           fill = Station)) +
  geom_boxplot() +
  geom_jitter(width = 0.15, size = 2) +
  labs(
    title = "Fibres by Station",
    y = "Fibres (particles individual⁻¹)"
  ) +
  theme_classic()
#Box plot for Other MPs
ggplot(data,
       aes(x = Station,
           y = `Other MPs`,
           fill = Station)) +
  geom_boxplot() +
  geom_jitter(width = 0.15, size = 2) +
  labs(
    title = "Other Microplastics by Station",
    y = "Other MPs (particles individual⁻¹)"
  ) +
  theme_classic()
