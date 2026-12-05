---
paths:
  - "**/*.php"
  - "**/composer.json"
---

# PHP
- Target the latest stable PHP release. Always `declare(strict_types=1);` at the top of each file.
- Deps: Composer where the project uses it. Test: PHPUnit where wired up; otherwise inline `assert()` calls or skip tests if not part of the assignment.
- Style: PSR-12. Naming: PascalCase classes, camelCase methods, snake_case is acceptable for short scripts.
- Prefer typed properties, constructor property promotion, and enums where available.
