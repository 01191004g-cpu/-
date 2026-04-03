# CLAUDE.md

This file provides guidance to AI assistants (including Claude Code) working in this repository.

## Repository Overview

- **Repository**: `01191004g-cpu/-`
- **Status**: New project — foundational structure is being established.

## Development Workflow

### Branch Strategy

- **Main branch**: `main`
- Feature branches should follow the naming pattern: `feature/<description>` or `claude/<description>`
- Always develop on a feature branch, never push directly to `main`.

### Commits

- Write clear, descriptive commit messages.
- Use imperative mood (e.g., "Add feature" not "Added feature").
- Keep commits atomic — one logical change per commit.

### Pull Requests

- PRs should include a summary of changes and a test plan.
- Do not create PRs unless explicitly asked.

## Code Conventions

- Prefer clarity over cleverness.
- Do not add unnecessary abstractions, comments, or type annotations to unchanged code.
- Only add error handling at system boundaries (user input, external APIs).
- Do not add features beyond what is requested.

## Testing

- Write tests for new functionality when a test framework is present.
- Run existing tests before committing to avoid regressions.

## File Structure

As the project grows, maintain a clear directory layout:

```
/           — Project root
CLAUDE.md   — AI assistant guidance (this file)
README.md   — Project documentation (create when needed)
```

## Notes for AI Assistants

- Read existing code before modifying it.
- Prefer editing existing files over creating new ones.
- Do not introduce security vulnerabilities (XSS, SQL injection, command injection, etc.).
- Keep changes minimal and focused on the task at hand.
- When uncertain, ask the user rather than guessing.
