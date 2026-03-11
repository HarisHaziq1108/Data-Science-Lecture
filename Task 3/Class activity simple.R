# Create dataset
experience <- c(1,2,3,4,5,6,7,8,9,10)
salary <- c(2500,2700,3000,3400,3900,4400,5000,5600,6200,6900)

data <- data.frame(experience, salary)

# Split data (70% training, 30% testing)
set.seed(123)   # for reproducibility
train_index <- sample(1:nrow(data), 0.7*nrow(data))

train_data <- data[train_index, ]
test_data <- data[-train_index, ]

# Build Simple Linear Regression model
model <- lm(salary ~ experience, data = train_data)

# Model summary
print(summary(model))

# Predict test data
predicted_salary <- predict(model, newdata = test_data)

# Visualization
plot(data$experience, data$salary,
     main = "Experience vs Monthly Salary",
     xlab = "Years of Experience",
     ylab = "Monthly Salary (RM)",
     pch = 19,
     col = "blue")

# Add regression line
abline(model, col = "red", lwd = 2)