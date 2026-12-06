# Verify a release

This is the manual download, checksum, extract, and install procedure shared by
the cake tools. Use it when [`install.sh`](../install.sh) is not an option, or
when you need to inspect the release artifacts before installing them.

## Choose the artifact

Each project publishes `v*` releases at
`https://github.com/travisennis/<tool>/releases`. The archive name is
`<tool>_<version>_<os>_<arch>.tar.gz`:

- `<tool>`: `cake`, `cake-repl`, `cake-compact`, `cake-suggest`, `cake-proxy`,
  or `cake-bot`
- `<version>`: the tag without the leading `v`, for example `0.1.3`
- `<os>`: `darwin` or `linux`
- `<arch>`: `amd64` or `arm64`

`cake` publishes macOS amd64/arm64 and Linux amd64. The other five publish all
four combinations. Every release includes a `checksums.txt`; use the checksum
from that file, never one computed from a local build.

## Download, verify, extract, install

Set the tool and release tag, then run these commands in an empty directory:

```sh
tool=cake
version=v0.2.0
bin_dir=${BIN_DIR:-$HOME/.local/bin}
os=$(uname -s | tr '[:upper:]' '[:lower:]')
case "$(uname -m)" in
  x86_64|amd64) arch=amd64 ;;
  arm64|aarch64) arch=arm64 ;;
  *) echo "unsupported architecture" >&2; exit 1 ;;
esac
base="https://github.com/travisennis/$tool/releases/download/$version"
archive="${tool}_${version#v}_${os}_${arch}.tar.gz"

curl -fsSLO "$base/$archive"
curl -fsSLO "$base/checksums.txt"
grep -F "  $archive" checksums.txt | shasum -a 256 -c -   # macOS
# Linux: grep -F "  $archive" checksums.txt | sha256sum -c -

mkdir -p "$bin_dir"
tar -xzf "$archive"
install -m 755 "$tool" "$bin_dir/$tool"
```

The checksum line must print `OK`; stop if it does not. `install.sh` accepts
`VERSION` with or without the leading `v`; archive names always omit it.
Without `VERSION`, `install.sh` resolves the latest GitHub release. Both the
script and these commands require `curl`, `tar`, and either `sha256sum` or
`shasum`.

Verify the installed binary from `$bin_dir` (or after adding it to `PATH`):

| Tool | Command |
| --- | --- |
| `cake` | `cake --version` |
| `cake-repl` | `cake-repl --version` |
| `cake-compact` | `cake-compact --version` |
| `cake-suggest` | `cake-suggest version` |
| `cake-proxy` | `cake-proxy -version` |
| `cake-bot` | `cake-bot -version` |

`cake-bot` then needs `cake-bot setup` to record its configuration and install
the background service.

## Verify install.sh

[`install.sh`](../install.sh) performs the same download, checksum, and install
steps. Read it before piping it to a shell. Check it with:

```sh
shellcheck install.sh
sh -n install.sh
sh install.sh --help
```

Exercise a download without touching your installed tools:

```sh
tmp=$(mktemp -d)
VERSION=v0.2.0 BIN_DIR="$tmp" sh install.sh cake
"$tmp/cake" --version
rm -rf "$tmp"
```

Use a tag that exists for the selected tool. The script exits nonzero for an
unknown tool, an unsupported OS or architecture, a missing checksum entry, or a
checksum mismatch. CI runs `shellcheck install.sh`, audits every formula, and
installs and tests all six formulas on macOS and Linux.

## Homebrew

The formulas pin the same release archives and verify their `sha256` values. See
the [tap README](../README.md) for installation and audit commands.
