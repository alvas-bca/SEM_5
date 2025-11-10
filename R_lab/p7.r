marital_status <- factor(c("Married", "Single", "Divorced", "Married", "Single", "Married"))
print(marital_status)

print("a. Check if the variable is a factor:")
print(is.factor(marital_status))

print("b. Access the 2nd and 4th elements in the factor:")
print(marital_status[2])
print(marital_status[4])

print("c. Remove the 3rd element from the factor:")
print(marital_status[-3])

print("d. Modify the 2nd element of the factor:")
marital_status[2] <- "Married"
print(marital_status)

print("e. Add new level 'Widowed' to the factor:")
marital_status <- factor(as.character(marital_status), levels = c(levels(marital_status), "Widowed"))
print(marital_status)
