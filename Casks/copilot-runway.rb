cask "copilot-runway" do
  version "1.6.1"
  # CI replaces version and sha256 when it copies this file into the tap.
  sha256 "f8a57f7e110aebf27235e56ef32d9121a9e5ebecb61eb532267b606ecffb845c"

  url "https://github.com/wilsonfaustino/copilot-runway/releases/download/v#{version}/CopilotRunway-#{version}.zip"
  name "Copilot Runway"
  desc "Menu bar app that shows GitHub Copilot credit runway"
  homepage "https://github.com/wilsonfaustino/copilot-runway"

  depends_on macos: :tahoe

  app "CopilotRunway.app"

  zap trash: [
    "~/.config/copilot-runway",
    "~/Library/Preferences/dev.wilsonfaustino.CopilotRunway.plist",
  ]
end
