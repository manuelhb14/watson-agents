#!/bin/bash

# Import the Supabase Table Reader Agent
echo "Importing Supabase Table Reader Agent..."
orchestrate agents import -f agents/supabase-table-reader.yaml

echo ""
echo "✅ Agent imported successfully!"
echo ""
echo "To test the agent, run:"
echo "  orchestrate chat start"
echo ""
echo "Then try these example queries:"
echo "  - 'List all tables in the database'"
echo "  - 'Show me the first 10 records from the [table_name] table'"
echo "  - 'Count how many records are in the [table_name] table'"
