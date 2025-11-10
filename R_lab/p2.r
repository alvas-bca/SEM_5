QE <- function(a, b, c) {
  
  D <- b * b - 4 * a * c 
  
  if (D > 0) {
    r1 <- (-b + sqrt(D)) / (2 * a)
    r2 <- (-b - sqrt(D)) / (2 * a)
    cat("Roots are real and different:", r1, r2, "\n")
    
  } else if (D == 0) {
    r <- -b / (2 * a)
    cat("Roots are real and same:", r, "\n")
    
  } else {
    print("Roots are imaginary")
  }
}

print("Enter a, b, c:")

a <- as.integer(readline("Enter a: "))
b <- as.integer(readline("Enter b: "))
c <- as.integer(readline("Enter c: "))

QE(a, b, c)
