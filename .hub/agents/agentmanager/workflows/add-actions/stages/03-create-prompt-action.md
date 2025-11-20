# Stage 3: Create Prompt Action

## Objective
Create a new prompt action file and prepare configuration for the target agent.

## Prerequisites
- `action-type == "prompt"`

## Actions

1. **Define Prompt Structure**
   - Explain prompt file components:
     - Objective: What the prompt accomplishes
     - Context: Background information needed
     - Instructions: Step-by-step guidance
     - Expected Output: What should be returned
     - Examples: Sample interactions (optional)

2. **Generate Prompt Template**
   - Create prompt file at: `[agent-path]/prompts/[action-name].md`
   - Use standard DevHub prompt template structure
   - Include action-specific placeholders

3. **Gather Prompt Details**
   - **Objective**: Main goal of the prompt
   - **Required Context**: What information is needed
   - **Instructions**: Specific steps to execute
   - **Output Format**: Expected result format
   - **Variables**: Any template variables needed (e.g., `{filename}`, `{config}`)

4. **Create Prompt File**
   ```markdown
   # [Action Display Name]
   
   ## Objective
   [What this action accomplishes]
   
   ## Context
   [Background information and requirements]
   
   ## Instructions
   1. [Step 1]
   2. [Step 2]
   3. [Step N]
   
   ## Expected Output
   [Description of what should be returned]
   
   ## Examples (Optional)
   ```

5. **Prepare Configuration Entry**
   - Format the YAML entry for agent.yaml:
   ```yaml
   - name: [action-name]
     file: [action-name].md
     description: [action-description]
     trigger: "[action-trigger]"
   ```

## Outputs
- `prompt-file`: Path to created prompt file
- `prompt-config`: YAML configuration to add to agent.yaml

## Validation
- Prompt file exists and is readable
- File contains all required sections
- Valid markdown formatting
- No syntax errors in template variables

## Example Prompt Creation
```markdown
# Validate Dependencies

## Objective
Validate that all project dependencies are properly installed and compatible.

## Context
This action checks package.json, requirements.txt, or other dependency files
and verifies installation status and version compatibility.

## Instructions
1. Identify dependency file(s) in the project
2. Parse dependency list
3. Check installation status for each dependency
4. Verify version compatibility
5. Report any missing or incompatible dependencies

## Expected Output
- List of all dependencies with status (installed/missing)
- Version compatibility report
- Recommendations for resolving issues
```

## Error Handling
- File creation failure: Check permissions, retry
- Invalid template variables: Validate syntax
- Missing required sections: Prompt for completion
