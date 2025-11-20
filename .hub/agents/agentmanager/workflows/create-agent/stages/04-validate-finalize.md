# Stage 4: Validate and Finalize

## Objective

Validate the complete agent configuration, ensure all files are correct, run validation checks, and provide the user with next steps and documentation.

## Prerequisites

- All previous stages completed successfully
- Agent directory structure exists
- agent.yaml is fully configured
- All referenced files exist

## Context Required

This stage requires:
- Path to agent directory
- agent.yaml configuration
- Validation script at agents/devhub/scripts/validate-agent.sh
- All files created in previous stages

## Instructions

### Step 1: Validate YAML Syntax

Check that agent.yaml is valid YAML:

```bash
# Test YAML parsing
python3 -c "import yaml; yaml.safe_load(open('agents/{agent-name}/agent.yaml'))" 2>&1

# Or use yq if available
yq eval 'agents/{agent-name}/agent.yaml' > /dev/null 2>&1
```

**If validation fails:**
- Display specific syntax error
- Offer to auto-fix common issues
- Show the problematic section
- Allow user to manually edit

### Step 2: Run Agent Validation Script

Execute the validation tool:

```bash
./agents/devhub/scripts/validate-agent.sh agents/{agent-name}
```

This checks:
- All required fields are present
- File paths reference existing files
- Tool names are valid
- Quality gate configurations are correct
- Action references match actual files
- Directory structure is complete

**Validation checklist:**
- [x] Required fields: name, displayName, version, description, category, focusArea
- [x] Instructions file exists
- [x] Referenced context files exist
- [x] Prompt files match registered prompts
- [x] Workflow directories match registered workflows
- [x] Tool names are from valid list
- [x] Quality gate thresholds are reasonable
- [x] YAML syntax is valid

### Step 3: Check for Common Issues

Run additional checks:

```
Checking for common issues...

✓ Agent name follows kebab-case convention
✓ Display name is descriptive
✓ Description is present and meaningful
✓ Category is valid
✓ At least one tool is enabled
✓ instructions.md has content beyond template
{? Context files have placeholders if not populated}
{? Actions are registered and files exist}
✓ Quality gates are configured appropriately
✓ Directory structure is complete
```

### Step 4: Generate Agent Documentation

Create a README.md in the agent directory:

```markdown
# {display-name}

{description}

## Category
{category} - {focus-area}

## Version
{version}

## Configuration

**Tools**: {tools-list}

**Quality Gates**:
- Pre: {pre-gates-list}
- Post: {post-gates-list}

**Context Files**: {context-files-count}

**Actions**:
- Prompts: {prompts-count}
- Workflows: {workflows-count}

## Files

- `agent.yaml` - Agent configuration
- `instructions.md` - Detailed agent instructions
- `context/` - Context files for agent reference
- `prompts/` - Single-stage prompt actions
- `workflows/` - Multi-stage workflow actions

## Usage

Invoke this agent using:
```
{trigger-phrases}
```

## Next Steps

1. Customize `agent.yaml` with specific configuration
2. Update `instructions.md` with detailed behavior guidelines
3. Add context files to `context/` directory
4. Implement prompts in `prompts/` directory
5. Create workflows in `workflows/` directory

## Validation

Validate this agent using:
```bash
./scripts/validate-agent.sh agents/{agent-name}
```
```

Save as `agents/{agent-name}/README.md`

### Step 5: Create Quick Start Guide

Generate a quickstart guide for the agent:

Create `agents/{agent-name}/QUICKSTART.md`:

```markdown
# Quick Start: {display-name}

## What This Agent Does

{description}

## Prerequisites

- DevHub framework installed
- Project configuration in `config/agent.config.yaml`
- Required tools installed: {tools-list}

## Basic Usage

1. Invoke the agent using trigger phrases
2. Agent will run pre-development quality gates
3. Agent performs the requested action
4. Agent runs post-development quality gates
5. Results are provided with next steps

## Common Actions

{List of available prompts and workflows with descriptions}

## Configuration

This agent uses:
- Global config from `config/agent.config.yaml`
- Agent-specific overrides (optional): `config/agent.{agent-name}.config.yaml`

## Customization

### Adding Context Files

Place relevant documentation in `context/`:
```bash
# Example
echo "# Coding Standards" > agents/{agent-name}/context/coding-standards.md
```

Update `agent.yaml` to reference:
```yaml
context:
  files:
    - context/coding-standards.md
```

### Adding a Prompt

1. Create prompt file: `prompts/my-prompt.md`
2. Register in `agent.yaml`:
```yaml
actions:
  prompts:
    - name: my-prompt
      file: my-prompt.md
      description: What it does
      trigger: "keyword"
```

### Adding a Workflow

1. Create workflow directory: `workflows/my-workflow/`
2. Add `workflow.yaml` and stage files
3. Register in `agent.yaml`:
```yaml
actions:
  workflows:
    - name: my-workflow
      directory: my-workflow
      description: What it does
      trigger: "keyword"
```

## Troubleshooting

Run validation:
```bash
./scripts/validate-agent.sh agents/{agent-name}
```

Check logs:
```bash
cat .devhub/audit.log | grep {agent-name}
```
```

### Step 6: Display Success Summary

Show comprehensive completion summary:

```
╔══════════════════════════════════════════════════════════╗
║          Agent Creation Successful!                      ║
╚══════════════════════════════════════════════════════════╝

Agent: {agent-name}
Display Name: {display-name}
Category: {category} - {focus-area}
Version: 1.0.0
Status: ✓ Validated

Location: agents/{agent-name}/

Files Created:
  ✓ agent.yaml (configuration)
  ✓ instructions.md (behavior guidelines)
  ✓ README.md (documentation)
  ✓ QUICKSTART.md (quick start guide)
  ✓ context/ (context directory)
  ✓ prompts/ (prompts directory)
  ✓ workflows/ (workflows directory)

Configuration Summary:
  • Tools: {tools-count} enabled
  • Quality Gates: {gates-count} configured
  • Context Files: {context-count} referenced
  • Actions: {actions-count} defined
  • Introspection: {enabled/disabled}

Validation Results:
  ✓ YAML syntax valid
  ✓ All required fields present
  ✓ File structure complete
  ✓ References valid
  ✓ No configuration errors

Next Steps:
  1. Review and customize agent.yaml
     Location: agents/{agent-name}/agent.yaml
     
  2. Update instructions with specific behavior
     Location: agents/{agent-name}/instructions.md
     
  3. Add context files (if needed)
     Location: agents/{agent-name}/context/
     
  4. Implement actions
     Prompts: agents/{agent-name}/prompts/
     Workflows: agents/{agent-name}/workflows/
     
  5. Test the agent
     Command: {test-command}
     
  6. Create agent-specific config (optional)
     Location: config/agent.{agent-name}.config.yaml

Documentation:
  • README: agents/{agent-name}/README.md
  • Quick Start: agents/{agent-name}/QUICKSTART.md
  • Instructions: agents/{agent-name}/instructions.md

Need help? Run: devhub help {agent-name}
```

### Step 7: Offer Additional Options

```
What would you like to do next?

[N] Create another agent
[P] Add a prompt to this agent
[W] Add a workflow to this agent
[D] View agent documentation
[X] Exit

Your answer: _
```

## Quality Checks

Final validation checklist:

- [x] YAML syntax is valid
- [x] All required fields present
- [x] All files exist
- [x] No broken references
- [x] Directory structure complete
- [x] Documentation generated
- [x] Validation script passes
- [x] No errors or warnings

## Outputs

This stage produces:

1. **validation-results**: Complete validation report
2. **next-steps**: List of recommended next actions
3. **documentation-paths**: Paths to generated docs
4. **agent-ready**: Boolean indicating agent is ready to use

## Adaptive Behavior

If validation fails:
- Show specific errors
- Offer to auto-fix if possible
- Allow manual correction
- Re-run validation after fixes

If validation succeeds:
- Offer to create additional components
- Suggest related agents
- Provide integration guidance

## Next Stage

This is the final stage of the workflow.

- **If successful**: Workflow complete, agent ready
- **If validation fails**: Provide fix instructions and retry
- **User can**: Create more agents or continue with current one

## Success Criteria

This stage is considered complete when:

1. All validation checks pass
2. Documentation is generated
3. Success summary is displayed
4. Next steps are provided
5. Agent is ready for use
6. User acknowledges completion
