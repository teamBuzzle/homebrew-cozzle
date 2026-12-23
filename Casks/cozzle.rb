cask "cozzle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.37.1"
  sha256 arm:   "f0de66c08ec9a20c3efc75619d20217e9192e2ffc5c1a751bc52cc9b25e18b48",
         intel: "0155b1d1e90fd0e11daa5bbff2c2bbc776e83ce5b71e61e8e91576ebfedb5445"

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
