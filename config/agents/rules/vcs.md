---
trigger: always_on
---

# Version Control

- You MUST prefer Jujutsu (`jj`) over `git` in any repository that has a `.jj` directory (including colocated repos).
- You SHOULD use `jj --no-pager` for non-interactive commands (e.g., `jj --no-pager status`, `jj --no-pager diff`, `jj --no-pager log`, `jj describe`, `jj new`) instead of `git` equivalents.
- You MAY fall back to `git` only if the repository is not initialized with `jj` or a specific operation requires `git`.
