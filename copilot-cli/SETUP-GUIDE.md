# Setting Up Persistent Copilot CLI Instructions and Skills

This guide explains how to build a personal Copilot CLI configuration that persists across
sessions, syncs across machines, and preserves instructions and skills you already use.

## Why

Copilot CLI can load durable context about your preferences, tools, repositories, and workflows.
Keeping that configuration in a private Git repository provides:

- **Session continuity** — Copilot starts with the context you want it to know.
- **Cross-machine sync** — Instructions and skills follow you to each device.
- **Version history** — Git records how your configuration changes.
- **Separation of concerns** — Global preferences, reusable skills, and repository-specific rules
  remain distinct.
- **Safe migration** — Existing instructions and skills are inventoried, backed up, and incorporated
  rather than overwritten.

## How It Works

Copilot CLI can load several kinds of guidance:

1. **Global instructions** — `~/.copilot/copilot-instructions.md`, applied to every session.
2. **Supplemental personal instructions** — files under `~/.copilot/instructions/` or a directory
   registered through `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`.
3. **Repository instructions** — files such as `.github/copilot-instructions.md`, `AGENTS.md`, and
   `.github/instructions/*.instructions.md` in the repository being worked on.
4. **Skills** — reusable, on-demand workflows stored as `SKILL.md` files and discovered from a
   personal, project, plugin, or custom skill directory.

This guide stores the first two categories and custom skills in one private repository. Repository
instructions stay with their repositories.

## Before You Start: Preserve Existing Configuration

Do not replace an existing Copilot setup without first inventorying and backing it up. Existing
instructions may contain important preferences, and existing skills may already encode workflows
you rely on.

Check these locations and settings:

- `~/.copilot/copilot-instructions.md`
- `~/.copilot/instructions/`
- `~/.copilot/skills/`
- `~/.agents/skills/`
- `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`
- Custom skill directories shown by `copilot skill list`

Repository-level instructions are not part of the migration. Leave them in their repositories.

### Windows inventory and backup

```powershell
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$backup = Join-Path $HOME ".copilot-backups\$timestamp"
New-Item -ItemType Directory -Path $backup -Force | Out-Null

$items = @{
    "$HOME\.copilot\copilot-instructions.md" = "copilot-instructions.md"
    "$HOME\.copilot\instructions" = "copilot-instructions-directory"
    "$HOME\.copilot\skills" = "copilot-skills"
    "$HOME\.agents\skills" = "agents-skills"
}

foreach ($item in $items.GetEnumerator()) {
    if (Test-Path -LiteralPath $item.Key) {
        Copy-Item -LiteralPath $item.Key `
            -Destination (Join-Path $backup $item.Value) `
            -Recurse `
            -Force
    }
}

copilot skill list | Set-Content (Join-Path $backup "skill-list.txt")
[Environment]::GetEnvironmentVariable(
    "COPILOT_CUSTOM_INSTRUCTIONS_DIRS",
    "User"
) | Set-Content (Join-Path $backup "custom-instruction-dirs.txt")
```

### macOS or Linux inventory and backup

```bash
timestamp="$(date +%Y%m%d-%H%M%S)"
backup="$HOME/.copilot-backups/$timestamp"
mkdir -p "$backup"

[ -e "$HOME/.copilot/copilot-instructions.md" ] &&
  cp -RL "$HOME/.copilot/copilot-instructions.md" \
    "$backup/copilot-instructions.md"
[ -e "$HOME/.copilot/instructions" ] &&
  cp -R "$HOME/.copilot/instructions" \
    "$backup/copilot-instructions-directory"
[ -e "$HOME/.copilot/skills" ] &&
  cp -R "$HOME/.copilot/skills" "$backup/copilot-skills"
[ -e "$HOME/.agents/skills" ] &&
  cp -R "$HOME/.agents/skills" "$backup/agents-skills"

copilot skill list > "$backup/skill-list.txt"
printf '%s\n' "$COPILOT_CUSTOM_INSTRUCTIONS_DIRS" \
  > "$backup/custom-instruction-dirs.txt"
```

Keep the backup until the migrated setup has been verified in a new Copilot session.

## Setup

### 1. Choose Your Clone Location

Decide where you keep local Git clones on each machine. Common choices:

| OS | Typical paths |
|----|---------------|
| Windows | `C:\Users\you\src`, `C:\GitHub`, `D:\GitHub`, `%USERPROFILE%\repos` |
| macOS | `~/src`, `~/Developer`, `~/GitHub` |
| Linux | `~/src`, `~/repos`, `~/GitHub` |

The rest of this guide uses **`<repos>`** as a placeholder for that location.

### 2. Create or Reuse a Private GitHub Repository

If you already keep Copilot instructions or skills in a private repository, reuse it. Do not create
a second source of truth.

For a new setup:

```powershell
gh repo create copilot-instructions --private --clone -- <repos>/copilot-instructions
cd <repos>/copilot-instructions
```

Keep the repository private. Instructions can reveal personal preferences, organization context,
repository names, internal links, or workflow details.

### 3. Classify Existing Content Before Moving It

Review the backup and decide where each item belongs. Do not simply concatenate every existing file
into one large prompt.

| Content | Best location |
|---------|---------------|
| Identity, development environment, universal preferences, and guardrails | Global instructions |
| Personal policies or context that should remain separate and independently maintainable | Supplemental instructions |
| Repeatable multi-step procedure used only when relevant | Skill |
| Conventions that apply to one repository | That repository's instructions |
| Temporary tasks, project state, or frequently changing status | An issue tracker or task system |

Move a procedure into a skill when it has one or more of these characteristics:

- It has clear trigger phrases such as "run the release check" or "triage these issues."
- It requires several ordered steps, tools, validations, or safety rules.
- It has defined inputs and expected outputs.
- It is useful repeatedly but not in every session.
- Its detail makes the global instructions harder to scan or consumes context unnecessarily.

Keep short universal routing rules in the global file. For example:

```markdown
- When asked to perform a weekly review, use the `weekly-review` skill.
```

The detailed weekly-review procedure belongs in the skill, not beside every other global rule.

### 4. Use a Maintainable Repository Layout

```text
copilot-instructions/
├── copilot-instructions.md
├── instructions/
│   └── example.instructions.md
├── skills/
│   └── example-skill/
│       └── SKILL.md
└── README.md
```

Supplemental instruction files must use the `*.instructions.md` suffix to be discovered. Not every
setup needs supplemental instructions or skills on day one; empty directories can be added later.

Start `copilot-instructions.md` with concise, always-relevant context:

```markdown
# Copilot Instructions

## About Me

- Name: [Your Name]
- Role: [Your Role]
- Primary languages: [TypeScript, Python, YAML, ...]

## Development Environment

- Shell: [PowerShell 7, zsh, bash, ...]
- Editor: [VS Code, ...]
- Source code location: [~/src, D:\GitHub, ...]

## Preferences

- [Universal coding or communication preferences]

## Guardrails

- [Actions Copilot should not take without approval]

## Skills and Routing

- When asked to [perform a workflow], use the `[skill-name]` skill.
```

A minimal skill looks like:

```markdown
---
name: example-skill
description: Describe what the skill does and when Copilot should use it.
---

# Example Skill

## Inputs

- Required information

## Workflow

1. Perform the first step.
2. Validate the result.

## Output

- Describe the expected result.
```

### 5. Review the Migration Plan

Before replacing any active file:

1. Compare the proposed global file with the existing global instructions.
2. Confirm every existing instruction is retained, intentionally rewritten, moved, or explicitly
   retired.
3. Check for duplicated or conflicting rules.
4. Confirm each moved workflow has a skill with a clear description and trigger.
5. Review the repository for credentials, tokens, secrets, or content that should not be stored.
6. Commit the proposed structure so the pre-migration state and migration are recoverable.

When Copilot is helping with the migration, ask it to present this classification and proposed file
layout before editing or deleting anything.

### 6. Link the Global Instructions Safely

Copilot CLI reads `~/.copilot/copilot-instructions.md`. Move an existing destination aside instead
of deleting it, then create the symlink.

Replace `<repos>` with your clone location.

**Windows PowerShell:**

```powershell
$destination = "$HOME\.copilot\copilot-instructions.md"
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

if (Test-Path -LiteralPath $destination) {
    Move-Item -LiteralPath $destination `
        -Destination "$destination.pre-migration-$timestamp"
}

New-Item -ItemType SymbolicLink `
    -Path $destination `
    -Target "<repos>\copilot-instructions\copilot-instructions.md"
```

Creating symbolic links may require Developer Mode or an elevated PowerShell session.

**macOS or Linux:**

```bash
destination="$HOME/.copilot/copilot-instructions.md"
timestamp="$(date +%Y%m%d-%H%M%S)"

if [ -e "$destination" ] || [ -L "$destination" ]; then
  mv "$destination" "$destination.pre-migration-$timestamp"
fi

ln -s <repos>/copilot-instructions/copilot-instructions.md "$destination"
```

### 7. Register Supplemental Instructions

Supplemental files must use the `*.instructions.md` suffix. Point
`COPILOT_CUSTOM_INSTRUCTIONS_DIRS` at the repository's `instructions` directory while preserving
any directories that are already registered.

**Windows PowerShell:**

```powershell
$newDirectory = "<repos>\copilot-instructions\instructions"
$current = [Environment]::GetEnvironmentVariable(
    "COPILOT_CUSTOM_INSTRUCTIONS_DIRS",
    "User"
)
$directories = @(
    $current -split ";" |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
)

if ($directories -notcontains $newDirectory) {
    $directories += $newDirectory
}

[Environment]::SetEnvironmentVariable(
    "COPILOT_CUSTOM_INSTRUCTIONS_DIRS",
    ($directories -join ";"),
    "User"
)
```

**macOS or Linux:**

Add this merge logic to the appropriate shell profile:

```bash
new_directory="<repos>/copilot-instructions/instructions"

case ":${COPILOT_CUSTOM_INSTRUCTIONS_DIRS:-}:" in
  *":$new_directory:"*) ;;
  *)
    export COPILOT_CUSTOM_INSTRUCTIONS_DIRS=\
"${COPILOT_CUSTOM_INSTRUCTIONS_DIRS:+$COPILOT_CUSTOM_INSTRUCTIONS_DIRS:}$new_directory"
    ;;
esac
```

Copilot automatically discovers `~/.copilot/instructions/`. Do not also register that same
directory through `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`, or the files may load twice.

If you moved supplemental files from `~/.copilot/instructions/` into the repository, move the
original directory outside that auto-discovered path after reviewing the migration. Otherwise both
copies may load. Keep the original in the backup until verification is complete.

### 8. Register Skills

Register the repository's skill directory:

```powershell
copilot skill add <repos>/copilot-instructions/skills
copilot skill list
```

Custom skill registration is device-local. Run this on every machine after cloning the repository.
The skill files themselves remain in Git, so future pulls update the registered directory without a
copy step.

Skill names must be unique across personal, project, plugin, and custom sources. Before retaining
two skill directories, use `copilot skill list` to identify collisions and merge or rename
conflicting skills deliberately.

### 9. Verify the Complete Setup

Close and reopen the terminal if you changed an environment variable, then start a new Copilot CLI
session.

Verify:

1. `/env` shows the expected instruction and skill sources.
2. `/instructions` shows the intended instruction files exactly once.
3. `copilot skill list` shows the expected personal or custom skills.
4. Ask Copilot to summarize the global preferences it loaded.
5. Invoke one migrated skill using its normal trigger phrase.

Use `/skills reload` after changing skill metadata in an active session. If the catalog or
instructions remain stale, use `/restart` or start a new Copilot process.

Do not delete the backups or `.pre-migration-*` files until these checks pass.

## Syncing Across Machines

On each additional machine:

1. Inventory and back up any existing local Copilot configuration.
2. Clone the private repository.
3. Reconcile machine-specific existing instructions or skills before linking the shared files.
4. Create the global instruction symlink.
5. Register the supplemental instruction directory.
6. Register the custom skill directory.
7. Verify the environment in a new Copilot session.

Pull updates with:

```powershell
cd <repos>/copilot-instructions
git pull
```

Skill or instruction changes may require `/skills reload`, `/restart`, or a new session before the
active process sees them.

Push changes with:

```powershell
cd <repos>/copilot-instructions
git add -A
git commit -m "Update Copilot configuration"
git push
```

### Multi-Device Safety

The repository can become stale when another device has already pushed changes. Add a rule like
this to the global instructions:

```markdown
### Editing Copilot configuration

This repository is edited from multiple devices.

Before editing any shared instruction or skill:
1. Fetch the remote.
2. Check for incoming commits.
3. Pull with rebase before editing when the remote is ahead.
4. Stop and ask the user if a conflict occurs.

After editing:
1. Commit the complete change.
2. Push it.
3. If rejected, pull with rebase and retry.
4. Stop and ask the user if a conflict occurs.
```

This rule should cover the whole configuration repository, not only
`copilot-instructions.md`.

## Keeping Instructions Efficient

Review the setup periodically:

- Remove obsolete facts and duplicated rules.
- Keep global instructions concise and always relevant.
- Move lengthy, conditional workflows into skills.
- Keep repository-specific rules in their repositories.
- Keep temporary commitments out of instruction files.
- Give every skill a precise description that says when it should be used.
- Test that trigger phrases select the intended skill.
- Keep one source of truth for each rule or workflow.

An optimization pass should preserve behavior. Move content only after identifying its purpose,
dependencies, trigger, and destination.

## Privacy and Security

The configuration repository should be private, but private does not mean unrestricted.

Do not store:

- Passwords, access tokens, API keys, or authentication cookies.
- Raw confidential messages or documents.
- Personal data that is not needed for the workflow.
- Content prohibited by your employer or organization.

Prefer pointers to authoritative systems over copied content. Before sharing this pattern publicly,
share the generic guide rather than your personal repository.

## Additional Copilot CLI Configuration

Instructions and skills are only part of a Copilot CLI environment. Plugins and MCP servers may
provide additional tools, but they should be configured separately and documented only when they
are appropriate for the user.

Manage plugins with `/plugin` or the `copilot plugin` command. Manage MCP servers with `/mcp` or
`copilot mcp`. Never copy another person's tool configuration without understanding its
permissions, authentication, and data-access implications.

### Optional Agent-Host Launcher

An agent host or proxy can wrap Copilot as two distinct launch surfaces:

- **CLI:** A PowerShell function starts the host, which then starts Copilot CLI.
- **App:** A stable local wrapper starts the host, which then starts the installed desktop app.

Give only the child process an explicit launch-surface marker such as `cli` or `app`. This marker is
useful for diagnostics, but it is not proof that the host is active. Treat the session identifier
injected by the host as the authoritative wiring check because it can only be supplied by a
successfully hosted launch.

#### Configure the CLI without replacing the PowerShell profile

Manage a clearly delimited block in the user's PowerShell profile instead of replacing the file:

```powershell
# BEGIN managed Copilot host launcher
function copilot {
    # Pseudocode: set launch-surface marker to "cli" for the child only,
    # then ask the discovered host executable to start Copilot CLI.
}
# END managed Copilot host launcher
```

An apply operation should add the block when absent and replace only that block when it already
exists. A check-only operation should report missing, duplicate, or stale blocks without changing
the profile. Content outside the delimiters must remain byte-for-byte unchanged.

#### Configure the desktop app through a stable wrapper

Place a hidden wrapper in a stable directory under `%LOCALAPPDATA%`, not beside a versioned app
executable. The wrapper should:

1. Discover the host executable at runtime rather than embedding its install path.
2. Set the child-only launch-surface marker to `app`.
3. Ask the host to start the registered desktop app without relying on a version-specific
   executable path.

Create or update the Start menu shortcut to target this wrapper while retaining the icon from the
installed app. Keeping the wrapper path stable lets app updates replace versioned files without
invalidating the shortcut.

#### Apply, verify, and maintain

Provide both idempotent apply and check-only modes. Before using apply against live configuration,
test repeated apply operations and unrelated-profile preservation with temporary profile and
wrapper paths. The second apply should produce no further changes, and sentinel content before and
after the managed profile block should remain unchanged.

Fully exit and relaunch Copilot after setup. Existing CLI and app processes cannot acquire
MCP servers, tools, or other integrations that are injected only at process startup. Existing
taskbar pins may also retain the old launch target; launch the app once from Start, then unpin and
re-pin it if necessary.

After upgrading either the host or the desktop app, rerun apply followed by check-only. This detects
and repairs drift in the profile block, wrapper, shortcut target, app registration, and icon while
leaving unrelated configuration untouched.

### Git Identity

Set the commit author identity explicitly instead of relying on per-machine auto-detection:

```powershell
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Use an email verified on your GitHub account. For public repositories, consider your GitHub
`noreply` address. Authentication credentials and commit authorship are separate: the remote and
credential manager select the account used to access a repository, while `user.name` and
`user.email` determine commit attribution.
