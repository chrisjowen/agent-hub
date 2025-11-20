# Stage 6: Validate Agent Configuration

## Objective
Validate the updated agent configuration to ensure all actions are properly configured and functional.

## Actions

1. **Run Configuration Validation**
   - Use the `validate-agent` custom tool if available
   - Or perform manual validation checks

2. **Validate YAML Syntax**
   - Parse agent.yaml as YAML
   - Check for syntax errors
   - Verify all required fields present
   - Check data types match schema

3. **Validate Action References**
   
   **For Prompt Actions:**
   - Verify prompt file exists at specified path
   - Check file is readable
   - Validate markdown formatting
   - Check for required sections
   
   **For Workflow Actions:**
   - Verify workflow directory exists
   - Check workflow.yaml exists and is valid
   - Verify all stage files exist
   - Validate stage dependencies
   - Check for circular dependencies
   - Ensure all outputs/inputs are defined

4. **Check for Conflicts**
   - No duplicate action names
   - No duplicate trigger phrases
   - Action names follow naming conventions (kebab-case)
   - Triggers are clear and unambiguous

5. **Validate Directory Structure**
   - Required directories exist:
     - `prompts/` (if prompt actions defined)
     - `workflows/` (if workflow actions defined)
   - Files are in correct locations
   - Permissions are correct

6. **Test Action Discoverability**
   - Ensure actions can be found by name
   - Verify triggers are properly formatted
   - Check descriptions are meaningful

7. **Generate Validation Report**
   ```
   ✓ YAML syntax valid
   ✓ Action references resolved
   ✓ File structure correct
   ✓ No conflicts detected
   ✓ Configuration is valid
   
   Actions added:
   - [action-name]: [description]
     Type: [prompt/workflow]
     Trigger: "[trigger-phrase]"
     Status: ✓ Ready
   ```

## Outputs
- `validation-result`: "success" or "failure"
- `validation-messages`: List of validation messages (errors, warnings, info)

## Success Criteria
- All validation checks pass
- No critical errors
- Warnings are acceptable (documented)
- All files accessible
- Configuration is well-formed

## Validation Levels

**Critical (Must Pass):**
- YAML syntax valid
- Referenced files exist
- No circular dependencies
- Required fields present

**Warnings (Should Address):**
- Missing optional fields
- Unconventional naming
- Missing descriptions
- No examples provided

**Info (Nice to Have):**
- Could add more detailed documentation
- Consider adding examples
- Optimization suggestions

## Error Handling
- **Critical Errors**: 
  - Display error details
  - Offer to rollback changes
  - Provide guidance on fixing
  
- **Warnings**:
  - Display warnings
  - Allow user to proceed or fix
  - Provide suggestions

- **Validation Failure**:
  - Show all errors
  - Offer to restore from backup
  - Allow manual correction
  - Re-run validation after fixes

## Example Validation Output

**Success:**
```
✅ Agent Configuration Validation - PASSED

Agent: devhub
Configuration: /Users/user/.hub/agents/devhub/agent.yaml

Checks Performed:
✓ YAML syntax valid
✓ Action 'deploy-application' workflow found
✓ All 4 workflow stages exist
✓ No circular dependencies
✓ Stage dependencies valid
✓ No naming conflicts
✓ Directory structure correct

Actions Added:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Name: deploy-application
Type: Workflow (4 stages)
Description: Deploy application with pre-checks and rollback
Trigger: "deploy app"
Path: .hub/agents/devhub/workflows/deploy-application/
Status: ✓ Ready to use
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

The agent configuration has been successfully updated!
```

**Failure:**
```
❌ Agent Configuration Validation - FAILED

Critical Errors:
✗ Workflow file missing: workflows/deploy-application/workflow.yaml
✗ Stage file not found: workflows/deploy-application/stages/03-deploy.md
✗ Circular dependency detected: stage-a → stage-b → stage-a

Warnings:
⚠ Missing trigger phrase for action 'deploy-application'
⚠ Stage description empty for stage 'health-check'

Please fix these issues and run validation again.
Backup available at: agent.yaml.bak
```

## Post-Validation Actions
- If successful: Display success message and summary
- If failed: Offer to fix issues or rollback
- In both cases: Provide guidance on next steps
