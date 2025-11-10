mean_time <- 57     
std_dev <- 6.5  

cat("a. Probability of time less than 60 minutes:\n")
cat("P(T < 60) =", pnorm(60, mean_time, std_dev), "\n\n")

cat("b. Probability of time between 50 and 80 minutes:\n")
cat("P(50 < T < 80) =", pnorm(80, mean_time, std_dev) - pnorm(50, mean_time, std_dev))
