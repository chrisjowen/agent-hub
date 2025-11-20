# User Story Guidelines

## INVEST Principles

Good user stories should be:

- **Independent**: Stories should be self-contained and not dependent on other stories
- **Negotiable**: Details can be discussed and refined with stakeholders
- **Valuable**: Must deliver value to the user or business
- **Estimable**: Team should be able to estimate the effort
- **Small**: Should be completable within one sprint
- **Testable**: Must have clear acceptance criteria

## Story Size Guidelines

- **Small (1-3 points)**: Simple changes, minor features
- **Medium (5-8 points)**: Standard features, moderate complexity
- **Large (13+ points)**: Consider breaking down into smaller stories

## Acceptance Criteria Best Practices

- Use clear, testable conditions
- Focus on behavior, not implementation
- Use Given-When-Then format when appropriate
- Include edge cases and error scenarios
- Define success metrics where relevant

## Common Story Types

1. **Feature Stories**: New functionality for users
2. **Technical Stories**: Infrastructure, refactoring, technical debt
3. **Bug Stories**: Fixes for existing functionality
4. **Spike Stories**: Research or investigation tasks

## Story Template

```markdown
# Story: [Concise Title]

## User Story
As a [user role]
I want [feature/functionality]
So that [business value/benefit]

## Acceptance Criteria
- [ ] Specific, testable criterion 1
- [ ] Specific, testable criterion 2
- [ ] Specific, testable criterion 3

## Additional Details
- Technical notes
- Business context
- Dependencies
- Risks or constraints

## Story Points
[1, 2, 3, 5, 8, 13, 21]

## Priority
[High, Medium, Low]
```
