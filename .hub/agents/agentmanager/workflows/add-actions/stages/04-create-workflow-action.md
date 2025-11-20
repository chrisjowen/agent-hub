# Stage 4: Create Workflow Action

## Objective
Create a new multi-stage workflow with proper directory structure and configuration.

## Prerequisites
- `action-type == "workflow"`

## Actions

1. **Design Workflow Structure**
   - Explain workflow components:
     - **Stages**: Individual steps in the workflow
     - **Dependencies**: Which stages depend on others
     - **Conditions**: When stages should execute
     - **Outputs**: What each stage produces
     - **Adaptive**: Whether workflow can adjust based on results

2. **Gather Workflow Details**
   - **Number of stages**: "How many stages will this workflow have?"
   - **Adaptive behavior**: "Should this workflow adapt based on intermediate results? [yes/no]"
   - **Allow skip**: "Can stages be skipped? [yes/no]"
   - **Allow reorder**: "Can stages be reordered during execution? [yes/no]"

3. **Define Each Stage**
   For each stage (1 to N):
   - **Stage ID**: Kebab-case identifier
   - **Stage Name**: Display name
   - **Stage Description**: What this stage does
   - **Dependencies**: Which prior stages must complete first
   - **Conditions**: When this stage should execute (optional)
   - **Required**: Is this stage mandatory? [yes/no]
   - **Outputs**: What data this stage produces

4. **Create Workflow Directory Structure**
   ```
   [agent-path]/workflows/[action-name]/
   ├── workflow.yaml
   └── stages/
       ├── 01-[stage-1-name].md
       ├── 02-[stage-2-name].md
       └── 0N-[stage-n-name].md
   ```

5. **Generate workflow.yaml**
   ```yaml
   name: [action-name]
   description: [action-description]
   version: 1.0.0
   
   adaptive: [true/false]
   allowSkip: [true/false]
   allowReorder: [true/false]
   
   stages:
     - id: [stage-id]
       name: [stage-name]
       file: stages/[stage-file].md
       order: [1..N]
       required: [true/false]
       dependencies: [list]
       conditions: [list]
       outputs: [list]
   
   qualityGates: []
   errorHandling:
     strategy: rollback
     retryAttempts: 1
   ```

6. **Generate Stage Files**
   For each stage, create markdown file with template:
   ```markdown
   # Stage [N]: [Stage Name]
   
   ## Objective
   [What this stage accomplishes]
   
   ## Actions
   1. [Action 1]
   2. [Action 2]
   
   ## Outputs
   - `[output-1]`: [description]
   
   ## Error Handling
   [How to handle errors]
   ```

7. **Create Stage Content**
   - Prompt user for detailed instructions for each stage
   - Or offer to use AI to generate stage content based on description
   - Allow iterative refinement

8. **Prepare Configuration Entry**
   ```yaml
   - name: [action-name]
     directory: [action-name]
     description: [action-description]
     trigger: "[action-trigger]"
     adaptive: [true/false]
   ```

## Outputs
- `workflow-directory`: Path to created workflow directory
- `workflow-stages`: List of stage files created
- `workflow-config`: YAML configuration to add to agent.yaml

## Validation
- All directories created successfully
- workflow.yaml is valid YAML
- All stage files exist
- Stage dependencies are acyclic
- All referenced stages exist
- Required fields are present

## Example Workflow Structure

**User Input:**
```
Workflow name: deploy-application
Description: Deploy application with pre-checks and rollback capability
Number of stages: 4
Adaptive: yes

Stage 1:
  ID: pre-deployment-checks
  Name: Pre-deployment Checks
  Description: Validate environment and dependencies
  Required: yes
  Dependencies: none

Stage 2:
  ID: backup-current
  Name: Backup Current Version
  Description: Create backup of current deployment
  Required: yes
  Dependencies: pre-deployment-checks

Stage 3:
  ID: deploy
  Name: Deploy Application
  Description: Deploy new version to environment
  Required: yes
  Dependencies: backup-current

Stage 4:
  ID: health-check
  Name: Health Check
  Description: Verify deployment health
  Required: yes
  Dependencies: deploy
```

## Error Handling
- Directory creation failure: Check permissions, cleanup, retry
- Invalid YAML: Show syntax errors, allow correction
- Circular dependencies: Detect and prompt for resolution
- Missing stage content: Offer templates or AI generation
