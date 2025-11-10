x <- c(2, 4, 5, 6, 8, 11)
y <- c(18, 12, 10, 8, 7, 5)

print("Regression model")

model <- lm(y ~ x)

print(model)

pr <- predict(model, data.frame(x = 7))

cat("Predicted value when x = 7:", pr, "\n")
