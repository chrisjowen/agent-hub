# Stage 4: Analyze Existing Codebase

## Objective

Analyze the existing codebase to document current architecture, components, dependencies, and features.

## Prerequisites

- Stage 3 completed with base documentation created
- Existing codebase confirmed in Stage 1
- Read access to source code

## Instructions

### Step 1: Identify Main Components

Analyze codebase structure and identify major components:

```
Analyzing codebase structure...

Found components:
```

**Look for**:
- Application entry points
- Major modules/packages
- Service layers
- Data layers
- UI components (if applicable)

### Step 2: Map Dependencies

Identify internal and external dependencies:

```
Analyzing dependencies...

External Dependencies:
{list from package files}

Internal Dependencies:
{component relationships}
```

**Check**:
- Package.json, requirements.txt, go.mod, etc.
- Import/require statements
- Module relationships

### Step 3: Inventory Existing Features

Identify and document existing features:

```
What are the main features currently implemented?

For each major feature, I'll create a feature overview document.

Major features found:
1. {feature-name}
2. {feature-name}
3. {feature-name}

Any additional features to document? _
```

### Step 4: Document Architecture Patterns

Identify architecture patterns in use:

```
Analyzing architecture patterns...

Found patterns:
- {pattern-type}: {description}
- {pattern-type}: {description}
```

**Look for**:
- MVC, MVVM, layered architecture
- Microservices, monolith
- Event-driven patterns
- Design patterns in use

### Step 5: Identify Technical Debt

Note areas needing improvement:

```
Reviewing code for technical debt...

Found potential areas for improvement:
```

**Check for**:
- TODO/FIXME comments
- Duplicated code
- Complex functions
- Missing tests
- Outdated dependencies

### Step 6: Create Feature Documentation

For each major feature, create documentation:

`docs/🎨 features/{feature-name}/feature-overview.md`

**Include**:
- Feature purpose
- User workflows
- Technical implementation
- Current status
- Improvement opportunities

```
Creating feature documentation...

✓ Created: docs/🎨 features/{feature-1}/feature-overview.md
✓ Created: docs/🎨 features/{feature-2}/feature-overview.md
```

### Step 7: Update System Overview

Enhance system overview with discovered information:

**Add**:
- Actual component inventory
- Real dependency list
- Current architecture patterns
- Performance characteristics
- Known limitations

```
✓ Updated: docs/🏗️ architecture/system-overview.md with codebase analysis
```

### Step 8: Document Technical Debt

Create technical debt tracking:

`docs/🏗️ architecture/technical-debt.md`

**Include**:
- Identified debt items
- Impact assessment
- Recommended remediation
- Priority ranking

```
✓ Created: docs/🏗️ architecture/technical-debt.md
```

## Quality Checks

Before proceeding to the next stage, verify:

- [x] All major components identified
- [x] Dependencies documented accurately
- [x] Feature inventory complete
- [x] Architecture patterns documented
- [x] Technical debt noted
- [x] Feature overviews created
- [x] System overview updated with real information
- [x] Analysis reflects actual codebase state

## Outputs

This stage produces:

1. **component-inventory**: List of major system components
2. **dependency-list**: External and internal dependencies
3. **feature-inventory**: Documented existing features
4. **architecture-patterns**: Patterns and approaches in use
5. **technical-debt**: Known issues and improvements

## Adaptive Behavior

**This stage is skipped if**:
- No existing code (new project)
- User chooses to skip codebase analysis
- Codebase is inaccessible

**Scale analysis based on**:
- Codebase size (lightweight for small, thorough for large)
- Project complexity
- Time available
- Analysis importance to team

**Handle errors**:
- **Can't read files**: Report access issues and continue with available info
- **Unknown technology**: Ask user for guidance
- **Complex structure**: Focus on high-level organization

## Next Stage

- **If successful**: Proceed to Stage 5 (Validate and Finalize)
- **If skipped**: Proceed directly to Stage 5
- **If failed**: Continue to Stage 5 with partial analysis

## Success Criteria

This stage is considered complete when:

1. Major components are identified and documented
2. Dependencies are cataloged
3. Existing features have overview documentation
4. Architecture patterns are noted in system overview
5. Technical debt is documented (if found)
6. Analysis provides value for team understanding
7. Documentation accurately reflects codebase reality
