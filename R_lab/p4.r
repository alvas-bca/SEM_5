list_data <- list("R programming", 4890, c(5, 7, 9, 11), TRUE)
print(list_data)

print("a. Access the first element in the list")
print(list_data[[1]])

print("b. Give names to the elements in the list")
names(list_data) <- c("My_strings", "My_numbers", "My_vector", "My_logical")
print(list_data)

print("c. Remove the element")
list_rem <- list_data[-2]
print(list_rem)

print("d. Add element at some position in the list")
list_data <- append(list_data, "IIBCA", after = 2)
print(list_data)

print("e. Print the first and third element")
print(list_data[c(1, 3)])

print("f. Update the third element")
list_data[[3]] <- matrix(c(1, 2, 3, 4, 5, 6), nrow = 3, ncol = 2)
print(list_data)
