# Agent Specification Reference

This document provides the complete specification for DevHub agents.

## Agent.yaml Structure

### Required Fields

- `name`: Kebab-case identifier (e.g., "feature-developer")
- `displayName`: Human-readable name
- `version`: Semantic version (e.g., "1.0.0")
- `description`: Brief description of agent purpose
- `category`: Agent category (development, audit, ideation, etc.)
- `focusArea`: Specific focus area within category

### Optional Sections

All other sections (tools, context, qualityGates, actions, practices, introspection, ux, extensions) are optional but recommended.

## Valid Categories

- `development`: Code development and implementation
- `audit`: Code quality, security, and compliance
- `ideation`: Brainstorming and planning
- `documentation`: Documentation generation and maintenance
- `testing`: Test creation and execution
- `deployment`: Deployment and release management
- `meta`: Framework management and tooling

## Tool Types

Standard tool categories:
- `file-editor`: File manipulation
- `terminal`: Command execution
- `test-runner`: Test execution
- `git`: Version control operations
- `linter`: Code linting
- `formatter`: Code formatting
- `static-analyzer`: Static code analysis
- `security-scanner`: Security scanning
- `complexity-analyzer`: Complexity analysis
- `metrics-collector`: Metrics collection

## Quality Gate Types

### Pre-gates (before work)
- Test execution
- Lint checks
- Security scans
- Complexity checks

### Post-gates (after work)
- Test coverage
- New tests passing
- Lint compliance
- Documentation completeness

## Actions

### Prompts
Single-stage actions with:
- `name`: Identifier
- `file`: Path to prompt file
- `description`: What it does
- `trigger`: Keywords to invoke

### Workflows
Multi-stage processes with:
- `name`: Identifier
- `directory`: Path to workflow directory
- `description`: What it accomplishes
- `trigger`: Keywords to invoke
- `adaptive`: Boolean for dynamic execution

## Best Practices

1. **Always include instructions.md**: Document agent behavior clearly
2. **Define quality gates**: Enforce standards automatically
3. **Use descriptive names**: Make purpose obvious
4. **Enable introspection**: Track metrics for improvement
5. **Provide context files**: Give agents necessary background
6. **Configure UX consistently**: Follow standard response patterns
