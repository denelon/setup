# Changelog

All notable changes to the Copilot CLI setup guide are documented here.

This changelog helps you follow the evolution of the guide and adopt new improvements as they're published.

## 2026-08-22

### Added

- Added optional agent-host launcher guidance for distinct CLI and desktop app launch surfaces,
  child-only diagnostics, managed PowerShell profile updates, a stable `%LOCALAPPDATA%` app
  wrapper, idempotent verification, relaunch requirements, taskbar pin repair, and upgrade drift
  checks.

## 2026-08-10

### Changed

- Reworked setup as a preserve-first migration that inventories and backs up existing global
  instructions, supplemental instructions, environment registrations, and skills.
- Added guidance for classifying content into global instructions, supplemental instructions,
  reusable skills, repository instructions, and external task systems.
- Added a maintainable private-repository layout and a skill authoring example.
- Added per-device registration for supplemental instructions and custom skills.
- Replaced destructive setup commands with reversible migration steps.
- Expanded verification, reload, multi-device synchronization, privacy, and optimization guidance.
- Updated the Quick Start prompt to require a reviewed migration plan before changing existing
  configuration.

## 2026-07-02

### Added

- **Git Identity section** — New guidance under "Additional Copilot CLI Configuration" on setting an explicit global commit author identity instead of relying on Git's fragile per-machine auto-detection. Covers verified/noreply email choice for privacy, working across multiple GitHub accounts or Enterprise Managed Users (same author identity, different credentials), and per-repo overrides.

## 2026-05-07

### Added

- **Multi-device safety workflow** — New section documenting the risk of stale-file overwrites when editing instructions across multiple machines. Includes a copy-paste template rule, failure scenario table, and explanation of the pull→edit→push pattern.
- **"Choose Your Clone Location" step** — The guide no longer assumes a specific path (like `D:\GitHub`). Users are prompted to choose their own clone location upfront, and the guide uses a `<repos>` placeholder throughout.
- **Initial public release** — Published the setup guide, README with a suggested prompt, and this changelog to `denelon/setup/copilot-cli/`.
