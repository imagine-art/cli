#!/bin/sh
# ImagineArt CLI installer.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/imagine-art/cli/main/install.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/imagine-art/cli/main/install.sh | sh -s -- --help
#
# All the work happens inside the main function, and main is only called on the very
# last line. This script is usually piped from curl straight into sh, so sh starts running
# it while it is still downloading. If the connection drops halfway, sh would run whatever
# part had arrived. With everything inside main, a cut off download never reaches the
# line that calls main, so nothing runs at all.

set -e

PKG="@imagineartofficial/mcp"
MIN_NODE=20

usage() {
  echo "Usage: install.sh [--help]"
  echo ""
  echo "Installs the ImagineArt CLI ($PKG) globally with npm."
  echo "Run it with no arguments to install, or with --help to print this message."
}

main() {
  # Handle arguments before anything else, so --help and unknown arguments
  # never start an install the user did not ask for.
  case "$#" in
    0)
      ;;
    1)
      case "$1" in
        -h | --help)
          usage
          exit 0
          ;;
        *)
          echo "install.sh: unknown argument: $1" >&2
          usage >&2
          exit 2
          ;;
      esac
      ;;
    *)
      echo "install.sh: unknown arguments: $*" >&2
      usage >&2
      exit 2
      ;;
  esac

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

  echo ""
  echo "Installed: imagine $(imagine --version 2>/dev/null || echo '(open a new terminal if the command is not found)')"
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
