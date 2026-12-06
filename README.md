# Homebrew Tap (`vamsiramakrishnan/homebrew-tap`)

Cross-platform Homebrew formulas (macOS Apple Silicon/Intel and Linux `amd64`/`arm64`) for:

- **[AIPlex](https://github.com/vamsiramakrishnan/aiplex)** — Connect agents, models, tools and harnesses (single binary: `aiplex`, including `aiplex dev`, `aiplex serve`, `aiplex console`, and `aiplex mcp serve`).
- **[Branchyard](https://github.com/vamsiramakrishnan/branchyard)** — Delegate coding work to agent harnesses on git branches (`by`, `branchyard-server`, `branchyard-bridge`, shell completions, and manpage).

## Install

```bash
brew tap vamsiramakrishnan/tap

# Install Branchyard
brew install vamsiramakrishnan/tap/branchyard

# Install AIPlex (available once v0.1.0 is published)
brew install vamsiramakrishnan/tap/aiplex
```

## Upgrade

```bash
brew update
brew upgrade vamsiramakrishnan/tap/branchyard vamsiramakrishnan/tap/aiplex
```

## Provenance & Checksums

Every formula pins SHA-256 checksums for each platform archive directly from the corresponding GitHub Release. Release artifacts are published with GitHub build provenance attestations (`gh attestation verify`).
