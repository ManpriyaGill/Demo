---
name: plan
description: Plan a non-trivial Java/Spring Boot task before writing code. Clarifies acceptance criteria, inspects existing code, and proposes a class-level design, implementation sequence, edge cases, complexity and test strategy. Makes no file edits.
---

# Plan

Produce an implementation plan for the task: $ARGUMENTS

**Do not create, edit or delete any files during planning.**

## Steps
1. **Understand the task.** Restate the goal and list explicit acceptance criteria.
2. **Inspect relevant code.** Read `CLAUDE.md`, `build.gradle` (to see which dependencies are actually available) and the related packages and tests. Note the existing conventions to follow.
3. **Ambiguities.** List them. Ask the user **only** when an answer would materially change the design. Otherwise state a reasonable assumption and continue.
4. **Design.** For a non-trivial design, delegate to the `backend-architect` subagent and then condense its output. Cover:
   - Classes and interfaces with their responsibilities (controller / service / repository / domain only as needed). Interfaces only where meaningful.
   - Data structures and API contracts (if there is an HTTP layer).
   - Error handling and validation points, plus `Clock` injection if time is involved.
   - Concurrency approach, if there is shared state.
   - Any new dependency, flagged as **needs user approval**.
5. **Implementation sequence.** Ordered, small steps, each of which compiles and is testable.
6. **Edge cases and complexity.** List the edge cases and failure scenarios, and give Big-O for the key operations.
7. **Test strategy.** Unit vs integration tests, key cases per step, and a deterministic time and concurrency approach (no `Thread.sleep`, no real clock).

## Output
A concise plan with these sections: Goal & criteria, Assumptions/Questions, Design, Steps, Edge cases, Complexity, Tests, Risks. End by asking the user to approve the plan or adjust it before `/implement`.
