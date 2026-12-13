# homebrew-cairn

Official Homebrew Tap for **[cairn](https://github.com/y-mitsuyoshi/cairn)** — a fast, secure Apache-2.0 multi-paradigm database client supporting 20 SQL & NoSQL engines.

- **Homepage**: https://cairn-web.uma-core-edge.workers.dev
- **Source & Releases**: https://github.com/y-mitsuyoshi/cairn
- **Requirements**: macOS 12.0 (Monterey) or later, Apple Silicon (`arm64`)

## Install / インストール

`cairn` is currently published as an unsigned Apache-2.0 open-source build. Use `--no-quarantine` to launch directly without macOS Gatekeeper prompts.

`cairn` は現在、未署名の Apache-2.0 オープンソースビルドとして配布しています。`--no-quarantine` を付けてインストールすると、macOS Gatekeeper の警告なしでそのまま起動できます。

```bash
# Install / インストール
brew install --cask --no-quarantine y-mitsuyoshi/cairn/cairn

# Upgrade / アップグレード
brew upgrade --cask --no-quarantine y-mitsuyoshi/cairn/cairn

# Uninstall / アンインストール
brew uninstall --cask cairn

# Uninstall and remove local app data / 設定・キャッシュも含めて削除
brew uninstall --cask --zap cairn
```

## License

Apache License 2.0 — see [LICENSE](./LICENSE).
