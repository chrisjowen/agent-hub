# Create Story Prompt

**Note**: This prompt has been replaced by an interactive workflow. Use the `create-story` workflow instead for a step-by-step guided experience.

## Migration Notice

Story creation now uses `workflows/create-story.yaml` which provides:
- Interactive question-by-question guidance
- Input validation at each step
- Ability to go back and modify previous answers
- Automatic file generation from template
- Git commit integration

The story template has been moved to `templates/story-template.md`.

## Legacy Instructions (Reference Only)

1. **Gather Information**
   - Understand the user need or feature request
   - Identify the target user role
   - Clarify the expected benefit

2. **Structure the Story**
   - Write the user story in standard format (As a... I want... So that...)
   - Define clear, testable acceptance criteria
   - Add any relevant context or constraints

3. **Save the Story**
   - Create a new file in `stories/` directory
   - Use naming convention: `STORY-[number]-[brief-title].md`
   - Commit the story to version control

4. **Confirm Completion**
   - Provide a summary of the created story
   - Mention the file location
   - Ask if any refinements are needed

## Output Format

Create a markdown file with:
- Story title
- User story statement
- Acceptance criteria (as checkboxes)
- Additional details section
- Story points estimate

## Example

```markdown
# Story: User Login

## User Story
As a registered user
I want to log in to the application
So that I can access my personalized content

## Acceptance Criteria
- [ ] User can enter username and password
- [ ] System validates credentials
- [ ] Successful login redirects to dashboard
- [ ] Failed login shows error message
- [ ] "Remember me" option is available

## Additional Details
- Use OAuth2 for authentication
- Support email or username for login
- Implement rate limiting for security

## Story Points
5
```
