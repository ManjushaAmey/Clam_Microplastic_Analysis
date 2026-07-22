#Bar plot(Mean+_SD)
library(dplyr)
summary_data <- data %>%
  group_by(Station) %>%
  summarise(
    Mean = mean(`Total MPs`, na.rm = TRUE),
    SD = sd(`Total MPs`, na.rm = TRUE)
  )
summary_data
library(ggplot2)

ggplot(summary_data,
       aes(x = Station,
           y = Mean,
           fill = Station)) +
  geom_col(width = 0.6) +
  geom_errorbar(
    aes(ymin = Mean - SD,
        ymax = Mean + SD),
    width = 0.2
  ) +
  labs(
    title = "Mean Total Microplastics by Station",
    x = "Station",
    y = "Mean Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()
ggplot(summary_data,
       aes(x = Station,
           y = Mean,
           fill = Station)) +
  
  geom_col(width = 0.6) +
  
  geom_errorbar(
    aes(ymin = Mean - SD,
        ymax = Mean + SD),
    width = 0.2,
    linewidth = 0.8
  ) +
  
  labs(
    title = "Mean (± SD) Total Microplastic Abundance by Station",
    x = "Sampling Station",
    y = "Mean Total MPs (particles individual⁻¹)"
  ) +
  
  scale_x_discrete(labels = c(
    "Chenganda\n(n = 10)",
    "Kuttanad\n(n = 10)"
  )) + theme_classic(base_size = 10) +