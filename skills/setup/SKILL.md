---
name: setup
description: Create or refresh AGENTS.md and project guides when setting up a repository for coding agents.
---

# Set up project instructions

1. Read local rules, docs, scripts and CI. Trace one real change from source to test.
2. Write or update a short `AGENTS.md` covering local constraints, the fastest check, what it skips and which actions need approval.
3. Link existing guides. Add `ARCHITECTURE.md` for hard-to-infer boundaries or `RELEASE.md` for release order and recovery only where needed.
4. Verify paths and commands. Run a safe, focused check. Identify which user-visible behavior it proves and any gap.

When available, use `../../templates/` for structure and `../../examples/js-fullstack/` for a worked example. Verify every project detail independently. Preserve existing safeguards and symlinks. Ask when a missing policy affects the work. Edit only documentation.
