# Claude Code Agentic Spec-Driven Development Template

A starter template for projects that use Claude Code and a specification-driven development workflow. It includes specialized agents, project rules, a skill for creating specifications, and a reminder hook for reviewing test coverage.

This repository contains configuration, workflow documentation, and test tooling, not an application. Replace placeholders such as `[to be completed by the AI engineer]` with project-specific guidance.

## Requirements

- Node.js 20, 22, or 24 and later, with npm
- Git, with a remote and a `main` branch (used by `/new-spec`)
- Bash and `jq` (used by the requirements hook)

## Quick Start

1. Copy `.claude/`, `docs/`, `AGENTS.md`, `CLAUDE.md`, `package.json`, `package-lock.json`, and `.gitignore` into the root of your project. Merge any files that already exist.
2. Run `npm install`. Before running end-to-end tests, also run `npx playwright install` to download the browsers.
3. Complete the project rules in `.claude/rules/`.
4. Review `.claude/settings.json` and adapt its hooks and plugins to your Claude Code installation.
5. In Claude Code, start a specification with `/new-spec <idea>`.

## Suggested Workflow

1. **Define the project:** Complete the product, technology, structure, design-system, and security rules.
2. **Specify:** Use `/new-spec <idea>` to create `docs/specs/NNN-name/requirements.md`. The skill checks for existing specifications, assigns the next number (starting at `001`), asks before creating a `spec/NNN-name` branch, and waits for approval of the requirements. It does not commit or push.
3. **Design:** The `architect` agent turns approved requirements into `design.md` and records significant decisions as ADRs.
4. **Plan tests:** `qa` derives tests from the acceptance criteria rather than from the existing code.
5. **Implement:** `developer` works on one `tasks.md` item at a time, constrained by the requirements and design.
6. **Review:** `reviewer` checks the implementation and tests against the criteria without modifying files. Use `security` for a dedicated security and privacy review.
7. **Operate:** `devops` maintains CI, environments, observability, and deployment documentation. Production infrastructure changes require human approval.

## Commands

| Command | Purpose |
| --- | --- |
| `npm run build` | Placeholder that succeeds without building anything. Replace it when the project has code. |
| `npm test` | Unit and integration tests with Vitest. Passes when there are no tests. |
| `npm run test:e2e` | End-to-end tests with Playwright. Passes when there are no tests. |

There are no `lint` or `typecheck` scripts yet. Add them before setting up CI.

## Repository Map

```text
.
├── .claude/
│   ├── agents/                 # architect, developer, devops, product-spec, qa, reviewer, security
│   ├── hooks/
│   │   └── check-requirements.sh
│   ├── rules/                  # design-system, product, security, structure, tech
│   ├── settings.json           # PostToolUse hook and enabled Figma plugin
│   └── skills/
│       └── new-spec/
│           └── SKILL.md
├── docs/
│   ├── decisions/              # Architecture Decision Records
│   └── templates/              # ADR, requirements, design, and tasks templates
├── AGENTS.md                   # Rules for all agents
├── CLAUDE.md                   # Imports AGENTS.md
├── package.json
└── README.md
```

## Included Agents

| Agent | Primary responsibility |
| --- | --- |
| `product-spec` | Turns product ideas into `requirements.md` with EARS requirements, out-of-scope items, and open questions. Does not write code. |
| `architect` | Produces `design.md` and records significant decisions as ADRs. Does not implement code. |
| `qa` | Derives tests from acceptance criteria, including boundaries, errors, and cross-user authorization. |
| `developer` | Implements one task at a time and runs the build and tests before completing it. |
| `reviewer` | Checks criteria, tests, and scope. Read-only. |
| `security` | Reviews authentication, authorization, inputs, secrets, privacy, and server configuration. Read-only. |
| `devops` | Maintains CI (lint → typecheck → tests), environments, observability, and deployment documentation. |

## Key Rules

- Number specifications chronologically using `docs/specs/NNN-kebab-case-name/`.
- Write specifications, ADRs, and code comments in English.
- Never store secrets in the repository.
- Pin dependency versions and add no dependency without an ADR.
- Add the dependency audit to CI only as part of the security/DevOps spec.

## Requirements Review Hook

`check-requirements.sh` runs after `Write`, `Edit`, and `MultiEdit`. When the edited file is `docs/specs/<name>/requirements.md`, it reminds Claude to verify that each acceptance criterion has a test. It is a reminder, not an automated coverage check.

## Stack Assumptions

The template assumes Node.js and TypeScript. For another stack, replace `package.json` and update the `qa` and `developer` agents and the `structure`, `tech`, and `security` rules.
