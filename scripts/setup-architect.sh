#!/bin/bash

set -e  # Exit on error

echo "================================================"
echo "Setting up Code Architect Agent"
echo "================================================"
echo ""

# Check prerequisites
if ! command -v orchestrate &> /dev/null; then
    echo "❌ Error: orchestrate command not found"
    echo "Please install watsonx Orchestrate ADK first"
    exit 1
fi

echo "✅ Prerequisites check passed"
echo ""

# Check if GitHub Copilot tools are available
echo "📋 Checking GitHub Copilot tools availability..."
GITHUB_TOOLS=$(orchestrate tools list 2>/dev/null | grep -c "github-copilot" || true)

if [ "$GITHUB_TOOLS" -eq 0 ]; then
    echo "⚠️  Warning: No GitHub Copilot tools found"
    echo "The Architect agent requires GitHub Copilot tools to function"
    echo "Please ensure GitHub Copilot MCP tools are properly configured"
    echo ""
    read -p "Continue anyway? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo "✅ Found $GITHUB_TOOLS GitHub Copilot tools"
fi

echo ""
echo "================================================"
echo "Importing Code Architect Agent"
echo "================================================"
echo ""

# Check if agent already exists
AGENT_EXISTS=$(orchestrate agents list 2>/dev/null | grep -c "architect" || true)

if [ "$AGENT_EXISTS" -gt 0 ]; then
    echo "⚠️  Architect agent already exists"
    read -p "Remove and reimport? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing agent..."
        orchestrate agents remove --kind native --name architect
        echo "✅ Removed existing agent"
    else
        echo "Skipping agent import"
        exit 0
    fi
fi

echo "Importing Architect agent..."
orchestrate agents import -f agents/architect.yaml

if [ $? -eq 0 ]; then
    echo "✅ Successfully imported Architect agent"
else
    echo "❌ Failed to import Architect agent"
    exit 1
fi

echo ""
echo "================================================"
echo "Setup Complete!"
echo "================================================"
echo ""
echo "🎯 Next Steps:"
echo ""
echo "1. Deploy the agent:"
echo "   orchestrate agents deploy -n architect"
echo ""
echo "2. Test the agent:"
echo "   orchestrate agents chat -n architect"
echo ""
echo "3. Use the agent to:"
echo "   - Implement new features from issues"
echo "   - Fix bugs in pull requests"
echo "   - Develop code based on requirements"
echo "   - Delegate complex tasks to GitHub Copilot"
echo ""
echo "📚 Documentation:"
echo "   See agents/ARCHITECT_README.md for detailed usage guide"
echo ""
echo "================================================"

