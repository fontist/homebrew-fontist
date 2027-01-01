# Fontist Homebrew tap

Homebrew formula for [Fontist](https://www.fontist.org/) — the cross-platform
font package manager.

## Install

```sh
brew install fontist/homebrew-fontist/fontist
```

Or:

```sh
brew tap fontist/homebrew-fontist
brew install fontist
```

The formula installs the self-contained Fontist executable for your macOS or
Linux platform (Apple Silicon, Intel, ARM64 Linux, or x86_64 Linux), so Ruby
is not required. `git` 2.43 or newer is installed as a dependency because
Fontist uses git to fetch and update formulas.

## Usage

```sh
fontist version
fontist update
fontist install "Fira Code"
```

See the [Fontist documentation](https://www.fontist.org/) for the full
command reference.
