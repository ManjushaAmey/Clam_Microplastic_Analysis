#Correlation heatmap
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
corrplot(cor_matrix,
         method = "color",
         addCoef.col = "black")
#better version of the graph
library(corrplot)

cor_matrix <- cor(
  data[, c(
    "Shell length (mm)",
    "Shell height (mm)",
    "Tissue wet weight (g)",
    "Tissue dry weight (g)",
    "Fibres",
    "Other MPs",
    "Total MPs"
  )],
  use = "complete.obs"
)

corrplot(
  cor_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  number.cex = 0.8
)