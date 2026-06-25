# Run and Verify

Start this project's app and confirm the current change works end-to-end.

## Steps

### 1. Detect the project type
Look for these signals in order:
- `package.json` → Node/JS project. Check `scripts` for `start`, `dev`, `serve`
- `Makefile` → check for `run`, `serve`, `start` targets
- `pyproject.toml` or `setup.py` → Python project
- `go.mod` → Go project (`go run .`)
- `Cargo.toml` → Rust project (`cargo run`)
- `*.xcodeproj` / `*.xcworkspace` → iOS/macOS (advise opening in Xcode)

Read the relevant config file to determine the exact start command.

### 2. Check what changed
Run `git diff main...HEAD --stat` to understand what was modified.
Identify the specific feature or fix to verify.

### 3. Start the app
Run the start command in the background. Wait a few seconds and confirm it started (check for a port binding message or process output).

For servers, confirm the port it's listening on.

### 4. Exercise the changed feature
Based on what changed, determine the golden-path test:
- If a UI component changed: describe what to click/observe in the browser
- If an API endpoint changed: use `curl` or `gh api` to call it and show the response
- If a CLI tool changed: run it with representative input
- If a library function changed: write and run a quick inline test

Run the test and capture the output.

### 5. Check for regressions
Run the project's test suite if one exists:
- `npm test`, `pytest`, `go test ./...`, `cargo test`, etc.
Report pass/fail.

### 6. Report

```
## Verification Report

**Change:** <what was changed>
**Start command:** <command used>
**Status:** Started successfully / Failed to start

### Golden path test
<what was tested and how>
**Result:** PASS / FAIL
<actual output or observation>

### Test suite
**Result:** PASS (X tests) / FAIL (X failures)
<failing test names if any>

### Verdict
READY TO MERGE / NEEDS FIXES
<1-2 sentence summary>
```

### 7. Stop the app
After verification, stop any background processes started in step 3.
