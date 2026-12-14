# homebrew-cairn

Official Homebrew Tap for **[cairn](https://github.com/y-mitsuyoshi/cairn)** — a fast, secure Apache-2.0 multi-paradigm database client for SQL & NoSQL engines.

- **Homepage**: https://cairn-web.uma-core-edge.workers.dev
- **Source & Releases**: https://github.com/y-mitsuyoshi/cairn
- **Requirements**: macOS 12.0 (Monterey) or later, Apple Silicon (`arm64`)

## Install / インストール

`cairn` is published as a deep ad-hoc signed Apache-2.0 open-source build. This cask automatically strips `com.apple.quarantine` (`xattr -dr com.apple.quarantine /Applications/cairn.app`, no `sudo`) during installation so `cairn` opens right away.

`cairn` は ad-hoc 署名済みの Apache-2.0 オープンソースビルドとして配布しています。インストール時に検疫属性（`xattr -dr com.apple.quarantine /Applications/cairn.app`、sudo 不要）を自動解除するため、そのまま起動できます。

```bash
# Install / インストール
brew install --cask y-mitsuyoshi/cairn/cairn

# Upgrade / アップグレード
brew upgrade --cask y-mitsuyoshi/cairn/cairn

# Reinstall / 再インストール（同一バージョンの再適用）
brew update && brew reinstall --cask y-mitsuyoshi/cairn/cairn

# Uninstall / アンインストール
brew uninstall --cask cairn

# Uninstall and remove local app data / 設定・キャッシュも含めて削除
brew uninstall --cask --zap cairn
```

If macOS ever prompts on launch (for example after a manual `.dmg` drag-and-drop), run once:

```bash
xattr -dr com.apple.quarantine /Applications/cairn.app
```

Or open **System Settings -> Privacy & Security -> Open Anyway** (システム設定 → プライバシーとセキュリティ → このまま開く).

## License

Apache License 2.0 — see [LICENSE](./LICENSE).
