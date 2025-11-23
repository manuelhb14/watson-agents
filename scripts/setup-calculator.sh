#!/bin/bash

# Setup Calculator Agent Script
# This script sets up the complete calculator agent with all tools

echo "Setting up Calculator Agent..."
echo ""

# Step 1: Import calculator tools
echo "Step 1: Importing calculator tools..."
bash scripts/import-calculator-tools.sh

echo ""
echo "Step 2: Importing calculator agent..."

# Import the calculator agent
orchestrate agents import -f agents/calculator-agent.yaml

echo ""
echo "✅ Calculator agent setup complete!"
echo ""
echo "You can now use the calculator agent to perform mathematical operations."
echo "The agent has access to the following operations:"
echo "  • Addition"
echo "  • Subtraction"
echo "  • Multiplication"
echo "  • Division"
echo "  • Power/Exponentiation"
echo "  • Square Root"
echo "  • Percentage Calculation"
