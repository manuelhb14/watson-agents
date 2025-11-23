# Code Architect - Quick Start Guide

> Get started with the Code Architect agent in under 5 minutes

## ⚡ One-Command Setup

```bash
./scripts/setup-architect.sh && orchestrate agents deploy -n architect
```

That's it! The agent is now ready to use.

## 🎯 What is Code Architect?

An AI software architect that:
- ✅ Implements features from issues
- ✅ Fixes bugs in pull requests  
- ✅ Writes and modifies code directly
- ✅ Delegates complex tasks to GitHub Copilot

## 🚀 Quick Usage

### Start Chatting

```bash
orchestrate agents chat -n architect
```

### Example Prompts

**Implement a Feature:**
```
Help me implement issue #42 in myorg/myrepo. 
It's about adding a user authentication API endpoint.
```

**Fix PR Bugs:**
```
Fix the bugs in pull request #123 in myorg/myrepo
```

**Write New Code:**
```
Add a new middleware for rate limiting in myorg/myrepo. 
It should limit requests to 100 per minute per IP address.
```

**Delegate to Copilot:**
```
Issue #789 in myorg/myrepo needs a complete refactor of 
the database layer. Can you assign this to GitHub Copilot?
```

## 🛠️ How It Works

```
Your Request
     ↓
Architect Analyzes Code
     ↓
  Decision Point
     ├─→ Simple Task? → Implements Directly
     │                  ↓
     │              Creates PR
     │
     └─→ Complex Task? → Delegates to Copilot
                          ↓
                      Monitors Progress
```

## 📋 Common Workflows

### Workflow 1: Feature Development

1. Give the agent an issue number
2. Agent reads issue and examines codebase
3. Agent implements the feature
4. Agent creates a pull request
5. You review and merge

### Workflow 2: Bug Fixing

1. Point agent to a PR with bugs
2. Agent analyzes the changes
3. Agent fixes simple bugs directly
4. Agent asks @copilot to fix complex bugs
5. You review both fixes and merge

### Workflow 3: Complex Refactoring

1. Describe the refactoring needed
2. Agent determines it's complex
3. Agent assigns to GitHub Copilot
4. Copilot creates a PR
5. You review Copilot's work
6. Agent can iterate on Copilot's PR if needed

## 🎨 Starter Prompts

The agent comes with 3 built-in starter prompts you can click in the UI:

1. **Implement New Feature** - Develop feature from issue
2. **Fix PR Bugs** - Fix bugs in a pull request  
3. **Develop Code** - Write new code from requirements

## ⚙️ Prerequisites

Before using the agent, ensure:

- ✅ watsonx Orchestrate ADK installed
- ✅ GitHub Copilot tools configured
- ✅ GitHub connection set up with credentials

## 🧠 When to Use What

### Use Direct Implementation For:
- Single file changes
- Bug fixes with obvious solutions
- Adding simple functions
- Configuration updates
- Documentation changes

### Use Copilot Delegation For:
- Multi-file architectural changes
- Complex refactoring
- Large feature implementations
- When unsure about best approach
- Time-consuming boilerplate

## 💡 Pro Tips

### Tip 1: Be Specific
❌ "Fix the code"
✅ "Fix the memory leak in app.js line 42 in PR #123 in myorg/myrepo"

### Tip 2: Provide Context
Include:
- Repository name (owner/repo)
- Issue/PR numbers
- Branch names
- Specific requirements

### Tip 3: Iterate
Continue the conversation:
```
User: Add error handling to that function
Architect: [Updates the code]

User: Also add unit tests
Architect: [Adds tests]
```

### Tip 4: Trust the Decision
The agent knows when to implement vs. delegate. Trust its judgment!

### Tip 5: Always Review
Never merge without reviewing the changes, whether from agent or Copilot.

## 🐛 Quick Troubleshooting

### "Can't find repository"
→ Check you provided correct `owner/repository` format

### "Tool not available"
→ Run `orchestrate tools list | grep github-copilot` to verify tools

### "Copilot assignment failed"
→ Ensure GitHub Copilot is enabled for your repository

### "Agent stopped mid-response"
→ Hit token limit. Break task into smaller steps.

## 🔧 Quick Commands

```bash
# Setup
./scripts/setup-architect.sh

# Deploy
orchestrate agents deploy -n architect

# Chat
orchestrate agents chat -n architect

# List agents
orchestrate agents list

# Remove agent
orchestrate agents remove --name architect

# Update agent
orchestrate agents remove --name architect
orchestrate agents import -f agents/architect.yaml
orchestrate agents deploy -n architect

# Check tools
orchestrate tools list | grep github-copilot
```

## 📚 Learn More

- **Full Documentation**: See `ARCHITECT_README.md`
- **Agent Config**: See `agents/architect.yaml`
- **Best Practices**: See `knowledge/agent-creation-guide.txt`

## 🎯 Example Session

```
$ orchestrate agents chat -n architect

You: Help me implement issue #42 in acme/webapp. 
     It's about adding user profile editing.

Architect:
🎯 Task Analysis
Implementing user profile editing from issue #42

🔍 Investigation
Reading issue #42...
Examining files: 
- api/routes/users.js
- frontend/components/Profile.jsx
- models/User.js

📋 Implementation Plan
1. Add PUT endpoint /api/users/:id
2. Create ProfileEdit component
3. Add validation for profile fields
4. Update user model with new fields

🛠️ Execution
Straightforward feature, implementing directly.

Creating files...
✓ Updated api/routes/users.js
✓ Created frontend/components/ProfileEdit.jsx
✓ Updated models/User.js
✓ Created tests/profile.test.js

Creating pull request...

✅ Results
Created PR #124: Add user profile editing feature
https://github.com/acme/webapp/pull/124

Files changed: 4
- api/routes/users.js (+45, -2)
- frontend/components/ProfileEdit.jsx (+120, new)
- models/User.js (+15, -0)
- tests/profile.test.js (+65, new)

📝 Next Steps
1. Review PR #124
2. Run tests: npm test
3. Test manually in dev environment
4. Merge when approved
```

## ✨ Ready to Build!

```bash
./scripts/setup-architect.sh
orchestrate agents deploy -n architect
orchestrate agents chat -n architect
```

Start with: "Help me implement issue #[number] in owner/repository"

🏗️ **Happy coding with your AI Architect!**

---

Need help? Check `ARCHITECT_README.md` for detailed documentation.

