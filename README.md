# Homebrew tap for VoxRouter

Custom [Homebrew](https://brew.sh) tap for the [VoxRouter](https://voxrouter.ai) CLI.

## Install

```bash
brew install voxrouter/tap/voxrouter
```

That's it. After install:

```bash
voxrouter --version
voxrouter login          # device-code OAuth
voxrouter voices         # list available voices
voxrouter speech "Hi"    # synthesize speech
```

See [voxrouter/cli](https://github.com/voxrouter/cli) for the CLI source and [voxrouter.ai](https://voxrouter.ai) for product docs.

## Update

```bash
brew upgrade voxrouter
```

## Uninstall

```bash
brew uninstall voxrouter
brew untap voxrouter/tap   # optional: remove the tap registration
```

## How this tap is updated

The formula in [`Formula/voxrouter.rb`](Formula/voxrouter.rb) is updated on every CLI release. SHA256 hashes come from the release [`manifest.json`](https://github.com/voxrouter/cli/releases/latest/download/manifest.json).

For the source of truth, including a templated formula and per-release substitution rules, see [voxrouter/cli/homebrew/](https://github.com/voxrouter/cli/tree/main/homebrew).
