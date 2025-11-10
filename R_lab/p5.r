time_interval <- c(0, 5, 10, 15, 20, 25)
frequency <- c(5, 25, 40, 17, 13)
midpoints <- c(2.5, 7.5, 12.5, 17.5, 22.5)

data <- rep(midpoints, frequency)

hist(data,
     breaks = time_interval,
     main = "Histogram of time taken by 100 students to travel to school",
     xlab = "Time taken (in minutes)",
     ylab = "Number of students",
     col = "lightblue", border = "red")

polygon(c(0, midpoints, 25), c(0, frequency, 0))
