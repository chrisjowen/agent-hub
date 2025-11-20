#!/bin/bash

# scaffold-agent.sh
# Creates the directory structure and initial files for a new DevHub agent

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
AGENT_NAME=""
DISPLAY_NAME=""
DESCRIPTION=""
CATEGORY=""
FOCUS_AREA=""
TOOLS=""

# Parse command line arguments
while [[ $# -gt 0 ]]; do
  case $1 in
    --name)
      AGENT_NAME="$2"
      shift 2
      ;;
    --display-name)
      DISPLAY_NAME="$2"
      shift 2
      ;;
    --description)
      DESCRIPTION="$2"
      shift 2
      ;;
    --category)
      CATEGORY="$2"
      shift 2
      ;;
    --focus-area)
      FOCUS_AREA="$2"
      shift 2
      ;;
    --tools)
      TOOLS="$2"
      shift 2
      ;;
    *)
      echo -e "${RED}Unknown option: $1${NC}"
      exit 1
      ;;
  esac
done

# Validate required arguments
if [ -z "$AGENT_NAME" ]; then
  echo -e "${RED}Error: --name is required${NC}"
  exit 1
fi

# Set defaults if not provided
DISPLAY_NAME="${DISPLAY_NAME:-$AGENT_NAME}"
DESCRIPTION="${DESCRIPTION:-Agent description}"
CATEGORY="${CATEGORY:-development}"
FOCUS_AREA="${FOCUS_AREA:-general}"
TOOLS="${TOOLS:-file-editor,terminal}"

# Define paths
AGENT_DIR="agents/$AGENT_NAME"
TEMPLATE_DIR="agents/devhub/templates/agents"

echo -e "${BLUE}Creating agent: $AGENT_NAME${NC}"
echo "Location: $AGENT_DIR"
echo ""

# Check if agent already exists
if [ -d "$AGENT_DIR" ]; then
  echo -e "${YELLOW}Warning: Agent directory already exists${NC}"
  read -p "Overwrite? (yes/no): " -r
  if [[ ! $REPLY =~ ^[Yy]es$ ]]; then
    echo "Aborted"
    exit 1
  fi
  rm -rf "$AGENT_DIR"
fi

# Create directory structure
echo -e "${BLUE}Creating directory structure...${NC}"
mkdir -p "$AGENT_DIR/context"
mkdir -p "$AGENT_DIR/prompts"
mkdir -p "$AGENT_DIR/workflows"
echo -e "${GREEN}✓${NC} Directories created"

# Copy and customize agent.yaml
echo -e "${BLUE}Creating agent.yaml...${NC}"
if [ -f "$TEMPLATE_DIR/base-agent.yaml" ]; then
  cp "$TEMPLATE_DIR/base-agent.yaml" "$AGENT_DIR/agent.yaml"
  
  # Replace placeholders using sed
  sed -i.bak "s/name: agent-name/name: $AGENT_NAME/" "$AGENT_DIR/agent.yaml"
  sed -i.bak "s/displayName: Agent Display Name/displayName: $DISPLAY_NAME/" "$AGENT_DIR/agent.yaml"
  sed -i.bak "s/description: Brief description.*/description: $DESCRIPTION/" "$AGENT_DIR/agent.yaml"
  sed -i.bak "s/category: development/category: $CATEGORY/" "$AGENT_DIR/agent.yaml"
  sed -i.bak "s/focusArea: general/focusArea: $FOCUS_AREA/" "$AGENT_DIR/agent.yaml"
  
  # Remove backup file
  rm "$AGENT_DIR/agent.yaml.bak"
  
  echo -e "${GREEN}✓${NC} agent.yaml created"
else
  echo -e "${RED}✗${NC} Template not found, creating basic agent.yaml"
  cat > "$AGENT_DIR/agent.yaml" <<EOF
name: $AGENT_NAME
displayName: $DISPLAY_NAME
version: 1.0.0
description: $DESCRIPTION

category: $CATEGORY
focusArea: $FOCUS_AREA

instructions:
  file: instructions.md
  enforcePrinciples: true

tools:
  enabled:
$(echo "$TOOLS" | tr ',' '\n' | sed 's/^/    - /')
  disabled: []
  custom: []

context:
  files: []
  dynamic: []
  maxTokens: 100000

qualityGates:
  pre: []
  post: []
  required: true

actions:
  prompts: []
  workflows: []

practices:
  scm:
    branchNaming: feature/{issue}-{description}
    commitFormat: conventional-commits
    requirePR: true
  testing:
    runBefore: true
    runAfter: true
    minCoverage: 80
  coding:
    linter: ""
    formatter: ""
    styleGuide: ""

introspection:
  enabled: true
  auditLog: .devhub/audit.log
  selfCorrection: true
  learningMode: false
  metricsTracking:
    - execution-time
    - success-rate

ux:
  responseTemplate: standard
  multiChoiceFormat: numbered-list
  progressIndicators: true
  verbosity: standard

extensions:
  templates: []
  hooks: []
EOF
  echo -e "${GREEN}✓${NC} Basic agent.yaml created"
fi

# Copy and customize instructions.md
echo -e "${BLUE}Creating instructions.md...${NC}"
if [ -f "$TEMPLATE_DIR/instructions-template.md" ]; then
  cp "$TEMPLATE_DIR/instructions-template.md" "$AGENT_DIR/instructions.md"
  
  # Replace placeholders
  sed -i.bak "s/{Agent Name}/$DISPLAY_NAME/" "$AGENT_DIR/instructions.md"
  sed -i.bak "s/{Describe the primary purpose.*}/$DESCRIPTION/" "$AGENT_DIR/instructions.md"
  
  # Remove backup file
  rm "$AGENT_DIR/instructions.md.bak"
  
  echo -e "${GREEN}✓${NC} instructions.md created"
else
  echo -e "${RED}✗${NC} Template not found, creating basic instructions.md"
  cat > "$AGENT_DIR/instructions.md" <<EOF
# $DISPLAY_NAME

## Purpose

$DESCRIPTION

## Instructions

Add detailed instructions here for how this agent should behave.

## Quality Standards

Define quality standards this agent enforces.

## User Interactions

Define how this agent interacts with users.
EOF
  echo -e "${GREEN}✓${NC} Basic instructions.md created"
fi

# Create README files for subdirectories
echo -e "${BLUE}Creating README files...${NC}"

cat > "$AGENT_DIR/context/README.md" <<EOF
# Context Files for $DISPLAY_NAME

Add context files here that the agent should reference:

- Architecture documentation
- Coding standards
- API specifications
- Domain knowledge
- Guidelines and best practices

Each file should be in Markdown or JSON format.
EOF

cat > "$AGENT_DIR/prompts/README.md" <<EOF
# Prompts for $DISPLAY_NAME

Add single-stage prompt files here.

Each prompt should:
- Have a clear, focused purpose
- Follow the prompt template structure
- Be registered in agent.yaml under actions.prompts

Use agents/devhub/templates/agents/prompt-template.md as a starting point.
EOF

cat > "$AGENT_DIR/workflows/README.md" <<EOF
# Workflows for $DISPLAY_NAME

Add multi-stage workflow directories here.

Each workflow should:
- Have its own directory
- Contain a workflow.yaml specification
- Have a stages/ subdirectory with stage markdown files
- Be registered in agent.yaml under actions.workflows

Use agents/devhub/templates/workflows/ as a starting point.
EOF

echo -e "${GREEN}✓${NC} README files created"

# Create main README for agent
echo -e "${BLUE}Creating agent README.md...${NC}"
cat > "$AGENT_DIR/README.md" <<EOF
# $DISPLAY_NAME

$DESCRIPTION

## Category
$CATEGORY - $FOCUS_AREA

## Version
1.0.0

## Configuration

**Tools**: $(echo "$TOOLS" | tr ',' ', ')

## Files

- \`agent.yaml\` - Agent configuration
- \`instructions.md\` - Detailed agent instructions
- \`context/\` - Context files for agent reference
- \`prompts/\` - Single-stage prompt actions
- \`workflows/\` - Multi-stage workflow actions

## Next Steps

1. Customize \`agent.yaml\` with specific configuration
2. Update \`instructions.md\` with detailed behavior guidelines
3. Add context files to \`context/\` directory
4. Implement prompts in \`prompts/\` directory
5. Create workflows in \`workflows/\` directory

## Validation

Validate this agent using:
\`\`\`bash
./scripts/validate-agent.sh agents/$AGENT_NAME
\`\`\`
EOF

echo -e "${GREEN}✓${NC} README.md created"

# Summary
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Agent created successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Agent: $AGENT_NAME"
echo "Location: $AGENT_DIR"
echo ""
echo "Files created:"
echo "  ✓ agent.yaml"
echo "  ✓ instructions.md"
echo "  ✓ README.md"
echo "  ✓ context/"
echo "  ✓ prompts/"
echo "  ✓ workflows/"
echo ""
echo "Next steps:"
echo "  1. Edit $AGENT_DIR/agent.yaml"
echo "  2. Update $AGENT_DIR/instructions.md"
echo "  3. Add context files as needed"
echo "  4. Create prompts or workflows"
echo ""
echo "Validate with:"
echo "  ./scripts/validate-agent.sh agents/$AGENT_NAME"
echo ""
