a <- as.integer(readline("Enter first number: "))
b <- as.integer(readline("Enter second number: "))

print("Prime numbers between a and b are:")

for (i in a:b) {
  c <- 1
  
  for (j in 2:i) {
    if (i %% j == 0)
      c <- c + 1
  }
  
  if (c == 2 & i > 1)
    print(i)
}
