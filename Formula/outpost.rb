class Outpost < Formula
  desc "Installer for the Gaksch Outpost Docker game server panel"
  homepage "https://outpost.gaksch.net/"
  url "https://outpost.gaksch.net/install.sh"
  version "1.0.0-preview.3cbd51a"
  sha256 "4c47bc28736f50b5c98ee1b339c3030fed92f406814454f76b6e77a752410b9f"
  license "Apache-2.0"

  livecheck do
    skip "Installer checksums are reviewed with the website release"
  end

  def install
    bin.install "install.sh" => "outpost-setup"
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
