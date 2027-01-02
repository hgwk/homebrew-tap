cask "fmgr" do
  version "1.1.0"
  sha256 "ae2b32ec8a3f42a8b623ceb3cf91a36815e1fa6d95690ae8b7d79c4f30a44e65"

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
