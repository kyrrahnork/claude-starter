# Implement Ticket

Read a GitHub Issue and scaffold the implementation work.

**Usage:** `/implement-ticket <issue-number>`

Arguments: $ARGUMENTS

## Steps

### 1. Fetch the issue
Run: `gh issue view $ARGUMENTS --json title,body,labels,assignees,comments`

If no issue number is provided, ask the user: "Which issue number would you like to implement?"

### 2. Understand the codebase
Based on the issue content, identify the relevant area of the codebase:
- Search for related files: look for keywords from the issue title/body
- Read the most relevant 2-3 files to understand existing patterns
- Check if there are existing tests for the affected area

### 3. Create a branch
Create a branch following this convention:
- `feat/<short-slug>` for new features
- `fix/<short-slug>` for bug fixes
- `chore/<short-slug>` for maintenance

Run: `git checkout -b <branch-name>`

The slug should be derived from the issue title (lowercase, hyphens, max 40 chars).
Example: issue "Add dark mode toggle" → `feat/dark-mode-toggle`

### 4. Produce an implementation plan
Before writing any code, output a structured plan:

```
## Implementation Plan: #<issue> <title>

### What
<1-2 sentence summary of what needs to be built>

### Files to change
- `path/to/file.ts` — <why and what changes>
- `path/to/test.ts` — <new tests needed>

### Files to create
- `path/to/new-file.ts` — <purpose>

### Steps
1. <first concrete step>
2. <second step>
3. <write/update tests>
4. <verify manually>

### Open questions
- <anything ambiguous in the ticket that needs clarification>
```

### 5. Confirm before coding
Show the plan and ask: "Does this look right? Should I proceed with implementation?"

Only begin writing code after the user confirms.

### 6. Implement
Execute the plan step by step, marking progress. After each meaningful chunk, briefly describe what was done.

### 7. Verify
- Run the project's test command (check package.json scripts, Makefile, or ask the user)
- Confirm the acceptance criteria from the issue are met
- Run `git diff --stat` to summarize changes made
