#!/bin/bash

set -e  # Exit on error

echo "========================================="
echo "Setting up CFO (Chief Financial Officer) Agent"
echo "========================================="
echo

# Check prerequisites
if ! command -v orchestrate &> /dev/null; then
    echo "❌ Error: orchestrate command not found"
    echo "Please ensure watsonx Orchestrate ADK is installed and accessible"
    exit 1
fi

echo "✅ Prerequisites check passed"
echo

# Step 1: Import Calculator Tools (if not already imported)
echo "📊 Step 1: Checking calculator tools..."
CALC_TOOLS_EXIST=$(orchestrate tools list 2>/dev/null | grep -c "^add$\|^subtract$\|^multiply$\|^divide$" || true)

if [ "$CALC_TOOLS_EXIST" -lt 4 ]; then
    echo "📊 Importing calculator tools..."
    
    if [ -f "scripts/import-calculator-tools.sh" ]; then
        bash scripts/import-calculator-tools.sh
    else
        echo "⚠️  Calculator tools script not found. Importing directly..."
        orchestrate tools import -k native -f tools/calculator.py || echo "⚠️  Calculator tools may already exist"
    fi
else
    echo "✅ Calculator tools already available"
fi

echo

# Step 2: Import Knowledge Base
echo "📚 Step 2: Setting up CFO Financial Constants knowledge base..."

KB_EXISTS=$(orchestrate knowledge-bases list 2>/dev/null | grep -c "cfo_financial_constants" || true)

if [ "$KB_EXISTS" -gt 0 ]; then
    echo "⚠️  Knowledge base 'cfo_financial_constants' already exists"
    read -p "Remove and reimport? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🗑️  Removing existing knowledge base..."
        orchestrate knowledge-bases remove --name cfo_financial_constants
        echo "✅ Removed"
    else
        echo "⏭️  Skipping knowledge base import"
        KB_IMPORTED=false
    fi
fi

if [ "$KB_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "📚 Importing CFO financial constants knowledge base..."
    orchestrate knowledge-bases import -f knowledge/cfo-financial-kb.yaml
    echo "✅ Knowledge base imported successfully"
    KB_IMPORTED=true
fi

echo

# Step 3: Import CFO Agent
echo "🤖 Step 3: Setting up CFO agent..."

AGENT_EXISTS=$(orchestrate agents list 2>/dev/null | grep -c "^cfo$" || true)

if [ "$AGENT_EXISTS" -gt 0 ]; then
    echo "⚠️  Agent 'cfo' already exists"
    read -p "Remove and reimport? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🗑️  Removing existing agent..."
        orchestrate agents remove --name cfo
        echo "✅ Removed"
    else
        echo "⏭️  Skipping agent import"
        AGENT_IMPORTED=false
    fi
fi

if [ "$AGENT_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🤖 Importing CFO agent..."
    orchestrate agents import -f agents/cfo.yaml
    echo "✅ CFO agent imported successfully"
    AGENT_IMPORTED=true
fi

echo
echo "========================================="
echo "✅ Setup Complete!"
echo "========================================="
echo

if [ "${AGENT_IMPORTED:-true}" = true ]; then
    echo "📋 What's been set up:"
    echo "  ✅ Calculator tools (add, subtract, multiply, divide, percentage, power)"
    echo "  ✅ CFO Financial Constants knowledge base"
    echo "  ✅ CFO Agent (with GitHub, Calculator, Vercel, Supabase, Slack tools)"
    echo
    echo "🚀 Next Steps:"
    echo
    echo "1. Deploy the agent:"
    echo "   orchestrate agents deploy -n cfo"
    echo
    echo "2. Test the agent locally:"
    echo "   orchestrate agents chat -n cfo"
    echo
    echo "3. Or use in watsonx Orchestrate UI"
    echo
    echo "📖 Example prompts to try:"
    echo "   • Analyze the financial impact of pull request #123 in owner/repo"
    echo "   • Estimate costs for the AI feature in issue #456 in owner/repo"
    echo "   • Review retention impact of recent PRs in owner/repo"
    echo
    echo "📚 Documentation:"
    echo "   • Full guide: agents/CFO_README.md"
    echo "   • Quick start: agents/QUICK_START.md (general guide)"
    echo
else
    echo "ℹ️  Agent already exists. No changes made."
    echo "   To test: orchestrate agents chat -n cfo"
fi

echo "========================================="

