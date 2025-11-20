# Stage 2: Determine Action Type

## Objective
Determine whether to create a prompt action or a workflow action, and gather basic information.

## Actions

1. **Explain Action Types**
   - **Prompt Actions**: Simple, single-stage actions triggered by keywords
     - Best for: Quick operations, simple queries, validation checks
     - Example: "validate config", "review code", "check dependencies"
   
   - **Workflow Actions**: Multi-stage processes with dependencies
     - Best for: Complex operations, sequential tasks, conditional logic
     - Example: "deploy application", "setup environment", "refactor module"

2. **Select Action Type**
   - Prompt: "What type of action would you like to add? [prompt/workflow]"
   - Validate input (must be 'prompt' or 'workflow')
   - Store selection in `action-type`

3. **Gather Action Details**
   - **Action Name**: 
     - Prompt: "What is the action name? (use kebab-case, e.g., 'validate-config')"
     - Validate: Must be kebab-case, unique within agent
   
   - **Action Description**:
     - Prompt: "Provide a brief description of what this action does:"
     - Validate: Not empty, clear and concise
   
   - **Trigger Phrase** (optional):
     - Prompt: "What phrase should trigger this action? (e.g., 'validate config')"
     - Default: Action name converted to natural language

4. **Check for Conflicts**
   - Verify action name doesn't already exist in agent config
   - Check if prompt file or workflow directory already exists
   - If conflict found, prompt for different name

## Outputs
- `action-type`: Type of action ('prompt' or 'workflow')
- `action-name`: Kebab-case name for the action
- `action-description`: Brief description of the action
- `action-trigger`: Trigger phrase (optional)

## Conditional Logic
- If `action-type == "prompt"`: Proceed to stage 3 (Create Prompt Action)
- If `action-type == "workflow"`: Proceed to stage 4 (Create Workflow Action)

## Error Handling
- Invalid action type: Re-prompt with valid options
- Name conflict: Suggest alternative names or allow override
- Empty description: Require user to provide meaningful description

## Example Interaction
```
Action Types:
1. Prompt Action - Simple, single-stage operations
2. Workflow Action - Complex, multi-stage processes

Select action type [prompt/workflow]: workflow

Action name (kebab-case): deploy-to-staging
Description: Deploy application to staging environment with health checks
Trigger phrase (optional): deploy staging
```
