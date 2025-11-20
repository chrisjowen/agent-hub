# Stage 2: Scaffold Agent Structure

## Objective

Create the complete directory structure and initial files for the new agent using the information gathered in Stage 1.

## Prerequisites

- Stage 1 completed with all required information
- Agent name validated as unique
- Write permissions in agents/ directory

## Context Required

This stage requires:
- Agent name, display name, and description from Stage 1
- Category, focus area, and tool requirements
- Template files from agents/devhub/templates/agents/
- Scaffolding script at agents/devhub/scripts/scaffold-agent.sh

## Instructions

### Step 1: Create Directory Structure

Use the scaffolding tool to create the agent directory structure:

**Call the scaffold-agent tool with parameters:**

```bash
./agents/devhub/scripts/scaffold-agent.sh \
  --name "{agent-name}" \
  --display-name "{display-name}" \
  --description "{description}" \
  --category "{category}" \
  --focus-area "{focus-area}" \
  --tools "{tools-list}"
```

This creates:
```
agents/{agent-name}/
├── agent.yaml
├── instructions.md
├── context/
├── prompts/
└── workflows/
```

**Alternative manual approach if script not available:**

```bash
# Create directories
mkdir -p "agents/{agent-name}/context"
mkdir -p "agents/{agent-name}/prompts"
mkdir -p "agents/{agent-name}/workflows"

# Copy templates
cp agents/devhub/templates/agents/base-agent.yaml "agents/{agent-name}/agent.yaml"
cp agents/devhub/templates/agents/instructions-template.md "agents/{agent-name}/instructions.md"
```

### Step 2: Populate agent.yaml

Update the agent.yaml with gathered information:

1. Set name: `{agent-name}`
2. Set displayName: `{display-name}`
3. Set description: `{description}`
4. Set category: `{category}`
5. Set focusArea: `{focus-area}`
6. Set version: `1.0.0`
7. Configure tools section with selected tools
8. Set up basic structure for actions based on action-types

### Step 3: Initialize instructions.md

Update instructions.md with:

1. Replace `{Agent Name}` with display name
2. Add description as purpose statement
3. Add category and focus area to context
4. List selected tools in responsibilities
5. Add placeholder sections for:
   - Core responsibilities
   - Operating procedures
   - Quality standards
   - User interaction patterns

### Step 4: Create README for Context Directory

Create `agents/{agent-name}/context/README.md`:

```markdown
# Context Files for {display-name}

Add context files here that the agent should reference:

- Architecture documentation
- Coding standards
- API specifications
- Domain knowledge
- Guidelines and best practices

Each file should be in Markdown or JSON format.
```

### Step 5: Create README for Prompts Directory

Create `agents/{agent-name}/prompts/README.md`:

```markdown
# Prompts for {display-name}

Add single-stage prompt files here.

Each prompt should:
- Have a clear, focused purpose
- Follow the prompt template structure
- Be registered in agent.yaml under actions.prompts

Use agents/devhub/templates/agents/prompt-template.md as a starting point.
```

### Step 6: Create README for Workflows Directory

Create `agents/{agent-name}/workflows/README.md`:

```markdown
# Workflows for {display-name}

Add multi-stage workflow directories here.

Each workflow should:
- Have its own directory
- Contain a workflow.yaml specification
- Have a stages/ subdirectory with stage markdown files
- Be registered in agent.yaml under actions.workflows

Use agents/devhub/templates/workflows/ as a starting point.
```

### Step 7: Verify Structure

Check that all required files and directories exist:

```bash
# Verify structure
test -f "agents/{agent-name}/agent.yaml" && echo "✓ agent.yaml"
test -f "agents/{agent-name}/instructions.md" && echo "✓ instructions.md"
test -d "agents/{agent-name}/context" && echo "✓ context/"
test -d "agents/{agent-name}/prompts" && echo "✓ prompts/"
test -d "agents/{agent-name}/workflows" && echo "✓ workflows/"
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] All directories created successfully
- [x] agent.yaml exists and has basic structure
- [x] instructions.md exists with template content
- [x] Context, prompts, and workflows directories exist
- [x] README files created in each subdirectory
- [x] No file permission errors
- [x] agent.yaml has valid YAML syntax

## Outputs

This stage produces:

1. **directory-path**: Full path to new agent directory
2. **files-created**: List of all created files and directories
3. **agent-yaml-path**: Path to agent.yaml file
4. **instructions-path**: Path to instructions.md file

These outputs will be used in the next stage for detailed configuration.

## Adaptive Behavior

This stage cannot be skipped as it creates the foundational structure.

If errors occur:
- **Directory exists**: Ask if user wants to overwrite or choose new name
- **Permission denied**: Provide instructions to fix permissions
- **Template not found**: Fall back to manual creation or report error

## Next Stage

- **If successful**: Proceed to Stage 3 (Configure Agent Details)
- **If failed**: Report error and offer to retry or abort
- **Cannot be skipped**: Foundation must be created

## Success Criteria

This stage is considered complete when:

1. All directories exist at correct paths
2. agent.yaml contains valid YAML with basic info
3. instructions.md contains template with placeholders filled
4. All subdirectories have README files
5. No file system errors occurred
6. Structure matches expected layout exactly
