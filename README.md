# golyze/homebrew-tap

[Homebrew](https://brew.sh) formula for [golyze](https://github.com/golyze/golyze), a fast Go linter built for AI coding agents.

```sh
brew install golyze/tap/golyze
```

golyze needs the `go` command, which the formula does not install.

## Updates

The [Update](.github/workflows/update.yaml) workflow looks for a new release every 15 minutes. It verifies that golyze's own workflow built the files, installs and tests them on macOS and Linux, and commits the formula. Do not edit `Formula/golyze.rb` by hand; change [`scripts/update.sh`](scripts/update.sh), which writes it.

GitHub turns off the schedule of a public repository that has had no activity for 60 days. Turn it on again on the Actions tab, or with `gh workflow enable update.yaml`.
