#!/usr/bin/env node
"use strict";

const fs = require("fs");
const os = require("os");
const path = require("path");

const VERSION = require("../package.json").version;
const SKILL_NAME = "infrastructure-development-auditor";
const SOURCE = path.resolve(__dirname, "..", ".agent", "skills", SKILL_NAME);

function help() {
  console.log(`Infrastructure Development Auditor v${VERSION}

Usage:
  npx -y infrastructure-development-auditor install [--global] [--force]
  bunx infrastructure-development-auditor install [--global] [--force]
  infrastructure-development-auditor install [--global] [--force]

Options:
  --global   Install to ~/.gemini/antigravity/skills/
  --force    Replace an existing installed skill (make a backup first)
  --help     Show help
  --version  Show version

Default: install into .agent/skills/ in the current project.
`);
}

function copyDir(src, dest) {
  fs.mkdirSync(dest, { recursive: true });
  for (const entry of fs.readdirSync(src, { withFileTypes: true })) {
    const from = path.join(src, entry.name);
    const to = path.join(dest, entry.name);
    if (entry.isDirectory()) copyDir(from, to);
    else if (entry.isFile()) {
      fs.mkdirSync(path.dirname(to), { recursive: true });
      fs.copyFileSync(from, to);
    }
  }
}

function main() {
  const args = process.argv.slice(2);
  if (args.includes("--help") || args.length === 0 || args[0] === "help") return help();
  if (args.includes("--version")) return console.log(VERSION);
  if (args[0] !== "install") {
    console.error(`Unknown command: ${args[0]}\n`);
    help();
    process.exitCode = 2;
    return;
  }

  const globalInstall = args.includes("--global");
  const force = args.includes("--force");
  if (!fs.existsSync(path.join(SOURCE, "SKILL.md"))) {
    console.error("Skill files are missing from this package. Reinstall the package or check its distribution.");
    process.exit(1);
  }

  const base = globalInstall
    ? path.join(os.homedir(), ".gemini", "antigravity", "skills")
    : path.join(process.cwd(), ".agent", "skills");
  const target = path.join(base, SKILL_NAME);

  if (fs.existsSync(target)) {
    if (!force) {
      console.error(`Already exists: ${target}\nUse --force to replace it. Existing content will be backed up.`);
      process.exit(1);
    }
    const backup = `${target}.backup-${new Date().toISOString().replace(/[:.]/g, "-")}`;
    fs.renameSync(target, backup);
    console.log(`Existing skill backed up to: ${backup}`);
  }

  copyDir(SOURCE, target);
  console.log(`Installed ${SKILL_NAME} to:\n${target}`);
  console.log("\nNext step: open your project in Google Antigravity and ask Gemini:");
  console.log("Use the infrastructure-development-auditor skill. ##initialize");
}

main();
