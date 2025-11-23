#!/bin/bash

# Import Slack Tools Script
# This script imports Slack tools into watsonx Orchestrate

echo "Importing Slack tools..."

# Import the Slack Python tools with requirements
uv run orchestrate tools import -k python -f tools/slack_tools.py -r tools/slack_requirements.txt

echo "Slack tools imported successfully!"
echo ""
echo "Available Slack tools:"
echo "  - slack_send_message: Send a message to a Slack channel"
echo "  - slack_read_messages: Read recent messages from a Slack channel"
