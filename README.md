# watsonx Orchestrate Multi-Agent System

This repository contains a sophisticated multi-agent AI system built with IBM watsonx Orchestrate, featuring specialized agents coordinated by an intelligent Master Orchestrator.

## 🎯 Master Orchestrator

The **Master Orchestrator** is the capstone agent that intelligently coordinates all specialized agents to handle complex software engineering workflows. It analyzes requests, determines which agents are needed, delegates tasks, tracks progress, resolves conflicts, and synthesizes results.

**Quick Start:**
```bash
./scripts/setup-orchestrator.sh
orchestrate agents deploy -n orchestrator
orchestrate agents chat -n orchestrator
```

**Documentation:**
- [Comprehensive Guide](agents/ORCHESTRATOR_README.md)
- [Quick Start](agents/ORCHESTRATOR_QUICK_START.md)
- [Implementation Summary](ORCHESTRATOR_SUMMARY.md)

### Orchestrator Capabilities

✅ **Intelligent Request Analysis** - Understands user intent and complexity  
✅ **Smart Agent Delegation** - Routes to appropriate specialists  
✅ **Real-Time Whiteboard** - Live progress tracking  
✅ **Result Synthesis** - Combines outputs coherently  
✅ **Conflict Resolution** - Handles agent disagreements  
✅ **Multiple Strategies** - Single, parallel, sequential, conditional, iterative  

**Example Use Cases:**
- Comprehensive PR reviews (quality + security + cost)
- Feature implementation with auto-review
- Security audits with automated fixes
- Complex multi-step workflows

---

## 🤖 Specialized Agents

The system includes four expert agents managed by the Orchestrator:

### 1. 🔍 Code Reviewer
Reviews pull requests for code quality, KISS/DRY/SOLID principles, and coding standards.
- [Documentation](agents/CODE_REVIEWER_README.md)
- [Quick Start](agents/QUICK_START.md)
- Setup: `./scripts/setup-code-reviewer.sh`

### 2. 🛡️ Sentinel Security Agent
Security expert for vulnerability scanning, SQL injection detection, and deployment log analysis.
- [Documentation](agents/SENTINEL_README.md)
- [Summary](SENTINEL_SUMMARY.md)
- Setup: `./scripts/setup-sentinel.sh`

### 3. 🏗️ Code Architect
Software architect for feature implementation, bug fixes, and code modifications.
- [Documentation](agents/ARCHITECT_README.md)
- [Summary](ARCHITECT_SUMMARY.md)
- Setup: `./scripts/setup-architect.sh`

### 4. 💰 CFO (Chief Financial Officer)
Financial analyst for cost estimation, token usage analysis, and ROI calculations.
- [Documentation](agents/CFO_README.md)
- [Summary](CFO_SUMMARY.md)
- Setup: `./scripts/setup-cfo.sh`

---

## 🔧 MCP Toolkits

The agents utilize several MCP (Model Context Protocol) toolkits:

### 1. GitHub Copilot MCP

Enables GitHub repository operations including creating issues, managing pull requests, and more.

### 2. Supabase MCP

Provides database operations for Supabase projects.

### 3. Vercel MCP

Manages Vercel projects, deployments, and provides access to Vercel documentation.

---

## Setup Instructions

### Prerequisites

- [uv](https://docs.astral.sh/uv/) installed (Python package manager)
- watsonx Orchestrate ADK accessible via uv

---

## Quick Setup (Automated)

The easiest way to set up both MCP toolkits is using the provided scripts:

**1. Configure your credentials:**

```bash
# Copy the example file
cp .env.example .env

# Edit .env and add your actual tokens
nano .env
```

**2. Run the setup scripts:**

```bash
# Set up GitHub Copilot MCP
bash scripts/setup-github.sh

# Set up Supabase MCP
bash scripts/setup-supabase.sh

# Set up Vercel MCP
bash scripts/setup-vercel.sh
```

That's it! The scripts will handle all the imports and credential configuration automatically.

---

## Manual Setup (Step-by-Step)

If you prefer to set up manually or need to troubleshoot, follow these detailed steps:

### Environment Variables Setup

Create a `.env` file in the root directory with your credentials:

```bash
cp .env.example .env
```

Then edit `.env` and add your actual tokens:

```bash
# Watsonx Orchestrate Configuration
ORCHESTRATE_API_KEY=your_orchestrate_api_key

# GitHub Copilot MCP Configuration
GITHUB_TOKEN=your_actual_github_token

# Supabase MCP Configuration
SUPABASE_PROJECT_REF=rdvjbhyasktribzraiuq
SUPABASE_ACCESS_TOKEN=your_actual_supabase_token

# Vercel MCP Configuration
VERCEL_TOKEN=your_actual_vercel_token
VERCEL_TEAM_SLUG=manuelhb14s-projects
VERCEL_PROJECT_SLUG=watsonx-test-app
```

**Note:** The `.env` file is ignored by git to keep your credentials secure.

### 1. GitHub Copilot MCP Setup

**Connection File:** `connections/github.yaml`

Step 1: Import the connection

```bash
orchestrate connections import -f connections/github.yaml
```

Step 2: Set your GitHub credentials

```bash
orchestrate connections set-credentials -a github_mcp --env draft -e "Authorization=Bearer your_github_personal_access_token"
```

Step 3: Import the GitHub Copilot toolkit

```bash
orchestrate toolkits import \
  --kind mcp \
  --name github-copilot \
  --description "GitHub Copilot MCP toolkit" \
  --url "https://api.githubcopilot.com/mcp/" \
  --transport "streamable_http" \
  --tools "*" \
  --app-id "github_mcp"
```

**Available Tools (40 total):**

- `github-copilot:add_comment_to_pending_review` - Add review comment to the requester's latest pending pull request review
- `github-copilot:add_issue_comment` - Add a comment to a specific issue in a GitHub repository
- `github-copilot:assign_copilot_to_issue` - Assign Copilot to a specific issue to create a PR with source code changes
- `github-copilot:create_branch` - Create a new branch in a GitHub repository
- `github-copilot:create_or_update_file` - Create or update a single file in a GitHub repository
- `github-copilot:create_pull_request` - Create a new pull request in a GitHub repository
- `github-copilot:create_repository` - Create a new GitHub repository in your account or organization
- `github-copilot:delete_file` - Delete a file from a GitHub repository
- `github-copilot:fork_repository` - Fork a GitHub repository to your account or organization
- `github-copilot:get_commit` - Get details for a commit from a GitHub repository
- `github-copilot:get_file_contents` - Get the contents of a file or directory from a GitHub repository
- `github-copilot:get_label` - Get a specific label from a repository
- `github-copilot:get_latest_release` - Get the latest release in a GitHub repository
- `github-copilot:get_me` - Get details of the authenticated GitHub user
- `github-copilot:get_release_by_tag` - Get a specific release by its tag name in a GitHub repository
- `github-copilot:get_tag` - Get details about a specific git tag in a GitHub repository
- `github-copilot:get_team_members` - Get member usernames of a specific team in an organization
- `github-copilot:get_teams` - Get details of the teams the user is a member of
- `github-copilot:issue_read` - Get information about a specific issue in a GitHub repository
- `github-copilot:issue_write` - Create a new or update an existing issue in a GitHub repository
- `github-copilot:list_branches` - List branches in a GitHub repository
- `github-copilot:list_commits` - Get list of commits of a branch in a GitHub repository
- `github-copilot:list_issue_types` - List supported issue types for repository owner (organization)
- `github-copilot:list_issues` - List issues in a GitHub repository with pagination support
- `github-copilot:list_pull_requests` - List pull requests in a GitHub repository
- `github-copilot:list_releases` - List releases in a GitHub repository
- `github-copilot:list_tags` - List git tags in a GitHub repository
- `github-copilot:merge_pull_request` - Merge a pull request in a GitHub repository
- `github-copilot:pull_request_read` - Get information on a specific pull request in a GitHub repository
- `github-copilot:pull_request_review_write` - Create and/or submit, delete review of a pull request
- `github-copilot:push_files` - Push multiple files to a GitHub repository in a single commit
- `github-copilot:request_copilot_review` - Request a GitHub Copilot code review for a pull request
- `github-copilot:search_code` - Search code across all GitHub repositories using GitHub's native search engine
- `github-copilot:search_issues` - Search for issues in GitHub repositories
- `github-copilot:search_pull_requests` - Search for pull requests in GitHub repositories
- `github-copilot:search_repositories` - Find GitHub repositories by name, description, readme, topics, or metadata
- `github-copilot:search_users` - Find GitHub users by username, real name, or profile information
- `github-copilot:sub_issue_write` - Add a sub-issue to a parent issue in a GitHub repository
- `github-copilot:update_pull_request` - Update an existing pull request in a GitHub repository
- `github-copilot:update_pull_request_branch` - Update the branch of a pull request with latest changes

---

### 2. Supabase MCP Setup

**Connection File:** `connections/supabase.yaml`

**Project Reference:** `rdvjbhyasktribzraiuq`

Step 1: Import the connection

```bash
orchestrate connections import -f connections/supabase.yaml
```

Step 2: Set your Supabase credentials

```bash
orchestrate connections set-credentials -a supabase_mcp --env draft \
  -e "SUPABASE_PROJECT_REF=rdvjbhyasktribzraiuq" \
  -e "Authorization=Bearer your_supabase_access_token"
```

Step 3: Import the Supabase toolkit

```bash
orchestrate toolkits import \
  --kind mcp \
  --name supabase \
  --description "Supabase MCP toolkit for database operations" \
  --url "https://mcp.supabase.com/mcp?project_ref=rdvjbhyasktribzraiuq" \
  --transport "streamable_http" \
  --tools "*" \
  --app-id "supabase_mcp"
```

**Available Tools (20 total):**

- `supabase:apply_migration` - Applies a migration to the database for DDL operations
- `supabase:create_branch` - Creates a development branch on a Supabase project
- `supabase:delete_branch` - Deletes a development branch
- `supabase:deploy_edge_function` - Deploys an Edge Function to a Supabase project
- `supabase:execute_sql` - Executes raw SQL in the Postgres database
- `supabase:generate_typescript_types` - Generates TypeScript types for a project
- `supabase:get_advisors` - Gets a list of advisory notices for security vulnerabilities or performance improvements
- `supabase:get_anon_key` - Gets the anonymous API key for a project
- `supabase:get_edge_function` - Retrieves file contents for an Edge Function
- `supabase:get_logs` - Gets logs for a Supabase project by service type (last 24 hours)
- `supabase:get_project_url` - Gets the API URL for a project
- `supabase:list_branches` - Lists all development branches with status information
- `supabase:list_edge_functions` - Lists all Edge Functions in a Supabase project
- `supabase:list_extensions` - Lists all extensions in the database
- `supabase:list_migrations` - Lists all migrations in the database
- `supabase:list_tables` - Lists all tables in one or more schemas
- `supabase:merge_branch` - Merges migrations and edge functions from development branch to production
- `supabase:rebase_branch` - Rebases a development branch on production to handle migration drift
- `supabase:reset_branch` - Resets migrations of a development branch (data/schema changes will be lost)
- `supabase:search_docs` - Search the Supabase documentation using GraphQL

---

### 3. Vercel MCP Setup

**Connection File:** `connections/vercel.yaml`

**Project:** `manuelhb14s-projects/watsonx-test-app`

Step 1: Import the connection

```bash
orchestrate connections import -f connections/vercel.yaml
```

Step 2: Set your Vercel credentials

```bash
orchestrate connections set-credentials -a vercel_mcp --env draft \
  -e "Authorization=Bearer your_vercel_access_token"
```

Step 3: Import the Vercel toolkit

The setup script automatically constructs the project-specific MCP URL using your team and project slugs.

```bash
orchestrate toolkits import \
  --kind mcp \
  --name vercel \
  --description "Vercel MCP toolkit for managing projects and deployments" \
  --url "https://mcp.vercel.com/manuelhb14s-projects/watsonx-test-app" \
  --transport "streamable_http" \
  --tools "*" \
  --app-id "vercel_mcp"
```

**Available Tools (10 total):**

- `vercel:search_vercel_documentation` - Search the Vercel documentation
- `vercel:list_projects` - List all Vercel projects for a user (with a max of 50)
- `vercel:get_project` - Get a specific project in Vercel
- `vercel:list_teams` - List the user's teams
- `vercel:list_deployments` - List all deployments for a project
- `vercel:get_deployment` - Get a specific deployment by ID or URL
- `vercel:get_deployment_build_logs` - Get the build logs of a deployment by deployment ID or URL
- `vercel:get_access_to_vercel_url` - Creates a temporary shareable link that bypasses authentication for protected Vercel deployments
- `vercel:web_fetch_vercel_url` - Fetches a Vercel deployment URL and returns the response
- `vercel:check_domain_availability_and_price` - Check if domain names are available for purchase and get pricing information

**Getting your Vercel Access Token:**

1. Go to [Vercel Account Settings - Tokens](https://vercel.com/account/tokens)
2. Click "Create Token"
3. Give it a name (e.g., "watsonx-orchestrate")
4. Set the scope to the appropriate level
5. Copy the token immediately (it won't be shown again)

---

## Agents

### 1. GitHub Issue Creator Agent

**File:** `agents/github-issue-creator.yaml`

An agent that creates GitHub issues using the GitHub Copilot MCP toolkit.

**Quick import:**

```bash
bash scripts/import-github-agent.sh
```

Or manually:

```bash
orchestrate agents import -f agents/github-issue-creator.yaml
```

**Test the agent:**

```bash
orchestrate chat start
```

Then ask: "Create a new issue in owner/repo with title 'Bug report' and description 'Fix authentication error'"

---

### 2. Supabase Table Reader Agent

**File:** `agents/supabase-table-reader.yaml`

A simple agent that reads data from Supabase database tables and returns formatted results.

**Quick import:**

```bash
bash scripts/import-supabase-agent.sh
```

Or manually:

```bash
orchestrate agents import -f agents/supabase-table-reader.yaml
```

**Test the agent:**

```bash
orchestrate chat start
```

Example queries:

- "List all tables in the database"
- "Show me the first 10 records from the users table"
- "Count how many records are in the products table"

---

### 3. Vercel Manager Agent

**File:** `agents/vercel-manager.yaml`

An agent that manages Vercel projects and deployments using the Vercel MCP toolkit.

**Quick import:**

```bash
bash scripts/import-vercel-agent.sh
```

Or manually:

```bash
orchestrate agents import -f agents/vercel-manager.yaml
```

**Test the agent:**

```bash
orchestrate chat start
```

Example queries:

- "List my Vercel deployments"
- "Show me the latest deployment logs"
- "What is the status of my project?"
- "Search Vercel docs for deployment configuration"

---

### 4. Code Architect Agent

**File:** `agents/architect.yaml`

An expert software architect agent that develops features, fixes bugs, and modifies code using GitHub Copilot tools. Can write code directly or intelligently delegate complex tasks to GitHub Copilot.

**Key Features:**
- ✅ Implement new features from issues
- ✅ Fix bugs in pull requests
- ✅ Write and modify code directly
- ✅ Delegate complex tasks to GitHub Copilot
- ✅ Create and manage pull requests
- ✅ Analyze codebases and suggest improvements

**Quick Setup:**

```bash
bash scripts/setup-architect.sh
orchestrate agents deploy -n architect
```

Or manually:

```bash
orchestrate agents import -f agents/architect.yaml
orchestrate agents deploy -n architect
```

**Test the agent:**

```bash
orchestrate agents chat -n architect
```

Example prompts:

- "Help me implement issue #42 in myorg/myrepo. It's about adding user authentication."
- "Fix the bugs in pull request #123 in myorg/myrepo"
- "Add a new API endpoint for user preferences in myorg/myrepo"
- "Refactor the database layer in myorg/myrepo (will delegate to Copilot)"

**Documentation:**
- Full Guide: `agents/ARCHITECT_README.md`
- Quick Start: `agents/ARCHITECT_QUICK_START.md`

---

### 5. CFO (Chief Financial Officer) Agent

**File:** `agents/cfo.yaml`

An expert financial analyst that calculates the impact of PRs on costs, estimates billing impact of AI features based on token usage, and analyzes effects on user retention and revenue.

**Key Features:**
- 💰 Calculate financial impact of pull requests
- 🤖 Estimate AI feature costs based on token usage
- 📈 Analyze user retention impact of code changes
- 💡 Provide cost optimization recommendations
- 🎯 ROI analysis for features and engineering decisions
- 📊 Budget projections and burn rate analysis

**Quick Setup:**

```bash
bash scripts/setup-cfo.sh
orchestrate agents deploy -n cfo
```

Or manually:

```bash
# Import calculator tools (if not already imported)
orchestrate tools import -k native -f tools/calculator.py

# Import knowledge base
orchestrate knowledge-bases import -f knowledge/cfo-financial-kb.yaml

# Import agent
orchestrate agents import -f agents/cfo.yaml
orchestrate agents deploy -n cfo
```

**Test the agent:**

```bash
orchestrate agents chat -n cfo
```

Example prompts:

- "Analyze the financial impact of pull request #123 in myorg/myrepo"
- "Estimate costs for the AI feature in issue #456 at 1K, 10K, and 100K users"
- "Review recent PRs in myorg/myrepo and analyze their impact on user retention"
- "Compare costs between using Llama 3.2 90B vs GPT-4 for our chatbot feature"

**Documentation:**
- Full Guide: `agents/CFO_README.md`

---

## Useful Commands

### List all toolkits

```bash
orchestrate toolkits list -v
```

### List all tools (including from toolkits)

```bash
orchestrate tools list
```

### List all connections

```bash
orchestrate connections list
```

**Note:** This shows connection configurations (app IDs, types, environments) but not the actual credential values for security reasons.

### List all agents

---

## Slack Integration

### Slack CLI Helper (Direct API Usage)

Use `tools/slack.py` to send and read messages directly via Slack Web API.

**Setup:**

```bash
bash scripts/setup-slack.sh
```

**Usage:**

```bash
# Send a message
uv run tools/slack.py send C09UN3F16LE --text "Hello from CLI!"

# Read recent messages
uv run tools/slack.py read C09UN3F16LE
```

---

### Slack Agent (watsonx Orchestrate)

An agent that can send and read Slack messages using watsonx Orchestrate tools.

**File:** `agents/slack-messenger.yaml`

**Setup:**

```bash
# Complete setup (imports tools and agent)
bash scripts/setup-slack-agent.sh

# Or manually:
bash scripts/import-slack-tools.sh
bash scripts/import-slack-agent.sh
```

**Available Tools:**

- `slack_send_message`: Send a message to a Slack channel
- `slack_read_messages`: Read recent messages from a Slack channel

**Test the agent:**

If Docker is available locally:

```bash
uv run orchestrate chat start
```

Or use the watsonx Orchestrate UI to interact with the `slack_messenger` agent.

**Example queries:**

- "Send a message to #shareholders saying Hello from the agent!"
- "Read the last 5 messages from #shareholders"
- "Send a test message to channel C09UN3F16LE"

**Getting your Slack Bot Token:**

1. Create a Slack app at <https://api.slack.com/apps> → **Create New App** → **From scratch**
2. Go to **OAuth & Permissions** → **Bot Token Scopes** and add:
   - `chat:write` (to send messages)
   - `channels:history` (to read public channel messages)
   - `channels:read` (optional, to list channels by name)
3. Click **Install to Workspace** and copy the **Bot User OAuth Token** (starts with `xoxb-`)
4. Add it to your `.env` file:

```bash
SLACK_BOT_TOKEN=xoxb-your-token-here
```

**Important Notes:**

- The bot **must be invited** to channels before it can read/send messages there. Use `/invite @wxo` in Slack.
- External dependencies (`slack-sdk`, `python-dotenv`) are automatically installed via `tools/slack_requirements.txt` when importing tools.
- If your workspace requires admin approval, ask an admin to install/approve the app.

---

```bash
orchestrate agents list -v
```

### Remove a toolkit

```bash
orchestrate toolkits remove -n toolkit-name
```

---

## File Structure

```
watsonx-agents/
├── agents/
│   ├── github-issue-creator.yaml     # GitHub issue creator agent
│   ├── supabase-table-reader.yaml    # Supabase table reader agent
│   └── vercel-manager.yaml           # Vercel manager agent
├── connections/
│   ├── github.yaml                   # GitHub connection configuration
│   ├── supabase.yaml                 # Supabase connection configuration
│   └── vercel.yaml                   # Vercel connection configuration
├── scripts/
│   ├── setup-github.sh               # Automated GitHub setup script
│   ├── setup-supabase.sh             # Automated Supabase setup script
│   ├── setup-vercel.sh               # Automated Vercel setup script
│   ├── import-github-agent.sh        # Import GitHub agent helper
│   ├── import-supabase-agent.sh      # Import Supabase agent helper
│   └── import-vercel-agent.sh        # Import Vercel agent helper
├── .env                              # Your credentials (not committed)
├── .env.example                      # Template for credentials
├── .gitignore                        # Git ignore file
└── README.md                         # This file
```

---

## Credentials Required

### Watsonx Orchestrate

- **ORCHESTRATE_API_KEY**: Your watsonx Orchestrate API key
  - Get it from your watsonx Orchestrate instance settings
  - Required for authenticating with the platform

### GitHub

- **GITHUB_TOKEN**: Personal access token with appropriate permissions
  - Get it from: https://github.com/settings/tokens
  - Required scopes: `repo` (for private repos) or `public_repo` (for public repos)

### Supabase

- **SUPABASE_PROJECT_REF**: `rdvjbhyasktribzraiuq`
- **SUPABASE_ACCESS_TOKEN**: Your Supabase access token
  - Get it from: https://supabase.com/dashboard/project/rdvjbhyasktribzraiuq/settings/api

### Vercel

- **VERCEL_TOKEN**: Your Vercel access token
  - Get it from: <https://vercel.com/account/tokens>
  - Required scopes: Full access or specific project access
- **VERCEL_TEAM_SLUG**: `manuelhb14s-projects`
  - Your Vercel team/account slug
- **VERCEL_PROJECT_SLUG**: `watsonx-test-app`
  - Your Vercel project identifier

### Slack

- **SLACK_BOT_TOKEN**: Bot User OAuth Token for your Slack app (starts with `xoxb-`)
  - Add to your `.env` or export locally:

```bash
export SLACK_BOT_TOKEN="xoxb-..."
```

If your workspace requires admin approval, ask an admin to install/approve the app and provide the token or whitelist it.

---

## Troubleshooting

### Toolkit Already Exists Error

If you get an error like `[ERROR] - Existing toolkit found with name 'toolkit-name'`:

Toolkits cannot be updated directly. You must remove the existing toolkit first:

```bash
orchestrate toolkits remove -n toolkit-name
# Then run the import command again
```

The setup scripts automatically handle this by checking for and removing existing toolkits before importing.

### Connection Issues

If you get an `UnboundLocalError` when importing toolkits, ensure:

1. The `--description` flag is provided (required)
2. You have the latest version of the ADK
3. The connection exists before importing the toolkit

### Tool Not Found

List all available tools after importing a toolkit:

```bash
orchestrate tools list | grep -i "toolkit-name"
```

### Update a Toolkit

To update a toolkit, remove it first and then reimport:

```bash
orchestrate toolkits remove -n toolkit-name
# Then run the import command again
```

---

## Resources

- [watsonx Orchestrate Documentation](https://developer.watson-orchestrate.ibm.com/)
- [MCP Protocol Specification](https://modelcontextprotocol.io/)
- [GitHub Copilot MCP](https://github.com/github/github-copilot-mcp)
- [Supabase MCP](https://supabase.com/docs/guides/ai/mcp)
