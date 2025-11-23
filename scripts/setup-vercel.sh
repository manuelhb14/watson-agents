#!/bin/bash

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
if [ -z "$VERCEL_TOKEN" ]; then
    echo "Error: VERCEL_TOKEN is not set in .env file"
    exit 1
fi

if [ -z "$VERCEL_TEAM_SLUG" ]; then
    echo "Error: VERCEL_TEAM_SLUG is not set in .env file"
    exit 1
fi

if [ -z "$VERCEL_PROJECT_SLUG" ]; then
    echo "Error: VERCEL_PROJECT_SLUG is not set in .env file"
    exit 1
fi

if [ -z "$ORCHESTRATE_API_KEY" ]; then
    echo "Error: ORCHESTRATE_API_KEY is not set in .env file"
    exit 1
fi

# Set VERCEL_MCP_URL based on team and project slugs
export VERCEL_MCP_URL="https://mcp.vercel.com/${VERCEL_TEAM_SLUG}/${VERCEL_PROJECT_SLUG}"
echo "Using Vercel MCP URL: ${VERCEL_MCP_URL}"

# Activate orchestrate environment
echo "Activating orchestrate environment..."
if ! echo "${ORCHESTRATE_API_KEY}" | uv run orchestrate env activate wxo; then
    echo "Error: Failed to activate orchestrate environment"
    exit 1
fi

# Import Vercel connection
echo "Importing Vercel connection..."
if ! uv run orchestrate connections import -f connections/vercel.yaml; then
    echo "Error: Failed to import Vercel connection"
    exit 1
fi

# Set Vercel credentials
echo "Setting Vercel credentials..."
if ! uv run orchestrate connections set-credentials -a vercel_mcp --env draft -e "Authorization=Bearer ${VERCEL_TOKEN}"; then
    echo "Error: Failed to set Vercel credentials"
    exit 1
fi

# Check if toolkit already exists and remove it
echo "Checking for existing Vercel MCP toolkit..."
if uv run orchestrate toolkits list | grep -q "vercel"; then
    echo "Removing existing Vercel MCP toolkit..."
    uv run orchestrate toolkits remove -n vercel
fi

# Import Vercel MCP toolkit
echo "Importing Vercel MCP toolkit..."
if ! uv run orchestrate toolkits import \
  --kind mcp \
  --name vercel \
  --description "Vercel MCP toolkit for managing projects and deployments" \
  --url "${VERCEL_MCP_URL}" \
  --transport "streamable_http" \
  --tools "*" \
  --app-id "vercel_mcp"; then
    echo "Error: Failed to import Vercel MCP toolkit"
    exit 1
fi

echo "✓ Vercel MCP setup complete!"
