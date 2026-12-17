cask "inkdiag-studio" do
  version "3.4.0"
  sha256 "0eb633237446c78ac2fed327590533f048311ba51f5b4ba95a93a3072e4ca58f"

  url "https://inkdiag.com/download/macos?lang=en"
  name "InkDiag Studio"
  desc "Free Epson USB waste-ink pad counter reader, @BDC ST2 fault decoder & surgical calibration studio"
  homepage "https://inkdiag.com/en/macos-epson-ink-pad-reset"

  depends_on macos: ">= :monterey"

  app "InkDiag Studio.app"

  zap trash: [
    "~/Library/Application Support/InkDiagStudio",
    "~/Library/Preferences/team.seishin.inkdiag.plist",
  ]
end
