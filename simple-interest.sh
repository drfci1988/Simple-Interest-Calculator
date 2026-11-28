#!/bin/bash

# Simple Interest Calculator

echo "Welcome to the Simple Interest Calculator"

# Prompt user for input
read -p "Enter the principal amount: " principal
read -p "Enter the annual interest rate (in percentage): " rate
read -p "Enter the time period (in years): " time

# Calculate simple interest using the formula: (P * R * T) / 100
# We use 'bc' for floating-point arithmetic if available, otherwise fallback to basic
interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)

# Display the result
echo "---------------------------------"
echo "Principal Amount: $principal"
echo "Annual Interest Rate: $rate%"
echo "Time Period: $time years"
echo "---------------------------------"
echo "The Simple Interest is: $interest"
echo "---------------------------------"
