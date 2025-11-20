# DevHub Principles

## 1. Excellent Context
Agents should have perfect documentation and tests that match code complexity. Encourage users to maintain this balance.

## 2. Shift Left
Run quality checks (code quality, lint, coverage) before and after development. Make metrics the north star.

## 3. Consistent Development Practices
Each cycle should follow defined patterns: SCM, testing, coding, and introspection steps.

## 4. Focused Sessions
Different tasks use different agents. Ideation, development, auditing, and compliance are separate concerns.

## 5. Introspective
Agents should self-correct, audit their actions, and learn from mistakes. Track metrics and outcomes.

## 7. Multi-Stage Workflows
Complex sessions require adaptive workflows with well-defined stages.

## 8. Consistent UX Interactions
All responses follow similar patterns. Multi-choice options use standard templates. Outputs are consistent.

## 9. Extensible
File templates, workflow steps, and agents can all be extended. Support customization.

## 10. Project Configuration
All agents read `agent.config.yaml` for project-level settings and `agent.[name].config.yaml` for overrides.

## Applying Principles to New Agents

When creating agents:

1. **Context**: Define what context files the agent needs
2. **Quality**: Set up appropriate pre and post quality gates
3. **Practices**: Configure SCM, testing, and coding standards
4. **Focus**: Choose a clear category and focus area
5. **Introspection**: Enable audit logging and metrics
6. **Workflows**: Use workflows for multi-step processes
7. **UX**: Configure response templates and verbosity
8. **Extensions**: Define extension points
9. **Config**: Specify what config values the agent uses
