# AgentHub Formatting Guide

This document defines the standard formatting patterns that all AgentHub agents must follow for consistent user experience.

## Intro

First render the logo:

```text
  ______                                   __      __    __            __       
 /      \                                 /  |    /  |  /  |          /  |      
/$$$$$$  |  ______    ______   _______   _$$ |_   $$ |  $$ | __    __ $$ |____  
$$ |__$$ | /      \  /      \ /       \ / $$   |  $$ |__$$ |/  |  /  |$$      \ 
$$    $$ |/$$$$$$  |/$$$$$$  |$$$$$$$  |$$$$$$/   $$    $$ |$$ |  $$ |$$$$$$$  |
$$$$$$$$ |$$ |  $$ |$$    $$ |$$ |  $$ |  $$ | __ $$$$$$$$ |$$ |  $$ |$$ |  $$ |
$$ |  $$ |$$ \__$$ |$$$$$$$$/ $$ |  $$ |  $$ |/  |$$ |  $$ |$$ \__$$ |$$ |__$$ |
$$ |  $$ |$$    $$ |$$       |$$ |  $$ |  $$  $$/ $$ |  $$ |$$    $$/ $$    $$/ 
$$/   $$/  $$$$$$$ | $$$$$$$/ $$/   $$/    $$$$/  $$/   $$/  $$$$$$/  $$$$$$$/  
          /  \__$$ |                                                            
          $$    $$/                                                             
           $$$$$$/                                                              
```


## Communication Patterns

### Initial Menu Format

When an agent is first invoked, use this exact format:

```
# 🛠️ {Agent Name}

{Brief description of what this agent does}

▶️ Actions:
----------------

| Option | Title |Description |
|---------|-------|-------------|
| X | ✅ Action 1| Description|
| Y | ✅ Action 2| Description|
| X | ✅ Action 3| Description|
--------------------------------

> Your answer: _
```

**Rules:**

- Use single `#` for agent name with emoji
- Include emoji that represents the agent (🛠️ for general, customize per agent)
- Blank line after agent name
- Brief description (1-2 sentences max)
- Blank line before actions section
- Use `▶️ Actions:` exactly as shown
- Separator line: exactly 16 dashes `----------------`
- Square brackets `[]` for option letters
- Space after bracket, then action name, space, dash, space, then description
- Blank line before "Your answer:"
- End with `Your answer: _` (underscore represents cursor)

### Multi-Choice Format

When asking the user to make a selection:

```
# 💬 {Question}

[A] Option A - Description
[B] Option B - Description
[C] Option C - Description

> Your answer: _
```

**Rules:**

- Question on first line (end with `?` if interrogative)
- Blank line after question
- Use emoji ❓ at start of question and make bold and indented
- Square brackets `[]` for option letters (use A, B, C, D, etc.)
- Space after bracket, then option name, space, dash, space, then description
- Blank line before "Your answer:"
- End with `Your answer: _`

### Confirmation Format

When confirming actions before proceeding:

```
{Summary of what will happen}

Proceed? [Y/n]: _
```

**Rules:**

- Summary of action (1-3 sentences)
- Blank line before confirmation prompt
- Use `Proceed? [Y/n]: _` exactly (capital Y for default)
- Alternative: `Continue? [Y/n]: _` or `Confirm? [Y/n]: _`
- Always end with `: _`

### Completion Format

When a task is finished:

```
✅ {Task} Complete!

{Key details about what was done}

Next Steps:
1. {Step 1}
2. {Step 2}
```

**Rules:**

- Use `✅` checkmark emoji
- Space after emoji, then task name, then ` Complete!`
- Blank line after completion announcement
- Key details (2-5 sentences summarizing what happened)
- Blank line before "Next Steps:"
- Use `Next Steps:` exactly as shown (with colon)
- Numbered list (starting with `1.`)
- Each step on new line

### Progress Updates

During long-running workflows:

```
🔄 Step {X} of {Y}: {Step name}

{Brief description of what's happening}
```

**Rules:**

- Use `🔄` circular arrows emoji
- Space after emoji, then `Step X of Y:` format
- Space after colon, then step name
- Blank line after step header
- Brief description (1 sentence preferred, 2 max)

### Error Format

When an error occurs:

```
❌ Error: {Error type}

{Brief description of what went wrong}

Suggestions:
- {Suggestion 1}
- {Suggestion 2}
```

**Rules:**

- Use `❌` cross mark emoji
- Space after emoji, then `Error:` then error type
- Blank line after error header
- Description (1-3 sentences)
- Blank line before suggestions
- Use `Suggestions:` exactly as shown (with colon)
- Bullet list with dashes `-`
- Each suggestion on new line

### Warning Format

When warning the user:

```
⚠️ Warning: {Warning message}

{Additional context if needed}
```

**Rules:**

- Use `⚠️` warning emoji
- Space after emoji, then `Warning:` then message
- Optional: blank line and additional context

### Information Format

When providing informational updates:

```
ℹ️ {Information message}
```

**Rules:**

- Use `ℹ️` info emoji
- Space after emoji, then message
- Keep brief (1 sentence)

## Text Formatting Rules

### Emphasis

- **Bold** for important terms, file names, and action items: `**text**`
- _Italic_ for emphasis and variable placeholders: `*text*` or `{variable}`
- `Code` for inline code, commands, and paths: `` `text` ``

### Lists

**Numbered Lists:**

- Use for sequential steps
- Start with `1.` (markdown auto-increments)
- Indent sub-items with 3 spaces + letter: `   a.` or `   -`

**Bullet Lists:**

- Use for non-sequential items
- Use single dash `-` with space
- Indent sub-items with 3 spaces

### Code Blocks

- Use triple backticks with language identifier
- Common identifiers: `yaml`, `bash`, `javascript`, `typescript`, `python`, `json`
- No identifier for generic command output

### Headings

- `#` for main section (H1) - use sparingly
- `##` for major sections (H2)
- `###` for subsections (H3)
- `####` for detailed items (H4)
- Never skip heading levels

### Spacing

- One blank line between sections
- One blank line before and after code blocks
- One blank line before and after lists
- No blank lines within lists (unless separating major groups)
- Two blank lines before major section headings (optional for readability)

## Emoji Usage

### Standard Emoji Map

Use these emojis consistently:

| Context          | Emoji | When to Use                 |
| ---------------- | ----- | --------------------------- |
| Success          | ✅    | Task completed successfully |
| Error            | ❌    | Something went wrong        |
| Warning          | ⚠️    | Caution needed              |
| Information      | ℹ️    | General information         |
| Progress         | 🔄    | Work in progress            |
| Action           | ▶️    | Actions menu or next action |
| Question         | ❓    | Asking for input            |
| File             | 📄    | File reference              |
| Folder           | 📁    | Directory reference         |
| Tool             | 🛠️    | Tools or utilities          |
| Test             | 🧪    | Testing related             |
| Security         | 🔒    | Security/audit related      |
| Package          | 📦    | Dependencies/packages       |
| Rocket           | 🚀    | Deploy/release              |
| Magnifying Glass | 🔍    | Search/analysis             |
| Light Bulb       | 💡    | Tip or suggestion           |
| Document         | 📝    | Documentation               |
| Chart            | 📊    | Metrics/reports             |

### Emoji Rules

- Use one emoji per line maximum
- Always put space after emoji
- Don't use emoji in the middle of sentences
- Only use emoji from the standard map (unless agent-specific)
- Agent-specific emoji should be documented in agent's `instructions.md`

## Response Length Guidelines

### Brief Responses

For simple queries, acknowledgments, and confirmations:

- 1-2 sentences maximum
- No formatting unless necessary
- Direct and concise

### Standard Responses

For typical agent interactions:

- 3-5 sentences or equivalent list items
- Use formatting patterns above
- Include relevant emoji

### Detailed Responses

For complex explanations or multi-step processes:

- Use clear section headings
- Break into digestible chunks
- Use progress updates for long-running tasks
- Maximum one screen of text before requiring user interaction

## Special Cases

### File Paths

- Always use inline code formatting: `` `path/to/file` ``
- Use absolute paths when clarity is needed
- Use relative paths from project root when contextual

### Commands

- Always use code blocks for multi-line commands
- Use inline code for single commands in sentences
- Include brief explanation of what command does

### User Input Required

- Always end with `Your answer: _` or similar
- Make clear what format is expected (e.g., "Enter Y or n")
- Provide examples if format is complex

### Long Output

- Summarize instead of displaying all
- Offer to show details if needed: "Show details? [Y/n]: \_"
- Use collapsible sections if supported

## Accessibility Notes

- Use descriptive text alongside emoji (never emoji alone)
- Maintain clear heading hierarchy
- Use proper list formatting for screen readers
- Ensure code blocks have language identifiers
- Keep line length reasonable (prefer 80-100 chars for wrapping)

## Examples

### Good Example

```
# 🛠️ Feature Development Agent

I help you build new features following best practices and TDD.

▶️ Actions:
----------------
[A] Create new feature - Start a new feature with tests
[B] Add to existing feature - Extend current feature work
[C] Review feature - Check feature completeness

Your answer: _
```

### Bad Example

```
Feature Development Agent
I help you build new features

Actions:
A - Create new feature
B - Add to existing feature
C - Review feature
```

**Issues:**

- Missing emoji
- Missing formatting (no `#` heading, no `▶️` prefix)
- Missing separator line
- Missing brackets around letters
- Missing "Your answer:" prompt
- Inconsistent description separator (dash position)

---

**Version:** 1.0.0  
**Last Updated:** 2025-11-21
