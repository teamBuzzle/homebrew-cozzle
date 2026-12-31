cask "cozzle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.42.0"
  sha256 arm:   "93960f2aff30e22a5cd2223898f69f4d27437bac7a9eb03d90023c1acd86ff8c",
         intel: "4e95be6c055c4d6fd79dbdfedb5e6804ff8d01c8281e210aacd5c3e9509f1a2e"

  url "https://github.com/teamBuzzle/cozzle/releases/download/v#{version}/cozzle-v#{version}-macos-#{arch}.zip"
  name "cozzle"
  desc "Agentic development environment for Claude Code and Codex"
  homepage "https://github.com/teamBuzzle/cozzle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "cozzle.app"

  # The app is ad-hoc signed (no paid Developer ID), so drop the download quarantine flag
  # the same way the install script does; otherwise macOS refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/cozzle.app"],
        writable_paths: ["cozzle.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/.cache/cozzle",
    "~/.config/cozzle",
    "~/.local/state/cozzle",
  ]
end
