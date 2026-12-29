# ADR-0001 — Test tooling

- **Status:** Proposed
- **Date:** 2026-12-29
- **Context:** The `qa` agent requires Vitest for unit and integration tests and Playwright for end-to-end tests. The template had no package manifest to install them.
- **Decision:** Add `vitest` 4.1.12 and `@playwright/test` 1.66.1 as pinned development dependencies.
- **Alternatives considered:**
  - Vitest 5 — newer, but does not support Node.js 20.
  - No manifest — keeps the template stack-agnostic, but each project must install the tools itself.
- **Consequences:** The template now assumes a Node.js stack. Projects on another stack must remove `package.json` and update the `qa` and `developer` agents.
