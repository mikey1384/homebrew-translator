cask "stage5-translator" do
  arch arm: "arm64", intel: "x64"

  version "1.36.1"
  sha256 arm:   "d17a52169127c5ca9af4ca7a876e3922911a8c0288264cbc02d953bd0b21cb57",
         intel: "0e444ce3631f2fed4a6ac59469983f1d19ea52f0756ea508f24ef1a23fabcff3"

  url "https://github.com/mikey1384/translator/releases/download/v#{version}/Translator-#{version}-darwin-#{arch}.zip",
      verified: "github.com/mikey1384/translator/"
  name "Translator"
  desc "Video discovery, subtitle translation, editing, dubbing, and export workstation"
  homepage "https://translator.tools/"

  livecheck do
    url :url
    regex(/^v(\d+\.\d+\.\d+)(?:-mac)?$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Translator.app"
end
