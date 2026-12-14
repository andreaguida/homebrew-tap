cask "reminders-helper" do
  version "1.2"
  sha256 "a130bd6864c0dda554a7a7afda19d523590e005e6107fb005ca9d811f5f0146d"

  url "https://github.com/andreaguida/remindershelper/releases/download/v#{version}/Reminders-Helper-#{version}.dmg"
  name "Reminders Helper"
  desc "Quick Entry panel with Autofill for the macOS Reminders app"
  homepage "https://github.com/andreaguida/remindershelper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Reminders Helper.app"

  # The app is open source and ad-hoc signed, not notarized by Apple:
  # remove the quarantine flag so it opens without the Gatekeeper warning.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Reminders Helper.app"],
                   sudo: false
    # Start the background agent (global shortcuts and menu bar icon)
    system_command "/usr/bin/open",
                   args: ["#{appdir}/Reminders Helper.app", "--args", "--start-agent"]
  end

  uninstall quit:       [
              "it.andreaguida.remindershelper",
              "it.andreaguida.remindershelper.agent",
            ],
            login_item: "Reminders Helper Agent"

  zap trash: [
    "~/Library/Preferences/it.andreaguida.remindershelper.plist",
    "~/Library/Preferences/it.andreaguida.remindershelper.agent.plist",
  ]
end
