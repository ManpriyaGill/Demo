---
name: implement
description: Implement an approved plan in small, tested increments following project conventions, then inspect the diff and report files changed, design decisions, tests actually executed and remaining risks.
---

# Implement

Implement the approved plan: $ARGUMENTS

## Steps
1. **Read the approved plan** from this conversation (or the plan the user references). If there is no approved plan and the task is non-trivial, stop and suggest `/plan` first.
2. **Re-read the relevant code** before editing it, and follow its conventions and the rules in `CLAUDE.md` (Java 17, constructor injection, injected `Clock`, no new dependencies without approval).
3. **Implement in small logical steps**, following the plan's order. Either do the work inline or delegate to the `java-implementer` subagent for larger tasks. Only one agent edits files at a time.
4. **Write tests** with each step: deterministic, no `Thread.sleep`, no real system clock. Delegate to `test-engineer` for broader coverage if useful.
5. **Run the relevant tests** after each step (`./gradlew test --tests '...'`), and the full suite at the end (`./gradlew test`). Fix failures before moving on.
6. **Inspect the diff** with `git status` and `git diff`, and check for stray changes, debug code and unrelated edits.

## Report
- **Files changed:** path and a one-line purpose for each.
- **Design decisions:** the key choices and their trade-offs.
- **Tests executed:** the exact commands and the actual results. If something was not run, say so. Never claim a pass you did not observe.
- **Remaining risks / next steps.**
