cask "copilot-runway" do
  version "1.6.2"
  # CI replaces version and sha256 when it copies this file into the tap.
  sha256 "8bc7f841f77b977622f941284dca786fd264512f09bab0f8159b1476ddc98cc6"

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
