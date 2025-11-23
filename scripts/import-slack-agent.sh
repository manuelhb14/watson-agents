#!/bin/bash

# Import the Slack Messenger Agent
echo "Importing Slack Messenger Agent..."
uv run orchestrate agents import -f agents/slack-messenger.yaml

echo ""
echo "✅ Agent imported successfully!"
echo ""
echo "To test the agent, run:"
echo "  uv run orchestrate chat start"
echo ""
echo "Then try these example queries:"
echo "  - 'Send a message to #shareholders saying Hello from the agent!'"
echo "  - 'Read the last 5 messages from #shareholders'"
echo "  - 'Send a test message to channel C09UN3F16LE'"
