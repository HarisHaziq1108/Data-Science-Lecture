# Load required libraries
install.packages("car")
install.packages("caret")

library(car)     
library(caret)   

# ------------------------------------------------------------------------------
# 1. Prepare data and examine correlations
# ------------------------------------------------------------------------------
data(mtcars)

# Response: mpg, Predictors: wt, disp, hp
cor(mtcars[, c("wt", "disp", "hp")])

# ------------------------------------------------------------------------------
# 2. Split data into training (70%) and test (30%) sets
# ------------------------------------------------------------------------------
set.seed(123)

train_index <- createDataPartition(mtcars$mpg, p = 0.7, list = FALSE)
train <- mtcars[train_index, ]
test  <- mtcars[-train_index, ]

# ------------------------------------------------------------------------------
# 3. Fit models on training data
# ------------------------------------------------------------------------------
# Model 1: Full model
model_full <- lm(mpg ~ wt + disp + hp, data = train)

# Model 2: Reduced model (remove disp due to multicollinearity)
model_reduced <- lm(mpg ~ wt + hp, data = train)

# Check multicollinearity
vif(model_full)
vif(model_reduced)

# ------------------------------------------------------------------------------
# 4. Evaluate predictive accuracy on test data
# ------------------------------------------------------------------------------
# Predictions
pred_full <- predict(model_full, newdata = test)
pred_reduced <- predict(model_reduced, newdata = test)

# RMSE function
rmse <- function(actual, predicted) {
  sqrt(mean((actual - predicted)^2))
}

# R-squared function
rsq_test <- function(actual, predicted) {
  cor(actual, predicted)^2
}

# Actual values
actual <- test$mpg

# Results
cat("Full model (wt, disp, hp):\n")
cat("  Test RMSE:", rmse(actual, pred_full), "\n")
cat("  Test R-squared:", rsq_test(actual, pred_full), "\n\n")

cat("Reduced model (wt, hp):\n")
cat("  Test RMSE:", rmse(actual, pred_reduced), "\n")
cat("  Test R-squared:", rsq_test(actual, pred_reduced), "\n")