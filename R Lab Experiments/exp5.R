if(!require(plotrix)) {
  install.packages("plotrix")
  library(plotrix)
}
data <- read.csv("scores.csv")
subjects <- data$Subject
scores <- data$Score
# Set colors for charts
colors <- rainbow(length(scores))
# Pie Chart with Legend
pie(scores, labels = subjects, col = colors, main = "Pie Chart - Subject Scores")
legend("topright", legend = paste(subjects, scores), fill = colors)
# To display multiple windows
quartz()
# 3D Pie Chart with Legend
pie3D(scores, labels = subjects, col = colors, explode = 0.1,
      main = "3D Pie Chart - Subject Scores")
legend("topright", legend = paste(subjects, scores), fill = colors)
# To display multiple windows
quartz()
# Bar Chart with Legend
barplot(scores, names.arg = subjects, col = colors, main = "Bar Chart - Subject Scores", ylab = "Scores")
legend("topright", legend = paste(subjects, scores), fill = colors)