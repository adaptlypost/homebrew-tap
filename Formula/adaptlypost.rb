class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.44.0/adaptlypost_0.44.0_darwin_arm64.tar.gz"
      sha256 "61f98c94037ba42467cfa3a47c620bd0e44676d0a736f055901b2bfa47b01942"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.44.0/adaptlypost_0.44.0_darwin_x64.tar.gz"
      sha256 "799ca48cfa668c8a1ef8a5d85200d9da0de5538e731c8c58bc03553ae3a87940"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.44.0/adaptlypost_0.44.0_linux_arm64.tar.gz"
      sha256 "8a5285869415532d8a2b0850356cc30eafa3d91ed1933339a3e2ce0256cda741"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.44.0/adaptlypost_0.44.0_linux_x64.tar.gz"
      sha256 "56ce16c3712f60b7af39650b51febd0be3db39cb372897cc65295b806c62d81f"
    end
  end

  def install
    bin.install "adaptlypost"
    bin.install_symlink bin/"adaptlypost" => "apost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adaptlypost --version")
    assert_match "adaptlypost", shell_output("#{bin}/apost --help")
  end
end
