class Outpost < Formula
  desc "Installer for the Gaksch Outpost Docker game server panel"
  homepage "https://outpost.gaksch.net/"
  url "https://raw.githubusercontent.com/matthewgaksch/homebrew-tap/b1dda1567763368554c6fe9ebc00bc377a8128dc/bin/outpost-setup"
  version "1.0.0-preview.3cbd51a"
  sha256 "50a9e6c41245b2957927790fa0c9fd01881e32c44358828d43d6ac527d354c8e"
  license "Apache-2.0"

  livecheck do
    skip "Installer checksums are reviewed with the website release"
  end

  def install
    bin.install "outpost-setup"
  end

  def caveats
    <<~EOS
      Start Docker with Linux containers and Compose v2, then run:
        outpost-setup

      Open http://127.0.0.1:8080 and create your administrator account.
      Homebrew manages the installer only. Use outpost-ctl to manage the panel.
    EOS
  end

  test do
    assert_match "Gaksch Outpost Installer", shell_output("#{bin}/outpost-setup --help")
  end
end
