# CFO Agent - Quick Start Guide

## One-Command Setup

```bash
bash scripts/setup-cfo.sh && orchestrate agents deploy -n cfo
```

That's it! The CFO agent is now ready to use.

---

## What Does It Do?

The CFO agent analyzes the **financial impact** of code changes:

- 💰 Calculate costs of PRs and AI features
- 🤖 Estimate token usage and billing
- 📈 Analyze user retention impact
- 💡 Provide cost optimization recommendations
- 🎯 Calculate ROI for features

---

## Quick Test

```bash
orchestrate agents chat -n cfo
```

Try these prompts:

1. **PR Cost Analysis**
   ```
   Analyze the financial impact of pull request #123 in owner/repo
   ```

2. **AI Feature Cost Estimation**
   ```
   Estimate costs for the AI feature in issue #456 at 10,000 users
   ```

3. **Retention Analysis**
   ```
   Review recent PRs in owner/repo and assess retention impact
   ```

---

## Example Output

```
## 💰 Financial Impact Analysis

### 📊 Summary
- Total Estimated Cost: $1,250
- Monthly Projection: $9,000/month
- Cost per User: $0.90/user/month
- Retention Impact: +5%
- Revenue Impact: +$15,000/month

### 💡 Recommendations
✅ Approve - Strong ROI (450% in 12 months)

### Cost Optimization
1. Implement caching (-30% tokens)
2. Set usage limits
3. Optimize prompts
```

---

## Key Features

| Feature | What It Does |
|---------|-------------|
| **PR Analysis** | Calculate cost and retention impact of code changes |
| **AI Cost Estimation** | Project token usage at different scales |
| **ROI Calculation** | Estimate return on investment |
| **Model Comparison** | Compare Llama vs GPT-4 vs GPT-3.5 costs |
| **Risk Assessment** | Evaluate financial and technical risks |
| **Budget Projection** | Project monthly burn rate |

---

## Prerequisites

The setup script handles these automatically:

- ✅ Calculator tools (add, subtract, multiply, divide, etc.)
- ✅ CFO financial constants knowledge base
- ✅ GitHub Copilot MCP toolkit (for code analysis)

---

## Manual Setup

If you prefer manual setup:

```bash
# 1. Import calculator tools
orchestrate tools import -k native -f tools/calculator.py

# 2. Import knowledge base
orchestrate knowledge-bases import -f knowledge/cfo-financial-kb.yaml

# 3. Import agent
orchestrate agents import -f agents/cfo.yaml

# 4. Deploy
orchestrate agents deploy -n cfo
```

---

## Common Use Cases

### 1. Before Approving a PR
```
Analyze PR #789 in acme-corp/api-server and tell me if we should approve it from a financial perspective
```

### 2. Planning an AI Feature
```
We're adding an AI chatbot. Estimate costs at 5K, 25K, and 100K users. What's the most cost-effective approach?
```

### 3. Comparing Models
```
Compare costs between Llama 3.2 90B and GPT-4 for our document analysis feature
```

### 4. Sprint Planning
```
Review all issues labeled "AI-feature" and estimate total sprint cost
```

### 5. Budget Review
```
Analyze all PRs merged last month and compare to our $10,000 monthly budget
```

---

## Decision Framework

The CFO agent uses clear thresholds:

| Recommendation | Criteria |
|----------------|----------|
| ✅ **Approve** | Cost < $0.10/user, ROI > 200%, Low risk |
| ⚠️ **Caution** | Cost $0.10-0.50/user, ROI > 100%, Medium risk |
| ❌ **Review** | Cost > $0.50/user, ROI < 100%, High risk |

---

## Knowledge Base

Contains real-world financial data:

- **AI Model Pricing**: Llama 3.2 90B, GPT-4, GPT-3.5
- **Infrastructure Costs**: Vercel, Supabase, GitHub Actions
- **Retention Benchmarks**: SaaS industry standards
- **Financial Formulas**: Token costs, ROI, LTV calculations
- **Decision Thresholds**: When to optimize or approve

**Update quarterly**: Edit `knowledge/cfo-financial-constants.txt`

---

## Integration Examples

### With Slack
```
Review PR #234 and send summary to #engineering if cost exceeds $1,000/month
```

### With Other Agents
- **Code Architect**: Implements features → **CFO**: Validates cost
- **Code Reviewer**: Checks quality → **CFO**: Estimates retention impact
- **Sentinel**: Monitors production → **CFO**: Tracks actual vs. projected costs

---

## Tools Used

| Category | Tools |
|----------|-------|
| **GitHub** | Read PRs, issues, files, search code |
| **Calculator** | Add, subtract, multiply, divide, percentage |
| **Infrastructure** | Vercel deployments, Supabase usage |
| **Communication** | Slack messages |

**Total**: 19 tools

---

## Troubleshooting

### "Calculator tools not found"
```bash
orchestrate tools import -k native -f tools/calculator.py
```

### "Cannot access PR"
Check GitHub connection:
```bash
orchestrate connections list | grep github
```

### "Knowledge base query failed"
Re-import:
```bash
orchestrate knowledge-bases import -f knowledge/cfo-financial-kb.yaml
```

### Estimates seem off
Update constants in `knowledge/cfo-financial-constants.txt` with your actual data

---

## Advanced Usage

### Multi-PR Analysis
```
Compare financial impact of PRs #100, #101, and #102 in owner/repo
```

### Feature Prioritization
```
Compare ROI of these three features: [list issues]. Which should we build first?
```

### Cost Optimization
```
Analyze all AI features in owner/repo and recommend cost optimizations
```

---

## Limitations

**Simulated Data:**
- Uses industry benchmarks (not real-time data)
- Estimates marked as "projected"
- Typical accuracy: ±25-40%

**Recommendation:** Track actual costs and update knowledge base quarterly

---

## Next Steps

1. **Test with Real PRs**: Use your actual repository data
2. **Update Constants**: Add your specific pricing and metrics
3. **Integrate into Workflow**: Add to PR review process
4. **Track Accuracy**: Compare predictions vs. actuals
5. **Optimize**: Implement CFO recommendations

---

## Resources

- **Full Guide**: `agents/CFO_README.md`
- **Summary**: `CFO_SUMMARY.md`
- **Knowledge Base**: `knowledge/cfo-financial-constants.txt`
- **Setup Script**: `scripts/setup-cfo.sh`

---

## Quick Reference Card

```
┌─────────────────────────────────────────────────┐
│           CFO AGENT QUICK REFERENCE             │
├─────────────────────────────────────────────────┤
│                                                 │
│  Setup:    bash scripts/setup-cfo.sh            │
│  Deploy:   orchestrate agents deploy -n cfo     │
│  Test:     orchestrate agents chat -n cfo       │
│                                                 │
│  Use Cases:                                     │
│  • Analyze PR #123 in owner/repo                │
│  • Estimate costs at 10K users                  │
│  • Review retention impact                      │
│  • Compare model costs                          │
│  • Project monthly budget                       │
│                                                 │
│  Output:                                        │
│  • Total cost & monthly projection              │
│  • Cost per user                                │
│  • Retention & revenue impact                   │
│  • ROI calculation                              │
│  • Recommendations (✅/⚠️/❌)                    │
│                                                 │
│  Update KB:                                     │
│  Edit: knowledge/cfo-financial-constants.txt    │
│  Import: orchestrate knowledge-bases import -f  │
│          knowledge/cfo-financial-kb.yaml        │
│                                                 │
└─────────────────────────────────────────────────┘
```

---

**Ready to analyze costs? Start with:**

```bash
orchestrate agents chat -n cfo
```

Then ask: *"Analyze the financial impact of pull request #[number] in [owner]/[repo]"*

---

**Happy Financial Analysis!** 💰📊

