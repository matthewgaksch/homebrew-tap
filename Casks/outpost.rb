cask "outpost" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0-rc.2"
  sha256 arm:          "21ab45bf75158f0a7157f03596a026ee944a4170df8e98f554029b717ed1236e",
         intel:        "ab23a4a759cb21aa27e5f751d114049bcd585781d39e366fae3d847a90e6d8e3",
         arm64_linux:  "21ab45bf75158f0a7157f03596a026ee944a4170df8e98f554029b717ed1236e",
         x86_64_linux: "ab23a4a759cb21aa27e5f751d114049bcd585781d39e366fae3d847a90e6d8e3"

  url "https://outpost.gaksch.net/downloads/outpost-homebrew-#{version}-#{arch}.tar.gz"
  name "Gaksch Outpost"
  desc "Docker game server control panel"
  homepage "https://outpost.gaksch.net/"

  installer script: {
    executable: "outpost-ctl",
    args:       ["install-panel"],
    sudo:       false,
  }
  binary "outpost-ctl"

  uninstall script: {
    executable:   "outpost-ctl",
    args:         ["remove-panel"],
    must_succeed: true,
    sudo:         false,
  }

  caveats <<~EOS
    Keep Docker running. Use outpost-ctl status to check the dashboard ports.
    brew uninstall outpost keeps your worlds and leaves games running.
    For complete removal, run outpost-ctl uninstall first.
  EOS
end
