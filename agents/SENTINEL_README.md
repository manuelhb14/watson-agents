# Sentinel Security Agent

A specialized AI-powered security agent that analyzes code for vulnerabilities, monitors deployment logs, and protects applications from common security threats.

## Features

### 🛡️ Core Capabilities

- **SQL Injection Detection**: Scans code for SQL injection vulnerabilities
- **Authentication Analysis**: Reviews authentication and authorization implementations
- **Deployment Monitoring**: Analyzes Vercel deployment logs for security issues
- **Vulnerability Assessment**: Identifies OWASP Top 10 vulnerabilities
- **Security Remediation**: Provides actionable fixes with secure code examples

### 🎯 Security Focus Areas

#### 1. SQL Injection Detection

Identifies dangerous patterns:
- String concatenation in SQL queries
- Unparameterized database queries
- Dynamic SQL without proper escaping
- Raw SQL execution with user input
- Template literals in SQL statements

Recognizes safe patterns:
- Parameterized queries / prepared statements
- ORM usage with sanitization
- Stored procedures with parameters
- Input validation and escaping

#### 2. Authentication & Authorization

Detects security holes:
- Missing authentication on endpoints
- Weak password storage (plaintext, MD5, SHA1)
- Insecure session management
- Authorization bypass vulnerabilities (IDOR)
- Hardcoded credentials and API keys
- JWT token misconfigurations
- Privilege escalation risks
- Missing rate limiting

#### 3. Deployment Log Analysis

Monitors for:
- Dependency vulnerability warnings
- Security-related build failures
- Exposed secrets or environment variables
- SSL/TLS certificate issues
- CORS misconfigurations
- CSP (Content Security Policy) violations
- Suspicious runtime errors

### 📚 Knowledge Base

The agent has access to the **Company Code Requirements** knowledge base, which includes:

- Security best practices
- Authentication standards
- Input validation requirements
- Database security guidelines
- Dependency management
- Secrets management
- API security standards

### 🛠️ Available Tools

The agent can use the following tools:

#### GitHub Copilot MCP Tools
1. **search_code** - Find security-sensitive code patterns
2. **get_file_contents** - Examine specific files for vulnerabilities
3. **list_commits** - Review commit history for security changes
4. **pull_request_read** - Analyze PRs for security issues
5. **list_pull_requests** - List PRs for review

#### Vercel MCP Tools
1. **get_deployment_build_logs** - Analyze build logs for security warnings
2. **list_deployments** - Get deployment history
3. **get_deployment** - Get specific deployment details
4. **get_project** - Get project configuration
5. **list_projects** - List all projects

## Setup

### Prerequisites

1. **GitHub Connection**: GitHub Copilot MCP toolkit configured
2. **Vercel Connection**: Vercel MCP toolkit configured
3. **GitHub Token**: Valid GitHub personal access token with repo access
4. **Vercel Token**: Valid Vercel API token

### Quick Setup

Run the automated setup script:

```bash
bash scripts/setup-sentinel.sh
```

This script will:
1. Import the company code requirements knowledge base
2. Check and configure Vercel MCP connection
3. Verify GitHub Copilot connection
4. Import the sentinel security agent
5. Provide next steps for deployment

### Manual Setup

If you prefer manual setup:

**Step 1: Import Knowledge Base**

```bash
orchestrate knowledge-bases import -f knowledge/code-requirements-kb.yaml
```

**Step 2: Import Vercel Connection**

```bash
orchestrate connections import -f connections/vercel.yaml
orchestrate connections set-credentials --app-id vercel_mcp
```

**Step 3: Import Agent**

```bash
orchestrate agents import -f agents/sentinel.yaml
```

**Step 4: Deploy Agent**

```bash
orchestrate agents deploy -n sentinel
```

## Usage

### Starting a Security Analysis

```bash
orchestrate agents chat -n sentinel
```

### Example Prompts

#### Scan for SQL Injection Vulnerabilities
```
Scan the repository owner/myrepo for SQL injection vulnerabilities in database queries
```

#### Review Authentication Security
```
Review authentication and authorization implementation in owner/myrepo for security holes
```

#### Analyze Deployment Logs
```
Analyze the latest Vercel deployment logs for my-project for security warnings and vulnerabilities
```

#### Comprehensive Security Audit
```
Perform a complete security audit of owner/myrepo including SQL injection checks, 
authentication review, and analysis of the latest 3 Vercel deployments
```

#### Check Specific Files
```
Review the file src/api/users.js for SQL injection and authentication vulnerabilities
```

#### Monitor Recent Deployments
```
Check the last 5 Vercel deployments for security-related errors or warnings
```

### Starter Prompts

The agent provides three quick-start prompts:

1. **Scan for SQL Injection**: Detect SQL injection vulnerabilities in codebase
2. **Review Authentication Security**: Analyze authentication and authorization code
3. **Analyze Vercel Deployment Logs**: Check recent deployments for security issues

## Output Format

The Sentinel agent provides structured security reports:

### Report Structure

```
**Executive Summary**: High-level overview of security posture

**Critical Issues 🚨**: Immediate vulnerabilities
- Vulnerability type
- Potential impact
- Remediation steps

**High Priority 🔴**: Serious concerns

**Medium Priority 🟡**: Important but not immediately exploitable

**Low Priority 🔵**: Minor improvements

**Deployment Log Findings 📋**: Issues from Vercel logs

**Secure Practices ✅**: Good security measures observed

**Remediation Plan**: Top 3-5 actionable steps prioritized by severity
```

### Code Example Format

For each vulnerability, the agent shows:

❌ **Vulnerable Code:**
```
const query = `SELECT * FROM users WHERE id = ${userId}`;
db.execute(query);
```

✅ **Secure Alternative:**
```
const query = 'SELECT * FROM users WHERE id = ?';
db.execute(query, [userId]);
```

## Security Severity Levels

### 🚨 Critical
- Immediate exploitation possible
- High impact (data breach, system compromise)
- Requires urgent remediation
- Examples: SQL injection, hardcoded credentials, authentication bypass

### 🔴 High Priority
- Exploitation likely with effort
- Significant impact
- Should be fixed soon
- Examples: weak password hashing, missing authorization checks

### 🟡 Medium Priority
- Exploitation requires specific conditions
- Moderate impact
- Should be addressed in next sprint
- Examples: missing rate limiting, weak session configuration

### 🔵 Low Priority
- Difficult to exploit or low impact
- Good-to-fix improvements
- Can be scheduled for future work
- Examples: security headers, verbose error messages

## Best Practices

### For SQL Injection Prevention

✅ **DO:**
- Use parameterized queries / prepared statements
- Use ORM with proper sanitization
- Validate and sanitize all user input
- Use stored procedures with parameters
- Apply principle of least privilege to database users

❌ **DON'T:**
- Concatenate user input into SQL strings
- Use template literals with user data in SQL
- Trust client-side input validation alone
- Use dynamic SQL without escaping
- Grant excessive database permissions

### For Authentication Security

✅ **DO:**
- Use bcrypt, argon2, or scrypt for password hashing
- Implement multi-factor authentication (MFA)
- Use secure session management
- Implement proper authorization checks
- Use environment variables for secrets
- Implement rate limiting on auth endpoints
- Use strong JWT secret keys with expiration

❌ **DON'T:**
- Store passwords in plaintext
- Use weak hashing algorithms (MD5, SHA1)
- Hardcode credentials or API keys
- Skip authorization checks
- Trust user roles from client-side
- Allow unlimited login attempts
- Use predictable session IDs

### For Deployment Security

✅ **DO:**
- Keep dependencies up to date
- Monitor deployment logs regularly
- Use environment variables for secrets
- Configure proper CORS policies
- Implement Content Security Policy
- Use HTTPS with valid certificates
- Review security warnings immediately

❌ **DON'T:**
- Ignore dependency vulnerability warnings
- Expose environment variables in logs
- Use permissive CORS configurations
- Skip SSL/TLS certificate validation
- Commit secrets to version control
- Ignore build warnings

## Configuration

The agent is configured with:

```yaml
llm: watsonx/meta-llama/llama-3-2-90b-vision-instruct
temperature: 0.3  # Lower temperature for consistent security analysis
max_tokens: 2048
```

Lower temperature ensures focused, reliable security analysis with minimal hallucinations.

## Troubleshooting

### Agent Cannot Access Vercel Logs

**Issue**: Agent cannot retrieve deployment logs

**Solution**:
1. Verify Vercel connection is configured:
   ```bash
   orchestrate connections list | grep vercel_mcp
   ```
2. Check credentials are set:
   ```bash
   orchestrate connections set-credentials --app-id vercel_mcp
   ```
3. Ensure Vercel API token has proper permissions

### Agent Cannot Find Code

**Issue**: Agent cannot locate specific code patterns

**Solution**:
1. Provide exact repository owner/name format: `owner/repo`
2. Ensure GitHub Copilot MCP has access to the repository
3. Check if repository is private and token has access
4. Try searching for specific file paths

### False Positives

**Issue**: Agent reports vulnerabilities in safe code

**Solution**:
- Review the agent's reasoning
- The agent uses conservative security analysis
- Provide context about security measures in place
- Manually verify findings before taking action

### Missing Security Standards

**Issue**: Agent doesn't check for specific security requirements

**Solution**:
1. Update `knowledge/company-code-requirements.txt` with new standards
2. Reimport knowledge base:
   ```bash
   orchestrate knowledge-bases remove --name company_code_requirements
   orchestrate knowledge-bases import -f knowledge/code-requirements-kb.yaml
   ```
3. Redeploy agent:
   ```bash
   orchestrate agents deploy -n sentinel
   ```

## Security Considerations

### For the Agent Itself

- The Sentinel agent requires access to sensitive code and logs
- Ensure proper access controls on the agent deployment
- Review agent permissions and token scopes
- Monitor agent usage and audit logs
- Keep agent tools and connections up to date

### Data Privacy

- Deployment logs may contain sensitive information
- Code analysis happens in watsonx Orchestrate environment
- Ensure compliance with data handling policies
- Review what data is sent to LLM for analysis

## Maintenance

### Regular Updates

**Weekly:**
- Review security findings from the agent
- Monitor deployment log analysis results

**Monthly:**
- Update security standards in knowledge base
- Review agent performance and accuracy
- Check for new security patterns to add

**Quarterly:**
- Audit agent permissions and access
- Review and update security remediation guidance
- Update tools and connections

### Knowledge Base Updates

When security standards change:

```bash
# Edit the knowledge base
nano knowledge/company-code-requirements.txt

# Reimport
orchestrate knowledge-bases remove --name company_code_requirements
orchestrate knowledge-bases import -f knowledge/code-requirements-kb.yaml

# Redeploy agent
orchestrate agents deploy -n sentinel
```

## Integration with CI/CD

The Sentinel agent can be integrated into your CI/CD pipeline:

### GitHub Actions Example

```yaml
name: Security Scan
on: [pull_request]

jobs:
  security:
    runs-on: ubuntu-latest
    steps:
      - name: Run Sentinel Security Scan
        run: |
          orchestrate agents chat -n sentinel --prompt "Scan PR #${{ github.event.pull_request.number }} in ${{ github.repository }} for security vulnerabilities"
```

### Pre-commit Hook

```bash
#!/bin/bash
# .git/hooks/pre-commit

echo "Running security scan..."
orchestrate agents chat -n sentinel --prompt "Scan staged changes for SQL injection and authentication issues"
```

## Related Agents

- **Code Reviewer**: Focuses on code quality and best practices
- **Vercel Manager**: Manages Vercel deployments
- **GitHub Issue Creator**: Creates issues for findings

## Performance

- **Average Scan Time**: 30-90 seconds per repository
- **Token Usage**: ~1500-2000 tokens per comprehensive scan
- **Deployment Log Analysis**: ~500-1000 tokens
- **Best For**: Repositories up to 50K lines of code

## Limitations

- Cannot detect all zero-day vulnerabilities
- Requires access to deployment logs for full analysis
- Best results with well-documented code
- May require manual verification of findings
- Cannot analyze binary or compiled code

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review the knowledge base documentation
3. Consult the watsonx Orchestrate ADK documentation
4. Review agent logs for errors

## Version History

- **v1.0** (November 2025): Initial release
  - SQL injection detection
  - Authentication security analysis
  - Vercel deployment log monitoring
  - OWASP vulnerability scanning

## Contributing

To improve the Sentinel agent:

1. Add new security patterns to instructions
2. Update knowledge base with new standards
3. Add additional security tools
4. Enhance remediation guidance
5. Document new use cases

## License

Part of the watsonx-agents project.

---

**Remember**: The Sentinel agent is a powerful security tool, but it's not a replacement for:
- Manual security audits
- Penetration testing
- Security code reviews by experts
- Security training for developers

Use it as part of a comprehensive security strategy! 🛡️

