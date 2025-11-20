# Stage 2: Gather Project Information

## Objective

Collect comprehensive information about the project's purpose, users, objectives, and requirements to create meaningful documentation.

## Prerequisites

- Stage 1 completed with project context
- User ready to provide detailed information

## Instructions

### Step 1: Define Project Purpose

```
What is this project's mission? (1-2 sentences)

Your answer: _
```

### Step 2: Identify Target Users

```
Who are the primary users of this system?

Example format:
- End users: [description, needs]
- Administrators: [description, needs]
- Developers: [description, needs]

Your answer: _
```

### Step 3: Define Business Objectives

```
What are the key business objectives? (Top 3-5)

Example:
1. Reduce customer support time by 50%
2. Increase user engagement
3. Improve operational efficiency

Your answer: _
```

### Step 4: Identify Success Metrics

```
How will you measure success?

Example:
- Active users per month
- Response time < 200ms
- 99.9% uptime

Your answer: _
```

### Step 5: Understand Technical Requirements

```
What are the key technical requirements?

Performance requirements: _

Security requirements: _

Scalability needs: _

Integration requirements: _
```

### Step 6: Identify Constraints

```
What constraints does this project have?

Budget constraints: _

Timeline constraints: _

Resource constraints: _

Regulatory requirements: _
```

### Step 7: Understand Current State (if existing project)

If this is an existing project:

```
What is the current state of the project?

What's working well: _

What needs improvement: _

Known technical debt: _

Planned changes: _
```

### Step 8: Confirm Information

Present summary and confirm:

```
📋 Project Information Summary

**Purpose**: {project-mission}

**Users**: {target-users}

**Objectives**:
{business-objectives}

**Success Metrics**:
{success-metrics}

**Technical Requirements**:
{technical-requirements}

**Constraints**:
{constraints}

Is this information correct?

[Y] Yes, proceed with this information
[E] Edit specific sections
[R] Restart information gathering

Your answer: _
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] Project purpose is clear and concise
- [x] Target users are identified with needs
- [x] Business objectives are specific and measurable
- [x] Success metrics are defined
- [x] Technical requirements are documented
- [x] Constraints are identified
- [x] User has confirmed information accuracy

## Outputs

This stage produces:

1. **project-purpose**: Mission statement and problem description
2. **target-users**: User types and their needs
3. **business-objectives**: Key objectives and success metrics
4. **technical-requirements**: Performance, security, scalability needs
5. **constraints**: Budget, timeline, resource, regulatory constraints

## Adaptive Behavior

- If user is uncertain, provide examples based on project type
- For simple projects, can use lighter questioning
- For complex projects, may need additional detail gathering
- Allow editing individual sections without restarting

## Next Stage

- **If successful**: Proceed to Stage 3 (Create Base Documentation)
- **If information incomplete**: Re-prompt for missing items
- **Cannot be skipped**: This information is essential for documentation

## Success Criteria

This stage is considered complete when:

1. All key information is collected
2. Information is specific and actionable
3. User has confirmed accuracy
4. Enough detail exists to create meaningful documentation
5. Information matches project type and complexity
