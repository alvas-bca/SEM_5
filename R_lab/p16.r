plant1 <- c(29, 27, 30, 27, 28)
plant2 <- c(32, 33, 31, 34, 30)
plant3 <- c(25, 24, 24, 25, 25)

data <- data.frame(
  age = c(plant1, plant2, plant3),
  plant = factor(rep(1:3, each = 5))
)

result <- aov(age ~ plant, data = data)

print(summary(result))

p_value <- summary(result)[[1]][["Pr(>F)"]][[1]]

alpha <- 0.01

if (p_value < alpha) {
  cat("Reject the NULL hypothesis. There is a significant difference in the mean ages of the workers at the three plants.\n")
} else {
  cat("Fail to reject the NULL hypothesis. There is no significant difference in the mean ages of the workers at the three plants.\n")
}
