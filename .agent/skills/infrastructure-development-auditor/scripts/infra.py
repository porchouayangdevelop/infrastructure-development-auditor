#!/usr/bin/env python3
"""
Small standard-library helper for projects generated from this skill.
Uses Docker Compose multiple-file support; no third-party Python packages required.
"""
from pathlib import Path
import argparse
import subprocess
import sys

ROOT = Path.cwd()
INFRA = ROOT / ".infra"
SERVICES_FILE = INFRA / "services.txt"
SERVICE_FILES = {
    "postgres": "postgres.compose.yaml",
    "mysql": "mysql.compose.yaml",
    "redis": "redis.compose.yaml",
    "nats": "nats.compose.yaml",
    "rabbitmq": "rabbitmq.compose.yaml",
    "keycloak": "keycloak.compose.yaml",
    "nginx": "nginx.compose.yaml",
}

def selected_services():
    if not SERVICES_FILE.exists():
        raise SystemExit("Missing .infra/services.txt. Run the skill's GENERATE mode first.")
    names = [x.strip() for x in SERVICES_FILE.read_text().splitlines()
             if x.strip() and not x.strip().startswith("#")]
    unknown = sorted(set(names) - set(SERVICE_FILES))
    if unknown:
        raise SystemExit("Unknown service(s): " + ", ".join(unknown))
    return names

def compose_args():
    args = ["docker", "compose", "-f", "compose.base.yaml"]
    for name in selected_services():
        args += ["-f", f"infrastructure/compose/{SERVICE_FILES[name]}"]
    return args

def main():
    parser = argparse.ArgumentParser(description="Project-scoped Docker Compose helper")
    parser.add_argument("command", choices=["config", "up", "down", "ps", "logs", "pull", "images"])
    parser.add_argument("args", nargs=argparse.REMAINDER,
                        help="Additional Docker Compose arguments, e.g. -d or --tail 100")
    ns = parser.parse_args()

    if not (ROOT / "compose.base.yaml").exists():
        raise SystemExit("Run this helper from the project root; compose.base.yaml not found.")
    cmd = compose_args()
    if ns.command == "config":
        cmd += ["config", "--quiet"]
    elif ns.command == "up":
        cmd += ["up"] + ns.args
    elif ns.command == "down":
        if "-v" in ns.args or "--volumes" in ns.args:
            raise SystemExit("Safety block: volume deletion is not allowed through this helper.")
        cmd += ["down"] + ns.args
    elif ns.command == "ps":
        cmd += ["ps", "-a"] + ns.args
    elif ns.command == "logs":
        cmd += ["logs"] + ns.args
    elif ns.command == "pull":
        cmd += ["pull"] + ns.args
    elif ns.command == "images":
        cmd += ["images"] + ns.args

    print("Running:", " ".join(cmd))
    try:
        result = subprocess.run(cmd, cwd=ROOT)
    except FileNotFoundError:
        raise SystemExit("Docker CLI not found. Install Docker Engine/Desktop and Docker Compose.")
    sys.exit(result.returncode)

if __name__ == "__main__":
    main()
