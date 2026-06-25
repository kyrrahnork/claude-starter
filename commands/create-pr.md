# Create Pull Request

You are helping the user create a well-structured GitHub pull request for their current branch.

## Steps

1. **Check git state**
   - Run `git status` to confirm there are no uncommitted changes that should be included
   - Run `git branch --show-current` to get the current branch name
   - Run `git log main..HEAD --oneline` to list commits on this branch (try `master` if `main` fails)
   - Run `git diff main...HEAD --stat` to get a summary of changed files

2. **Analyze the changes**
   - Run `git diff main...HEAD` to read the full diff
   - Understand the purpose of the changes: what problem do they solve? what do they add or fix?

3. **Draft the PR**
   Build a PR with this structure:
   ```
   Title: <type>(<scope>): <short imperative summary under 70 chars>
   Types: feat | fix | chore | refactor | docs | test | perf
   
   ## Summary
   - <bullet 1: what changed and why>
   - <bullet 2>
   - <bullet 3 if needed>

   ## Test plan
   - [ ] <specific thing to test>
   - [ ] <edge case to verify>
   - [ ] Tests pass locally

   ## Notes
   <optional: migration steps, follow-up tickets, known limitations>
   ```

4. **Confirm with user**
   Show the drafted title and body. Ask the user to approve or request changes before creating.

5. **Create the PR**
   Once approved, run:
   ```
   gh pr create --title "<title>" --body "<body>"
   ```
   Return the PR URL.

## Rules
- Never push or create the PR without showing the draft first
- If the branch has no upstream, push it first with `git push -u origin <branch>`
- If there is no `main` branch, check for `master` or ask the user
