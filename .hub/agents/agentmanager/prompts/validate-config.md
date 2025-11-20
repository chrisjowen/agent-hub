# Validate Agent Configuration

## Purpose

Validate an existing agent's configuration to ensure it adheres to DevHub standards and has no errors.

## Context

This prompt is designed to be used when:

- An agent has been created or modified
- User wants to verify agent configuration
- Before using an agent for the first time
- After making changes to agent.yaml or related files

## Instructions

You are validating the agent configuration at: `agents/{agent-name}/`

### Step 1: Validate YAML Syntax

Check that agent.yaml is valid YAML:
```bash
python3 -c "import yaml; yaml.safe_load(open('agents/{agent-name}/agent.yaml'))"
```

Report any syntax errors with line numbers and specific issues.

### Step 2: Check Required Fields

Verify all required fields are present in agent.yaml:

**Required**:
- name (must be kebab-case)
- displayName (must be descriptive)
- version (must be semantic version)
- description (must be meaningful)
- category (must be valid category)
- focusArea (must be specific)

**Highly Recommended**:
- instructions.file
- tools.enabled (at least one tool)
- qualityGates (at least one pre or post gate)
- actions (at least one prompt or workflow)

### Step 3: Validate File References

Check all file references in agent.yaml:

- instructions.file exists
- context.files all exist
- actions.prompts[].file all exist
- actions.workflows[].directory all exist
- extensions.templates all exist

Report any missing files.

### Step 4: Check Directory Structure

Verify directory structure:

```
agents/{agent-name}/
├── agent.yaml ✓
├── instructions.md ✓
├── context/ ✓
├── prompts/ ✓
└── workflows/ ✓
```

### Step 5: Validate Tool Names

Check that all tool names in tools.enabled are valid:

Valid tools: file-editor, terminal, test-runner, git, linter, formatter, static-analyzer, security-scanner, complexity-analyzer, metrics-collector

Report any invalid tool names.

### Step 6: Check Quality Gates

Validate quality gate configuration:

- Tool names are valid
- Thresholds are reasonable
- Pre and post gates are appropriate for agent category

### Step 7: Validate Action Definitions

For each prompt:
- File exists
- Has name, file, description, trigger

For each workflow:
- Directory exists
- Contains workflow.yaml
- workflow.yaml is valid
- All stage files exist

### Step 8: Check Instructions Content

Verify instructions.md:
- File exists and is not empty
- Contains more than just template placeholders
- Has clear purpose statement
- Documents operating procedures
- Includes quality standards
- Defines user interaction patterns

## Expected Behavior

The validation should:

1. Run all checks systematically
2. Report each check with ✓ or ✗
3. Provide specific error messages with file paths and line numbers
4. Suggest fixes for common issues
5. Give an overall pass/fail status
6. List any warnings (non-critical issues)

## Quality Requirements

- All required fields must be present
- All file references must be valid
- YAML syntax must be correct
- Tool names must be from valid list
- Directory structure must be complete

## Output Format

```
Validating agent: {agent-name}
Location: agents/{agent-name}/

YAML Syntax................ ✓ Valid
Required Fields............ ✓ All present
File References............ ✓ All valid
Directory Structure........ ✓ Complete
Tool Names................. ✓ Valid
Quality Gates.............. ✓ Configured
Action Definitions......... ✓ Valid
Instructions Content....... ✓ Populated

Status: ✓ PASSED

{If warnings}
Warnings:
  ⚠ Consider adding more context files
  ⚠ No post-development quality gates configured
{end if}

{If errors}
Errors:
  ✗ Missing file: context/architecture.md
  ✗ Invalid tool name: 'invalid-tool'
  ✗ YAML syntax error on line 42

Status: ✗ FAILED
Fix the errors above and run validation again.
{end if}
```

## Example

**Input:**
```
validate agent feature-developer
```

**Expected Output:**
```
Validating agent: feature-developer
Location: agents/feature-developer/

YAML Syntax................ ✓ Valid
Required Fields............ ✓ All present
File References............ ✓ All valid
Directory Structure........ ✓ Complete
Tool Names................. ✓ Valid
Quality Gates.............. ✓ Configured
Action Definitions......... ✓ Valid
Instructions Content....... ✓ Populated

Configuration Summary:
  Version: 1.0.0
  Category: development - feature-implementation
  Tools: 4 enabled
  Quality Gates: 2 pre, 2 post
  Actions: 2 prompts, 1 workflow

Status: ✓ PASSED

Agent is ready to use!
```
