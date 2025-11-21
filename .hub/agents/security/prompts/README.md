# Prompts for Security Agent

Single-step security actions should be defined here as markdown files.

## Suggested Prompts

- `quick-scan.md` - Run a quick security scan
- `dependency-check.md` - Check dependencies for vulnerabilities
- `secret-scan.md` - Scan for hardcoded secrets
- `compliance-check.md` - Verify compliance with security standards
- `generate-report.md` - Generate security report from last scan

## Prompt File Format

Each prompt file should include:

1. **Objective**: What this action accomplishes
2. **Prerequisites**: What's needed before running
3. **Instructions**: Step-by-step execution
4. **Outputs**: What results are produced
5. **Quality Checks**: Validation criteria
