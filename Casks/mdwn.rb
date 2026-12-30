cask "mdwn" do
  version "0.1.3"
  sha256 "637829554e781b29324778a94dc37e753a3827603baece732179b8b687a11a69"

  url "https://github.com/hgwk/mdwn/releases/download/v#{version}/MDWN-#{version}-arm64.zip"
  name "MDWN"
  desc "Markdown editor for the files in your folders"
  homepage "https://github.com/hgwk/mdwn"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MDWN.app"
  binary "#{appdir}/MDWN.app/Contents/MacOS/MDWN", target: "mdwn"
end
