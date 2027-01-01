#!/bin/sh
# ImagineArt CLI installer.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/imagine-art/cli/main/install.sh | sh
#
# All the work happens inside functions, and main is only called on the very
# last line. This script is usually piped from curl straight into sh, so sh starts running
# it while it is still downloading. If the connection drops halfway, sh would run whatever
# part had arrived. With everything inside functions, a cut off download never reaches the
# line that calls main, so nothing runs at all.

set -e

PKG="@imagineartofficial/mcp"
MIN_NODE=20

# True when both paths lead to the same folder, also through a symlink.
same_folder() {
  [ "$(cd "$1" 2>/dev/null && pwd -P)" = "$(cd "$2" 2>/dev/null && pwd -P)" ]
}

main() {
  if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
    echo "ImagineArt CLI needs Node $MIN_NODE or newer, with npm. Install it from https://nodejs.org and run this again." >&2
    exit 1
  fi

  # Read the major Node version, such as 22 for Node 22.11.0.
  # If node is broken or prints something that is not a number, stop with a clear message.
  # Before this check the script either stopped without saying anything or failed on the
  # number comparison below with a confusing shell error.
  NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || true)"
  case "$NODE_MAJOR" in
    '' | *[!0-9]*)
      echo "ImagineArt CLI could not read your Node version. Check that node -v works, then run this again." >&2
      exit 1
      ;;
  esac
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

  # npm puts commands in the bin folder of its global prefix. That folder may not be on PATH,
  # and then a new terminal does not help. Or an older copy, such as one from Homebrew, may come
  # first on PATH, and then "imagine" would still run the old version. Say which one it is.
  # On Windows npm uses the prefix itself, without bin.
  NPM_PREFIX="$(npm prefix -g 2>/dev/null || true)"
  BIN_DIR="$NPM_PREFIX/bin"
  if [ ! -f "$BIN_DIR/imagine" ] && [ -f "$NPM_PREFIX/imagine" ]; then
    BIN_DIR="$NPM_PREFIX"
  fi
  FOUND="$(command -v imagine 2>/dev/null || true)"

  echo ""
  if [ ! -f "$BIN_DIR/imagine" ]; then
    # Nothing to compare with, so report what the shell finds.
    echo "Installed: imagine $(imagine --version 2>/dev/null || echo '(open a new terminal if the command is not found)')"
  else
    echo "Installed: imagine $("$BIN_DIR/imagine" --version 2>/dev/null || echo "in $BIN_DIR")"
    if [ -z "$FOUND" ]; then
      echo ""
      echo "Your shell can't find it yet, because $BIN_DIR is not on your PATH."
      echo "Run this now, and add it to your shell's startup file (such as ~/.zshrc or ~/.bashrc):"
      echo "  export PATH=\"$BIN_DIR:\$PATH\""
    elif ! same_folder "$(dirname "$FOUND")" "$BIN_DIR"; then
      echo ""
      echo "Another copy comes first on your PATH, so \"imagine\" runs that one instead:"
      echo "  $FOUND"
      echo "Remove it, or put $BIN_DIR earlier on your PATH."
    fi
  fi
  echo ""
  echo "Next steps:"
  echo "  imagine login                                  # sign in to ImagineArt"
  echo "  imagine image \"a red bicycle on a beach at dawn\""
  echo "  imagine install                                # add ImagineArt to Claude, Cursor, Codex and more"
  echo ""
  echo "Docs: https://github.com/imagine-art/cli"
}

# Keep this as the last line of the file. See the note at the top for why.
main "$@"
