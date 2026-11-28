# Title: Basic Stock and Financial Metrics Analysis
# Author: [Your Name]
# Description: Demonstrates basic data manipulation and summary stats for financial analysis.

# Load dummy financial data (Simulating monthly stock prices and returns)
months <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")
stock_prices <- c(102.5, 105.0, 103.2, 108.4, 110.1, 107.9, 112.5, 115.0, 113.2, 118.6, 121.0, 125.4)

# Create a dataframe
financial_data <- data.frame(Month = months, Price = stock_prices)

# Calculate monthly returns (Percentage change)
financial_data$Monthly_Return <- c(0, diff(financial_data$Price) / head(financial_data$Price, -1) * 100)

# Display the summary statistics
print("--- Financial Data Summary ---")
print(summary(financial_data))

# Calculate average return and volatility (standard deviation)
avg_return <- mean(financial_data$Monthly_Return[-1])
volatility <- sd(financial_data$Monthly_Return[-1])

cat("Average Monthly Return:", round(avg_return, 2), "%\n")
cat("Monthly Volatility (Risk):", round(volatility, 2), "%\n")
