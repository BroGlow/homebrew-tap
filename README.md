# BroGlow Homebrew tap

Install [BroGlow](https://github.com/BroGlow/broglow) on an Apple Silicon or
Intel Mac. The menu bar app and terminal dashboard work without a lamp.

## Install

```bash
brew install broglow/tap/broglow
broglow install
```

The second command installs `~/Applications/BroGlow.app`, starts it at login
and configures [detected coding agents](https://broglow.mahenzon.ru/docs/agents/).
If you use Codex, review the BroGlow entries in `/hooks`.

If Homebrew reports an untrusted formula, review
[the formula](Formula/broglow.rb) before deciding whether to trust it.
Homebrew's `brew trust --formula broglow/tap/broglow` scopes trust to that formula.

## Upgrade

```bash
brew update && brew upgrade broglow && broglow install
```

Run `broglow install` after every upgrade to refresh the app and hooks.
If `command -v broglow` points to a different copy, use
`"$(brew --prefix broglow/tap/broglow)/bin/broglow" install`.

## Use a specific release

The [versioned formulas](Formula/) are keg-only. Use the full path to select
one without changing your shell's default command. For example, to check 1.5.2
and then use it for the menu bar app and hooks, run

```bash
brew install broglow/tap/broglow@1.5.2
pinned="$(brew --prefix broglow/tap/broglow@1.5.2)/bin/broglow"
"$pinned" --version
"$pinned" install
```

All versions share the same app and settings. To switch back, run the
unversioned formula's `install` command again.

If a pinned release cannot find its lamp firmware, pass its image directory
to `flash --firmware`. For 1.5.2 the directory is
`$(brew --prefix broglow@1.5.2)/share/broglow@1.5.2/firmware/esp32-c3-supermini`.
See the [hardware guide](https://broglow.mahenzon.ru/docs/hardware/#flash-and-recover-usb-upload)
before updating a lamp.

## Maintain the tap

The [Homebrew tap workflow](https://github.com/BroGlow/broglow/actions/workflows/homebrew-tap.yaml)
generates both formulas from each release's checksums. Make changes in the
[generator](https://github.com/BroGlow/broglow/blob/master/scripts/homebrew-formula.py)
so the next release includes them. Leave published formulas intact.
