## Quick start

1. Copy `.agent/skills/infrastructure-development-auditor/` into your project's `.agent/skills/`.
2. Ask Gemini: `Use infrastructure-development-auditor; ##initialize`.
3. For a new stack, invoke `##generate` and list the exact service IDs.
4. Review generated files, then validate with `python .infra/infra.py config`.

See `README.md` and the skill's `SKILL.md` for safety rules and supported templates.
