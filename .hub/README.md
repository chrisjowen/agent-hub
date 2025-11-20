# AgentManager Method

This is the AgentManager method of AI driven software development. 


## Principles

1. Excellent context - To get the best results from ai agents software projects should have a perfect level of documentation and tests that match the size and complexity of the code. The agent should always ensure this is the case, and encourage the user not to add functionality if this is not the case.

2. Shift left -  Metrics such as code quality, lint results, test coverage should be the north start for agents. Running tools before and after development is mandatory.

3. Consistent development practices - Each development cycle should be consistent. These include SCM, testing, coding and introspection cycles. These steps will be well defined and configurable. 

4. Focused Sessions - Ideation, backlog grooming, auditing/compliance and separate sessions and use different agents and should be treated as such. 

5. Introspective - The agents should be self correcting, auditing their actions and learning from their mistakes

7. Multi stage workflows - sessions maybe complex and require multiple stages i.e. brainstorming sessions. These require adaptive workflows that can be defined in a consistent way.  

8. Consistent UX Interactions - All responses to the user should follow a similar pattern. All multi choice options will follow a specific template and outputs will be consistent.  

9. Extensible - File templates, workflow steps and agents can all be extended

10. Project configuration - all agents will read and understand project level configuration found in agent.config.yaml. Specific agent configuration can be found in agent.[name].config.yaml. The default config will be language, code coverage and quality tools and constraints etc. 

# Getting Started

## Quick Start

1. **Read the `.cursorrules` file** - Explains how to use AgentManager agents
2. **Start with the AgentManager agent** - Read `agents/agentmanager/instructions.md`
3. **Create your first agent** - Use the AgentManager agent: `create agent [name]`

## How AgentManager Works

Each agent is a self-contained AI assistant with:
- **Configuration** (`agent.yaml`) - Tools, actions, quality gates
- **Instructions** (`instructions.md`) - How to use the agent
- **Context** files - Knowledge the agent references
- **Actions** - Prompts (single-step) or Workflows (multi-step)

To use any agent: Read its `instructions.md` file.

# Structure

## Directory Layout

```
agenthub/
├── agents/                          # Agent definitions
│   ├── [agent-name]/
│   │   ├── agent.yaml              # Agent specification (see spec below)
│   │   ├── instructions.md          # Core instructions for the agent
│   │   ├── context/                 # Context files the agent can reference
│   │   │   ├── [file].md
│   │   │   └── [file].json
│   │   ├── prompts/                 # Single-stage prompts
│   │   │   └── [prompt-name].md
│   │   └── workflows/               # Multi-stage workflows
│   │       └── [workflow-name]/
│   │           ├── workflow.yaml
│   │           └── stages/
│   │               ├── 01-stage.md
│   │               ├── 02-stage.md
│   │               └── ...
│   └── ...
├── templates/                       # Extensible file templates
│   ├── agents/
│   │   └── base-agent.yaml
│   ├── workflows/
│   │   └── base-workflow.yaml
│   └── files/
│       ├── [language]/
│       └── common/
├── config/                          # Project-level configuration
│   ├── agent.config.yaml           # Global agent configuration
│   └── agent.[name].config.yaml    # Agent-specific overrides
└── README.md
```

## Agent Specification (agent.yaml)

Each agent is defined by a `agent.yaml` file with the following structure:

```yaml
# Agent Metadata
name: string                         # Agent identifier (kebab-case)
displayName: string                  # Human-readable name
version: string                      # Semantic version
description: string                  # Brief description of agent purpose

# Agent Configuration
category: string                     # e.g., "development", "audit", "ideation"
focusArea: string                    # Aligns with Principle 4 (Focused Sessions)

# Instructions
instructions:
  file: instructions.md              # Primary instruction file
  enforcePrinciples: boolean         # Enforce AgentManager principles
  
# Tools Configuration
tools:
  enabled: []string                  # List of tool categories/names
  disabled: []string                 # Explicitly disabled tools
  custom: []object                   # Custom tool definitions
    - name: string
      command: string
      description: string

# Context Management (Principle 1: Excellent Context)
context:
  files: []string                    # Relative paths to context files
  dynamic: []object                  # Dynamic context sources
    - type: string                   # e.g., "git-diff", "test-results"
      config: object                 # Type-specific configuration
  maxTokens: integer                 # Context window budget

# Quality Gates (Principle 2: Shift Left)
qualityGates:
  pre: []object                      # Run before development
    - name: string
      tool: string
      threshold: object
  post: []object                     # Run after development
    - name: string
      tool: string
      threshold: object
  required: boolean                  # Fail if gates don't pass

# Actions
actions:
  prompts: []object                  # Single-stage prompts
    - name: string
      file: string                   # Path relative to prompts/
      description: string
      trigger: string                # How to invoke (e.g., "analyze code")
      
  workflows: []object                # Multi-stage workflows (Principle 7)
    - name: string
      directory: string              # Path relative to workflows/
      description: string
      trigger: string
      adaptive: boolean              # Can skip/reorder stages dynamically

# Development Practices (Principle 3: Consistent Development Practices)
practices:
  scm:
    branchNaming: string             # Pattern for branch names
    commitFormat: string             # e.g., "conventional-commits"
    requirePR: boolean
  testing:
    runBefore: boolean
    runAfter: boolean
    minCoverage: number              # Percentage
  coding:
    linter: string
    formatter: string
    styleGuide: string

# Introspection (Principle 5: Introspective)
introspection:
  enabled: boolean
  auditLog: string                   # Path to audit log
  selfCorrection: boolean
  learningMode: boolean
  metricsTracking: []string          # Metrics to track

# UX Configuration (Principle 8: Consistent UX Interactions)
ux:
  responseTemplate: string           # Template for responses
  multiChoiceFormat: string          # Format for multi-choice prompts
  progressIndicators: boolean
  verbosity: string                  # "minimal", "standard", "detailed"

# Extension Points (Principle 9: Extensible)
extensions:
  templates: []string                # Custom template paths
  hooks: []object                    # Lifecycle hooks
    - event: string                  # e.g., "beforeAction", "afterQualityGate"
      script: string
```

## Workflow Specification (workflow.yaml)

Multi-stage workflows are defined in their own directories:

```yaml
name: string
description: string
version: string

# Workflow Configuration
adaptive: boolean                    # Can dynamically adjust stages
allowSkip: boolean                  # User can skip stages
allowReorder: boolean               # Stages can be reordered

# Stages
stages:
  - id: string
    name: string
    file: string                    # Path to stage prompt/instructions
    order: integer
    required: boolean
    dependencies: []string          # Stage IDs that must complete first
    conditions: []object            # Conditions to run this stage
      - type: string                # e.g., "previousStageResult"
        value: string
    outputs: []string               # Data to pass to next stages
    
# Stage Transitions
transitions:
  - from: string                    # Stage ID
    to: string                      # Stage ID
    condition: string               # Optional condition expression
    
# Workflow Outputs
outputs:
  artifacts: []string               # Files/data produced
  summary: string                   # Summary template
```

## Project Configuration (agent.config.yaml)

Global configuration that all agents read (Principle 10):

```yaml
# Project Metadata
project:
  name: string
  language: string
  frameworks: []string

# Quality Standards
quality:
  coverage:
    minimum: number
    target: number
    tool: string
  linting:
    tool: string
    config: string
  formatting:
    tool: string
    config: string
  complexity:
    maxCyclomatic: number
    maxCognitive: number

# Constraints
constraints:
  maxFileSize: integer              # bytes
  maxFunctionLength: integer        # lines
  maxFunctionComplexity: integer
  documentationRequired: boolean

# Development Standards
standards:
  scm:
    provider: string                # e.g., "github", "gitlab"
    branchStrategy: string          # e.g., "gitflow", "trunk-based"
  testing:
    framework: string
    strategy: string                # e.g., "tdd", "bdd"
  documentation:
    style: string                   # e.g., "jsdoc", "docstring"

# Agent Defaults
defaults:
  qualityGates:
    enabled: boolean
    failOnError: boolean
  introspection:
    enabled: boolean
  ux:
    verbosity: string
```

## Agent-Specific Configuration Override (agent.[name].config.yaml)

```yaml
# Overrides specific to this agent
overrides:
  quality:
    coverage:
      minimum: number               # Override global minimum
  constraints:
    maxFileSize: integer
  # ... any other config values to override

# Agent-specific settings
custom:
  # Agent-specific configuration
  key: value
```

## Using Agents

To use any agent:
1. Navigate to `agents/[agent-name]/`
2. Read `instructions.md`
3. Use the trigger phrases to invoke actions

Example agents are in the `agents/` directory. Start with `agents/agentmanager/` to create new agents.

## Key Design Decisions

1. **YAML for Configuration**: Machine-readable, widely supported, extensible
2. **Markdown for Instructions**: Human-readable, version-controllable, flexible
3. **Hierarchical Structure**: Clear separation of concerns
4. **Convention over Configuration**: Sensible defaults with override capability
5. **Composability**: Agents, workflows, and prompts are composable units
6. **Principle Alignment**: Each section maps to one or more principles

This structure provides a solid foundation that can be extended as new requirements emerge while maintaining consistency and adherence to the AgentManager principles.

