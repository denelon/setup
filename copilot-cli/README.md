# Copilot CLI — Persistent Instructions and Skills

Give GitHub Copilot CLI durable personal context and reusable workflows across every session and
machine without losing the instructions or skills you already have.

## What This Is

A guide for setting up a **personal, portable Copilot CLI configuration** that:

- Preserves and incorporates existing instructions and skills
- Separates always-on instructions from reusable, on-demand skills
- Syncs across machines through a private Git repository
- Tracks history so you can see how the setup evolves
- Prevents edits on one machine from overwriting another

## Quick Start

The fastest way to get set up is to **ask Copilot itself to help you.** Open a Copilot CLI session
and paste this prompt:

```
I'd like to set up persistent Copilot CLI instructions that sync across my machines.
Walk me through the process described in this guide:
https://github.com/denelon/setup/blob/main/copilot-cli/SETUP-GUIDE.md

Before changing anything, inventory and back up my existing global instructions,
supplemental instructions, custom instruction directories, and skills. Preserve them.

Help me classify the existing content into:
- concise global instructions,
- supplemental personal instructions,
- reusable on-demand skills, and
- repository-specific instructions that should remain in their repositories.

Show me the proposed migration and optimization plan before editing or deleting
anything. Then help me create or reuse a private repository, merge the existing
configuration, register the instructions and skills on this device, and verify
the result.
```

Copilot will walk through a preserve-first migration. It should not overwrite an existing
configuration or turn every workflow into always-loaded global instructions.

## Manual Setup

If you prefer to do it yourself, read the full [SETUP-GUIDE.md](SETUP-GUIDE.md).

## Files in This Directory

| File | Purpose |
|------|---------|
| [SETUP-GUIDE.md](SETUP-GUIDE.md) | Complete step-by-step guide |
| [CHANGELOG.md](CHANGELOG.md) | History of improvements to this guide |
| README.md | This file |

## FAQ

**Q: Is my instructions file public?**
No. The instructions file lives in your own *private* repo. This guide only explains the
*pattern* — your personal content stays private.

**Q: Does this work on macOS/Linux?**
Yes. The guide includes instructions for all platforms.

**Q: What if I use multiple machines?**
The guide includes a [Multi-Device Safety](SETUP-GUIDE.md#multi-device-safety) section specifically
for this. It prevents Copilot from accidentally overwriting changes made on another device.

**Q: What should I put in my instructions file?**
Keep universally relevant context and guardrails in the global file. Move lengthy, repeatable
procedures into skills and keep repository-specific rules with their repositories.

**Q: What if I already have instructions or skills?**
The guide starts by inventorying and backing them up, then incorporates them through an explicit
migration plan. Nothing should be overwritten without review.

## Related

- [Copilot GTD Starter](../gtd/README.md) — Build a private, multi-device GTD system with reusable
  Copilot skills.
- [WinGet Configuration](../README.md) — The rest of this repo covers setting up a Windows machine
  with WinGet Configuration files.
