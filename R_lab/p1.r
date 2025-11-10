print("Create a 3x3 matrices A and B")

A <- matrix(rep(x = 1, times = 9), nrow = 3, ncol = 3)
B <- matrix(rep(x = 2, times = 9), nrow = 3, ncol = 3)


print(t(A) %*% B)

print(t(B) %*% (A %*% t(A)))

print((A %*% t(A)) %*% t(B))

print(solve((B %*% t(B)) + (A %*% t(A)) - (100 * diag(3))))
