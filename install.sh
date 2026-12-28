#!/usr/bin/env bash
set -e

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$dir/countd"
dest="/usr/local/bin/countd"

if [[ ! -f "$src" ]]; then
    echo "Error: countd not found next to install.sh -_-"
    exit 1
fi

if [[ -w "/usr/local/bin" ]]; then
    install -m 755 "$src" "$dest"

elif command -v sudo >/dev/null 2>&1; then
    sudo install -m 755 "$src" "$dest"

else
    dest="$HOME/.local/bin/countd"
    mkdir -p "$HOME/.local/bin"
    install -m 755 "$src" "$dest"
fi

case ":$PATH:" in
   *":$(dirname "$dest"):"*) ;;
   *) echo "Note: add $(dirname "$dest") to your PATH" ;;
esac

echo "Installed: $dest ^_^"
