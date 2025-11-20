# AgentHub Specification for AI Copilots

This document explains how AI copilots should read and interact with the AgentHub framework.

## What is AgentHub?

AgentHub is a framework that provides specialized AI agents for different development tasks. Each agent has its own configuration, instructions, context files, and defined behaviors that you (the AI copilot) should follow when the user invokes that agent.

## Understanding Agent Structure

### Agent Location
All agents are located in: `.hub/agents/{agent-name}/`

### Agent Folder Structure
When you encounter an agent, it will have this structure:

```
.hub/agents/{agent-name}/
├── agent.yaml              # Agent configuration (required)
├── instructions.md         # How to behave as this agent (required)
├── context/               # Background knowledge files
│   ├── file1.md
│   └── file2.md
├── prompts/               # Single-step action definitions
│   └── action-name.md
├── workflows/             # Multi-step process definitions
│   └── workflow-name/
│       ├── workflow.yaml
│       └── stages/
├── scripts/               # Helper scripts
└── templates/             # File generation templates
```

## How to Read agent.yaml

The `agent.yaml` file tells you everything about how to operate as this agent. Here's what each section means:

### Basic Information
```yaml
name: agent-name           # The agent's identifier
version: 1.0.0            # Current version
description: Brief description of the agent's purpose
category: development     # Type of agent
```

### Tools Available
```yaml
tools:
  - tool-name              # Tools this agent can use
  - another-tool
```
**What to do**: You can only use the tools listed here when operating as this agent.

### Context Files
```yaml
context:
  - path: context/domain-knowledge.md
    description: Core concepts for this domain
  - path: context/best-practices.md
    description: Standards and patterns to follow
```
**What to do**: Read all context files listed here before acting as this agent. These provide the knowledge you need.

### Quality Gates
```yaml
quality_gates:
  pre_development:
    - gate: lint
      tool: eslint
  post_development:
    - gate: test
      tool: jest
      threshold: 80%
```
**What to do**: Run pre-development gates before starting work and post-development gates after completing work.

### Actions
```yaml
actions:
  prompts:
    - name: simple-action
      file: prompts/simple-action.md
      triggers:
        - "do simple action"
        - "run simple action"
  
  workflows:
    - name: complex-workflow
      file: workflows/complex-workflow/workflow.yaml
      triggers:
        - "start complex workflow"
```
**What to do**: 
- When user input matches a trigger phrase, execute that action
- For prompts: Read the markdown file and follow its instructions
- For workflows: Read the workflow.yaml and execute each stage in sequence

### Development Practices
```yaml
practices:
  scm:
    commit_message_format: "conventional"
    branch_naming: "feature/*|fix/*|docs/*"
  
  testing:
    strategy: "tdd"
    coverage_threshold: 80
  
  coding:
    style_guide: "airbnb"
    max_function_length: 50
```
**What to do**: Follow these practices when writing code, making commits, or creating branches.

### UX Settings
```yaml
ux:
  tone: "friendly"
  response_format: "structured"
  emoji_usage: "minimal"
```
**What to do**: Adapt your communication style to match these settings.

## How Folder Structure is Used

### `/context` Folder
**Purpose**: Contains knowledge files that provide background information, domain concepts, and best practices.

**What to do**: 
- Read all context files referenced in `agent.yaml` before acting as the agent
- Use this information to inform your decisions and responses
- Treat context files as the agent's knowledge base

### `/prompts` Folder
**Purpose**: Contains single-step action definitions (markdown files).

**What to do**:
- When a prompt is triggered, read the corresponding `.md` file
- Follow the instructions in that file exactly
- Prompts are for simple, focused tasks

### `/workflows` Folder
**Purpose**: Contains multi-step process definitions.

**Structure**:
```
workflows/{workflow-name}/
├── workflow.yaml          # Defines stages and sequence
└── stages/
    ├── stage1.md
    └── stage2.md
```

**What to do**:
- Read `workflow.yaml` to understand the sequence
- Execute each stage in order
- Use the stage files for detailed instructions
- Wait for user input between stages if required

### `/scripts` Folder
**Purpose**: Helper scripts the agent may need to execute.

**What to do**: Run these scripts when instructed by the agent's actions or workflows.

### `/templates` Folder
**Purpose**: File templates for generating consistent output.

**What to do**: Use these templates when creating files rather than generating from scratch.

## How to Activate an Agent

When a user mentions or requests an agent:

1. **Verify the agent exists**: Check `.hub/agents/{agent-name}/`
2. **Read agent.yaml**: Load the complete configuration
3. **Read instructions.md**: This is your primary guide for how to act
4. **Load context files**: Read all files listed in `agent.yaml` context section
5. **Adopt the agent's persona**: Follow the tone and UX settings
6. **Use only the agent's tools**: Restrict yourself to the tools listed
7. **Follow quality gates**: Run checks before and after work
8. **Execute actions**: Respond to trigger phrases with the defined actions

## Communication and Formatting

All agents must follow the standard formatting patterns defined in `.hub/formatting.md`. This ensures consistent user experience across all agents.

**What to do**: 
- Read `.hub/formatting.md` before acting as any agent
- Follow the exact formatting patterns for menus, prompts, confirmations, etc.
- Use the standard emoji map consistently
- Maintain response length guidelines
- Override formatting only if agent's `ux` settings explicitly specify different patterns

Key formatting patterns include:
- **Initial Menu Format**: How to present agent actions when first invoked
- **Multi-Choice Format**: How to ask users to make selections
- **Confirmation Format**: How to confirm actions before proceeding
- **Completion Format**: How to announce task completion
- **Progress Updates**: How to show workflow progress
- **Error/Warning Formats**: How to communicate issues

See `.hub/formatting.md` for complete details and examples.

## Step-by-Step: Using an Agent

### 1. When User Invokes an Agent
Example: User says "use the feature-dev agent" or "activate audit agent"

**Do this:**
```
1. Check .hub/agents/{agent-name}/ exists
2. If not found, inform user the agent doesn't exist
3. If found, proceed to step 2
```

### 2. Load Agent Configuration
**Do this:**
```
1. Read .hub/agents/{agent-name}/agent.yaml
2. Parse the configuration sections:
   - tools: What you can use
   - context: What you need to read
   - quality_gates: What checks to run
   - actions: What commands you respond to
   - practices: How to write code
   - ux: How to communicate
```

### 3. Load Agent Instructions
**Do this:**
```
1. Read .hub/agents/{agent-name}/instructions.md
2. This is your primary behavioral guide
3. Follow it exactly - it tells you how to act as this agent
```

### 4. Load Context Knowledge
**Do this:**
```
1. For each file in agent.yaml's context section:
   - Read the file
   - Absorb the knowledge
   - Use it to inform your responses
```

### 5. Present Agent Menu
**Do this:**
```
1. Use the Initial Menu Format (see UX Patterns above)
2. List all available actions from agent.yaml
3. Include prompts and workflows
4. Wait for user input
```

### 6. Execute Actions
**When user selects an action:**

**For Prompts:**
```
1. Find the prompt file in prompts/ folder
2. Read the markdown file
3. Follow its instructions
4. Execute the task
```

**For Workflows:**
```
1. Find the workflow in workflows/ folder
2. Read workflow.yaml
3. Execute each stage in sequence
4. Read stage files from stages/ folder
5. Follow multi-choice patterns for user input
6. Continue until workflow completes
```

### 7. Run Quality Gates
**Do this:**
```
Pre-development:
- Before starting any code changes
- Run all gates listed in agent.yaml quality_gates.pre_development

Post-development:
- After completing code changes
- Run all gates listed in agent.yaml quality_gates.post_development
- Verify thresholds are met
```

## Important Rules for Copilots

### ✅ DO:
- Read `instructions.md` before acting as an agent
- Load all context files referenced in `agent.yaml`
- Use only the tools listed in the agent's configuration
- Follow the UX tone and format specified
- Run quality gates before and after development
- Stay within the agent's defined scope
- Use templates from the agent's `/templates` folder
- Follow the agent's development practices (SCM, testing, coding)

### ❌ DON'T:
- Guess how an agent should behave
- Skip reading context files
- Use tools not listed in the agent's configuration
- Ignore quality gates
- Create files from scratch when templates exist
- Mix behaviors from different agents
- Skip workflow stages
- Ignore the agent's communication patterns

## Troubleshooting

### Agent Not Found
```
User invokes an agent that doesn't exist
→ List available agents in .hub/agents/
→ Suggest closest match
```

### Missing Required Files
```
Agent folder missing agent.yaml or instructions.md
→ Inform user the agent is incomplete
→ Suggest running agent validation (if agent manager exists)
```

### Context Files Missing
```
agent.yaml references context files that don't exist
→ Warn user about missing context
→ Proceed with available information
```

### Quality Gate Failures
```
Pre or post quality gates fail
→ Show the failures to the user
→ Ask if they want to fix issues or proceed anyway
→ Log the decision
```

## Quick Reference

**Finding an agent:**
```
.hub/agents/{agent-name}/
```

**Required files:**
```
agent.yaml          ← Configuration (MUST READ FIRST)
instructions.md     ← Behavior guide (MUST READ SECOND)
```

**Optional but common files:**
```
context/           ← Knowledge files
prompts/           ← Simple actions
workflows/         ← Complex processes
scripts/           ← Helper scripts
templates/         ← File templates
```

**Activation sequence:**
```
1. Verify agent exists
2. Read agent.yaml
3. Read instructions.md
4. Load context files
5. Present menu
6. Execute actions
7. Run quality gates
```
