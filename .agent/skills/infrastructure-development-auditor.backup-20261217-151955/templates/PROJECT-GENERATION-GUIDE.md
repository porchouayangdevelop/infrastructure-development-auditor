# Project generation guide

When the skill generates a project, copy only the selected service overlays into:

`infrastructure/compose/`

Use this project-level base file:

```yaml
name: ${COMPOSE_PROJECT_NAME:-my-project}
services: {}
networks:
  app-net:
    name: ${COMPOSE_PROJECT_NAME:-my-project}-net
    driver: bridge
```

Copy the selected service files from `templates/services/` into
`infrastructure/compose/`. Copy `templates/.env.example` to the project root and
remove variables for unselected services. Create `.env` only with the user's approval
or explicit request. Replace all CHANGE_ME placeholders with unique local-only values.

Copy `scripts/infra.py` to `.infra/infra.py`, and create `.infra/services.txt` with one
selected service ID per line. Copy `templates/services/nginx-default.conf` only when
Nginx is selected.

For Keycloak, include PostgreSQL and configure a dedicated Keycloak database/user.
The bundled Keycloak overlay is development-only and must not be used as a production
configuration.
