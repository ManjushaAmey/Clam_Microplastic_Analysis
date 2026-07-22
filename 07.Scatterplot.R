#Scatter plot, Shell length V/S Total MPs
ggplot(data,
       aes(x = `Shell length (mm)`,
           y = `Total MPs`,
           colour = Station)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm") +
  labs(
    title = "Shell Length vs Total MPs",
    x = "Shell Length (mm)",
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()

#Scatter Plot, Shell height v/s Total MPs
ggplot(data,
       aes(x = `Shell height (mm)`,
           y = `Total MPs`,
           colour = Station)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm") +
  labs(
    title = "Shell Height vs Total MPs",
    x = "Shell Height (mm)",
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()

#Scatterplot wet tissue weight v/s Total MPs
ggplot(data,
       aes(x = `Tissue wet weight (g)`,
           y = `Total MPs`,
           colour = Station)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm") +
  labs(
    title = "Wet Tissue Weight vs Total MPs",
    x = "Wet Tissue Weight (g)",
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()


#Scatterplot Dry tissue weight v/s Total MPs
ggplot(data,
       aes(x = `Tissue dry weight (g)`,
           y = `Total MPs`,
           colour = Station)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm") +
  labs(
    title = "Dry Tissue Weight vs Total MPs",
    x = "Dry Tissue Weight (g)",
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()


#Combined faceted scatter plot
library(dplyr)
library(tidyr)

data_long <- data %>%
  pivot_longer(
    cols = c(
      `Shell length (mm)`,
      `Shell height (mm)`,
      `Tissue wet weight (g)`,
      `Tissue dry weight (g)`
    ),
    names_to = "Variable",
    values_to = "Value"
  )

ggplot(data_long,
       aes(x = Value,
           y = `Total MPs`,
           colour = Station)) +
  geom_point(size = 1) +
  geom_smooth(method = "lm", se = TRUE) +
  facet_wrap(~Variable, scales = "free_x") +
  labs(
    title = "Relationships Between Biological Characteristics and Total Microplastics",
    x = NULL,
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic()
library(dplyr)
library(tidyr)
library(ggplot2)

data_long <- data %>%
  pivot_longer(
    cols = c(
      `Shell length (mm)`,
      `Shell height (mm)`,
      `Tissue wet weight (g)`,
      `Tissue dry weight (g)`
    ),
    names_to = "Variable",
    values_to = "Value"
  )

ggplot(data_long,
       aes(x = Value,
           y = `Total MPs`,
           colour = Station)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = TRUE) +
  facet_wrap(~Variable, scales = "free_x") +
  labs(
    title = "Relationships Between Biological Characteristics and Total Microplastics",
    x = NULL,
    y = "Total MPs (particles individual⁻¹)"
  ) +
  theme_classic() +
  theme(
    plot.title = element_text(
      size = 10,
      face = "bold",
      hjust = 0.3
    )
  )
library(corrplot)

cor_matrix <- cor(data[, c(
  "Shell length (mm)",
  "Shell height (mm)",
  "Tissue wet weight (g)",
  "Tissue dry weight (g)",
  "Fibres",
  "Other MPs",
  "Total MPs"
)])
