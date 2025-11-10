min_value <- 200
max_value <- 240

print("i. P(X > 230) in a uniform distribution:")
cat("P(X > 230) =", 1 - punif(230, min = min_value, max = max_value), "\n\n")

print("ii. P(205 <= X <= 220) in a uniform distribution:")
prob_between_205_220 <- 
cat("P(205 <= X <= 220) =",
 punif(220, min = min_value, max = max_value) - punif(205, min = min_value, max = max_value))
