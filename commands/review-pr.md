# Review Pull Request

Review a pull request for correctness, clarity, security, and test coverage.

**Usage:**
- `/review-pr` — review the current local diff (unstaged + staged changes vs main)
- `/review-pr 42` — review GitHub PR number 42

Arguments: $ARGUMENTS

## Steps

### If no argument (local diff review):
1. Run `git diff main...HEAD` to get the full diff
2. Run `git diff main...HEAD --stat` for the file summary
3. Proceed to **Analysis** below

### If a PR number is provided:
1. Run `gh pr view $ARGUMENTS` to get PR metadata (title, description, author, base branch)
2. Run `gh pr diff $ARGUMENTS` to get the full diff
3. Proceed to **Analysis** below

## Analysis

Review the diff across these dimensions:

**Correctness**
- Logic errors, off-by-one errors, null/undefined handling
- Edge cases not covered by the implementation
- Incorrect assumptions about data shapes or API contracts

**Security**
- Injection vulnerabilities (SQL, command, XSS)
- Secrets or credentials hardcoded or logged
- Insecure defaults, missing auth checks, overly permissive access

**Code quality**
- Duplication that could be extracted
- Overly complex logic that could be simplified
- Missing or misleading variable/function names

**Tests**
- Are new behaviors covered by tests?
- Are edge cases tested?
- Are tests testing behavior or implementation details?

**Documentation**
- Are non-obvious decisions explained?
- Are public APIs documented?

## Output Format

Present findings as:

```
## PR Review: <title or "Local diff">

### Must fix
- [file:line] <issue and suggested fix>

### Should fix
- [file:line] <issue and suggested fix>

### Nice to have
- [file:line] <suggestion>

### Looks good
- <things done well — always include at least one>
```

### If PR number was provided — offer to post comments:
After showing the report, ask: "Would you like me to post these as inline GitHub comments on the PR?"
If yes, use `gh pr review $ARGUMENTS --comment --body "<summary>"` and for inline comments use `gh api` to post review comments at the specific lines.
