# Compose service overlays

These files are reference overlays for Docker Compose. Combine the base file and only
the service overlays required by a project:

```bash
docker compose -f compose.base.yaml -f services/postgres.compose.yaml -f services/redis.compose.yaml config
```

Copy selected overlays into a project or ask the skill to merge them into one
`compose.yaml`. Review image tags and defaults before use. Templates are for local
development, not production deployment.
