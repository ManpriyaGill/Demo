# CLAUDE.md

Plain Java project for low-level design (LLD) practice. No build tool, framework or third-party library.

## Project facts
- **Java 17** language level (`javac --release 17`). No Java 21-only features: pattern matching in `switch`, record patterns, sequenced collections, virtual threads.
- Sources in `src/`, tests in `test/`. `src/Main.java` is the entry point.
- Put each problem in its own package (for example `src/parkinglot/`, `test/parkinglot/`).

## Commands
```bash
./test.sh    # compile everything and run all *Test classes
```

## Tests
- JUnit, Mockito and AssertJ are **not** available. A test is a class named `*Test` with a `main` method that uses `assert` and throws on failure.
- Never use `Thread.sleep` or the real clock. Use `Clock.fixed` or a mutable test clock, latches or barriers, and bounded waits.

## Engineering rules
- Inspect existing code before editing. 4-space indent.
- Constructor injection with `final` fields.
- Small focused classes. Add an interface only for a real abstraction. No speculative extension points.
- Domain objects enforce their own invariants. Prefer records for immutable values.
- Validate inputs, throw specific exceptions, never swallow them. `Optional` for return values only.
- Inject `java.time.Clock` wherever time matters. Never call `now()` without it in business logic.
- State what is shared and how it is guarded. Prefer `java.util.concurrent` and atomic operations over check-then-act.
- Ask before adding a dependency or build tool, or doing anything destructive. Never overwrite user work.

## LLD approach
Follow these steps in order for each problem.

1. **Nouns and verbs.** Nouns become classes (`Vehicle`, `Slot`, `Ticket`). Verbs become methods (`park`, `unpark`, `pay`).
2. **Relationships.** Has-a (a `ParkingLot` has `Floor`s), is-a (a `Car` is a `Vehicle`), and one-to-many. Prefer has-a unless is-a is clearly true.
3. **Interfaces on what will change,** according to the requirements: pricing, allocation, notification, storage.
4. **Models first.** Plain classes, enums and records, with validation.
5. **One service per use case area,** with dependencies injected through the constructor.
6. **Concurrency and errors.** Name the shared state and protect it. Throw clear custom exceptions for bad input.
7. **Demo and test.** `Main` or tests run every use case, including failure paths.

## Design patterns
Start with the simplest code that works. Use a pattern only when a stated requirement needs it.

| Signal in the requirements | Pattern |
|---|---|
| Interchangeable algorithms (ordering, pricing, matching) | Strategy |
| Behavior depends on lifecycle state (vending machine, order) | State |
| Several parties react to an event (notifications) | Observer |
| Choosing which implementation to create from input | Factory |
| Many optional construction parameters | Builder |
| A request passes through ordered checks or handlers | Chain of Responsibility |
| Actions need undo, queueing or logging | Command |
| Optional behaviors that stack (toppings, add-ons) | Decorator |
| Storage that may be swapped | Repository |

- Before applying one, say which requirement calls for it and what the simpler alternative costs.
- Avoid Singleton; create one instance in `Main` and pass it in.
- An enum, `switch` or lambda is often enough. Don't add a class hierarchy for two fixed cases.
- At most two or three patterns per problem is a good guide.

## Workflow
1. Non-trivial task: `/design` first, with no edits.
2. `/implement` in small compiling increments, running `./test.sh` after each.
3. `/review-diff` before declaring done.
- Never claim tests passed unless you ran them in this session.
- Interview time-boxing: design in about 10 minutes, get a tested working slice, then add edge cases. State remaining risks.

## Subagents
Work inline by default, since each agent starts cold. Use `code-reviewer` automatically for the final review. Use the others when the user asks or through a skill that names them. Give each one the requirements and decisions so far. Only one agent edits files at a time.
