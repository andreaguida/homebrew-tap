cask "reminders-helper" do
  version "1.3.5"
  sha256 "26e8b58a81199e542eb6a57f01afd113799692dd5ae8d9b93e7216cb8acfa559"

  url "https://github.com/andreaguida/remindershelper/releases/download/v#{version}/Reminders-Helper-#{version}.dmg"
  name "Reminders Helper"
  desc "Quick entry panel with autofill for Apple Reminders"
  homepage "https://github.com/andreaguida/remindershelper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Reminders Helper.app"

  # The app is open source and ad-hoc signed, not notarized by Apple:
  # remove the quarantine flag so it opens without the Gatekeeper warning.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Reminders Helper.app"],
        must_succeed: false
  end

  uninstall quit:       [
              "it.andreaguida.remindershelper",
              "it.andreaguida.remindershelper.agent",
            ],
            login_item: "Reminders Helper Agent"

  zap trash: [
    "~/Library/Preferences/it.andreaguida.remindershelper.agent.plist",
    "~/Library/Preferences/it.andreaguida.remindershelper.plist",
  ]

  caveats <<~EOS
    Open Reminders Helper once from Applications to turn on its global shortcuts:
      ⌃⌥R    new reminder
      ⌃⌥⇧R   new reminder with Autofill
  EOS
end
