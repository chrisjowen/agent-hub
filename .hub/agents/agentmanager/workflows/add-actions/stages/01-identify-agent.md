# Stage 1: Identify Target Agent

## Objective
Identify and validate the target agent to which actions will be added.

## Actions

1. **List Available Agents**
   - Scan the `.hub/agents/` directory
   - Display all available agents with their names and descriptions
   - Format: `[agent-name]: [description]`

2. **Get Target Agent**
   - Prompt user for the target agent name
   - Validate that the agent exists
   - If agent doesn't exist, provide list of valid agents and retry

3. **Load Agent Configuration**
   - Read the agent's `agent.yaml` file
   - Parse existing configuration
   - Validate current structure
   - Check for existing actions section

4. **Verify Agent Structure**
   - Confirm required directories exist:
     - `prompts/` directory (create if missing)
     - `workflows/` directory (create if missing)
   - Verify agent.yaml is well-formed

## Outputs
- `agent-name`: The name of the target agent
- `agent-path`: Full path to the agent directory (e.g., `.hub/agents/[agent-name]`)
- `agent-config`: Parsed agent configuration

## Error Handling
- If agent not found: Display available agents and prompt again
- If agent.yaml is malformed: Display error and exit workflow
- If critical directories are missing: Attempt to create them

## Example Interaction
```
Available agents:
- devhub: Manages the DevHub framework and scaffolds new agents
- code-reviewer: Reviews code for quality and best practices
- test-generator: Generates unit tests for existing code

Which agent would you like to add actions to? [agent-name]: 
```
