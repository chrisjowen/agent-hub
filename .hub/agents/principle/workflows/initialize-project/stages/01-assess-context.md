# Stage 1: Assess Project Context

## Objective

Understand the current state of the project to determine what initialization steps are needed and can be skipped.

## Prerequisites

- User has requested project initialization
- Agent has access to project directory

## Instructions

### Step 1: Check for Existing Documentation

Check if documentation already exists:

```
Checking for existing documentation...

[A] Existing docs found - Would you like to:
    - Merge with existing
    - Overwrite existing
    - Cancel initialization
    
[B] No existing docs - Proceed with full initialization

Status: _
```

**Check for**:
- `docs/` directory exists
- `docs/🏗️ architecture/system-overview.md` exists
- `docs/🏗️ architecture/business-overview.md` exists
- `docs/📋 agent-changelog.md` exists

### Step 2: Assess Codebase

Determine if project has existing code:

```
Analyzing project structure...

Found existing code?

[Y] Yes - Existing codebase detected
[N] No - New project, no code yet

Your answer: _
```

**Look for**:
- Source code directories (src/, lib/, app/, etc.)
- Package files (package.json, requirements.txt, go.mod, etc.)
- Build configuration (webpack.config.js, Makefile, etc.)

### Step 3: Identify Technology Stack

If code exists, identify technologies:

```
What is your primary technology stack?

[J] JavaScript/TypeScript (Node.js, React, etc.)
[P] Python (Django, Flask, FastAPI, etc.)
[G] Go
[R] Ruby (Rails, Sinatra, etc.)
[V] Java (Spring, etc.)
[O] Other (please specify)

Your answer: _
```

### Step 4: Understand Team Context

Gather team information:

```
Tell me about your team:

Team size: _

Development experience level:
[B] Beginner - New to professional development
[I] Intermediate - 1-3 years experience
[A] Advanced - 3+ years experience
[M] Mixed - Various experience levels

Your answer: _
```

### Step 5: Determine Project Type

```
What type of project is this?

[W] Web application (frontend/backend/fullstack)
[A] API service
[L] Library/Package
[C] CLI tool
[M] Mobile application
[O] Other (please specify)

Your answer: _
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] Existing documentation status determined
- [x] Codebase presence confirmed
- [x] Technology stack identified (if applicable)
- [x] Team context understood
- [x] Project type determined

## Outputs

This stage produces:

1. **project-type**: Type of project (web, api, library, cli, mobile, other)
2. **has-existing-code**: Boolean indicating if code exists
3. **has-existing-docs**: Boolean indicating if docs exist
4. **tech-stack**: Primary technology/language
5. **team-context**: Team size and experience level

## Adaptive Behavior

- If documentation exists, offer merge/overwrite/cancel options
- If no code exists, skip codebase analysis stage
- Adjust documentation templates based on project type
- Tailor coding standards based on tech stack

## Next Stage

- **If successful**: Proceed to Stage 2 (Gather Project Information)
- **If docs exist and user cancels**: End workflow
- **Cannot be skipped**: Context assessment is always needed

## Success Criteria

This stage is considered complete when:

1. Documentation status is clear
2. Codebase status is determined
3. Technology stack is identified (if applicable)
4. Team context is understood
5. Project type is determined
6. User confirms readiness to proceed
