#!/bin/bash

# Simple Interest Calculator Script
# Formula: Simple Interest = (Principal * Rate * Time) / 100

echo "Enter the principal amount:"
read principal

echo "Enter the rate of interest (per annum):"
read rate

echo "Enter the time period (in years):"
read time

# Validate numeric inputs
if ! [[ "$principal" =~ ^[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$rate" =~ ^[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$time" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Error: Please enter valid positive numbers for principal, rate of interest, and time period."
  exit 1
fi

# Calculate Simple Interest using bc for decimal accuracy
simple_interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)

echo "Simple Interest: $simple_interest"
