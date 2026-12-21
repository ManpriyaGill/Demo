# CLAUDE.md

## Project facts (discovered, not assumed)

| Item | Value | Source |
|---|---|---|
| Build tool | Gradle wrapper 9.9.4, Groovy DSL | `build.gradle`, `gradle/wrapper/gradle-wrapper.properties` |
| Java | **17** via Gradle toolchain (local JDKs: 17 and 21; `java` on PATH is 21) | `build.gradle` |
| Spring Boot | 4.2.1 (dependency-management plugin 1.1.7) | `build.gradle` |
| Dependencies | `spring-boot-starter` only (no web, data, or validation starters) | `build.gradle` |
| Tests | `spring-boot-starter-test` 4.2.1 resolves to: **JUnit Jupiter 6.1.3** (JUnit 6, same `org.junit.jupiter.api` package), Mockito 5.24 (+ `mockito-junit-jupiter`), AssertJ 3.27, Awaitility 4.3, Hamcrest 3, JsonPath, JSONassert | `./gradlew dependencies --configuration testRuntimeClasspath` |
| Base package | `com.example.demo` (`DemoApplication`) | `src/main/java` |
| Existing tests | `DemoApplicationTests.contextLoads()` only | `src/test/java` |
| Formatter / linter | None configured (no Spotless, Checkstyle, or `.editorconfig`). Match existing style: 4-space indent, Initializr layout | |
| Git | Repository was **not** a git repo when configured. Run `git init && git add -A && git commit -m baseline` first so diffs and reviews work | |

**Verified:** `./gradlew build` succeeded on 2026-12-21 (1 test, 0 failures).

**Unknown or unverified:**
- If you use Awaitility, use it only to wait for an outcome with a timeout, never as a stand-in for sleeping. Prefer latches or barriers and an injected `Clock`.
- The web starter name in Boot 4.x (`spring-boot-starter-web` vs `spring-boot-starter-webmvc`). Check before adding, and ask first.

Code must compile on **Java 17**. Records, sealed types, switch expressions, text blocks, and `instanceof` patterns are fine. Do not use Java 21-only features (pattern matching in `switch`, record patterns, sequenced collections, virtual threads).

## Commands

```bash
./gradlew test                                   # all tests
./gradlew test --tests 'com.example.demo.FooTest' # one class
./gradlew test --tests '*FooTest.shouldX*'        # one method (pattern)
./gradlew build                                  # compile + test + jar
./gradlew compileJava compileTestJava            # fast compile check
./gradlew bootRun                                # run the app
```
Test reports: `build/reports/tests/test/index.html`.

## Architecture conventions

- Package by feature under `com.example.demo` (for example `com.example.demo.order`), split into layers: `controller` → `service` → `repository`, with `domain` models. Do not create layers the task doesn't need.
- No persistence dependency exists. Default to an in-memory repository behind an interface (thread-safe, e.g. `ConcurrentHashMap`) unless the task requires otherwise.
- Domain objects enforce their own invariants. Prefer immutable value types (records) where they fit.
- Controllers stay thin: map requests and responses and delegate to services. No business logic in controllers.
- Map domain exceptions to HTTP status codes in one place (`@RestControllerAdvice`) once a web layer exists.

## Engineering rules

- **Inspect relevant existing code before editing.** Follow the existing Java and Spring conventions.
- Use **constructor injection** (final fields, single constructor, no `@Autowired` on fields). Never use field injection.
- SOLID, focused classes, small methods, meaningful names.
- Add an interface only when it is a real abstraction: multiple implementations, a test seam, or a port to infrastructure. Don't add one per class by reflex.
- Validate inputs at boundaries. Fail fast with specific exceptions. Never swallow exceptions. Handle `null` deliberately (`Objects.requireNonNull`, `Optional` for return values only).
- **Time:** never call `Instant.now()`, `LocalDateTime.now()`, or `System.currentTimeMillis()` in business logic. Inject `java.time.Clock` and expose it as a `@Bean Clock clock() { return Clock.systemUTC(); }`.
- **Concurrency:** state what is shared and how it is guarded. Prefer `java.util.concurrent` primitives and atomic operations (`compute`, `merge`) over check-then-act.
- **Tests:** never use `Thread.sleep`. Use `Clock.fixed` or a mutable test clock, `CountDownLatch`/`CyclicBarrier`, or controlled executors. Tests must be deterministic.
- No overengineering and no speculative extension points. **Ask before adding any dependency** or making destructive changes (deleting files, `git reset`, `git checkout --`, `rm`).
- Never overwrite or delete user work.
- Explain important design decisions and trade-offs briefly in your report, not in verbose comments.

## Workflow

1. For non-trivial tasks, **plan first** (`/plan`). No edits during planning.
2. Implement in small, compiling increments (`/implement`). Run the relevant tests after each step.
3. Inspect `git diff` (or `git status` plus the changed files if git is not initialized) and report what changed.
4. **Never claim tests passed unless you ran them in this session.** Quote the actual result, and say so if you could not run them.
5. Review with `/review` before declaring done.

Interview time-boxing: plan in about 10 min, build a working vertical slice with tests first, then add edge cases. State the remaining risks honestly.

## When to delegate to subagents (`.claude/agents/`)

Use these subagents automatically, without waiting for the user to name them. This is a standing request from the user.

- `backend-architect`: use for non-trivial design questions (class design, API contracts, concurrency). Read-only.
- `java-implementer`: use to implement an approved plan.
- `test-engineer`: use after implementation to find coverage gaps and write deterministic tests.
- `code-reviewer`: use for an independent, read-only review before declaring work done.
- Give each agent the requirements and decisions so far; it cannot rely on the chat history.
- Don't spawn agents for trivial tasks. Do small edits, single-file fixes, and questions inline.
- Never let multiple agents edit the same files at once. Only one writing agent at a time. Read-only agents may run in parallel.
