#!/bin/bash

# Setup Slack Agent Script
# This script sets up the complete Slack agent with all tools

set -euo pipefail

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "Error: uv command not found."
    echo "Please install uv first: https://docs.astral.sh/uv/getting-started/installation/"
    exit 1
fi

# Load environment variables from .env file
if [ -f .env ]; then
    export $(cat .env | grep -v '^#' | xargs)
else
    echo "Error: .env file not found. Please create one from .env.example"
    exit 1
fi

# Validate required environment variables
if [ -z "$SLACK_BOT_TOKEN" ]; then
    echo "Error: SLACK_BOT_TOKEN is not set in .env file"
    exit 1
fi

if [ -z "$ORCHESTRATE_API_KEY" ]; then
    echo "Error: ORCHESTRATE_API_KEY is not set in .env file"
    exit 1
fi

echo "Setting up Slack Agent..."
echo ""

# Activate orchestrate environment
echo "Activating orchestrate environment..."
if ! echo "${ORCHESTRATE_API_KEY}" | uv run orchestrate env activate wxo; then
    echo "Error: Failed to activate orchestrate environment"
    exit 1
fi

# Step 1: Import and configure Slack connection
echo ""
echo "Step 1: Setting up Slack connection..."

# Import the connection
if ! uv run orchestrate connections import -f connections/slack.yaml; then
    echo "Warning: Connection may already exist"
fi

# Set credentials for draft environment
echo "Configuring draft environment credentials..."
if ! uv run orchestrate connections set-credentials -a slack --env draft -e "SLACK_BOT_TOKEN=${SLACK_BOT_TOKEN}"; then
    echo "Error: Failed to set draft credentials"
    exit 1
fi

# Set credentials for live environment
echo "Configuring live environment credentials..."
if ! uv run orchestrate connections set-credentials -a slack --env live -e "SLACK_BOT_TOKEN=${SLACK_BOT_TOKEN}"; then
    echo "Error: Failed to set live credentials"
    exit 1
fi

# Step 2: Import Slack tools
echo ""
echo "Step 2: Importing Slack tools..."
if ! uv run orchestrate tools import -k python -f tools/slack_tools.py -r tools/slack_requirements.txt -a slack; then
    echo "Warning: Failed to import Slack tools (they may already exist)"
fi

echo ""
echo "Step 3: Importing Slack agent..."

# Import the Slack agent
if ! uv run orchestrate agents import -f agents/slack-messenger.yaml; then
    echo "Error: Failed to import Slack agent"
    exit 1
fi

echo ""
echo "✅ Slack agent setup complete!"
echo ""
echo "You can now use the Slack agent to send and read messages in Slack channels."
echo "The agent has access to the following operations:"
echo "  • Send messages to channels"
echo "  • Read recent messages from channels"
echo ""
echo "Important: Make sure the bot is invited to the channels you want to use:"
echo "  /invite @wxo (in Slack)"
echo ""
echo "To test the agent, run:"
echo "  uv run orchestrate chat start"
