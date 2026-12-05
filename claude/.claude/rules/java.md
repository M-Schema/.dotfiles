---
paths:
  - "**/*.java"
  - "**/pom.xml"
  - "**/build.gradle*"
---

# Java
- Target the current Java LTS. Use modern features (records, switch expressions, var where it aids clarity, Streams, Optional, sealed classes).
- Build: match the project's existing setup (Maven, Gradle, or plain `javac` if no builder is configured). Don't introduce a build tool that isn't already there.
- Test: JUnit 5 (Jupiter) where a test framework is wired up; otherwise plain assertions or `assert` statements.
- Mocking: Mockito only when needed.
- Naming: PascalCase classes, camelCase methods/fields, UPPER_SNAKE_CASE constants.
- Prefer the standard library before adding dependencies.
- Style: Google Java Style. Format via the project's configured tool (Spotless, formatter-maven-plugin, IDE) — don't add tooling that isn't there. One public class per file.
