# Development Principles

## Core Principles

### 1. Story-Driven Development
Every feature starts with a clear story and implementation plan. This ensures:
- **Clear objectives**: Everyone understands what we're building and why
- **Measurable success**: Acceptance criteria define what "done" means
- **User focus**: Development is driven by user needs, not technical preferences
- **Traceability**: Every line of code traces back to a business requirement

**Application**:
- Create user stories before writing code
- Use story templates for consistency
- Include acceptance criteria in every story
- Reference story numbers in commits and PRs

### 2. Test-Driven Development (TDD)
Follow the red-green-refactor cycle for all code changes:
- **Red**: Write a failing test first
- **Green**: Write minimal code to make the test pass
- **Refactor**: Improve code while keeping tests green

**Benefits**:
- Better code design through testability requirements
- Higher confidence in changes
- Living documentation through tests
- Regression prevention

**Application**:
- Write tests before implementation
- One test at a time
- Keep tests simple and focused
- Maintain high test coverage

### 3. Documentation-First
Update documentation with every task completion:
- **Architecture docs**: System structure and decisions
- **Feature docs**: How features work and why they exist
- **Code docs**: Inline comments and docstrings
- **Process docs**: How the team works together

**Benefits**:
- Knowledge preservation
- Onboarding efficiency
- Decision traceability
- Maintenance ease

**Application**:
- Update docs in the same commit as code changes
- Use templates for consistency
- Keep documentation current, not aspirational
- Document decisions in ADRs

### 4. Quality Gates
All commits must pass tests and maintain code quality standards:
- **Pre-development**: Verify starting conditions
- **During development**: Run tests frequently
- **Post-development**: Full validation before completion

**Standards**:
- All tests must pass
- Code coverage maintained or improved
- No linting errors
- Security scan clean
- Documentation updated

### 5. Continuous Improvement
Learn from every cycle and improve processes:
- **Capture learnings**: Document insights and solutions
- **Track metrics**: Measure improvements objectively
- **Iterate process**: Refine workflows based on feedback
- **Share knowledge**: Make learnings accessible to team

## Principle Application by Phase

### Project Initialization
- **Story-Driven**: Document business objectives and user needs
- **Documentation-First**: Create comprehensive foundation docs
- **Quality Gates**: Validate documentation completeness
- **Continuous Improvement**: Set up learning capture system

### Feature Development
- **Story-Driven**: Create story with acceptance criteria
- **TDD**: Write tests first, implement, then refactor
- **Documentation-First**: Update docs with each task
- **Quality Gates**: Pass all gates before committing
- **Continuous Improvement**: Capture insights from implementation

### Code Review
- **Story-Driven**: Verify code meets story acceptance criteria
- **TDD**: Review test coverage and quality
- **Documentation-First**: Ensure docs are updated
- **Quality Gates**: Confirm all gates passed
- **Continuous Improvement**: Share feedback and learnings

### Deployment
- **Story-Driven**: Verify deployment meets story objectives
- **TDD**: Run full test suite
- **Documentation-First**: Update deployment docs
- **Quality Gates**: Production readiness checks
- **Continuous Improvement**: Monitor and learn from deployment

## Balancing Principles

### When Principles Conflict
Sometimes principles may appear to conflict. Here's how to balance:

1. **Speed vs Quality**: Quality gates are non-negotiable, but can be efficient
2. **Documentation vs Delivery**: Documentation is part of delivery, not separate
3. **Tests vs Features**: Tests enable sustainable feature delivery
4. **Process vs Flexibility**: Follow process but adapt when context demands

### Pragmatic Application
- **New projects**: Full rigor from day one
- **Existing projects**: Gradual adoption, start with documentation
- **Prototypes**: Lighter process but don't skip completely
- **Production code**: Full rigor always

## Measuring Principle Adherence

### Metrics to Track
- **Story coverage**: % of code with story traceability
- **Test coverage**: % of code covered by tests
- **Documentation completeness**: Required docs present and current
- **Quality gate pass rate**: % of commits passing all gates
- **Learning capture rate**: Learnings documented per cycle

### Success Indicators
- Team understands why each principle matters
- Principles are followed consistently
- Process feels supportive, not burdensome
- Quality improves over time
- Knowledge is shared effectively

## Common Anti-Patterns

### What to Avoid
- **Skipping stories**: Coding without clear requirements
- **Testing later**: Writing tests after implementation
- **Documentation debt**: Planning to "document later"
- **Ignoring gates**: Committing failing or incomplete work
- **Not learning**: Repeating mistakes without capture

### How to Recover
- **Stop**: Don't continue with bad practices
- **Assess**: Understand what was missed and why
- **Correct**: Go back and apply principles properly
- **Learn**: Document what went wrong and how to prevent it
- **Move forward**: Apply principles going forward

## Principle Evolution

These principles are living guidelines that evolve through:
- **Team feedback**: What works well, what doesn't
- **Project learnings**: Insights from actual application
- **Industry practices**: New methodologies and techniques
- **Tool improvements**: Better ways to implement principles

Update principles through ADRs when significant changes are needed.
