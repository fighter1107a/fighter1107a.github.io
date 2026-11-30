#!/usr/bin/env sh
set -e

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

if ! command -v uv >/dev/null 2>&1; then
    echo "Installing uv (first-time setup)..."
    if command -v curl >/dev/null 2>&1; then
        curl -LsSf https://astral.sh/uv/install.sh | sh
    elif command -v wget >/dev/null 2>&1; then
        wget -qO- https://astral.sh/uv/install.sh | sh
    else
        echo "Error: curl or wget is required to install uv." >&2
        exit 1
    fi
fi

if [ -t 0 ]; then
    uvx --from fighter1107a aise "$@"
elif [ -r /dev/tty ]; then
    uvx --from fighter1107a aise "$@" </dev/tty
else
    uvx --from fighter1107a aise "$@"
fi
