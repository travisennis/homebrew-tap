# cake homebrew tap

Homebrew formulas and a direct install script for the
[cake](https://github.com/travisennis/cake) CLI and its companion tools.

## Homebrew

```sh
brew tap travisennis/tap
brew install travisennis/tap/cake
```

Use the full name: `cake` is also a Homebrew core formula (a C# build tool),
so an unqualified `brew install cake` would install that one instead.

Install the companion tools together or individually:

```sh
brew install travisennis/tap/cake-repl travisennis/tap/cake-compact \
  travisennis/tap/cake-suggest travisennis/tap/cake-proxy \
  travisennis/tap/cake-bot
brew install travisennis/tap/cake-suggest
```

The repository is `travisennis/homebrew-tap`; Homebrew shortens the tap name to
`travisennis/tap`. Update with `brew upgrade travisennis/tap/cake`.

| Formula | Description | macOS | Linux |
| --- | --- | --- | --- |
| `cake` | Sandboxed AI coding assistant CLI | amd64, arm64 | amd64 |
| `cake-repl` | Terminal REPL for cake | amd64, arm64 | amd64, arm64 |
| `cake-compact` | Between-turn compaction wrapper | amd64, arm64 | amd64, arm64 |
| `cake-suggest` | Prompt suggester for cake-repl | amd64, arm64 | amd64, arm64 |
| `cake-proxy` | Recording proxy and API inspector | amd64, arm64 | amd64, arm64 |
| `cake-bot` | Telegram front end for cake | amd64, arm64 | amd64, arm64 |

`cake` does not publish a Linux arm64 binary yet. Build it from source with
`cargo build --release` or use the amd64 archive under emulation.

## Direct install

The shared install script selects the current OS and architecture, downloads
the latest release, verifies it against the release's `checksums.txt`, and
installs into `${BIN_DIR:-$HOME/.local/bin}`.

```sh
curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh | sh
```

Pass the tool name to install a companion:

```sh
curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh | sh -s -- cake-repl
```

`cake-bot` is also available; its installer prints the `cake-bot setup` next
step.

Pin a release or choose another destination:

```sh
curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh |
  VERSION=v0.1.0 BIN_DIR="$HOME/bin" sh -s -- cake-suggest
```

The script supports macOS and Linux on amd64 and arm64, except `cake` on Linux
arm64. It requires `curl`, `tar`, and either `sha256sum` or `shasum`.

## Updating formulas

The formulas pin a release and its published checksums. For a new release:

1. Update the asset URLs (including the tag) and `sha256` values in each
   `Formula/*.rb`.
2. Copy the formulas into a throwaway tap and audit them by full name (see
   Checks below); run `shellcheck install.sh`.
3. Commit with `chore: bump formulas to vX.Y.Z` and push.

Checksums come from each project's release `checksums.txt`; do not compute a
checksum from a locally built binary. A fix merged after a tag is not in the
pinned archives; cut a new tag, then bump the formula URLs and checksums.

## Checks

```sh
git config core.hooksPath .githooks   # Conventional Commit subjects
shellcheck install.sh
```

Homebrew 7 rejects `brew audit <path>`. To audit local edits, copy them into a
throwaway tap and audit by full name:

```sh
brew tap-new travisennis/tap
mkdir -p "$(brew --repository travisennis/tap)/Formula"
cp Formula/*.rb "$(brew --repository travisennis/tap)/Formula/"
brew trust travisennis/tap
brew audit --strict --online travisennis/tap/cake travisennis/tap/cake-repl \
  travisennis/tap/cake-compact travisennis/tap/cake-suggest \
  travisennis/tap/cake-proxy travisennis/tap/cake-bot
```

CI runs the formula audit and shell check on every push. The audit job also
installs each formula with Homebrew and runs its `test do` block. A separate
Ubuntu job installs Homebrew, installs all six formulas, and runs the same
tests on Linux. That job uses `Homebrew/actions/setup-homebrew`, which checks
out and trusts this tap itself; do not add `actions/checkout` or `brew tap-new`
there.

Run local audits outside Cake, or grant write access to the Homebrew prefix and
`~/Library/Caches/Homebrew`; Cake's default sandbox denies those writes. CI is
the audit authority.

## License

MIT
