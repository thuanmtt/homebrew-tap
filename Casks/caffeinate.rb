cask "caffeinate" do
  version "0.1.2"
  sha256 "7f67ef23630a1bad495862cc7ecfba3f79ad54505afa794fe3d9ad285883b1dd"

  url "https://github.com/thuanmtt/caffeinate/releases/download/v#{version}/Caffeinate-#{version}.zip"
  name "Caffeinate"
  desc "Menu bar switch for caffeinate that shows every running caffeinate process"
  homepage "https://github.com/thuanmtt/caffeinate"

  depends_on macos: :ventura

  app "Caffeinate.app"

  # The app is signed ad hoc, not notarised: drop the download quarantine so
  # Gatekeeper does not refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Caffeinate.app"]
  end

  uninstall quit: "com.thuanmtt.caffeinate"

  zap trash: "~/Library/Preferences/com.thuanmtt.caffeinate.plist"
end
