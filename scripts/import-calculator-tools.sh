#!/bin/bash

# Import Calculator Tools Script
# This script imports all calculator tools into watsonx Orchestrate

echo "Importing calculator tools..."

# Import the calculator Python tool
orchestrate tools import -k python -f tools/calculator.py

echo "Calculator tools imported successfully!"
echo ""
echo "Available calculator tools:"
echo "  - add: Add two numbers"
echo "  - subtract: Subtract two numbers"
echo "  - multiply: Multiply two numbers"
echo "  - divide: Divide two numbers"
echo "  - power: Raise a number to a power"
echo "  - square_root: Calculate square root"
echo "  - percentage: Calculate percentage"
