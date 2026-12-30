cask "fmgr" do
  version "1.0.3"
  sha256 "318980cde2fbeaacc5ad3767d696e302ba3901d2efe9091e99e767ba7050daf4"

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
