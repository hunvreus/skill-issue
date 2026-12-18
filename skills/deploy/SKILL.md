---
name: deploy
description: Set up, validate, or run deployment for the current app on Cloudflare, a VPS, or both. Use when the user asks to deploy, configure deployment or CI/CD, choose a deploy target, or fix deployment readiness.
---

# Deploy

## Workflow

1. **Start from what exists**. Read deploy docs, CI/CD, Dockerfiles, platform config, and package scripts. Extend the existing path rather than replacing it.
2. **Propose before building**. If there is no deploy path, agree on target (Cloudflare, VPS, or Cloudflare in front of a VPS), environments, secrets, database/migrations, health check, and rollback before writing config.
3. **Make it repeatable**. Prefer CI/CD over one-off manual commands.
4. **Validate**. Build or dry-run before deployment. After deployment, verify the live revision and a critical user flow. If a run times out, check workflow status and applied migrations before retrying.
5. **Document**. Update the project’s deployment instructions. Keep private operational details out of published docs.

## Output

- Required secrets and env vars
- Deploy path (CI/CD or manual) and rollback path
- Validation run and anything skipped

## Guardrails

- Get explicit approval for the target and revision before deploying, including via push or merge. Get separate approval for production mutations, DNS changes and production migrations.
- Never print or commit secrets.
- Check current platform docs or a platform skill for platform specifics instead of relying on memory.
- On remote hosts, name the target explicitly and start with read-only probes.
