cask "inkdiag-studio" do
  version "3.4.5"
  sha256 "f1efd68ed42b6a88fd1a690dedd4ffd9f1d76a4109c8ae0e59167b97ee876992"

  url "https://inkdiag.com/download/macos?lang=en"
  name "InkDiag Studio"
  desc "Free Epson USB waste-ink pad counter check & safe E-11 reset utility"
  homepage "https://inkdiag.com/en/macos-epson-ink-pad-reset"

  depends_on macos: ">= :monterey"

  app "InkDiag Studio.app"

  zap trash: [
    "~/Library/Application Support/InkDiagStudio",
    "~/Library/Preferences/team.seishin.inkdiag.plist",
  ]
end
