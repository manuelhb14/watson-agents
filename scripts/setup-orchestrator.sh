#!/bin/bash

set -e  # Exit on error

echo "=========================================="
echo "Setting up Master Orchestrator Agent"
echo "=========================================="
echo ""

# Check prerequisites
if ! command -v orchestrate &> /dev/null; then
    echo "❌ Error: orchestrate command not found"
    echo "Please install IBM watsonx Orchestrate ADK first"
    exit 1
fi

echo "✅ Prerequisites check passed"
echo ""

# Step 1: Check if required agents exist
echo "📋 Checking for required collaborator agents..."
echo ""

REQUIRED_AGENTS=("code_reviewer" "sentinel" "architect" "cfo")
MISSING_AGENTS=()

# Try JSON output first for reliable parsing
AGENTS_LIST=$(orchestrate agents list --output json 2>/dev/null | grep -o '"name":"[^"]*"' | cut -d'"' -f4 2>/dev/null)

# Fallback to verbose output if JSON doesn't work
if [ -z "$AGENTS_LIST" ]; then
    AGENTS_LIST=$(orchestrate agents list -v 2>/dev/null | grep -o '"name": "[^"]*"' | cut -d'"' -f4 2>/dev/null)
fi

# Final fallback: just check if the agent name appears anywhere in the output
if [ -z "$AGENTS_LIST" ]; then
    for agent in "${REQUIRED_AGENTS[@]}"; do
        if orchestrate agents list 2>/dev/null | grep -q "$agent"; then
            echo "  ✅ $agent - Found"
        else
            echo "  ❌ $agent - Not found"
            MISSING_AGENTS+=("$agent")
        fi
    done
else
    # Use the parsed agent list
    for agent in "${REQUIRED_AGENTS[@]}"; do
        if echo "$AGENTS_LIST" | grep -x "$agent" >/dev/null 2>&1; then
            echo "  ✅ $agent - Found"
        else
            echo "  ❌ $agent - Not found"
            MISSING_AGENTS+=("$agent")
        fi
    done
fi

echo ""

if [ ${#MISSING_AGENTS[@]} -gt 0 ]; then
    echo "⚠️  Warning: The following required agents are missing:"
    for agent in "${MISSING_AGENTS[@]}"; do
        echo "  - $agent"
    done
    echo ""
    echo "The Orchestrator requires all four agents to function properly:"
    echo "  1. code_reviewer - For code quality reviews"
    echo "  2. sentinel - For security audits"
    echo "  3. architect - For feature implementation"
    echo "  4. cfo - For cost analysis"
    echo ""
    read -p "Do you want to continue anyway? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Setup cancelled. Please import the missing agents first."
        exit 1
    fi
fi

# Step 2: Import knowledge base
echo "📚 Setting up orchestration guide knowledge base..."
echo ""

KB_NAME="orchestration_guide"
KB_EXISTS=$(orchestrate knowledge-bases list 2>/dev/null | grep -c "$KB_NAME" || true)

if [ "$KB_EXISTS" -gt 0 ]; then
    echo "⚠️  Knowledge base '$KB_NAME' already exists"
    read -p "Remove and reimport? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing knowledge base..."
        orchestrate knowledge-bases remove --name "$KB_NAME"
        echo "✅ Removed"
    else
        echo "⏭️  Skipping knowledge base import"
    fi
fi

if [ "$KB_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Importing orchestration guide knowledge base..."
    orchestrate knowledge-bases import -f knowledge/orchestration-guide-kb.yaml
    echo "✅ Knowledge base imported successfully"
fi

echo ""

# Step 3: Import orchestrator agent
echo "🤖 Setting up Master Orchestrator agent..."
echo ""

AGENT_NAME="orchestrator"
AGENT_EXISTS=$(orchestrate agents list 2>/dev/null | grep -c "$AGENT_NAME" || true)

if [ "$AGENT_EXISTS" -gt 0 ]; then
    echo "⚠️  Agent '$AGENT_NAME' already exists"
    read -p "Remove and reimport? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing agent..."
        orchestrate agents remove --name "$AGENT_NAME"
        echo "✅ Removed"
    else
        echo "⏭️  Skipping agent import"
        echo ""
        echo "=========================================="
        echo "Setup cancelled"
        echo "=========================================="
        exit 0
    fi
fi

if [ "$AGENT_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Importing orchestrator agent..."
    orchestrate agents import -f agents/orchestrator.yaml
    echo "✅ Agent imported successfully"
fi

echo ""
echo "=========================================="
echo "✅ Setup Complete!"
echo "=========================================="
echo ""
echo "📋 Summary:"
echo "  • Knowledge base: $KB_NAME"
echo "  • Agent: $AGENT_NAME"
echo "  • Collaborators: ${REQUIRED_AGENTS[*]}"
echo ""
echo "🚀 Next Steps:"
echo ""
echo "1. Deploy the orchestrator:"
echo "   orchestrate agents deploy -n orchestrator"
echo ""
echo "2. Test the orchestrator:"
echo "   orchestrate agents chat -n orchestrator"
echo ""
echo "3. Try a comprehensive PR review:"
echo "   > Perform a comprehensive review of pull request #123 in owner/repo"
echo ""
echo "📖 For more information, see:"
echo "   agents/ORCHESTRATOR_README.md"
echo ""
echo "⚠️  Note: Ensure all four collaborator agents are deployed before using the orchestrator."
echo ""

