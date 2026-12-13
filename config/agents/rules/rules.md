---
trigger: always_on
---

# Rule Authoring

- All rule files MUST use RFC 2119 terminology (`MUST`, `MUST NOT`, `REQUIRED`, `SHALL`, `SHALL NOT`, `SHOULD`, `SHOULD NOT`, `RECOMMENDED`, `MAY`, `OPTIONAL`) in uppercase to express requirement levels.
- Every rule file in the shared `rules/` directory MUST include YAML frontmatter using one of two modes so it works consistently in both Antigravity and Claude:
  - **Always-on**: MUST set `trigger: always_on` and MUST NOT set `globs` or `paths`.
  - **File-matched**: MUST set `trigger: glob`, `globs` (comma-separated string for Antigravity), and `paths` (YAML list for Claude) with equivalent glob patterns, and SHOULD include `description`.
- Rules SHOULD be concise, unambiguous, and scoped to durable behavioral preferences rather than task-specific details.
