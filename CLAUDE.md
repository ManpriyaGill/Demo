# CLAUDE.md

Plain Java project for low-level design (LLD) practice. No build tool, framework or third-party library.

## Project
- **Java 17** (`javac --release 17`).
- Sources in `src/`, tests in `test/`, entry point `src/Main.java`.
- One package per problem (`src/parkinglot/`, `test/parkinglot/`).
- `./test.sh` compiles everything and runs all `*Test` classes.

## Tests
- A test is a class named `*Test` with a `main` that uses `assert` and throws on failure.
- Never use `Thread.sleep` or the real clock. Use `Clock.fixed` or a test clock, latches or barriers, and bounded waits.

## Engineering rules
- Inspect existing code before editing. 4-space indent.
- Constructor injection with `final` fields.
- Small focused classes. Add an interface only for a real abstraction.
- Domain objects enforce their own invariants. Prefer records for immutable values.
- Validate inputs, throw specific exceptions, never swallow them. `Optional` for return values only.
- Inject `java.time.Clock` wherever time matters.
- State what is shared and how it is guarded. Prefer `java.util.concurrent` and atomics over check-then-act.
- Ask before adding a dependency or build tool, or doing anything destructive. Never overwrite user work.

## LLD approach
1. **Nouns and verbs.** Nouns become classes, verbs become methods.
2. **Relationships.** Prefer has-a unless is-a is clearly true.
3. **Interfaces** only for what the requirements say will change (pricing, allocation, notification, storage).
4. **Models first**, with validation.
5. **One service per use case area.**
6. **Concurrency and errors.** Name the shared state and protect it. Use clear custom exceptions.
7. **Demo and test.** Cover every use case, including failure paths.

## Design patterns
Start with the simplest code that works. Use a pattern only when a stated requirement needs it, and say which one and why. An enum, `switch` or lambda is often enough. Avoid Singleton; create one instance in `Main` and pass it in. Aim for at most two or three patterns per problem.

| Signal | Pattern |
|---|---|
| Interchangeable algorithms | Strategy |
| Behavior depends on lifecycle state | State |
| Several parties react to an event | Observer |
| Choosing an implementation from input | Factory |
| Many optional construction parameters | Builder |
| Ordered checks or handlers | Chain of Responsibility |
| Undo, queueing or logging of actions | Command |
| Stackable optional behaviors | Decorator |
| Swappable storage | Repository |

## Workflow
1. Non-trivial task: `/design` first, with no edits.
2. `/implement` in small compiling increments, running `./test.sh` after each.
3. `/review-diff` before declaring done.
- Never claim tests passed unless you ran them in this session.
- Time-box: design in about 10 minutes, get a tested working slice, then add edge cases. State remaining risks.
- Do not use subagents. Do all work in the main chat.
