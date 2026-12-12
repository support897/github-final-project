#!/bin/bash
# Simple Interest Calculator
# Calculates simple interest based on user input:
# principal amount, annual rate of interest, and time period in years.
# Formula: Simple Interest = (Principal * Rate * Time) / 100

echo "Simple Interest Calculator"
read -p "Enter the principal amount: " principal
read -p "Enter the annual rate of interest (%): " rate
read -p "Enter the time period in years: " time_period

simple_interest=$(awk -v p="$principal" -v r="$rate" -v t="$time_period" \
    'BEGIN { printf "%.2f", (p * r * t) / 100 }')

echo "Principal amount: $principal"
echo "Annual rate of interest: $rate%"
echo "Time period: $time_period years"
echo "The simple interest is: $simple_interest"
