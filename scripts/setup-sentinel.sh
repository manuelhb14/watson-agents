#!/bin/bash

# Sentinel Security Agent Setup Script
# This script imports the knowledge base and sentinel security agent

set -e  # Exit on error

echo "========================================="
echo "Setting up Sentinel Security Agent"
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

# Step 2: Check Vercel MCP Connection
echo "🔗 Step 2: Checking Vercel MCP connection..."
echo ""

VERCEL_CONN_EXISTS=$(orchestrate connections list 2>/dev/null | grep -c "vercel_mcp" || true)

if [ "$VERCEL_CONN_EXISTS" -eq 0 ]; then
    echo "⚠️  Warning: Vercel MCP connection not found"
    echo "The Sentinel agent requires Vercel MCP connection to analyze deployment logs"
    echo ""
    read -p "Do you want to import Vercel connection now? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Importing Vercel connection from: connections/vercel.yaml"
        orchestrate connections import -f connections/vercel.yaml
        echo "✅ Vercel connection imported"
        echo ""
        echo "⚠️  Don't forget to set credentials:"
        echo "   orchestrate connections set-credentials --app-id vercel_mcp"
    else
        echo "⏭️  Skipping Vercel connection. You can import it later with:"
        echo "   orchestrate connections import -f connections/vercel.yaml"
    fi
else
    echo "✅ Vercel MCP connection already configured"
fi

echo ""

# Step 3: Check GitHub Copilot Connection
echo "🔗 Step 3: Checking GitHub Copilot connection..."
echo ""

GITHUB_CONN_EXISTS=$(orchestrate connections list 2>/dev/null | grep -c "github-copilot" || true)

if [ "$GITHUB_CONN_EXISTS" -eq 0 ]; then
    echo "⚠️  Warning: GitHub Copilot connection not found"
    echo "The Sentinel agent requires GitHub Copilot for code analysis"
    echo ""
    echo "GitHub Copilot MCP is usually pre-configured in watsonx Orchestrate"
    echo "If not available, please ensure GitHub Copilot MCP is set up"
else
    echo "✅ GitHub Copilot connection detected"
fi

echo ""

# Step 4: Import Sentinel Agent
echo "🛡️  Step 4: Importing sentinel security agent..."
echo ""

# Check if agent already exists
AGENT_EXISTS=$(orchestrate agents list 2>/dev/null | grep -c "sentinel" || true)

if [ "$AGENT_EXISTS" -gt 0 ]; then
    echo "ℹ️  Agent 'sentinel' already exists"
    read -p "Do you want to remove and reimport it? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing agent..."
        orchestrate agents remove --name sentinel --kind native
        echo "✅ Removed existing agent"
    else
        echo "⏭️  Skipping agent import"
    fi
fi

if [ "$AGENT_EXISTS" -eq 0 ] || [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Importing agent from: agents/sentinel.yaml"
    orchestrate agents import -f agents/sentinel.yaml
    echo "✅ Agent imported successfully"
fi

echo ""
echo "========================================="
echo "✅ Setup Complete!"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Deploy the agent:"
echo "   orchestrate agents deploy -n sentinel"
echo ""
echo "2. Test the agent with a security scan:"
echo "   orchestrate agents chat -n sentinel"
echo ""
echo "The Sentinel agent has access to:"
echo "  • GitHub Copilot code analysis tools"
echo "  • Vercel deployment log analysis"
echo "  • Company code requirements knowledge base"
echo ""
echo "Security capabilities:"
echo "  🔍 SQL injection detection"
echo "  🔐 Authentication & authorization analysis"
echo "  📋 Deployment log security monitoring"
echo "  🛡️  OWASP vulnerability scanning"
echo ""
echo "Ready to protect your application! 🛡️"
echo ""

