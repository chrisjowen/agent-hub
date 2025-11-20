# Stage 3: Create Base Documentation

## Objective

Create the complete documentation structure with customized content based on gathered information.

## Prerequisites

- Stage 1 and 2 completed with all required information
- Templates available in agent templates directory
- Write permissions in project directory

## Instructions

### Step 1: Create Directory Structure

Create the base documentation directories:

```
Creating documentation structure...

📁 Creating directories:
- docs/🎨 features/
- docs/🏗️ architecture/
- docs/🏗️ architecture/decisions/
- docs/🔌 api/
- docs/💻 coding-standards/
- docs/🤖 agent/
- docs/🤖 agent/💡 learnings/
- docs/🤖 agent/🔄 retrospectives/
```

### Step 2: Create Business Overview

Use gathered information to create `docs/🏗️ architecture/business-overview.md`:

**Content includes**:
- Project Mission (from project-purpose)
- Problem Statement
- Target Users (from target-users)
- Business Objectives (from business-objectives)
- Success Metrics (from business-objectives)
- Constraints (from constraints)

```
✓ Created: docs/🏗️ architecture/business-overview.md
```

### Step 3: Create System Overview

Create `docs/🏗️ architecture/system-overview.md` using template:

**Customize with**:
- Technology stack (from tech-stack)
- Project type (web, api, library, etc.)
- Technical requirements (from technical-requirements)
- Performance and scalability needs

```
✓ Created: docs/🏗️ architecture/system-overview.md
```

### Step 4: Create Coding Standards

Create technology-specific standards in `docs/💻 coding-standards/`:

**Files to create**:
- `development-standards.md` (general standards)
- `testing-standards.md` (testing guidelines)
- `{technology}-standards.md` (tech-specific, e.g., `javascript-standards.md`)

```
✓ Created: docs/💻 coding-standards/development-standards.md
✓ Created: docs/💻 coding-standards/testing-standards.md
✓ Created: docs/💻 coding-standards/{tech-stack}-standards.md
```

### Step 5: Create Initial ADR

Create first ADR documenting technology stack choice:

`docs/🏗️ architecture/decisions/ADR-001-technology-stack.md`

**Include**:
- Technology choices and rationale
- Decision drivers
- Considered alternatives
- Consequences

```
✓ Created: docs/🏗️ architecture/decisions/ADR-001-technology-stack.md
```

### Step 6: Initialize Agent Changelog

Create `docs/📋 agent-changelog.md` with initialization entry:

**Content includes**:
- Template structure from agent-changelog-template.md
- First entry documenting this initialization
- Files created list
- Next steps

```
✓ Created: docs/📋 agent-changelog.md
```

### Step 7: Create Agent Directories

Set up agent learning and tracking structure:

**Create**:
- `docs/🤖 agent/💡 learnings/README.md`
- `docs/🤖 agent/📊 learning-index.md`
- `docs/🤖 agent/🔄 retrospectives/README.md`

```
✓ Created: docs/🤖 agent/ structure
```

### Step 8: Create README Files

Create README.md files in key directories for guidance:

**READMEs for**:
- `docs/🎨 features/README.md`
- `docs/🔌 api/README.md` (if API project)
- `docs/🏗️ architecture/decisions/README.md`

```
✓ Created: README files in key directories
```

### Step 9: Verify File Creation

Check all files were created successfully:

```
Verifying documentation structure...

✓ All required directories created
✓ All required files created
✓ All files contain customized content
✓ No template placeholders remaining
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] All required directories exist
- [x] Business overview is complete and customized
- [x] System overview has relevant sections filled
- [x] Coding standards files created for tech stack
- [x] Initial ADR documents technology decisions
- [x] Agent changelog initialized with first entry
- [x] Agent learning structure created
- [x] README files provide clear guidance
- [x] No template {{placeholders}} remain
- [x] All files use proper markdown formatting

## Outputs

This stage produces:

1. **docs-created**: List of all created files
2. **directory-structure**: Complete directory tree
3. **templates-used**: Which templates were used
4. **customization-complete**: Boolean indicating all content is customized

These outputs will be used for validation and reporting.

## Adaptive Behavior

- Skip API documentation if not an API project
- Adjust coding standards based on tech stack
- Create additional ADRs if complex decisions were made
- Scale documentation depth based on project complexity

**If errors occur**:
- **Permission denied**: Provide instructions to fix permissions
- **Directory exists**: Offer to merge or skip existing files
- **Template not found**: Create from scratch or report error

## Next Stage

- **If has-existing-code**: Proceed to Stage 4 (Analyze Existing Codebase)
- **If new project**: Skip to Stage 5 (Validate and Finalize)
- **If failed**: Report errors and offer to retry

## Success Criteria

This stage is considered complete when:

1. All required directories exist
2. All required files created with customized content
3. Documentation follows project structure standards
4. No template placeholders remain
5. File verification passes
6. User can immediately begin using documentation
