# Project Structure

## Directory Philosophy

The project uses a two-tier documentation structure that separates reusable process from project-specific content.

### `.hub/` - Agent Framework
Contains the AgentHub framework configuration and agent definitions:
- **`agents/`**: Agent definitions with configurations and workflows
- **`formatting.md`**: Standard communication patterns for all agents
- **`specification.md`**: Framework specification for AI copilots

**Purpose**: Defines the agent framework and how agents operate

### `example/` - Reference Implementation
Contains example prompts and templates for new projects:
- **`prompts/`**: Sample process prompts for development lifecycle
- **`templates/`**: Reference templates for documentation
- **`info.md`**: Example development lifecycle documentation

**Purpose**: Provides reference implementation for project initialization

## Standard Project Structure

When initializing a new project, create this structure:

### `docs/` - Project Documentation Root
All project-specific documentation lives here with emoji prefixes for visual organization:

#### `docs/🎨 features/`
Feature-specific documentation organized by feature:
```
features/
└── [feature-name]/
    ├── story-[no].md          # User story
    ├── implementation-[no].md  # Implementation plan
    └── feature-overview.md     # Feature summary
```

**Purpose**: Track individual features and their implementation

#### `docs/🏗️ architecture/`
System architecture and technical decisions:
```
architecture/
├── system-overview.md    # High-level architecture
├── business-overview.md  # Business context
└── decisions/            # Architectural Decision Records
    └── ADR-[XXX]-[title].md
```

**Purpose**: Define system structure and document key decisions

#### `docs/🔌 api/`
API documentation and specifications:
```
api/
├── endpoints/           # API endpoint documentation
├── schemas/            # Data schemas
└── authentication.md   # Auth documentation
```

**Purpose**: Document system interfaces

#### `docs/💻 coding-standards/`
Technology-specific coding standards:
```
coding-standards/
├── development-standards.md  # General standards
├── testing-standards.md      # Testing guidelines
└── [technology]-standards.md # Tech-specific rules
```

**Purpose**: Define and enforce code quality standards

#### `docs/🤖 agent/`
Agent activity tracking and learnings:
```
agent/
├── 💡 learnings/              # Captured insights
│   └── AL-[XXX]-[title].md
├── 📊 learning-index.md       # Learning catalog
└── 🔄 retrospectives/         # Periodic reviews
```

**Purpose**: Track agent activities and capture knowledge

#### `docs/📋 agent-changelog.md`
Comprehensive audit log of all agent activities

**Purpose**: Provide complete activity history

## Structure Benefits

### Separation of Concerns
- **Process vs Content**: Framework defines HOW, docs define WHAT
- **Reusable vs Specific**: Templates are reusable, docs are project-specific
- **Agent vs Human**: Clear boundaries between agent-managed and human-created content

### Scalability
- Easy to find relevant documentation
- Clear ownership of different areas
- Can grow without becoming unwieldy
- Visual organization aids navigation

### Maintainability
- Templates ensure consistency
- Clear structure reduces confusion
- Easy to identify gaps
- Straightforward to update

## File Naming Conventions

### Use Descriptive Names
- `feature-authentication-flow.md` not `feature1.md`
- `ADR-001-database-selection.md` not `decision-1.md`
- `AL-042-testing-strategy.md` not `learning-42.md`

### Use Consistent Prefixes
- Stories: `story-[no].md`
- Implementations: `implementation-[no].md`
- ADRs: `ADR-[XXX]-[title].md`
- Learnings: `AL-[XXX]-[title].md`

### Use Kebab-Case
- `feature-name` not `FeatureName` or `feature_name`
- `multi-word-title` not `MultiWordTitle`

## Directory Structure Rules

### Required Directories
These must exist in every initialized project:
- `docs/🎨 features/`
- `docs/🏗️ architecture/`
- `docs/💻 coding-standards/`
- `docs/🤖 agent/`

### Required Files
These must exist in every initialized project:
- `docs/🏗️ architecture/system-overview.md`
- `docs/🏗️ architecture/business-overview.md`
- `docs/💻 coding-standards/development-standards.md`
- `docs/📋 agent-changelog.md`

### Optional Directories
Create these as needed:
- `docs/🔌 api/` (for projects with APIs)
- `docs/📚 guides/` (for user guides)
- `docs/🔧 operations/` (for operational docs)

## Structure Evolution

### Starting Structure
New projects start with minimal required structure.

### Growing Structure
As project matures, add:
- More feature directories
- Additional ADRs
- Technology-specific standards
- Operational documentation

### Refactoring Structure
When directories become unwieldy:
- Add sub-categories
- Archive old content
- Consolidate related docs
- Update organization in ADR

## Access Patterns

### By Role
- **Developers**: features/, coding-standards/, architecture/
- **Product**: features/, architecture/business-overview.md
- **Operations**: architecture/, operations/
- **New team members**: business-overview.md, system-overview.md, coding-standards/

### By Activity
- **Starting feature**: Check features/, architecture/
- **Making decision**: Create ADR in architecture/decisions/
- **Reviewing code**: Check coding-standards/
- **Troubleshooting**: Check architecture/, agent/learnings/

## Structure Validation

### Completeness Checks
- All required directories exist
- All required files exist
- Files use proper templates
- Naming conventions followed

### Quality Checks
- Documentation is current
- No orphaned files
- Links are valid
- Structure supports team needs

Run validation after initialization and periodically during development.
