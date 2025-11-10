data <- c(4, 3, 0.5, 2, 9, 4, 5)

print("a. Find the mean, median, and mode.")
cat("\nMean:", mean(data))
cat("\nMedian:", median(data))

A <- table(data)
mode <- names(A)[which(A == max(A))]
cat("\nMode:", as.numeric(mode), "\n\n")


print("b. Find the range.")
cat("\nRange:", max(data) - min(data), "\n\n")

print("c. Find the 35th and 78th percentiles.")
cat("\n35th percentile:", quantile(data, 0.35))
cat("\n78th percentile:", quantile(data, 0.78), "\n\n")

print("d. Find the variance and standard deviation.")
cat("\nVariance:", var(data))
cat("\nStandard Deviation:", sd(data), "\n\n")

print("e. Find the interquartile range.")
q1 <- quantile(data, 0.25)
q3 <- quantile(data, 0.75)
cat("\nIQR:", q3 - q1, "\n\n")

print("f. Find the Z-score for each value.")
z <- (data - mean(data)) / sd(data)
cat("\nZ-scores:", z, "\n")
