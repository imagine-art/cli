# Changelog

Releases of [`@imagineartofficial/mcp`](https://www.npmjs.com/package/@imagineartofficial/mcp), newest first. Update with `npm install -g @imagineartofficial/mcp@latest`.

## 0.10.0 (2026-09-08)

- `imagine install <app>` sets an app up in one command and then checks that the connection works.

## 0.9.1 (2026-09-07)

- Fixed: pickers no longer reprint their title on every keypress.

## 0.9.0 (2026-09-07)

- `imagine agent --setup <app>` tailors the setup prompt to one app (Claude Code, OpenClaw, Hermes and others).

## 0.8.0 (2026-09-07)

- `imagine agent --setup` prints a paste-ready prompt that walks an agent through the whole setup.

## 0.7.1 (2026-09-07)

- New progress loader with phrases for each kind of render.

## 0.7.0 (2026-09-07)

- Every custom item in the ad and fashion studios can be uploaded from your machine or taken from a web URL.

## 0.6.0 (2026-09-07)

- Local image files work anywhere an image is accepted (`--image`, `--avatar-photos`, `--model-photos`).
- Products, avatars and fashion models can be created from inside the pickers.

## 0.5.0 (2026-09-07)

- New commands: `music`, `ad` (ad studio) and `fashion` (fashion studio).
- `imagine status` shows your credit balance.
- A welcome screen after `imagine login`.

## 0.4.1 (2026-09-07)

- `imagine generate` is now `imagine image`; `generate` still works as an alias.

## 0.4.0 (2026-09-07)

- New: `imagine video`.
- `-n` renders several results in one go.
- `imagine org` picks the workspace to bill.

## 0.3.1 – 0.3.3 (2026-09-05)

- New banner and grouped help when you run `imagine` on its own.
- Security: the credentials file path is no longer printed by `login`, `logout` or `status`.

## 0.2.0 – 0.2.2 (2026-09-04)

- New commands: `generate` (text-to-image from the terminal), `tools` and `call`.
- `imagine` and `imagineart` added as command names alongside `imagine-mcp`.

## 0.1.1 (2026-09-04)

- First release: `imagine-mcp install` adds the ImagineArt MCP server to Claude Code, Cursor, Codex, Windsurf, VS Code, Gemini CLI, Hermes, OpenClaw, Cline and Claude Desktop.
- Strict apps (Codex) fall back to a local bridge automatically.
- Requires Node 20 or newer.
