cask "cairn" do
  version "0.2.0"
  sha256 "193020810a84f5f7bbe9942b2c73c030852de380d61111f40660ef0154be10cf"

  url "https://github.com/y-mitsuyoshi/cairn/releases/download/v#{version}/cairn-macos-arm64.dmg"
  name "cairn"
  desc "Fast, secure Apache-2.0 multi-paradigm database client for SQL & NoSQL engines"
  homepage "https://cairn-web.uma-core-edge.workers.dev"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "cairn.app"

  preflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:         ["-dr", "com.apple.quarantine", "{{staged_path}}/cairn.app"],
          must_succeed: false,
          print_stderr: false
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:           ["-dr", "com.apple.quarantine", "{{appdir}}/cairn.app"],
          writable_paths: ["cairn.app"],
          writable_base:  :appdir,
          must_succeed:   false,
          print_stderr:   false
    end
  end

  zap trash: [
    "~/Library/Application Support/dev.cairn.desktop",
    "~/Library/Caches/dev.cairn.desktop",
  ]

  caveats <<~EOS
    cairn is currently distributed as a deep ad-hoc signed Apache-2.0 open-source build.
    This cask automatically strips com.apple.quarantine during installation
    so cairn opens right away on Apple Silicon.

    If macOS ever prompts on launch, run once:

      xattr -dr com.apple.quarantine /Applications/cairn.app

    Or open System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
