cask "cozzle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.41.0"
  sha256 arm:   "c6295bc7b0a75e75a06b0f57f85c5e56a5ea703772807d54e380b5d0b9e4a30d",
         intel: "cbc420720e36b8ca58851bf63489db99c09506ad2688bda9b3fb7973f5519c1e"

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
