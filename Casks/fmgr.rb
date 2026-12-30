cask "fmgr" do
  version "1.0.1"
  sha256 "272d3c80f55a9272682f903a258194e3b88f51c3a8f14c4d74ea4106a54141b4"

  url "https://github.com/hgwk/fmgr/releases/download/v#{version}/fmgr-#{version}-arm64.zip"
  name "fmgr"
  desc "File manager with dual panes and a command for AI agents"
  homepage "https://github.com/hgwk/fmgr"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "fmgr.app"
  binary "#{appdir}/fmgr.app/Contents/MacOS/fmgr"

  caveats <<~EOS
    fmgr needs macOS 14.2 or later.
  EOS
end
