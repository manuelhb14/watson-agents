#!/bin/bash

# Import the Vercel Manager Agent
echo "Importing Vercel Manager Agent..."
orchestrate agents import -f agents/vercel-manager.yaml

echo ""
echo "✅ Agent imported successfully!"
echo ""
echo "To test the agent, run:"
echo "  orchestrate chat start"
echo ""
echo "Then try these example queries:"
echo "  - 'List my Vercel deployments'"
echo "  - 'Show me the latest deployment logs'"
echo "  - 'What is the status of my project?'"
echo "  - 'Search Vercel docs for deployment configuration'"
