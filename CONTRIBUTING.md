# Contributing

Thanks for helping improve the ImagineArt CLI.

This repo holds the CLI's documentation and the `install.sh` script. The CLI itself is published on npm as [`@imagineartofficial/mcp`](https://www.npmjs.com/package/@imagineartofficial/mcp), and its source isn't public.

## Reporting a bug

[Open a bug report](https://github.com/imagine-art/cli/issues/new?template=bug_report.md). Include:
- the exact command you ran;
- `imagine --version`;
- the output of `imagine doctor`, with emails and workspace names removed.

Never paste tokens. For anything security-related, follow [SECURITY.md](./SECURITY.md) instead.

## Suggesting a feature

Open an issue describing what you were trying to do and where the CLI got in the way. A concrete command you wish existed helps most.

## Changing the docs or `install.sh`

Pull requests are welcome:
- Keep README examples runnable as written.
- `install.sh` must stay POSIX `sh`. CI runs ShellCheck on it.
- For a change to how the CLI behaves, open an issue first, since that code lives elsewhere.

By contributing, you agree your changes are licensed under the [MIT License](./LICENSE), and you agree to follow the [Code of Conduct](./CODE_OF_CONDUCT.md).
