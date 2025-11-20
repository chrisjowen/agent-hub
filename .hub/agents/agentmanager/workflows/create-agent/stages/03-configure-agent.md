# Stage 3: Configure Agent Details

## Objective

Configure the detailed settings for the agent including quality gates, context files, development practices, introspection settings, and UX configuration.

## Prerequisites

- Stages 1 and 2 completed successfully
- Agent directory structure created
- agent.yaml file exists with basic information

## Context Required

This stage requires:
- Agent requirements from Stage 1
- File paths from Stage 2
- Project configuration from config/agent.config.yaml
- DevHub principles for configuration guidance

## Instructions

### Step 1: Configure Quality Gates

Ask the user about quality gates:

```
Should this agent enforce quality gates?

Quality gates run checks before and after the agent performs work.

[Y] Yes - Configure quality gates
[N] No - Skip quality gates (not recommended)
[D] Use defaults for {category} agents

Your answer: _
```

**If configuring quality gates:**

```
Pre-Development Gates (run before starting work):

[T] tests-pass - Verify existing tests pass
[L] lint-clean - Ensure no linting errors
[S] security-scan - Run security checks
[X] None

Enter letters (e.g., T,L,S): _
```

```
Post-Development Gates (run after completing work):

[T] new-tests-pass - Verify new tests pass
[C] coverage-met - Check code coverage threshold
[L] lint-clean - Ensure no new linting errors
[X] complexity-check - Verify complexity is acceptable
[N] None

Enter letters (e.g., T,C,L): _
```

Update agent.yaml with selected quality gates.

### Step 2: Configure Context Files

```
Does this agent need specific context files?

Context files provide background information the agent needs:
- Coding standards, architecture docs, API specs, domain knowledge

[Y] Yes - I'll add context files
[N] No - No context files needed
[P] Add placeholder references

Your answer: _
```

**If adding context files:**

```
List context files to reference (relative to agent directory):

Example: context/coding-standards.md, context/architecture.md

Enter file paths separated by commas:
```

Create placeholder files for each referenced context file if they don't exist.

### Step 3: Configure Development Practices

```
Configure development practices for this agent:

These define how the agent works with SCM, testing, and coding standards.

[D] Use project defaults from agent.config.yaml
[C] Customize for this agent
[S] Skip (use template defaults)

Your answer: _
```

**If customizing:**

```
SCM Configuration:

Branch naming pattern (e.g., feature/{issue}-{description}):
Commit format (e.g., conventional-commits):
Require PR? (yes/no):

Testing Configuration:

Run tests before starting work? (yes/no):
Run tests after completing work? (yes/no):
Minimum coverage threshold (%):

Coding Standards:

Linter tool (e.g., eslint, pylint):
Formatter tool (e.g., prettier, black):
Style guide reference:
```

Update agent.yaml with configured practices.

### Step 4: Configure Actions

Based on action-types from Stage 1, configure prompts and/or workflows:

```
Configure Actions:

You selected: {action-types}

{if prompts selected}
How many simple prompts will this agent have initially?

Enter number (can add more later): 

For each prompt, provide:
- Prompt name (kebab-case):
- Description:
- Trigger phrase:
{end if}

{if workflows selected}
How many workflows will this agent have initially?

Enter number (can add more later):

For each workflow, provide:
- Workflow name (kebab-case):
- Description:
- Trigger phrase:
- Number of stages:
{end if}
```

Register actions in agent.yaml.

For each prompt, create placeholder file from template.
For each workflow, create directory structure with workflow.yaml.

### Step 5: Configure Introspection

```
Configure introspection settings:

Introspection enables the agent to track metrics and self-correct.

[Y] Yes - Enable with default settings
[C] Yes - Customize settings
[N] No - Disable introspection

Your answer: _
```

**If customizing:**

```
Introspection Settings:

Enable audit logging? (yes/no):
Audit log path (default: .devhub/audit.log):

Enable self-correction? (yes/no):
Enable learning mode? (yes/no):

Metrics to track (comma-separated):
Examples: execution-time, success-rate, error-count
```

Update agent.yaml with introspection configuration.

### Step 6: Configure UX Settings

```
Configure user experience settings:

Response template:
[M] Minimal - Brief responses
[S] Standard - Balanced detail
[D] Detailed - Comprehensive responses

Your answer: _

Multi-choice format:
[N] Numbered list - 1. Option, 2. Option
[L] Lettered list - A. Option, B. Option
[B] Bullet list - • Option, • Option

Your answer: _

Show progress indicators? [Y/N]: _

Verbosity level:
[M] Minimal - Quiet operation
[S] Standard - Normal output
[D] Detailed - Verbose output

Your answer: _
```

Update agent.yaml with UX configuration.

### Step 7: Review Configuration

Display complete configuration summary:

```
Configuration Summary:

Agent: {agent-name}
Category: {category}
Focus: {focus-area}

Tools: {tools-list}
Quality Gates:
  Pre: {pre-gates}
  Post: {post-gates}
Context Files: {context-files}
Actions: {actions-count} prompts, {workflows-count} workflows
Introspection: {enabled/disabled}

Is this configuration correct?
[Y] Yes - Continue to validation
[N] No - Go back and modify
[S] Save and continue anyway

Your answer: _
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] agent.yaml has all configured sections
- [x] Quality gates are properly defined
- [x] Context files are referenced (if any)
- [x] Development practices are configured
- [x] Actions are registered in agent.yaml
- [x] Introspection settings are complete
- [x] UX configuration is set
- [x] agent.yaml is still valid YAML

## Outputs

This stage produces:

1. **agent-config**: Complete agent.yaml configuration
2. **tools-configured**: Final list of enabled tools
3. **actions-defined**: List of registered prompts and workflows
4. **context-files**: List of context file references
5. **quality-gates**: Pre and post gate configurations

These outputs will be validated in the next stage.

## Adaptive Behavior

Configuration can be adjusted based on:

- **Agent category**: Suggest appropriate defaults for category
- **User expertise**: Offer simplified or advanced configuration
- **Project config**: Inherit sensible defaults from agent.config.yaml

Allow user to:
- Skip optional configurations
- Use category-based defaults
- Return to previous questions to modify answers

## Next Stage

- **If successful**: Proceed to Stage 4 (Validate and Finalize)
- **If user wants changes**: Allow modifications before proceeding
- **Cannot be skipped**: Configuration is required

## Success Criteria

This stage is considered complete when:

1. All required configuration sections are populated
2. agent.yaml is valid YAML
3. All referenced files exist or have placeholders
4. Quality gates are appropriately configured
5. Actions are registered and files created
6. User confirms configuration is correct
