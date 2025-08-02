# Install and load ggplot2 if not installed
install.packages("ggplot2")
library(ggplot2)

# ggplot2 Example: Exercise vs Calories Burned
fitness_data <- data.frame(
  ExerciseMinutes = c(10, 20, 30, 40, 50, 60, 70),
  CaloriesBurned = c(50, 100, 150, 200, 260, 320, 380)
)

# Scatter plot with regression line
ggplot(fitness_data, aes(x = ExerciseMinutes, y = CaloriesBurned)) +
  geom_point(color = "darkorange", size = 3) +
  geom_smooth(method = "lm", col = "blue", se = FALSE) +
  labs(title = "Daily Exercise vs Calories Burned",
       x = "Exercise Minutes per Day",
       y = "Calories Burned") +
  theme_minimal()
