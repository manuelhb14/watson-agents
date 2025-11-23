# Master Orchestrator - Quick Start Guide

> **Get started with the Master Orchestrator in 5 minutes**

---

## What is the Master Orchestrator?

The Master Orchestrator is an AI agent that coordinates four specialized agents:
- 🔍 **Code Reviewer** - Code quality and best practices
- 🛡️ **Sentinel** - Security vulnerabilities
- 🏗️ **Architect** - Feature implementation and bug fixes
- 💰 **CFO** - Cost analysis and financial impact

It intelligently routes tasks, tracks progress, and synthesizes results.

---

## Prerequisites

✅ IBM watsonx Orchestrate ADK installed  
✅ Four collaborator agents imported and deployed:
- `code_reviewer`
- `sentinel`
- `architect`
- `cfo`

---

## Quick Setup

### One-Command Setup

```bash
./scripts/setup-orchestrator.sh
```

This will:
1. Check for required agents
2. Import knowledge base
3. Import orchestrator agent

### Deploy

```bash
orchestrate agents deploy -n orchestrator
```

### Test

```bash
orchestrate agents chat -n orchestrator
```

---

## Common Use Cases

### 1. Comprehensive PR Review

**Prompt:**
```
Perform a comprehensive review of pull request #123 in owner/repo
```

**What happens:**
- Code Reviewer checks quality
- Sentinel audits security
- CFO estimates costs
- Orchestrator synthesizes all results

**Time:** ~60-90 seconds

---

### 2. Implement Feature with Review

**Prompt:**
```
Implement the feature described in issue #456 in owner/repo, 
then review it for quality and security
```

**What happens:**
1. Architect implements feature
2. Code Reviewer checks quality
3. Sentinel audits security
4. Orchestrator combines feedback

**Time:** ~180-240 seconds

---

### 3. Security Audit & Fix

**Prompt:**
```
Find and fix all security vulnerabilities in pull request #789 in owner/repo
```

**What happens:**
1. Sentinel finds vulnerabilities
2. Architect fixes them
3. Sentinel verifies fixes
4. CFO estimates cost impact

**Time:** ~240-360 seconds

---

## When to Use What

### Use the Orchestrator for:
✅ Comprehensive reviews (quality + security + cost)  
✅ Feature implementation with auto-review  
✅ Complex multi-step workflows  
✅ Executive decision-making  

### Use Individual Agents for:
- Simple code quality review → `code_reviewer`
- Security audit only → `sentinel`
- Just implement feature → `architect`
- Cost analysis only → `cfo`

---

## Understanding the Output

The Orchestrator provides:

### 1. Orchestration Plan
```
## 📋 Orchestration Plan
Agents Involved:
- Code Reviewer: Quality analysis
- Sentinel: Security audit
- CFO: Cost estimation

Delegation Strategy: Parallel
Estimated Time: 90 seconds
```

### 2. Live Whiteboard
```
📋 ORCHESTRATION WHITEBOARD
✅ Code Reviewer - Completed
⏳ Sentinel - In Progress
⏸️  CFO - Pending

Progress: 33% (1/3 completed)
```

### 3. Synthesized Results
```
## 📊 Synthesized Results

Executive Summary:
[Combined insights from all agents]

Priority Action Items:
1. 🔴 CRITICAL: Fix SQL injection
2. 🟡 HIGH: Refactor payment logic
3. 🔵 MEDIUM: Improve test coverage

Final Recommendation: ✅ Approve with changes
```

---

## Quick Commands

```bash
# Deploy orchestrator
orchestrate agents deploy -n orchestrator

# Chat with orchestrator
orchestrate agents chat -n orchestrator

# Update orchestrator
orchestrate agents remove --name orchestrator
orchestrate agents import -f agents/orchestrator.yaml
orchestrate agents deploy -n orchestrator

# Check status
orchestrate agents list
```

---

## Troubleshooting

### "Agent [name] not found"
**Fix:** Import missing collaborator agent
```bash
orchestrate agents import -f agents/[agent-name].yaml
orchestrate agents deploy -n [agent-name]
```

### Slow response
**Reason:** Complex workflows take time  
**Solution:** For urgent tasks, use specific agent directly

### Wrong agent selected
**Fix:** Be more specific in your request  
**Example:** Instead of "review code" → "review PR #123 for security"

---

## Example Session

```bash
$ orchestrate agents chat -n orchestrator

> Perform a comprehensive review of pull request #123 in acme/webapp

🎯 Task Orchestration
Request: Comprehensive review of PR #123
Task ID: TASK-20250123-143022
Complexity: Complex

📋 Orchestration Plan
Agents Involved:
- Code Reviewer: Quality analysis
- Sentinel: Security audit
- CFO: Cost impact

Delegation Strategy: Parallel
Estimated Time: 90 seconds

📋 ORCHESTRATION WHITEBOARD
✅ Code Reviewer - Completed (Quality: 85/100)
✅ Sentinel - Completed (2 security issues found)
✅ CFO - Completed (Cost: $45/month)

📊 Synthesized Results

Executive Summary:
Good code quality with minor issues. CRITICAL security vulnerabilities 
found that must be fixed before merge. Moderate cost increase.

Priority Action Items:
1. 🔴 CRITICAL: Fix SQL injection (lines 145, 203)
2. 🔴 CRITICAL: Add auth check to /api/payment
3. 🟡 HIGH: Refactor payment processor
4. 🔵 MEDIUM: Improve error handling

Final Recommendation: ❌ DO NOT MERGE until critical issues fixed
```

---

## Next Steps

1. **Read Full Documentation**: `agents/ORCHESTRATOR_README.md`
2. **Learn Agent Patterns**: `knowledge/orchestration-guide.txt`
3. **Explore Collaborators**: Read individual agent READMEs
4. **Try Complex Workflows**: Experiment with sequential and conditional patterns

---

## Key Concepts

- **Parallel Delegation**: Multiple agents work simultaneously (fast)
- **Sequential Delegation**: Agents work in order (logical flow)
- **Whiteboard**: Real-time status tracking
- **Synthesis**: Combined results from multiple agents
- **Conflict Resolution**: Orchestrator decides when agents disagree

---

## Tips

💡 **Be specific** - "Review PR #123 for security" beats "check the code"  
💡 **Use parallel** - For independent tasks, request comprehensive review  
💡 **Trust synthesis** - Orchestrator resolves conflicts intelligently  
💡 **Check whiteboard** - Monitor progress in real-time  
💡 **Deploy all agents** - Orchestrator needs all four collaborators  

---

**Ready to orchestrate? Start chatting!**

```bash
orchestrate agents chat -n orchestrator
```

---

Built with IBM watsonx Orchestrate ADK | Version 1.0 | November 2025

