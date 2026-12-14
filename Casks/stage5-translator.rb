cask "stage5-translator" do
  arch arm: "arm64", intel: "x64"

  version "1.36.2"
  sha256 arm:   "1db278fa3d310f233619e4bb0950323f9705fc079186cf0b9b40be3afd0bb031",
         intel: "445f2f133f5422fb625aff2bf638131794fe4ac02dbe938d00ae5879c111036f"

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
