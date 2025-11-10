print("1. Load the iris dataset")
data(iris)

print("2. View first six rows of iris dataset")
print(head(iris))

print("3. Summarize iris dataset")
print(summary(iris))

print("4. Display number of rows & columns")
print(dim(iris))

print("5. Display column names of dataset")
print(names(iris))

print("6. Create histogram of values for Sepal Length")
hist(iris$Sepal.Length,
     col = "steelblue",
     main = "Histogram of Sepal Length",
     xlab = "Sepal Length",
     ylab = "Frequency")

print("7. Create scatterplot of Sepal Width vs Sepal Length")
plot(iris$Sepal.Length, iris$Sepal.Width,
     main = "Scatterplot of Sepal Width vs Sepal Length",
     xlab = "Sepal Length",
     ylab = "Sepal Width")

print("8. Create boxplot of Sepal Width vs Sepal Length")
boxplot(iris$Sepal.Width ~ iris$Sepal.Length,
        main = "Boxplot of Sepal Width vs Sepal Length",
        xlab = "Sepal Length",
        ylab = "Sepal Width",)

print("9. Find Pearson correlation between Sepal Length and Sepal Width")
print(cor(iris$Sepal.Length, iris$Sepal.Width, method = "pearson"))

print("10. Create correlation matrix of dataset")
cor_matrix <- cor(iris[, 1:4])
print(cor_matrix)
