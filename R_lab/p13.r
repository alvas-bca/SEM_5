n1 <- 4
p1 <- 0.10

cat("1. If n = 4 and p = 0.10, find P(X = 3)\n")
cat("P(X = 3) =", dbinom(3, size = n1, prob = p1), "\n\n")

n2 <- 12
p2 <- 0.45

cat("2. If n = 12 and p = 0.45, find P(5 <= X <= 7)\n")
cat("P(5 <= X <= 7) =", sum(dbinom(5:7, size = n2, prob = p2)), "\n")
