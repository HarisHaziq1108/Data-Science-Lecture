# Creating the dataset from the image
data <- data.frame(
  Ozone = c(11, 11, 11, 12, 12, 13, 13, 13, 13, 14),
  Solar.R = c(290, 44, 320, 149, 120, 137, 112, 27, 238, 274),
  Wind = c(9.2, 9.7, 16.6, 12.6, 11.5, 10.3, 11.5, 10.3, 12.6, 10.9),
  Temp = c(66, 62, 73, 74, 73, 76, 71, 76, 64, 68)
)
set.seed(123) # For reproducibility
sample_size <- floor(0.70 * nrow(data))
train_indices <- sample(seq_len(nrow(data)), size = sample_size)

train_data <- data[train_indices, ]
test_data  <- data[-train_indices, ]


# Building the model
model <- lm(Ozone ~ Solar.R + Wind + Temp, data = train_data)

# View the coefficients and statistics
summary(model)

# Predict using the test set
predictions <- predict(model, newdata = test_data)

# Compare Actual vs Predicted
evaluation <- data.frame(
  Actual = test_data$Ozone,
  Predicted = predictions
)
print(evaluation)

# Calculate Mean Squared Error (MSE)
mse <- mean((evaluation$Actual - evaluation$Predicted)^2)
cat("Mean Squared Error:", mse)