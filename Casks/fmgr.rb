cask "fmgr" do
  version "1.0.0"
  sha256 "c4a92df45c9335c34d7cc5d553fc092450fd856af954b957ebbff3e5cd94a2a1"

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

    It is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then press Open Anyway in System Settings > Privacy & Security.
    Do this before using the fmgr command, which waits without an answer until then.
  EOS
end
