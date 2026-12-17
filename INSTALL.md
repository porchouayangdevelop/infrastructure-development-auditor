# Installation methods

## 1. Git clone

```bash
git clone https://github.com/YOUR_ORG/infrastructure-development-auditor.git
cd infrastructure-development-auditor
./install.sh
```

Install globally for the current OS user:

```bash
./install.sh --global
```

PowerShell:

```powershell
git clone https://github.com/YOUR_ORG/infrastructure-development-auditor.git
cd infrastructure-development-auditor
.\install.ps1
# or: .\install.ps1 -Global
```

## 2. cURL

After publishing the repository, run this from the target project directory.
Replace `YOUR_ORG` with the real GitHub owner or organization:

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_ORG/infrastructure-development-auditor/main/install-remote.sh | bash
```

The remote installer downloads the repository archive to a temporary directory and
copies only the Skill into the current project's `.agent/skills/` folder. It does not
clone the repository into your project.

To replace an existing installation:

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_ORG/infrastructure-development-auditor/main/install-remote.sh | INFRA_AUDITOR_FORCE=true bash
```

The archive-based installer requires `curl` (or `wget`) and `tar`.

## 3. npx

Once the package is published to npm:

```bash
npx -y infrastructure-development-auditor install
```

Global Antigravity user skill:

```bash
npx -y infrastructure-development-auditor install --global
```

## 4. Bun

Once published to npm:

```bash
bunx infrastructure-development-auditor install
```

Global:

```bash
bunx infrastructure-development-auditor install --global
```

## Replacement behavior

The installer refuses to overwrite an existing skill by default. Use `--force` to
replace it; the previous directory is renamed to a timestamped backup.

## Publishing checklist

1. Create a GitHub repository and replace `YOUR_ORG` in this document.
2. Review package metadata in `installer/package.json`.
3. Copy the skill folder into `installer/.agent/skills/` (the package includes this
   nested copy for npm distribution).
4. From `installer/`, run `npm pack --dry-run`.
5. Publish with `npm publish` after choosing the final package name and version.
6. Verify `npx -y <package-name> install` and `bunx <package-name> install`.

The package is prepared locally but is not published to GitHub or npm by this build.
