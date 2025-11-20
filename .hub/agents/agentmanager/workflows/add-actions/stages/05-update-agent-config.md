# Stage 5: Update Agent Configuration

## Objective
Update the target agent's agent.yaml file to include the new action(s).

## Actions

1. **Backup Current Configuration**
   - Create backup: `[agent-path]/agent.yaml.bak`
   - Timestamp the backup for safety
   - Keep last 5 backups (optional)

2. **Load Current Configuration**
   - Parse existing agent.yaml
   - Preserve all existing settings
   - Identify actions section

3. **Add Action to Configuration**
   
   **For Prompt Actions:**
   - Locate or create `actions.prompts` section
   - Add new entry:
   ```yaml
   actions:
     prompts:
       - name: [action-name]
         file: [action-name].md
         description: [action-description]
         trigger: "[action-trigger]"
   ```
   
   **For Workflow Actions:**
   - Locate or create `actions.workflows` section
   - Add new entry:
   ```yaml
   actions:
     workflows:
       - name: [action-name]
         directory: [action-name]
         description: [action-description]
         trigger: "[action-trigger]"
         adaptive: [true/false]
   ```

4. **Create Actions Section if Missing**
   If agent.yaml doesn't have an `actions` section, create it:
   ```yaml
   # Actions
   actions:
     prompts: []
     workflows: []
   ```

5. **Preserve YAML Formatting**
   - Maintain indentation (2 spaces)
   - Keep comments intact
   - Preserve section order
   - Maintain consistent style

6. **Write Updated Configuration**
   - Validate YAML syntax before writing
   - Write to agent.yaml
   - Verify file was written correctly

7. **Confirm Changes**
   - Display diff of changes
   - Show added action configuration
   - Prompt for confirmation if desired

## Outputs
- `updated-config`: Path to updated agent.yaml
- `actions-added`: List of actions successfully added

## Validation
- YAML is syntactically valid
- All required fields present
- No duplicate action names
- File is writable
- Backup created successfully

## Example Configuration Addition

**Before:**
```yaml
# Actions
actions:
  prompts:
    - name: validate-config
      file: validate-config.md
      description: Validate an agent's configuration
      trigger: "validate agent"
```

**After (Prompt Added):**
```yaml
# Actions
actions:
  prompts:
    - name: validate-config
      file: validate-config.md
      description: Validate an agent's configuration
      trigger: "validate agent"
    - name: check-dependencies
      file: check-dependencies.md
      description: Check project dependencies status
      trigger: "check dependencies"
```

**After (Workflow Added):**
```yaml
# Actions
actions:
  prompts:
    - name: validate-config
      file: validate-config.md
      description: Validate an agent's configuration
      trigger: "validate agent"
      
  workflows:
    - name: create-agent
      directory: create-agent
      description: Create a new agent with full scaffolding
      trigger: "create agent"
      adaptive: true
    - name: deploy-application
      directory: deploy-application
      description: Deploy application with pre-checks and rollback
      trigger: "deploy app"
      adaptive: true
```

## Error Handling
- Backup failure: Warn user, ask to proceed without backup
- YAML parse error: Show error, restore from backup
- Write failure: Check permissions, restore backup
- Invalid configuration: Show validation errors, allow correction
- Restore from backup on any critical failure
