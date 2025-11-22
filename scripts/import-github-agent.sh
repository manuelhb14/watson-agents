#!/bin/bash

# Import the GitHub Issue Creator Agent
echo "Importing GitHub Issue Creator Agent..."
orchestrate agents import -f agents/github-issue-creator.yaml

echo ""
echo "✅ Agent imported successfully!"
echo ""
echo "To test the agent, run:"
echo "  orchestrate chat start"
echo ""
echo "Then try these example queries:"
echo "  - 'Create a new issue in owner/repo with title \"Bug report\" and description \"Fix authentication error\"'"
echo "  - 'Create an issue titled \"Feature Request\" in my repository'"
