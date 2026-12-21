---
name: review-diff
description: Review of the current diff. Reports findings by severity and recommends fixes without changing any code.
---

# Review

Review the current changes. $ARGUMENTS

**Do not modify any files during review.**

## Steps
1. Check the scope with `git status` and `git diff --stat`. If the directory is not a git repository, list the files changed in this session and review those.
2. Read the diff and its surrounding code. Check correctness, concurrency, error handling, design and missing or weak tests.
3. **Consolidate** the findings: verify each claim against the code, and drop anything you cannot substantiate.
4. **Present** the results by severity:
   - **Critical:** bugs, data loss, security issues
   - **Major:** races, likely defects, important missing tests
   - **Minor:** design and clarity issues

   For each finding give `file:line`, the issue, the failure scenario and the recommended fix.
5. Finish with a verdict and an ordered fix list. Ask the user which fixes to apply. Do not apply them automatically.
