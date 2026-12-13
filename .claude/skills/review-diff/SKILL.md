---
name: review-diff
description: Review the current uncommitted or branch diff for correctness bugs before committing. Use when the user asks for a review, a second look, or "is this ready".
---
# Review the diff

1. Get the diff: `git diff HEAD` (uncommitted) or `git diff $(git merge-base HEAD origin/main)...HEAD` (branch). If both are empty, say so and stop.
2. For each changed hunk, read enough surrounding code to understand it. Don't review lines you haven't read in context.
3. Look for, in this order:
   - Logic errors, off-by-one, wrong conditions, inverted checks
   - Unhandled errors, nulls, empty collections, timeouts
   - Concurrency or ordering problems
   - Security: injection, secrets in code, missing auth checks, unsafe deserialization
   - Behavior changes not covered by a test
4. Ignore pure style unless it hides a bug. Don't suggest renames.
5. Report as a short list. Each item: `file:line`, what's wrong, a concrete failing scenario, and the fix. Mark each **bug**, **risk**, or **nit**.
6. If you found nothing real, say "No issues found" and list what you checked. Don't invent findings.
