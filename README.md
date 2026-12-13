# tap

Homebrew tap for [gascoigne](https://github.com/gascoigne-ai/gascoigne-cli), the token optimizer for
coding agents. The formula installs the prebuilt release binary (macOS and Linux, Intel and ARM).

The repo is named `tap`, not `homebrew-tap`, so brew needs its URL the first time:

```sh
brew tap gascoigne-ai/tap https://github.com/gascoigne-ai/tap
brew trust --formula gascoigne-ai/tap/gascoigne   # brew asks you to trust a third-party tap's formula
brew install gascoigne
brew upgrade gascoigne
```

## Releases

`Formula/gascoigne.rb` is generated, not edited by hand. The release workflow of gascoigne-cli runs
`scripts/update-formula.sh <version>` here after it publishes a release: the script reads that
release's `checksums.txt` and rewrites the URLs and sha256 values.

To update by hand: run the **Update formula** workflow with the version, or
`scripts/update-formula.sh 0.12.0 && git commit -am "chore: gascoigne 0.12.0"`.

## gascoigne-workshop-beta

The beta of [Gascoigne Workshop](https://github.com/gascoigne-ai/gascoigne-workshop), a desktop API
client.

**macOS (Apple Silicon)** installs as a cask, so the app shows up in `/Applications`, Spotlight and
Launchpad. The bundle is ad-hoc signed, not notarized, so the cask clears the download's
quarantine flag after installing (otherwise Gatekeeper refuses to open it); installing from this tap
is your decision to trust it. The `gascoigne-workshop` command is linked into your `PATH` too.

```sh
brew install --cask gascoigne-ai/tap/gascoigne-workshop-beta
```

**Linux (Intel and ARM)** installs as a formula:

```sh
brew trust --formula gascoigne-ai/tap/gascoigne-workshop-beta
brew install gascoigne-workshop-beta
```

The workshop's release workflow writes `Casks/gascoigne-workshop-beta.rb` with
`scripts/update-workshop-beta-cask.sh <version>` and `Formula/gascoigne-workshop-beta.rb` with
`scripts/update-workshop-beta.sh <version>` after it publishes a pre-release.
