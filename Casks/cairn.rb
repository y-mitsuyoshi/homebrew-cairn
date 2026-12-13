cask "cairn" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "672deda40fb28ba7fb16963191403307678a60e053e61b2db3e80743052ce573"

  url "https://github.com/y-mitsuyoshi/cairn/releases/download/v#{version}/cairn-macos-arm64.dmg",
      verified: "github.com/y-mitsuyoshi/cairn/"
  name "cairn"
  desc "Fast, secure Apache-2.0 multi-paradigm database client for 20 SQL & NoSQL engines"
  homepage "https://cairn-web.uma-core-edge.workers.dev"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "cairn.app"

  caveats <<~EOS
    cairn is currently distributed as an unsigned Apache-2.0 open-source build.
    Install with --no-quarantine to launch directly without Gatekeeper prompts:

      brew install --cask --no-quarantine y-mitsuyoshi/cairn/cairn

    If installed without --no-quarantine, clear the quarantine attribute once before first launch:

      xattr -cr /Applications/cairn.app
  EOS

  zap trash: [
    "~/Library/Application Support/dev.cairn.desktop",
    "~/Library/Caches/dev.cairn.desktop",
  ]
end
