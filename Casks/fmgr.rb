cask "fmgr" do
  version "1.0.2"
  sha256 "1aed21ea9faf8ca41074dbf8a275ef779ca38b83ac45d7affe7172b67013f8f8"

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
