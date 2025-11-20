#!/bin/bash

# validate-agent.sh
# Validates a DevHub agent configuration

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if agent path provided
if [ -z "$1" ]; then
  echo -e "${RED}Usage: $0 <agent-path>${NC}"
  echo "Example: $0 agents/my-agent"
  exit 1
fi

AGENT_PATH="$1"
AGENT_NAME=$(basename "$AGENT_PATH")

# Check if agent directory exists
if [ ! -d "$AGENT_PATH" ]; then
  echo -e "${RED}Error: Agent directory not found: $AGENT_PATH${NC}"
  exit 1
fi

echo -e "${BLUE}Validating agent: $AGENT_NAME${NC}"
echo "Location: $AGENT_PATH"
echo ""

ERRORS=0
WARNINGS=0

# Function to check file exists
check_file() {
  local file=$1
  local name=$2
  if [ -f "$file" ]; then
    echo -e "${GREEN}✓${NC} $name"
    return 0
  else
    echo -e "${RED}✗${NC} $name (missing)"
    ((ERRORS++))
    return 1
  fi
}

# Function to check directory exists
check_dir() {
  local dir=$1
  local name=$2
  if [ -d "$dir" ]; then
    echo -e "${GREEN}✓${NC} $name"
    return 0
  else
    echo -e "${RED}✗${NC} $name (missing)"
    ((ERRORS++))
    return 1
  fi
}

# Check YAML syntax
echo -e "${BLUE}Checking YAML syntax...${NC}"
if command -v python3 &> /dev/null; then
  if python3 -c "import yaml; yaml.safe_load(open('$AGENT_PATH/agent.yaml'))" 2>/dev/null; then
    echo -e "${GREEN}✓${NC} YAML syntax valid"
  else
    echo -e "${RED}✗${NC} YAML syntax error"
    python3 -c "import yaml; yaml.safe_load(open('$AGENT_PATH/agent.yaml'))" 2>&1
    ((ERRORS++))
  fi
else
  echo -e "${YELLOW}⚠${NC} Python3 not available, skipping YAML validation"
  ((WARNINGS++))
fi

# Check required files
echo ""
echo -e "${BLUE}Checking required files...${NC}"
check_file "$AGENT_PATH/agent.yaml" "agent.yaml"
check_file "$AGENT_PATH/instructions.md" "instructions.md"

# Check directory structure
echo ""
echo -e "${BLUE}Checking directory structure...${NC}"
check_dir "$AGENT_PATH/context" "context/"
check_dir "$AGENT_PATH/prompts" "prompts/"
check_dir "$AGENT_PATH/workflows" "workflows/"

# Check required fields in agent.yaml
if [ -f "$AGENT_PATH/agent.yaml" ]; then
  echo ""
  echo -e "${BLUE}Checking required fields...${NC}"
  
  if command -v yq &> /dev/null; then
    # Using yq for YAML parsing
    for field in name displayName version description category focusArea; do
      if yq eval ".$field" "$AGENT_PATH/agent.yaml" &> /dev/null; then
        value=$(yq eval ".$field" "$AGENT_PATH/agent.yaml")
        if [ "$value" != "null" ] && [ -n "$value" ]; then
          echo -e "${GREEN}✓${NC} $field: $value"
        else
          echo -e "${RED}✗${NC} $field is empty"
          ((ERRORS++))
        fi
      else
        echo -e "${RED}✗${NC} $field missing"
        ((ERRORS++))
      fi
    done
  elif command -v python3 &> /dev/null; then
    # Using Python for YAML parsing
    python3 <<EOF
import yaml
import sys

with open('$AGENT_PATH/agent.yaml', 'r') as f:
    data = yaml.safe_load(f)

fields = ['name', 'displayName', 'version', 'description', 'category', 'focusArea']
errors = 0

for field in fields:
    if field in data and data[field]:
        print(f"\033[0;32m✓\033[0m {field}: {data[field]}")
    else:
        print(f"\033[0;31m✗\033[0m {field} missing or empty")
        errors += 1

sys.exit(errors)
EOF
    if [ $? -ne 0 ]; then
      ((ERRORS+=$?))
    fi
  else
    echo -e "${YELLOW}⚠${NC} Cannot parse YAML, install yq or python3"
    ((WARNINGS++))
  fi
fi

# Check instructions.md content
if [ -f "$AGENT_PATH/instructions.md" ]; then
  echo ""
  echo -e "${BLUE}Checking instructions.md...${NC}"
  
  # Check file size
  size=$(wc -c < "$AGENT_PATH/instructions.md")
  if [ "$size" -gt 100 ]; then
    echo -e "${GREEN}✓${NC} Instructions file has content ($size bytes)"
  else
    echo -e "${YELLOW}⚠${NC} Instructions file is very small ($size bytes)"
    ((WARNINGS++))
  fi
  
  # Check for placeholder text
  if grep -q "{Agent Name}" "$AGENT_PATH/instructions.md" 2>/dev/null; then
    echo -e "${YELLOW}⚠${NC} Instructions contains template placeholders"
    ((WARNINGS++))
  fi
fi

# Check for context files
echo ""
echo -e "${BLUE}Checking context files...${NC}"
context_count=$(find "$AGENT_PATH/context" -name "*.md" -o -name "*.json" 2>/dev/null | wc -l)
if [ "$context_count" -gt 0 ]; then
  echo -e "${GREEN}✓${NC} Found $context_count context file(s)"
else
  echo -e "${YELLOW}⚠${NC} No context files found (consider adding some)"
  ((WARNINGS++))
fi

# Check for prompts
echo ""
echo -e "${BLUE}Checking prompts...${NC}"
prompt_count=$(find "$AGENT_PATH/prompts" -name "*.md" 2>/dev/null | wc -l)
if [ "$prompt_count" -gt 0 ]; then
  echo -e "${GREEN}✓${NC} Found $prompt_count prompt(s)"
else
  echo -e "${YELLOW}⚠${NC} No prompts found"
  ((WARNINGS++))
fi

# Check for workflows
echo ""
echo -e "${BLUE}Checking workflows...${NC}"
workflow_count=$(find "$AGENT_PATH/workflows" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)
if [ "$workflow_count" -gt 0 ]; then
  echo -e "${GREEN}✓${NC} Found $workflow_count workflow(s)"
  
  # Check each workflow for workflow.yaml
  for workflow_dir in "$AGENT_PATH/workflows"/*/; do
    if [ -d "$workflow_dir" ]; then
      workflow_name=$(basename "$workflow_dir")
      if [ -f "$workflow_dir/workflow.yaml" ]; then
        echo -e "  ${GREEN}✓${NC} $workflow_name/workflow.yaml"
      else
        echo -e "  ${RED}✗${NC} $workflow_name/workflow.yaml missing"
        ((ERRORS++))
      fi
    fi
  done
else
  echo -e "${YELLOW}⚠${NC} No workflows found"
  ((WARNINGS++))
fi

# Summary
echo ""
echo "========================================"
if [ $ERRORS -eq 0 ]; then
  echo -e "${GREEN}✓ VALIDATION PASSED${NC}"
  
  if [ $WARNINGS -gt 0 ]; then
    echo ""
    echo -e "${YELLOW}Warnings: $WARNINGS${NC}"
    echo "The agent is valid but consider addressing warnings."
  else
    echo ""
    echo "Agent is ready to use!"
  fi
  
  echo ""
  echo "Agent: $AGENT_NAME"
  echo "Status: Valid"
  echo ""
  exit 0
else
  echo -e "${RED}✗ VALIDATION FAILED${NC}"
  echo ""
  echo -e "${RED}Errors: $ERRORS${NC}"
  if [ $WARNINGS -gt 0 ]; then
    echo -e "${YELLOW}Warnings: $WARNINGS${NC}"
  fi
  echo ""
  echo "Fix the errors above and run validation again."
  echo ""
  exit 1
fi
