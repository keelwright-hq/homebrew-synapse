# Homebrew Synapse

Homebrew tap for [Synapse](https://github.com/keelwright-hq/synapse), the Go-native code
context engine for AI IDEs.

## Install

```bash
brew install keelwright-hq/synapse/synapse
synapse version
```

Or tap first:

```bash
brew tap keelwright-hq/synapse
brew install synapse
```

## Uninstall

```bash
brew uninstall synapse
```

## Notes

- Formula installs **prebuilt macOS binaries** from
  [Synapse GitHub Releases](https://github.com/keelwright-hq/synapse/releases)
  (CGO/tree-sitter — not built from source during `brew install`).
- Linux Homebrew is out of scope; use release tarballs or `go install`.

## Updating the formula (manual for now)

When Synapse publishes a new `v*` release:

1. Download the darwin `*.tar.gz.sha256` files from the release.
2. Edit [`Formula/synapse.rb`](Formula/synapse.rb):
   - bump `version`
   - update both `url` values to the new tag
   - update both `sha256` values from the `.sha256` files
3. Commit and push to `main` on this repo.
4. Users upgrade with `brew update && brew upgrade synapse`.

Automation (GoReleaser / release workflow PR into this tap) can replace this process later.
