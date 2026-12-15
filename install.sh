#!/bin/sh
# ImagineArt CLI installer.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/imagine-art/cli/main/install.sh | sh

set -e

PKG="@imagineartofficial/mcp"
MIN_NODE=20

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "ImagineArt CLI needs Node $MIN_NODE or newer, with npm. Install it from https://nodejs.org and run this again." >&2
  exit 1
fi

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
if [ "$NODE_MAJOR" -lt "$MIN_NODE" ]; then
  echo "ImagineArt CLI needs Node $MIN_NODE or newer; you have $(node -v). Update Node and run this again." >&2
  exit 1
fi

echo "Installing $PKG ..."
if ! npm install -g --no-fund --no-audit "$PKG"; then
  echo "" >&2
  echo "npm could not install globally. If you saw a permissions error, either:" >&2
  echo "  sudo npm install -g $PKG" >&2
  echo "or set an npm prefix you own: https://docs.npmjs.com/resolving-eacces-permissions-errors-when-installing-packages-globally" >&2
  exit 1
fi

echo ""
echo "Installed: imagine $(imagine --version 2>/dev/null || echo '(open a new terminal if the command is not found)')"
echo ""
echo "Next steps:"
echo "  imagine login                                  # sign in to ImagineArt"
echo "  imagine image \"a red bicycle on a beach at dawn\""
echo "  imagine install                                # add ImagineArt to Claude, Cursor, Codex and more"
echo ""
echo "Docs: https://github.com/imagine-art/cli"
