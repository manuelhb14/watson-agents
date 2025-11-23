# Code Architect Agent

> **Expert software architect that develops features, fixes bugs, and modifies code using GitHub Copilot tools**

## 🎯 Overview

The **Code Architect** is an AI agent designed to act as your software development partner. It can write code directly, modify existing implementations, develop new features, fix bugs, and intelligently delegate complex tasks to GitHub Copilot when needed. The agent combines direct code manipulation capabilities with strategic delegation to provide the best solution for any development task.

### Key Capabilities

- ✅ **Feature Development**: Implement new features from issue descriptions
- ✅ **Bug Fixing**: Fix bugs in existing code and pull requests
- ✅ **Code Modification**: Update and refactor existing code
- ✅ **Pull Request Management**: Create, update, and review PRs
- ✅ **Intelligent Delegation**: Assign complex tasks to GitHub Copilot
- ✅ **Code Analysis**: Examine codebases to understand structure and patterns
- ✅ **Direct Implementation**: Write and push code changes directly

## 🏗️ Architecture

### Decision-Making Strategy

The Architect uses a smart decision-making process to choose between:

1. **Direct Implementation**: For straightforward changes (<3 files, clear requirements)
2. **Delegation to Copilot**: For complex architectural changes

```
User Request
     ↓
Analyze Requirements
     ↓
Read Existing Code
     ↓
  Decision Point
     ├─→ Simple? → Implement Directly
     └─→ Complex? → Delegate to Copilot
```

### Tool Categories

**Reading & Analysis (10 tools)**
- Issue and PR reading
- File content retrieval
- Code search
- Commit history

**Code Writing (4 tools)**
- Single file updates
- Multi-file pushes
- File deletion
- Branch creation

**PR Management (7 tools)**
- PR creation/updates
- Review comments
- Copilot review requests
- PR merging

**Delegation (1 tool)**
- Assign issue to Copilot

## 🚀 Quick Start

### Prerequisites

- watsonx Orchestrate ADK installed
- GitHub Copilot MCP tools configured
- GitHub connection set up

### Installation

```bash
# Run the setup script
./scripts/setup-architect.sh

# Deploy the agent
orchestrate agents deploy -n architect

# Test the agent
orchestrate agents chat -n architect
```

## 📚 Usage Examples

### Example 1: Implement a New Feature

```
User: Help me implement the feature described in issue #42 in myorg/myrepo. 
It's about adding a new API endpoint for user preferences.

Architect:
🎯 Task Analysis
Implementing user preferences API endpoint from issue #42

🔍 Investigation
[Reads issue #42, examines existing API structure, finds related files]

📋 Implementation Plan
1. Create new endpoint handler in api/routes/users.js
2. Add preferences schema to models/user.js
3. Create database migration for preferences column
4. Add tests in tests/api/users.test.js

🛠️ Execution
This is a straightforward feature with clear requirements. Implementing directly.
[Creates/updates files using push_files]
[Creates pull request]

✅ Results
Created PR #123: Add user preferences API endpoint
https://github.com/myorg/myrepo/pull/123

📝 Next Steps
- Review the PR for approval
- Run tests to verify functionality
- Deploy to staging for integration testing
```

### Example 2: Fix Bugs in a Pull Request

```
User: There are bugs in PR #456 in myorg/myrepo. Can you fix them?

Architect:
🎯 Task Analysis
Analyzing PR #456 for bugs and issues

🔍 Investigation
[Reads PR details, examines changed files]
Found issues:
- Memory leak in event listener (line 42)
- Missing error handling (line 78)
- Race condition in async function (line 103)

📋 Implementation Plan
The race condition fix requires careful analysis of concurrent operations.

🛠️ Execution
Direct fixes for memory leak and error handling.
Delegating race condition fix to GitHub Copilot for expert analysis.

[Fixes simple issues directly]
[Adds comment with @copilot asking to fix race condition]

✅ Results
- Fixed memory leak and error handling directly
- Asked @copilot to fix race condition in comment
- Copilot will create child PR with the fix

📝 Next Steps
- Monitor Copilot's child PR
- Review and merge child PR when ready
- Original PR will then be safe to merge
```

### Example 3: Delegate Complex Task to Copilot

```
User: Issue #789 in myorg/myrepo needs implementation. It's about 
refactoring the entire authentication system to support OAuth2.

Architect:
🎯 Task Analysis
OAuth2 authentication system refactoring - large architectural change

🔍 Investigation
[Reads issue, examines current auth implementation]
This affects 15+ files across multiple modules:
- auth/
- middleware/
- models/
- config/
- tests/

📋 Implementation Plan
This is a complex architectural change requiring:
- Deep codebase understanding
- Consistent changes across many files
- Security best practices
- Backward compatibility

🛠️ Execution
Delegating to GitHub Copilot for comprehensive implementation.

[Assigns issue to Copilot with detailed context]

✅ Results
Assigned issue #789 to @github/copilot
Copilot will create a PR with the OAuth2 implementation.

📝 Next Steps
- Monitor Copilot's progress via GitHub
- Review the PR when Copilot completes it
- Provide feedback if changes are needed
- Test thoroughly before merging
```

## 🛠️ Available Tools

### Direct Implementation Tools

| Tool | Purpose |
|------|---------|
| `create_or_update_file` | Create new file or update existing single file |
| `push_files` | Push multiple files in one commit (preferred for multi-file) |
| `delete_file` | Remove obsolete files |
| `create_branch` | Create new branch for changes |
| `create_pull_request` | Submit changes as PR |

### Delegation Tools

| Tool | Purpose |
|------|---------|
| `assign_copilot_to_issue` | Assign entire issue to GitHub Copilot |
| `add_comment_to_pending_review` | Add review comment or ask @copilot to make changes |
| `request_copilot_review` | Request Copilot to review PR |

### Analysis Tools

| Tool | Purpose |
|------|---------|
| `issue_read` | Read issue details |
| `pull_request_read` | Read PR details |
| `get_file_contents` | Get file or directory contents |
| `search_code` | Search for code patterns |
| `list_commits` | Review commit history |

## 🎨 Starter Prompts

The agent comes with 3 pre-configured starter prompts:

1. **Implement New Feature**
   - Develops a feature from an issue
   - Analyzes requirements and chooses implementation strategy

2. **Fix PR Bugs**
   - Reviews PR for bugs
   - Fixes directly or delegates to Copilot

3. **Develop Code**
   - Writes new code from scratch
   - Analyzes codebase for patterns and structure

## 🧠 Decision-Making Guide

### Implement Directly When:

- ✅ Changes affect 1-3 files
- ✅ Requirements are clear and specific
- ✅ Bug has obvious solution
- ✅ Simple utility functions or helpers
- ✅ Configuration changes
- ✅ Documentation updates

### Delegate to Copilot When:

- 🔄 Complex feature spanning many files
- 🔄 Architectural refactoring needed
- 🔄 Uncertain implementation approach
- 🔄 Maintaining consistency across large codebase
- 🔄 Time-consuming boilerplate generation
- 🔄 Complex algorithm implementation

## ⚙️ Configuration

### Agent Settings

```yaml
temperature: 0.3  # Low for consistent, technical responses
max_tokens: 2048  # Maximum for Llama 3.2 90B
style: react      # Reasoning and action pattern
```

### LLM Model

Uses `watsonx/meta-llama/llama-3-2-90b-vision-instruct`:
- **Context Window**: 128,000 tokens (input)
- **Max Output**: 2,048 tokens (includes tool calls)
- **Best for**: Technical tasks requiring precision

## 🔧 Customization

### Modify Instructions

To customize the agent's behavior, edit `agents/architect.yaml`:

```yaml
instructions: |
  # Add custom instructions here
  # Example: Focus only on Python files
  # Example: Always use specific code style
  # Example: Prioritize test coverage
```

### Add More Tools

The agent uses 24 GitHub Copilot tools. To add more:

```yaml
tools:
  - github-copilot:new_tool_name
```

### Adjust Temperature

For different behavior:
- **0.1-0.2**: Very deterministic (production critical code)
- **0.3-0.4**: Balanced (current setting)
- **0.5-0.6**: More creative solutions

## 🐛 Troubleshooting

### Issue: Agent can't find files

**Solution**: Check repository and branch names
```
Ensure you provide: owner/repository and correct branch
Example: "in myorg/myrepo on branch feature/new-api"
```

### Issue: Tool call fails

**Solution**: Verify GitHub Copilot tools are available
```bash
orchestrate tools list | grep github-copilot
```

### Issue: Copilot delegation not working

**Solution**: Check that `assign_copilot_to_issue` is enabled for your repo
- Go to repository settings
- Enable GitHub Copilot coding agent
- Ensure proper permissions

### Issue: Agent stops mid-response

**Solution**: Response hit 2,048 token limit
- Agent will try to be more concise
- For very complex tasks, break into multiple steps

### Issue: Can't create pull requests

**Solution**: Check GitHub connection credentials
```bash
orchestrate connections list
# Verify github connection exists and has proper credentials
```

## 📖 Best Practices

### 1. Provide Clear Context

❌ **Bad**: "Fix the bug"
✅ **Good**: "Fix the memory leak in PR #123 in myorg/myrepo"

### 2. Specify Repository Details

Always include:
- Owner/repository name
- Issue or PR number
- Branch name (if not default)

### 3. Review Generated Code

- Always review PRs created by the agent
- Test changes thoroughly
- Verify edge cases

### 4. Use for Appropriate Tasks

**Good Uses:**
- Feature implementation
- Bug fixes
- Code refactoring
- PR reviews

**Not Ideal For:**
- Deployments (use CI/CD)
- Database migrations (review carefully)
- Security-critical changes (manual review required)

### 5. Monitor Delegated Tasks

When agent delegates to Copilot:
- Check GitHub for Copilot's PR
- Review carefully
- Provide feedback via comments
- Agent can iterate on Copilot's work

## 🔐 Security Considerations

### Code Review Required

- **Never** merge agent-created PRs without review
- Verify security implications
- Check for sensitive data exposure
- Test authentication/authorization changes

### Credentials

- Agent uses GitHub connection from watsonx Orchestrate
- No credentials stored in agent configuration
- Uses least-privilege access model

### Audit Trail

All changes are traceable:
- Git commits show changes
- PRs provide review history
- Copilot assignments are logged
- Tool calls are logged by watsonx Orchestrate

## 🚀 Advanced Usage

### Multi-Step Workflows

The agent can handle complex workflows:

```
1. Read issue requirements
2. Analyze existing codebase
3. Search for similar patterns
4. Implement changes across multiple files
5. Create comprehensive PR
6. Request Copilot review of PR
7. Address review comments
```

### Iterative Development

Continue the conversation to iterate:

```
User: The implementation looks good but can you add error handling?
Architect: [Updates the PR with error handling]

User: Can you also add unit tests?
Architect: [Adds unit tests to the PR]
```

### Working with Copilot's Output

Review and improve Copilot's work:

```
User: Review the PR that Copilot created and suggest improvements
Architect: [Analyzes Copilot's PR, provides feedback, suggests changes]
```

## 🎓 Learning Resources

### Understanding the Agent

- Review `agents/architect.yaml` for full configuration
- Check `knowledge/agent-creation-guide.txt` for best practices
- See other agents (`code-reviewer.yaml`, `sentinel.yaml`) for patterns

### GitHub Copilot Documentation

- [GitHub Copilot Coding Agent](https://docs.github.com/en/copilot/using-github-copilot/asking-github-copilot-questions-in-your-ide)
- [Assigning Copilot to Issues](https://docs.github.com/en/copilot/using-github-copilot/creating-a-pull-request)
- [Copilot PR Reviews](https://docs.github.com/en/copilot/using-github-copilot/code-review)

### watsonx Orchestrate

- [Agent Development Kit](https://ibm.github.io/watsonx-orchestrate-adk/)
- [Agent Configuration](https://ibm.github.io/watsonx-orchestrate-adk/agents/)
- [Tool Integration](https://ibm.github.io/watsonx-orchestrate-adk/tools/)

## 🔄 Updates and Maintenance

### Updating the Agent

```bash
# Remove old version
orchestrate agents remove --name architect

# Reimport updated version
orchestrate agents import -f agents/architect.yaml

# Redeploy
orchestrate agents deploy -n architect
```

### Version History

- **v1.0** (Current): Initial release with direct implementation and delegation

### Roadmap

Potential future enhancements:
- Integration with more MCP tools
- Enhanced code analysis capabilities
- Support for more programming languages
- Integration with CI/CD pipelines
- Code quality metrics and reporting

## 💬 Support

### Getting Help

1. Check this README first
2. Review `knowledge/agent-creation-guide.txt`
3. Check watsonx Orchestrate documentation
4. Review agent logs for errors

### Common Questions

**Q: When should I use this agent vs. GitHub Copilot directly?**
A: Use this agent when you want an AI to make decisions about implementation strategy, manage the development workflow, and handle multi-step tasks. Use Copilot directly for quick code suggestions while coding.

**Q: Can the agent work on private repositories?**
A: Yes, as long as your GitHub connection has access to the private repository.

**Q: Does the agent support languages other than JavaScript?**
A: Yes! The agent works with any language. It reads and writes code files regardless of language.

**Q: How much does it cost?**
A: Token usage depends on task complexity. Most tasks use 1,000-5,000 tokens. Monitor usage in watsonx Orchestrate.

**Q: Can I use multiple agents together?**
A: Yes! The Architect can work with Code Reviewer, Sentinel, and other agents for comprehensive workflows.

## 📄 License

This agent configuration is part of the watsonx-agents repository.

## 🙏 Acknowledgments

Built with:
- IBM watsonx Orchestrate ADK
- GitHub Copilot MCP Tools
- Llama 3.2 90B Vision Instruct

---

**Ready to start building?**

```bash
./scripts/setup-architect.sh
orchestrate agents deploy -n architect
orchestrate agents chat -n architect
```

🏗️ Happy coding with your AI Architect!

