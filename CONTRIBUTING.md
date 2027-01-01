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
- `install.sh` must stay POSIX `sh`. CI runs ShellCheck on it, and `python3 -m unittest discover -s tests`, which runs it with a stand-in `node` and `npm` so nothing is installed.
- For a change to how the CLI behaves, open an issue first, since that code lives elsewhere.

By contributing, you agree your changes are licensed under the [MIT License](./LICENSE), and you agree to follow the [Code of Conduct](./CODE_OF_CONDUCT.md).

## Publishing to the MCP Registry

[`server.json`](./server.json) lists the hosted server and the npm stdio bridge.
Pull requests validate the listing. Merging does not publish it.

1. Follow the [Ed25519 DNS instructions](https://modelcontextprotocol.io/registry/authentication#dns-authentication) outside the checkout. Add the public TXT record `v=MCPv1; k=ed25519; p=<base64 public key>` at the root of `imagine.art`.
2. Create the `mcp-registry-publish` GitHub environment in `imagine-art/cli`. Restrict deployments to the `main` branch. Store the 64-character hex private key as the environment secret `MCP_PRIVATE_KEY`. Keep the PEM file out of Git.
3. Once DNS has propagated, run [Publish to MCP Registry](https://github.com/imagine-art/cli/actions/workflows/publish-mcp-registry.yml) from `main`. Check that the [Registry entry](https://registry.modelcontextprotocol.io/v0.1/servers?search=art.imagine%2Fimagine-art) shows the expected version with `status: active` and `isLatest: true`.
4. For the first listing on [GitHub's MCP directory](https://github.com/mcp), [request inclusion](https://github.blog/ai-and-ml/generative-ai/how-to-find-install-and-manage-mcp-servers-with-the-github-mcp-registry/#h-how-to-publish-your-own-mcp-server) at `partnerships@github.com` with the Registry entry and this repository.

For later releases, update `version` and `packages[0].version` in `server.json` to the published `@imagineartofficial/mcp` version. After merge, repeat step 3.
