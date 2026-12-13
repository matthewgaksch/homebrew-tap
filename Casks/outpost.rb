cask "outpost" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0-rc.2"
  sha256 arm:          "1059d76f7229464bf59ff6c09a8aeac17301862f0da1f0edd4fd764c3d6b92d8",
         intel:        "6e9f8bebcdde45b0c7efe27c56e4002c8a6fc359c4260806c3d746ae3492eeff",
         arm64_linux:  "1059d76f7229464bf59ff6c09a8aeac17301862f0da1f0edd4fd764c3d6b92d8",
         x86_64_linux: "6e9f8bebcdde45b0c7efe27c56e4002c8a6fc359c4260806c3d746ae3492eeff"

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
