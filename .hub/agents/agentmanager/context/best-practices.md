# DevHub Agent Best Practices

## Agent Design

### Single Responsibility
Each agent should have one clear purpose. Don't create "do everything" agents.

**Good**: `feature-developer` focused on implementing features
**Bad**: `super-agent` that does development, testing, deployment, and documentation

### Naming Conventions
- Use kebab-case for agent names
- Make names descriptive and specific
- Follow pattern: `[domain]-[role]` (e.g., `code-auditor`, `test-generator`)

### Documentation First
Write comprehensive instructions.md before implementing agent logic. Consider:
- What is the agent's purpose?
- How does it adhere to each DevHub principle?
- What are its core responsibilities?
- How should it interact with users?
- What quality standards does it enforce?

## Configuration

### Quality Gates
Always define appropriate quality gates:

**Development agents** should have:
- Pre: Existing tests pass, lint clean
- Post: New tests pass, coverage meets threshold

**Audit agents** should have:
- Pre: Gather baseline metrics
- Post: Compare against baseline, flag regressions

### Context Files
Provide agents with necessary context:
- Coding standards
- Architecture documentation
- API specifications
- Style guides
- Compliance requirements

### Tools
Only enable tools the agent actually needs. Don't give deployment access to ideation agents.

## Workflow Design

### Stage Granularity
Each stage should accomplish one clear objective:

**Good stages**:
- Analyze requirements
- Design solution
- Implement feature
- Write tests
- Update documentation

**Bad stages**:
- Do everything
- Fix stuff
- Make it work

### Dependencies
Explicitly define stage dependencies to ensure proper order:

```yaml
stages:
  - id: design
    dependencies: []
  - id: implement
    dependencies: [design]
  - id: test
    dependencies: [implement]
```

### Adaptive Workflows
Use adaptive workflows when:
- Stages might be skipped based on conditions
- Different paths are needed for different scenarios
- User input can change the flow

Don't use adaptive workflows when:
- Flow is always linear
- All stages are always required
- Simplicity is more important than flexibility

## UX Consistency

### Response Templates
Always include:
- Clear action summary
- Status indicators (✓/✗)
- Quality gate results
- Next steps

### Progress Indicators
For multi-stage workflows, show:
- Current stage
- Completed stages
- Remaining stages
- Estimated completion

### Error Messages
Make errors actionable:

**Bad**: "Error: Invalid config"
**Good**: "Error: Missing required field 'name' in agent.yaml. Add a name field with your agent identifier."

## Introspection

### Metrics to Track
Track metrics that help improve the agent:
- Success/failure rates
- Time taken for operations
- Common errors
- User satisfaction indicators

### Audit Logging
Log significant actions:
- Agent invocations
- Quality gate results
- Errors and corrections
- User decisions

### Self-Correction
Enable self-correction for:
- Syntax errors that can be auto-fixed
- Missing required fields with sensible defaults
- Common mistakes with known solutions

## Extension Points

### Custom Templates
Allow users to provide custom templates for:
- File generation
- Code scaffolding
- Documentation structure

### Lifecycle Hooks
Support hooks at key points:
- Before action starts
- After quality gates
- On error
- After completion

### Tool Integration
Make it easy to add custom tools that the agent can invoke.

## Testing Agents

### Validate Configuration
Always validate agent.yaml:
- Valid YAML syntax
- Required fields present
- Valid tool references
- Correct file paths

### Test Workflows
Test workflow execution:
- All stages execute in order
- Dependencies are respected
- Conditions work correctly
- Outputs are passed between stages

### Quality Gate Testing
Verify quality gates:
- Pre-gates block when thresholds not met
- Post-gates validate work completed
- Thresholds are appropriate for agent type

## Common Pitfalls

### Over-Configuration
Don't require configuration for everything. Provide sensible defaults.

### Under-Documentation
Don't skip the instructions.md. It's critical for agent behavior.

### Tool Overload
Don't enable every possible tool. Be selective.

### Unclear Focus
Don't make agents too broad. Keep focus narrow and clear.

### Ignoring Principles
Don't skip DevHub principles. Each principle has a purpose.

## Version Management

### Semantic Versioning
Use semantic versioning:
- MAJOR: Breaking changes to agent interface
- MINOR: New features, backwards compatible
- PATCH: Bug fixes, no new features

### Changelog
Maintain a changelog for each agent documenting:
- What changed
- Why it changed
- Migration guide for breaking changes

## Collaboration

### Code Review
Review agent configurations like code:
- Check for principle adherence
- Verify quality gates are appropriate
- Ensure documentation is clear
- Test workflows thoroughly

### Sharing Agents
When sharing agents:
- Document prerequisites
- Provide examples
- Include troubleshooting guide
- Specify compatible configurations
