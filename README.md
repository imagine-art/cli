<div align="center">

<img src="https://cdn-imagine.vyro.ai/imagine-static-pages/landing-pages-assets/mcp/brand/imagine-logo.svg" width="64" height="64" alt="">

# ImagineArt CLI

[![npm version][npm-badge]][npm] [![Node.js 20 or newer][node-badge]][node] [![MIT license][license-badge]](./LICENSE)

**Generate AI images, videos and music from your terminal.**<br>Connect the [ImagineArt MCP server](https://www.imagine.art/mcp?ref=github-cli) to Claude Code, Cursor, Codex and other AI apps.

[Quickstart](#quickstart) · [Examples](#examples) · [MCP setup](#set-up-the-imagineart-mcp-server) · [Commands](#commands) · [Automation](#scripts-and-ai-agents) · [Troubleshooting](#troubleshooting)

</div>

## Quickstart

The official [ImagineArt CLI](https://www.imagine.art/mcp/cli?ref=github-cli) runs on macOS, Linux and Windows with [Node.js 20 or newer][node] and npm. Sign in through your browser with an [ImagineArt account](https://www.imagine.art/?ref=github-cli). You don't need an API key.

Generating media uses [ImagineArt credits](https://www.imagine.art/pricing?ref=github-cli). Check your balance with `imagine status` after signing in.

```bash
npm install -g @imagineartofficial/mcp
imagine login
imagine image --out bike.png "a red bicycle on a beach at dawn"
```

The CLI shows progress, saves `bike.png` in the current folder and prints the file path.

**Only setting up an AI app?** [Use npx](#set-up-the-imagineart-mcp-server) to connect it without a global install.

![ImagineArt CLI showing render progress and the saved image path in the terminal](./assets/demo.gif)

<details>
<summary>Other ways to install and run ImagineArt CLI</summary>

The npm package installs three names for the same command, `imagine`, `imagineart` and `imagine-mcp`. To try a command without installing globally, use `npx`.

```bash
npx -y @imagineartofficial/mcp image --help
```

On macOS and Linux the [install script](./install.sh) checks your Node.js version and runs the same npm install.

```bash
curl -fsSL https://raw.githubusercontent.com/imagine-art/cli/main/install.sh | sh
```

</details>

## Examples

### Text-to-image and image editing

Generate four variations of a product photo. The CLI saves them as `mug-1.png` through `mug-4.png`.

```bash
imagine image "a blue ceramic mug on oak, soft window light" -n 4 --out mug.png
```

Use the first result as a reference for a widescreen image.

```bash
imagine image "keep the mug, add steam and a snowy window" --image mug-1.png --ratio 16:9
```

### Text-to-video and image-to-video

Start with a prompt, or animate the image from the [quickstart](#quickstart) with `--image`.

```bash
imagine video "a drone skims over a rocky coastline at sunset" --duration 5
imagine video "waves roll past the bicycle as the sun rises" --image bike.png
```

Reference images can be local files or URLs. The CLI uploads local files to ImagineArt, with a **6 MB limit per file**. For video, you can pass multiple references after `--image`.

### Text-to-music

```bash
imagine music "warm lo-fi hip hop with a dusty piano loop" --duration 30 --out loop.mp3
```

### Ad creatives and fashion photography

In a terminal, the CLI prompts for missing choices such as the product, presenter, outfit or pose. Preview the settings with `--dry-run`. Remove that flag to spend credits and render.

```bash
imagine ad "show how the headphones fold into a travel bag" --format UGC --dry-run
imagine fashion "hard flash, concrete backdrop" --shoot editorial --dry-run
```

A fashion shoot returns several photos. On `imagine fashion`, `-n` sets the number of shoots.

### Same prompt, 4 models

<p align="center"><img src="https://raw.githubusercontent.com/imagine-art/magi-2-api/main/assets/compare.gif" width="800" alt="Four video models animate the same paper boat from a single starting image"></p>

Each model received the same starting frame and prompt for a five-second video with sound. Use `imagine video` with the model ID below, or omit `--model` to use the server default.

| Video model | CLI option | Prompts, clips, pricing and code |
| --- | --- | --- |
| Magi 2 | `--model magi-2` | [Magi 2 API](https://github.com/imagine-art/magi-2-api) |
| Kling 4 | `--model kling-4.0` | [Kling 4 API](https://github.com/imagine-art/kling-4-api) |
| Seedance 2.5 | `--model seedance-2.5` | [Seedance 2.5 API](https://github.com/imagine-art/seedance-2.5-api) |
| MiniMax H3 | `--model minimax-h3` | [MiniMax H3 API](https://github.com/imagine-art/minimax-h3-api) |

## Set up the ImagineArt MCP server

Use the [ImagineArt Model Context Protocol (MCP) server](https://www.imagine.art/mcp?ref=github-cli) to generate media in your AI app. Run the command for your client with Node.js 20 or newer.

### Claude Code

```bash
npx -y @imagineartofficial/mcp install claude-code
```

Type `/mcp` in Claude Code and select ImagineArt to sign in.

### Cursor

```bash
npx -y @imagineartofficial/mcp install cursor
```

Open Cursor's MCP settings and select ImagineArt to sign in.

### Codex CLI

```bash
npx -y @imagineartofficial/mcp install codex
```

Follow the sign-in prompt if the installer selects the local bridge.

Once connected, try asking Codex to *use ImagineArt to generate a square album cover with a blue ceramic mug on a record player*.

### Supported MCP clients

With the CLI installed, preview changes for the clients you choose.

```bash
imagine install cursor codex --dry-run
```

Remove `--dry-run` to apply the changes. Run `imagine install` to configure detected apps. The `--all` flag targets every supported client, including apps the CLI didn't detect.

| App | Install name | Connection | Configuration |
| --- | --- | --- | --- |
| Claude Code | `claude-code` | Remote | `claude mcp add` or `~/.claude.json` |
| Cursor | `cursor` | Remote | `~/.cursor/mcp.json` |
| OpenAI Codex CLI | `codex` | Automatic | `codex mcp add` or `~/.codex/config.toml` |
| VS Code | `vscode` | Remote | User `mcp.json` |
| Windsurf / Devin Desktop | `windsurf` | Remote | `~/.codeium/windsurf/mcp_config.json` |
| Gemini CLI | `gemini` | Remote | `gemini mcp add` or `~/.gemini/settings.json` |
| Grok Build | `grok` | Remote | `grok mcp add` or `~/.grok/config.toml` |
| Hermes Agent | `hermes` | Bridge | `~/.hermes/config.yaml` |
| OpenClaw | `openclaw` | Bridge | `openclaw mcp add` or `~/.openclaw/openclaw.json` |
| Cline | `cline` | Bridge | `cline_mcp_settings.json` |
| Claude Desktop | `claude-desktop` | Manual | Settings → Connectors, or `claude_desktop_config.json` with `--bridge` |

- **Remote** clients connect to `https://mcp.imagine.art` and handle OAuth sign-in.
- **Bridge** clients run `imagine-mcp serve` locally and use the CLI's sign-in. Use `--bridge` to force this mode. Codex selects the bridge automatically if the server's OAuth settings require it.
- **Manual** setup prints the steps to add a connector in the app.

The installer uses the app's own `mcp add` command when available. Pass `--file` to edit its configuration file directly.

## Commands

Run `imagine <command> --help` for all options. Available resolutions, durations and aspect ratios depend on the model.

| Command | Purpose | Common options |
| --- | --- | --- |
| `imagine image` or `imagine generate` | Create or edit images | `-n`, `--model`, `--ratio`, `--resolution`, `--quality`, `--image` |
| `imagine video` | Generate a video from text or images | `-n`, `--duration`, `--model`, `--ratio`, `--resolution`, `--image` |
| `imagine music` | Generate a track | `-n`, `--duration`, `--variation` |
| `imagine ad` | Make a product ad | `--format`, `--product`, `--avatar`, `--dry-run` |
| `imagine fashion` | Plan and render a shoot | `--shoot`, `--model`, `--outfit`, `--pose`, `--dry-run` |
| `imagine login` / `imagine logout` | Sign in or out | `login --no-browser` prints a sign-in URL |
| `imagine status` | Check your account, workspace and credits | `--json` |
| `imagine org` or `imagine workspace` | Choose the workspace to bill | `--json`, `--clear` |
| `imagine install` / `imagine uninstall` | Add or remove the MCP server | `--all`, `--file`, `--dry-run` |
| `imagine doctor` | Diagnose sign-in, server and client issues | `--json` |
| `imagine tools` / `imagine call` | Find or invoke a server tool | `--json` |
| `imagine agent` | Show instructions for AI agents | `--setup` |
| `imagine serve` | Start the stdio bridge | Usually started by the client |

### Workspaces and tools

Run `imagine org` to choose the workspace to bill. Pass `--org` with a name or ID to override it for one request. Use `imagine org --clear` to return to your primary workspace.

List your workspaces, find video tools or call a tool directly.

```bash
imagine org --json
imagine tools video
imagine call get_balance
```

## Scripts and AI agents

Generation commands print one output path per line to stdout and send progress to stderr. Use `--no-download` for URLs or `--json` for structured output. For example, save the response from a batch of three images.

```bash
imagine image "a moonlit cabin in the snow" -n 3 --no-download --json > cabin.json
```

Run `imagine agent` for exit codes and flags for non-interactive scripts. To print a setup prompt for an AI agent, pass `--setup` and an optional [client name](#supported-mcp-clients).

```bash
npx -y @imagineartofficial/mcp agent --setup claude-code
```

### Environment variables

| Variable | Purpose |
| --- | --- |
| `IMAGINE_MCP_TOKEN` | Use a pre-issued token in CI or a headless session. The CLI keeps it in memory. |
| `IMAGINE_MCP_ORG` | Set the workspace ID for billing. Overrides the saved workspace. |
| `IMAGINE_MCP_HOME` | Set the credentials directory. Defaults to `~/.imagine-mcp`. |
| `IMAGINE_MCP_PORT` | Set the local sign-in callback port. Defaults to `45817`. |

Browser sign-in stores tokens in `~/.imagine-mcp/credentials.json` with owner-only permissions. The CLI refreshes them automatically.

## Updating

```bash
npm install -g @imagineartofficial/mcp@latest
```

See the [changelog](./CHANGELOG.md) for release notes. To pin a version, use `npm install -g @imagineartofficial/mcp@0.10.0`.

## Uninstall

Remove the MCP connections before uninstalling the CLI. To keep some connections, replace `--all` with the client names you want to remove.

```bash
imagine uninstall --all
npm uninstall -g @imagineartofficial/mcp
```

## Troubleshooting

Start with `imagine doctor`. It checks connectivity, sign-in and installed clients.

- **Claude Desktop** uses Settings → Connectors → Add custom connector. Enter `https://mcp.imagine.art` as the URL and sign in.
- **Hermes Agent** needs the MCP extra. Run `uv tool install 'hermes-agent[mcp]'`, then `imagine install hermes` and type `/reload-mcp` in a running session.
- **OpenClaw** needs a gateway restart after setup.
- **File too large** means a local reference exceeds 6 MB. Resize it and try again.

[Report a bug](https://github.com/imagine-art/cli/issues/new?template=bug_report.md) with the failing command and `imagine --version`. Remove tokens and personal details. Follow the [security policy](./SECURITY.md) for private reports.

## Related projects

- [ImagineArt CLI guide](https://www.imagine.art/mcp/cli?ref=github-cli)
- [ImagineArt MCP integrations](https://www.imagine.art/mcp?ref=github-cli)
- [@imagineartofficial/mcp on npm][npm]

If the CLI helps you, [give the repository a star](https://github.com/imagine-art/cli) or [contribute to the docs](./CONTRIBUTING.md).

## License

[MIT](./LICENSE). This repository contains the documentation and installer. The published npm package also uses the MIT license. The CLI source is private.

[npm]: https://www.npmjs.com/package/@imagineartofficial/mcp
[npm-badge]: https://img.shields.io/npm/v/@imagineartofficial/mcp?style=flat-square
[node]: https://nodejs.org/
[node-badge]: https://img.shields.io/badge/Node.js-20%2B-417e38?style=flat-square
[license-badge]: https://img.shields.io/badge/license-MIT-blue?style=flat-square
