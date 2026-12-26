cask "cozzle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.38.1"
  sha256 arm:   "2e3ca6b192fafcd031b332dff42d555f3f942463c80d5157475fda6422efda0d",
         intel: "a2e2ccb0410018e17e7521ea6413f8a3ee90ac21c1df93bd3ef97e4c11872a89"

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
