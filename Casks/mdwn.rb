cask "mdwn" do
  version "0.1.2"
  sha256 "8daa193cd2b0cbe34bf12f4aa67548ad51bbb3f473e9631e4139d77f986ed408"

  url "https://github.com/hgwk/mdwn/releases/download/v#{version}/MDWN-#{version}-arm64.zip"
  name "MDWN"
  desc "Markdown editor for the files in your folders"
  homepage "https://github.com/hgwk/mdwn"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MDWN.app"
  binary "#{appdir}/MDWN.app/Contents/MacOS/MDWN", target: "mdwn"

  caveats <<~EOS
    MDWN is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then press Open Anyway in System Settings > Privacy & Security.
    Do this before using the mdwn command, which waits without an answer until then.
  EOS
end
