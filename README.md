# Infrastructure Development Auditor

Reusable Google Antigravity / Gemini skill for initializing, generating, inspecting,
validating, and auditing Docker Compose infrastructure across multiple projects.

## Install

Copy this folder:

`.agent/skills/infrastructure-development-auditor/`

into the root of a project where Antigravity should discover the skill. If you want
to use it across projects, keep a master copy in your own skills repository and
copy/sync it into each project.

## Quick start

Ask Gemini:

```text
Use the infrastructure-development-auditor skill.
##initialize
Inspect this project and report its current infrastructure. Do not modify files.
```

Generate a new project infrastructure:

```text
Use the infrastructure-development-auditor skill.
##generate
Project: enterprise-dms
Services: postgres, redis, nginx, keycloak
Environment: development
Use the bundled templates. Preserve existing files.
```

For a generated project that uses the bundled Python helper:

```bash
python .infra/infra.py config
python .infra/infra.py up -d
python .infra/infra.py ps
python .infra/infra.py logs --tail 100
python .infra/infra.py down
```

Windows PowerShell uses the same Python commands.

## Included service templates

- PostgreSQL
- MySQL
- Redis
- NATS with JetStream
- RabbitMQ with management UI
- Keycloak (development profile, PostgreSQL-backed)
- Nginx

Templates are deliberately conservative development defaults. They are not a
production deployment blueprint. Review versions, credentials, TLS, resource
limits, backups, and exposure before production use.

## Important behavior

- Isolated per-project infrastructure is the default.
- Shared infrastructure is supported only when explicitly requested and designed.
- The skill inspects before changing anything.
- Existing files are never silently overwritten.
- Named volumes are never deleted automatically.
- No destructive Docker or database operation without explicit approval.
- Secrets are not placed in reusable templates or committed to Git.


## Install options

See `INSTALL.md` for Git clone, cURL, npx, and Bun installation. The npm package is
prepared under `installer/` but must be published to npm before npx/bunx can fetch it.
