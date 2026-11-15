class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.27.0/adaptlypost_0.27.0_darwin_arm64.tar.gz"
      sha256 "0a7d62ced66cde1150f9aaf35b814e1f8b69183d2736059e8f22b73e887a9bb3"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.27.0/adaptlypost_0.27.0_darwin_x64.tar.gz"
      sha256 "dace41807100873b60a687573dff70501c9e71155bae0070962ae4f45d0413a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.27.0/adaptlypost_0.27.0_linux_arm64.tar.gz"
      sha256 "c64bc7b4ed1521175b67d1cdb0800182a0a08cfc998a43d559e74f0f0a1fad1b"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.27.0/adaptlypost_0.27.0_linux_x64.tar.gz"
      sha256 "640e86087f3a3de02304ae3c0499760c66b9e399b68ce0df14e59d55c6ac5ebf"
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
