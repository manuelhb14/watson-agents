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
if [ -z "$SUPABASE_PROJECT_REF" ]; then
    echo "Error: SUPABASE_PROJECT_REF is not set in .env file"
    exit 1
fi

if [ -z "$SUPABASE_ACCESS_TOKEN" ]; then
    echo "Error: SUPABASE_ACCESS_TOKEN is not set in .env file"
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

# Import Supabase connection
echo "Importing Supabase connection..."
if ! uv run orchestrate connections import -f connections/supabase.yaml; then
    echo "Error: Failed to import Supabase connection"
    exit 1
fi

# Set Supabase credentials
echo "Setting Supabase credentials..."
if ! uv run orchestrate connections set-credentials -a supabase_mcp --env draft \
  -e "SUPABASE_PROJECT_REF=${SUPABASE_PROJECT_REF}" \
  -e "Authorization=Bearer ${SUPABASE_ACCESS_TOKEN}"; then
    echo "Error: Failed to set Supabase credentials"
    exit 1
fi

# Check if toolkit already exists and remove it
echo "Checking for existing Supabase toolkit..."
if uv run orchestrate toolkits list | grep -q "supabase"; then
    echo "Removing existing Supabase toolkit..."
    uv run orchestrate toolkits remove -n supabase
fi

# Import Supabase toolkit
echo "Importing Supabase toolkit..."
if ! uv run orchestrate toolkits import \
  --kind mcp \
  --name supabase \
  --description "Supabase MCP toolkit for database operations" \
  --url "https://mcp.supabase.com/mcp?project_ref=${SUPABASE_PROJECT_REF}" \
  --transport "streamable_http" \
  --tools "*" \
  --app-id "supabase_mcp"; then
    echo "Error: Failed to import Supabase toolkit"
    exit 1
fi

echo "✓ Supabase MCP setup complete!"
