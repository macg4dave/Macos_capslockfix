# Copilot instructions for this repo

## What this repo is
- This repository is a small macOS utility for overriding the Caps Lock delay behavior.
- The core workflow is implemented by a Bash script plus a LaunchAgent plist that install and apply the override on login.

## Key files / entry points
- scripts/capslock-delay-override.sh applies the hidutil property change that adjusts the Caps Lock delay behavior.
- scripts/install.sh installs the script and the LaunchAgent plist into the user's macOS LaunchAgents directory.
- macos/com.user.capslockdelayoverride.plist defines the LaunchAgent template that runs the override automatically.

## OS- and dependency-sensitive commands
- This project targets macOS and depends on launchctl and hidutil.
- When editing scripts, guard macOS-specific commands with checks for command availability and fail softly when they are not present.

## Style & editing conventions seen in this repo
- Shell scripts use bash-compatible style with set -euo pipefail.
- Keep changes focused, conservative, and backward-compatible.
- Prefer quoting variables, using clear comments, and avoiding unnecessary dependencies.
- Preserve the existing install and LaunchAgent behavior unless the override mechanism itself needs to change.

## What to avoid
- Do not add secrets or personal information to the repository.
- Avoid introducing Linux-only or cross-platform behavior that would change the macOS install flow.
- Avoid removing legacy files unless the user explicitly asks for cleanup.

## When in doubt
- Follow the existing patterns in the scripts and plist.
- Ask before making larger changes to installation behavior or the LaunchAgent setup.
---
description: This file provides instructions for using GitHub Copilot effectively within this repository.
applyTo: **
---
# Instructions for Using GitHub Copilot in This Repository
This repository contains a macOS-focused Caps Lock delay override utility built from Bash scripts and a LaunchAgent plist. When using GitHub Copilot to assist with code generation or modifications, please adhere to the following guidelines:
1. **Understand the Context**: Before accepting suggestions, make sure the change fits the purpose of overriding the Caps Lock delay behavior on macOS.
2. **Keep the Workflow macOS-Specific**: Any generated or modified code should preserve the existing LaunchAgent and hidutil-based approach unless the user explicitly requests a different mechanism.
3. **Follow Existing Conventions**: Suggestions should align with the current shell scripting style, comments, and conservative install behavior already used in this repository.
4. **Avoid Sensitive Information**: Do not allow Copilot to insert secrets or personal information into the codebase.
5. **Review and Test Thoroughly**: Validate any shell or plist changes carefully, especially around install paths, permissions, and LaunchAgent behavior.

## Bash Scripting Best Practices
- Use shellcheck-friendly practices such as quoting variables and avoiding unnecessary eval usage.
- Keep scripts simple and focused on the override workflow.
- Guard macOS-specific commands with availability checks.
- Document the purpose of any new logic with clear comments.

## Documentation Updates
- Keep any documentation aligned with the actual macOS install and override workflow.
- Preserve the repository's focus on the Caps Lock delay override feature rather than unrelated shell profile behavior.
