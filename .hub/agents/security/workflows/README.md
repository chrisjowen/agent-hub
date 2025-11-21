# Workflows for Security Agent

Multi-stage security processes should be defined here.

## Suggested Workflows

- `full-security-audit/` - Comprehensive security assessment
- `vulnerability-remediation/` - Fix identified vulnerabilities
- `pre-release-scan/` - Security check before deployment
- `dependency-upgrade/` - Safely upgrade vulnerable dependencies
- `security-baseline/` - Establish security baseline for project

## Workflow Directory Structure

Each workflow should have:

```
workflow-name/
├── workflow.yaml          # Workflow configuration
└── stages/
    ├── 01-stage-name.md
    ├── 02-stage-name.md
    └── ...
```

## Workflow File Format

`workflow.yaml` should include:

- name, description, version
- adaptive flag
- stages with dependencies
- transitions between stages
- expected outputs
