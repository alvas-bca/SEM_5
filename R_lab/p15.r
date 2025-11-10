before <- c(22, 20, 19, 24, 25, 25, 28, 22, 30, 27, 24, 18, 16, 19, 19, 28, 24, 25, 25, 23)

after <- c(24, 22, 19, 22, 28, 26, 28, 24, 30, 29, 25, 20, 17, 18, 18, 28, 26, 27, 27, 24)

print(t.test(before, after, paired = TRUE))

print("Extract the p-value from the results")
p_value <- t.test(before, after, paired = TRUE)$p.value

alpha <- 0.05

if (p_value < alpha) {
  cat("Reject the null hypothesis. The training program is helpful to the students.\n")
} else {
  cat("Accept the null hypothesis. There is no significant evidence that the training program is helpful to the students.\n")
}
