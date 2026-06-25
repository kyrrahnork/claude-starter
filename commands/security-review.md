# Security Review

Audit the current branch diff for security vulnerabilities before merging.

## Steps

### 1. Get the diff
Run `git diff main...HEAD` to get all changes on this branch.
If the diff is empty, check `git diff HEAD` for uncommitted changes.

### 2. Identify the tech stack
From the changed files, note the languages, frameworks, and libraries in use — the relevant vulnerability classes differ by stack.

### 3. Audit for each OWASP Top 10 category

Check each category against the actual diff. Skip categories that clearly don't apply (e.g., no SQL = skip injection if there's no DB layer).

**A01 — Broken Access Control**
- New endpoints or routes: is auth/authz enforced?
- IDOR risks: are resource IDs validated against the requesting user?
- CORS or CSP headers changed?

**A02 — Cryptographic Failures**
- Sensitive data stored or transmitted in plaintext?
- Weak hashing (MD5, SHA1) for passwords or tokens?
- TLS/cert validation disabled?

**A03 — Injection**
- SQL: raw string concatenation into queries? (use parameterized queries)
- Command injection: user input passed to `exec`, `shell`, `subprocess`?
- XSS: unescaped user content rendered as HTML?
- Template injection?

**A04 — Insecure Design**
- Rate limiting missing on sensitive endpoints?
- No input size/length validation?
- Predictable tokens or IDs?

**A05 — Security Misconfiguration**
- Debug mode, verbose errors, or stack traces exposed in production paths?
- Default credentials or sample configs checked in?
- Permissive file permissions set in code?

**A06 — Vulnerable Components**
- New dependencies added? Note them — advise checking `npm audit` / `pip-audit` / equivalent.

**A07 — Auth Failures**
- Session tokens not invalidated on logout?
- Weak password rules introduced?
- JWTs: `alg: none` accepted? Signature verified?

**A08 — Software & Data Integrity**
- Deserialization of untrusted input?
- CI/CD steps pulling from unverified sources?

**A09 — Logging & Monitoring**
- Sensitive fields (passwords, tokens, PII) logged?
- Auth failures silently swallowed?

**A10 — SSRF**
- User-controlled URLs fetched server-side without allowlist?

### 4. Check for secrets
Scan the diff for patterns that look like hardcoded secrets:
- Strings matching `sk-`, `ghp_`, `AKIA`, `Bearer `, `password =`, `api_key =`
- `.env` files or credential files accidentally staged

### 5. Output report

```
## Security Review Report

**Branch:** <branch name>
**Files changed:** <count>
**Stack:** <detected languages/frameworks>

### Critical (block merge)
- [file:line] <vulnerability, impact, remediation>

### High (fix before merge)
- [file:line] <vulnerability, impact, remediation>

### Medium (address soon)
- [file:line] <finding>

### Informational
- <notes, dependency advisories, suggestions>

### Clean
- <areas reviewed that look good>
```

If no issues found: state clearly "No security issues identified in this diff."
