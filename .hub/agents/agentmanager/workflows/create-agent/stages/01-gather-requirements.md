# Stage 1: Gather Agent Requirements

## Objective

Collect all necessary information about the new agent including its name, purpose, category, and initial configuration preferences.

## Prerequisites

- User has decided to create a new agent
- DevHub framework is properly set up
- Templates are available

## Context Required

This stage requires understanding of:
- DevHub principles and how they apply to agents
- Available agent categories and their purposes
- Standard agent configuration options
- Naming conventions and best practices

## Instructions

### Step 1: Get Agent Name

Ask the user for the agent name:

```
Agent name (use kebab-case): _

Examples: feature-developer, code-auditor, security-scanner
```

**Validation**:
- Check if name already exists in `agents/` directory
- Verify it follows kebab-case convention
- Ensure it's descriptive and follows naming patterns

### Step 2: Get Display Name and Description

Ask for human-readable name and description:

```
Display name: _

Description (what this agent does): _
```

### Step 3: Choose Category

Present category options:

```
What category does this agent belong to?

[D] Development - Code development and implementation
[A] Audit - Code quality, security, and compliance
[I] Ideation - Brainstorming and planning
[O] Documentation - Documentation generation
[T] Testing - Test creation and execution
[P] Deployment - Deployment and release management
[M] Meta - Framework management

Your answer: _
```

### Step 4: Define Focus Area

Ask for specific focus area:

```
Focus area (be specific):

Examples:
- For development: feature-implementation, bug-fixing, refactoring
- For audit: security-scanning, quality-assurance, compliance
- For testing: unit-testing, integration-testing, e2e-testing

Your answer: _
```

### Step 5: Identify Required Tools

Ask about tools the agent will need:

```
What tools will this agent need?

[F] File editor - File manipulation
[T] Terminal - Command execution
[R] Test runner - Test execution
[G] Git - Version control operations
[L] Linter - Code linting
[O] Formatter - Code formatting
[S] Static analyzer - Static code analysis
[E] Security scanner - Security scanning
[C] Complexity analyzer - Complexity analysis

Enter letters (e.g., F,T,G): _
```

### Step 6: Determine Action Types

Ask about actions the agent will perform:

```
What types of actions will this agent perform?

[P] Prompts only - Simple single-step actions
[W] Workflows only - Multi-stage processes
[B] Both - Prompts and workflows

Your answer: _
```

If workflows selected, ask:

```
Will workflows be adaptive (dynamically adjust stages)?

[Y] Yes - Workflows may skip or reorder stages
[N] No - Workflows are always linear

Your answer: _
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] Agent name is valid kebab-case and unique
- [x] Display name is clear and descriptive
- [x] Description explains agent purpose
- [x] Category is selected from valid options
- [x] Focus area is specific and relevant
- [x] At least one tool is selected
- [x] Action type(s) are determined

## Outputs

This stage produces:

1. **agent-name**: Validated kebab-case identifier
2. **display-name**: Human-readable name
3. **description**: Purpose statement
4. **category**: Selected category
5. **focus-area**: Specific focus area
6. **tools**: List of required tools
7. **action-types**: prompt, workflow, or both
8. **adaptive-workflows**: Boolean if workflows are adaptive

These outputs will be used to generate the agent configuration in the next stage.

## Adaptive Behavior

This stage is always required and cannot be skipped. However:

- If user is uncertain about tools, suggest defaults based on category
- If user is unclear about focus area, provide category-specific examples
- If creating similar agent to existing one, offer to use it as template

## Next Stage

- **If successful**: Proceed to Stage 2 (Scaffold Agent Structure)
- **If validation fails**: Re-prompt for invalid inputs
- **Cannot be skipped**: This stage is always required

## Success Criteria

This stage is considered complete when:

1. All required information is collected
2. Agent name is validated as unique and properly formatted
3. Category and focus area are clearly defined
4. Tool requirements are identified
5. Action types are determined
6. User confirms information is correct
