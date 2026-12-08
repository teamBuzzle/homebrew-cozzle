cask "cozzle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.2"
  sha256 arm:   "66994bdf3c656bb9e7b56357fd527dd7b3af3f26d03d52310984d3e6ad11b472",
         intel: "ae48af2674c0bb992e6686369f189c761e83a0bada3d4803ec08f2794bf1eb93"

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
