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
if [ -z "$GITHUB_TOKEN" ]; then
    echo "Error: GITHUB_TOKEN is not set in .env file"
    exit 1
fi

if [ -z "$ORCHESTRATE_API_KEY" ]; then
    echo "Error: ORCHESTRATE_API_KEY is not set in .env file"
    exit 1
fi

# Activate orchestrate environment
echo "Activating orchestrate environment..."
if ! echo "${ORCHESTRATE_API_KEY}" | uv run orchestrate env activate wxo; then
    echo "Error: Failed to activate orchestrate environment"
    exit 1
fi

# Import GitHub connection
echo "Importing GitHub connection..."
if ! uv run orchestrate connections import -f connections/github.yaml; then
    echo "Error: Failed to import GitHub connection"
    exit 1
fi

# Set GitHub credentials
echo "Setting GitHub credentials..."
if ! uv run orchestrate connections set-credentials -a github_mcp --env draft -e "Authorization=Bearer ${GITHUB_TOKEN}"; then
    echo "Error: Failed to set GitHub credentials"
    exit 1
fi

# Check if toolkit already exists and remove it
echo "Checking for existing GitHub Copilot toolkit..."
if uv run orchestrate toolkits list | grep -q "github-copilot"; then
    echo "Removing existing GitHub Copilot toolkit..."
    uv run orchestrate toolkits remove -n github-copilot
fi

# Import GitHub Copilot toolkit
echo "Importing GitHub Copilot toolkit..."
if ! uv run orchestrate toolkits import \
  --kind mcp \
  --name github-copilot \
  --description "GitHub Copilot MCP toolkit" \
  --url "https://api.githubcopilot.com/mcp/" \
  --transport "streamable_http" \
  --tools "*" \
  --app-id "github_mcp"; then
    echo "Error: Failed to import GitHub Copilot toolkit"
    exit 1
fi

echo "✓ GitHub Copilot MCP setup complete!"
