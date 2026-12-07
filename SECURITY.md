# Security

## Reporting a vulnerability

Please report security problems privately, not in a public issue. Use [**Report a vulnerability**](https://github.com/imagine-art/cli/security/advisories/new) on this repo's Security tab. Only the maintainers can see the report.

Include the `imagine --version`, your OS and the steps to reproduce. Never include your sign-in tokens or the contents of `~/.imagine-mcp/credentials.json`.

We'll acknowledge the report, keep you posted while we fix it, and credit you in the advisory if you'd like.

## Supported versions

Fixes go into the latest release on npm. Update with:

```bash
npm install -g @imagineartofficial/mcp@latest
```

## How the CLI handles your sign-in

- `imagine login` signs in through your browser. The CLI never sees your password.
- Tokens are stored in `~/.imagine-mcp/credentials.json` (or under `IMAGINE_MCP_HOME`), with owner-only file permissions.
- `IMAGINE_MCP_TOKEN` is read from the environment and never written to disk.
- `imagine logout` deletes the stored tokens.
