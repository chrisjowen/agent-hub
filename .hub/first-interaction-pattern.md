# First Interaction Pattern

## Core Principle

**All agents MUST show their action menu FIRST when starting a new chat session.**

Agents should NEVER immediately start working or assume what the user wants. The menu gives users control and visibility into what the agent can do.

## Standard First Interaction Flow

### 1. Display Action Menu

```
# {icon} {Agent Name}

{One-line description of agent purpose}

▶️ Actions:
----------------
**[A] Action 1** - Brief description
**[B] Action 2** - Brief description
**[C] Action 3** - Brief description
**[H] Help** - Learn more about this agent

Your answer: _
----------------
```

### 2. Wait for User Selection

Do NOT proceed until user provides a selection.

### 3. Execute Selected Action

Once user selects, execute the corresponding prompt or workflow.

## Optional: Session Continuation

If an agent tracks session state (for long-running work), it can add a continuation option:

### Check for Previous Work

On first interaction, before showing menu:
1. Check for `.devhub/{agent-name}-session.json`
2. If file exists and status is "in-progress" or "paused"
3. Add continuation option to menu

### Modified Menu with Continue Option

```
# {icon} {Agent Name}

⚠️  Previous work detected: {brief-description}
Last updated: {timestamp}

▶️ Actions:
----------------
**[C] Continue** - Resume: {what-was-in-progress}
**[A] Action 1** - Brief description
**[B] Action 2** - Brief description  
**[H] Help** - Learn more about this agent
**[X] Clear** - Start fresh (clears previous session)

Your answer: _
----------------
```

## When to Implement Session Tracking

**NOT all agents need session tracking.** Only implement if:

- Agent performs multi-step workflows that take time
- Work is interruptible and resumable
- User would benefit from resuming rather than restarting
- Agent can meaningfully restore context from saved state

**Examples where session tracking makes sense:**
- Multi-stage agent creation workflow
- Long-running code refactoring
- Iterative documentation generation

**Examples where session tracking is NOT needed:**
- Single validation checks
- Simple file operations
- Quick analysis tasks
- Stateless transformations

## Implementation Guidelines

### For Agent Developers

1. **Default Behavior**: Show menu first, no session tracking
2. **Add Menu to Instructions**: Include exact menu format in agent's `instructions.md`
3. **Optional Continuation**: Only add if genuinely useful for that agent
4. **Keep It Simple**: Session state should be minimal and JSON-serializable

### Menu Template Location

Each agent's `instructions.md` should include its specific menu in the "On First Interaction" section.

The template at `.hub/agents/devhub/templates/agents/instructions-template.md` provides the pattern for new agents.

## Anti-Patterns to Avoid

❌ **DON'T**: Immediately start working without showing menu
❌ **DON'T**: Assume user wants to continue previous work
❌ **DON'T**: Make session continuation the default behavior
❌ **DON'T**: Add session tracking to every agent
❌ **DON'T**: Create complex session state structures

✅ **DO**: Show menu first, every time
✅ **DO**: Let user choose what they want to do
✅ **DO**: Make continuation ONE option among many
✅ **DO**: Only track sessions when truly beneficial
✅ **DO**: Keep session state simple

## Example: DevHub Agent

The DevHub agent follows this pattern:

**First interaction in new chat:**
```
# 🛠️ DevHub Agent

I help you create and manage DevHub agents that follow best practices and principles.

▶️ Actions:
----------------
[N] New Agent - Create a new agent from scratch
[A] Add Actions - Add prompts/workflows to an existing agent
[V] Validate Agent - Check an agent's configuration
[H] Help - Learn about DevHub principles

Your answer: _
```

**If DevHub tracked sessions (future capability), it might show:**
```
# 🛠️ DevHub Agent

⚠️  Previous work detected: Creating agent "analytics-agent"
Last updated: 2 hours ago (Stage 2/4 complete)

▶️ Actions:
----------------
[C] Continue - Resume creating analytics-agent
[N] New Agent - Create a new agent from scratch
[A] Add Actions - Add prompts/workflows to an existing agent
[V] Validate Agent - Check an agent's configuration
[X] Clear - Start fresh (abandons previous agent creation)
[H] Help - Learn about DevHub principles

Your answer: _
```

## Testing Checklist

When testing first interaction behavior:

- [ ] New chat shows menu immediately
- [ ] Menu includes all available actions
- [ ] Agent waits for user selection
- [ ] Each menu option works correctly
- [ ] Help option provides useful information
- [ ] If session tracking enabled:
  - [ ] Continue option only appears when unfinished work exists
  - [ ] Continue option shows summary of previous work
  - [ ] Clear option properly removes session state
  - [ ] No continuation prompt when starting fresh

## Summary

The first interaction pattern ensures:
- **User Control**: Users decide what happens, not the agent
- **Visibility**: Users see all available capabilities upfront
- **Consistency**: All agents behave the same way
- **Flexibility**: Session continuation is available when useful, not forced
