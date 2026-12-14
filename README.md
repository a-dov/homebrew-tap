# a-dov/tap

Homebrew tap for apps by Aaron Dov Malkin.

```bash
brew install --cask a-dov/tap/yt-local-downloader
```

In a Brewfile:

```ruby
tap "a-dov/tap"
cask "yt-local-downloader"
```

`brew uninstall --zap --cask yt-local-downloader` removes the app and
everything it left in `~/Library`.

## Casks

- `yt-local-downloader` — [YT Local Downloader](https://malkindev.com/yt-downloader/).
  A new release needs `version` and `sha256` updated
  (`shasum -a 256 YT-Local-Downloader-<version>.dmg`).
