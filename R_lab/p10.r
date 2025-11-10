expenses <- c(11, 13, 14, 16, 16, 15, 14, 13, 13)

sales <- c(50, 50, 55, 60, 65, 65, 65, 60, 60)

cat("Sample data:\n")
cat("Expenses:", expenses, "\n")
cat("Sales:", sales, "\n\n")

correlation <- cor(expenses, sales, method = "pearson")

if (correlation > 0) {
  correlation_type <- "positive correlation"
} else if (correlation < 0) {
  correlation_type <- "negative correlation"
} else {
  correlation_type <- "no correlation"
}

cat("Correlation coefficient:", round(correlation, 4), "\n")
cat("Type of correlation:", correlation_type, "\n")
