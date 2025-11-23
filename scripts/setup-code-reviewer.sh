#!/bin/bash

# Code Reviewer Agent Setup Script
# This script imports the knowledge base and code reviewer agent

set -e  # Exit on error

echo "========================================="
echo "Setting up Code Reviewer Agent"
echo "========================================="
echo ""

# Check if orchestrate is available
if ! command -v orchestrate &> /dev/null; then
    echo "❌ Error: orchestrate command not found"
    echo "Please ensure watsonx Orchestrate ADK is installed"
    exit 1
fi

# Step 1: Import Company Code Requirements Knowledge Base
echo "📚 Step 1: Importing company code requirements knowledge base..."
echo ""

# Check if knowledge base already exists
KB_EXISTS=$(orchestrate knowledge-bases list 2>/dev/null | grep -c "company_code_requirements" || true)

if [ "$KB_EXISTS" -gt 0 ]; then
    echo "ℹ️  Knowledge base 'company_code_requirements' already exists"
    read -p "Do you want to remove and reimport it? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing knowledge base..."
        orchestrate knowledge-bases remove --name company_code_requirements
        echo "✅ Removed existing knowledge base"
    else
        echo "⏭️  Skipping knowledge base import"
    fi
fi

if [ "$KB_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Importing knowledge base from: knowledge/code-requirements-kb.yaml"
    orchestrate knowledge-bases import -f knowledge/code-requirements-kb.yaml
    echo "✅ Knowledge base imported successfully"
fi

echo ""

# Step 2: Import Code Reviewer Agent
echo "🤖 Step 2: Importing code reviewer agent..."
echo ""

# Check if agent already exists
AGENT_EXISTS=$(orchestrate agents list 2>/dev/null | grep -c "code_reviewer" || true)

if [ "$AGENT_EXISTS" -gt 0 ]; then
    echo "ℹ️  Agent 'code_reviewer' already exists"
    read -p "Do you want to remove and reimport it? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing agent..."
        orchestrate agents remove --name code_reviewer --kind native
        echo "✅ Removed existing agent"
    else
        echo "⏭️  Skipping agent import"
    fi
fi

if [ "$AGENT_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Importing agent from: agents/code-reviewer.yaml"
    orchestrate agents import -f agents/code-reviewer.yaml
    echo "✅ Agent imported successfully"
fi

echo ""
echo "========================================="
echo "✅ Setup Complete!"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Deploy the agent:"
echo "   orchestrate agents deploy -n code_reviewer"
echo ""
echo "2. Test the agent by reviewing a pull request:"
echo "   orchestrate agents chat -n code_reviewer"
echo ""
echo "The code reviewer agent has access to:"
echo "  • Company code requirements knowledge base"
echo "  • GitHub Copilot PR review tools"
echo "  • Code quality checking capabilities"
echo ""
echo "Ready to review code! 🚀"
echo ""

