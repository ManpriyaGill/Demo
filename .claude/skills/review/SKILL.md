---
name: review
description: Independent review of the current diff. Runs the code-reviewer and test-engineer subagents in read-only mode, consolidates their findings by severity, and recommends fixes without changing any code.
---

# Review

Review the current changes. $ARGUMENTS

**Do not modify any files during review.**

## Steps
1. Check the scope with `git status` and `git diff --stat`. If the directory is not a git repository, list the files changed in this session and pass them to the agents.
2. In parallel (both are read-only for this task):
   - Ask the **`code-reviewer`** subagent to review the current diff and its surrounding code.
   - Ask the **`test-engineer`** subagent to **identify** missing or weak tests for the diff in read-only mode, without writing any tests.
3. **Consolidate** the findings: remove duplicates, verify each claim against the code, and drop anything you cannot substantiate.
4. **Present** the results by severity:
   - **Critical:** bugs, data loss, security issues
   - **Major:** races, likely defects, important missing tests
   - **Minor:** design and clarity issues

   For each finding give `file:line`, the issue, the failure scenario and the recommended fix.
5. Finish with a verdict and an ordered fix list. Ask the user which fixes to apply. Do not apply them automatically.
