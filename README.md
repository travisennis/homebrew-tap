# cake homebrew tap

Homebrew formulas and a direct install script for the
[cake](https://github.com/travisennis/cake) CLI and its companion tools.

The tap carries six formulas: `cake`, `cake-repl`, `cake-suggest`, `cake-proxy`,
`cake-bot`, and `cake-chrome-host`. `cake-bot` is published and installs from
the tap. `cake-compact` is retired now that Cake performs compaction natively;
existing installs remain in place, and [Retiring `cake-compact`](#retiring-cake-compact)
covers migration and removal. `cake-monitor` is parked (do not install) and is
not in the tap. `cake-subagents` and `cake-safety-judge` install from their
source checkouts with `just install` (or a toolbox link), not from release
archives.

## Homebrew

```sh
brew tap travisennis/tap
brew install travisennis/tap/cake
```

Use the full name: `cake` is also a Homebrew core formula (a C# build tool),
so an unqualified `brew install cake` would install that one instead.

Install the companion tools together or individually:

```sh
brew install travisennis/tap/cake-repl \
  travisennis/tap/cake-suggest travisennis/tap/cake-proxy \
  travisennis/tap/cake-bot travisennis/tap/cake-chrome-host
```

`cake-chrome-host` installs the host and the extension source under its
Homebrew prefix. Register the native-messaging manifest for Chrome once after
installing or upgrading:

```sh
cake-chrome-host install --browser chrome
```

The command defaults to the key-derived Chrome Web Store extension ID
`gaddbngefogempjehahjimdphmedijnb`. Restart Chrome after registering the host.
For an unpacked development build, load
`$(brew --prefix cake-chrome-host)/share/cake-chrome-host/extension` at
`chrome://extensions`; the manifest key gives it the same ID.

For a differently keyed build, override the ID:

```sh
cake-chrome-host install --extension-id <id> --browser chrome
```

For project mode, install the approval hook:

```sh
cake-chrome-host approval install
```

Use Homebrew for `cake-chrome-host`; the shared `install.sh` installs only the
five command-line tools.

The repository is `travisennis/homebrew-tap`; Homebrew shortens the tap name to
`travisennis/tap`. Update with `brew upgrade travisennis/tap/cake`.

| Formula | Description | macOS | Linux |
| --- | --- | --- | --- |
| `cake` | Sandboxed AI coding assistant CLI | amd64, arm64 | amd64 |
| `cake-repl` | Terminal REPL for cake | amd64, arm64 | amd64, arm64 |
| `cake-suggest` | Prompt suggester for cake-repl | amd64, arm64 | amd64, arm64 |
| `cake-proxy` | Recording proxy and API inspector | amd64, arm64 | amd64, arm64 |
| `cake-bot` | Telegram front end for cake | amd64, arm64 | amd64, arm64 |
| `cake-chrome-host` | Chrome side-panel native host for cake | amd64, arm64 | amd64, arm64 |

`cake` does not publish a Linux arm64 binary yet. Build it from source with
`cargo build --release` or use the amd64 archive under emulation.

## Direct install

The shared [`install.sh`](install.sh) selects the OS and architecture, downloads
the latest release, verifies it against the release's `checksums.txt`, and
installs into `${BIN_DIR:-$HOME/.local/bin}`.

```sh
curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh | sh
```

Pass a tool name to install a companion:

```sh
curl -fsSL https://raw.githubusercontent.com/travisennis/homebrew-tap/master/install.sh |
  sh -s -- cake-repl
```

`cake-bot` prints its `cake-bot setup` next step. For a pinned release, a custom
`BIN_DIR`, the manual download/checksum/extract procedure, and how to verify
`install.sh`, see [`docs/verify.md`](docs/verify.md).

## Retiring `cake-compact`

`cake-compact` is retired now that Cake compacts context itself. Its formula and
`install.sh` entry were removed, no new wrapper releases are planned, and
existing installs are not uninstalled automatically. Existing sessions,
wrapper-created checkpoints, and client state remain readable by Cake.

- **Cake versions:** native compaction is available since Cake `v0.1.0` and is
  opt-in through `v0.2.0`, which requires `[compaction] enabled = true` and a
  model `context_window`. Cake `v0.2.0` is the minimum for the migrated clients
  (cake-repl `v0.4.0` and later, cake-bot `v0.3.0` and later). The next Cake
  release after `v0.2.0` enables adaptive compaction by default for supported
  persisted sessions and honors an explicit `[compaction] enabled = false`
  opt-out.
- **Settings:** Stop invoking `cake-compact`. Remove legacy wrapper settings:
  cake-repl `v0.4.0` and later ignore the old `[compaction]` table and
  `cake-compact-bin` with a warning, and cake-bot `v0.3.0` and later never run
  the wrapper. If Cake's settings set `[compaction] enabled = false` only
  because the wrapper owned compaction, remove it (or set `true`) to use native
  compaction; keep `false` to opt out. Existing checkpoints still restore when
  creation is disabled. Set `enabled` explicitly when one settings file is
  shared across older and newer Cake builds, and never run two compactors in
  one session.
- **Remove the wrapper:** Run `brew uninstall cake-compact` for a Homebrew
  install, or delete `cake-compact` from `${BIN_DIR:-$HOME/.local/bin}` for a
  direct install. No command here removes an existing install for you.
- **Rollback:** The wrapper's source, `v0.1.0` tag, archives, and evidence stay
  at [travisennis/cake-compact](https://github.com/travisennis/cake-compact).
  The wrapper needs `cake sessions checkpoint`, which Cake `v0.2.0` still
  provides and newer builds removed. A rollback keeps Cake at `v0.2.0` with
  `[compaction] enabled = false`, uses the existing `v0.1.0` wrapper, and runs
  only that compactor. See the
  [cake-compact retirement guide](https://github.com/travisennis/cake-compact#retirement-and-migration)
  for settings and session details.

## Updating formulas

The formulas pin a release and its published checksums. For a new release,
update the asset URLs and `sha256` values in each `Formula/*.rb`, audit the
formulas by full name, run `shellcheck install.sh`, then commit with
`chore: bump formulas to vX.Y.Z`.

Checksums come from each project's release `checksums.txt`; do not compute one
from a locally built binary. A fix merged after a tag is not in the pinned
archives: cut a new tag, then bump the formula URLs and checksums.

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
  travisennis/tap/cake-suggest travisennis/tap/cake-proxy \
  travisennis/tap/cake-bot travisennis/tap/cake-chrome-host
```

CI runs the formula audit and shell check on every push. The audit job installs
each formula with Homebrew and runs its `test do` block; a separate Ubuntu job
installs all six formulas and runs the same tests on Linux. That job uses
`Homebrew/actions/setup-homebrew`, which checks out and trusts this tap itself;
do not add `actions/checkout` or `brew tap-new` there.

Run local audits outside Cake, or grant write access to the Homebrew prefix and
`~/Library/Caches/Homebrew`; Cake's default sandbox denies those writes. CI is
the audit authority.

## License

MIT
