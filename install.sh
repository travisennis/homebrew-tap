#!/bin/sh
# Install a released cake tool from GitHub Releases.
set -eu

usage() {
    cat <<'EOF'
Usage: install.sh [tool]

Install a released cake tool into ${BIN_DIR:-$HOME/.local/bin}.

Tools:
  cake          Sandboxed AI coding assistant CLI (default)
  cake-repl     Terminal REPL for cake
  cake-compact  Between-turn compaction wrapper for cake
  cake-suggest  Prompt suggester for cake-repl
  cake-proxy    Recording proxy and inspector for model API traffic
  cake-bot      Telegram front end for cake

Environment:
  VERSION   Release tag to install (default: latest)
  BIN_DIR   Installation directory (default: $HOME/.local/bin)

Examples:
  curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh | sh
  curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh | sh -s -- cake-repl
  VERSION=v0.1.0 BIN_DIR="$HOME/bin" sh install.sh cake-proxy
EOF
}

tool=${1:-cake}
case "$tool" in
    -h|--help|help)
        usage
        exit 0
        ;;
    cake|cake-repl|cake-compact|cake-suggest|cake-proxy|cake-bot)
        ;;
    *)
        echo "install.sh: unknown tool: $tool" >&2
        usage >&2
        exit 2
        ;;
esac

if [ "$#" -gt 1 ]; then
    echo "install.sh: unexpected argument: $2" >&2
    usage >&2
    exit 2
fi

command -v curl >/dev/null 2>&1 || {
    echo "install.sh: curl is required" >&2
    exit 1
}
command -v tar >/dev/null 2>&1 || {
    echo "install.sh: tar is required" >&2
    exit 1
}

os=$(uname -s)
case "$os" in
    Darwin) os=darwin ;;
    Linux) os=linux ;;
    *)
        echo "install.sh: unsupported OS: $os" >&2
        exit 1
        ;;
esac

arch=$(uname -m)
case "$arch" in
    x86_64|amd64) arch=amd64 ;;
    arm64|aarch64) arch=arm64 ;;
    *)
        echo "install.sh: unsupported architecture: $arch" >&2
        exit 1
        ;;
esac

if [ "$tool" = cake ] && [ "$os" = linux ] && [ "$arch" = arm64 ]; then
    echo "install.sh: cake does not publish a Linux arm64 binary" >&2
    echo "Build it from source with cargo, or use the amd64 binary under emulation." >&2
    exit 1
fi

repo="travisennis/$tool"
version=${VERSION:-latest}
case "$version" in
    latest)
        latest_url="https://api.github.com/repos/$repo/releases/latest"
        version=$(curl -fsSL --retry 3 "$latest_url" |
            sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' |
            head -n 1)
        if [ -z "$version" ]; then
            echo "install.sh: could not determine the latest release for $repo" >&2
            exit 1
        fi
        ;;
    v*) ;;
    *) version="v$version" ;;
esac

plain_version=${version#v}
archive="${tool}_${plain_version}_${os}_${arch}.tar.gz"
base="https://github.com/$repo/releases/download/$version"
bin_dir=${BIN_DIR:-$HOME/.local/bin}

tmp=$(mktemp -d "${TMPDIR:-/tmp}/cake-install.XXXXXX")
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

echo "Downloading $archive"
curl -fsSL --retry 3 -o "$tmp/$archive" "$base/$archive"
curl -fsSL --retry 3 -o "$tmp/checksums.txt" "$base/checksums.txt"

expected=$(awk -v file="$archive" '$2 == file { print $1; exit }' "$tmp/checksums.txt")
if [ -z "$expected" ]; then
    echo "install.sh: checksums.txt has no entry for $archive" >&2
    exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum "$tmp/$archive" | awk '{ print $1 }')
else
    actual=$(shasum -a 256 "$tmp/$archive" | awk '{ print $1 }')
fi

if [ "$actual" != "$expected" ]; then
    echo "install.sh: checksum mismatch for $archive" >&2
    echo "  expected: $expected" >&2
    echo "  actual:   $actual" >&2
    exit 1
fi

tar -xzf "$tmp/$archive" -C "$tmp"
binary=$(find "$tmp" -type f -name "$tool" | head -n 1)
if [ -z "$binary" ]; then
    echo "install.sh: $tool not found in $archive" >&2
    exit 1
fi

mkdir -p "$bin_dir"
cp "$binary" "$bin_dir/$tool"
chmod 755 "$bin_dir/$tool"

echo "Installed $tool $plain_version to $bin_dir/$tool"
case "$tool" in
    cake-bot)
        echo "Run '$tool setup' to create the configuration and install the service."
        ;;
esac
case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) echo "Add $bin_dir to your PATH to run $tool." ;;
esac
