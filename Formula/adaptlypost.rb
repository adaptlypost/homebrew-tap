class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.1/adaptlypost_0.31.1_darwin_arm64.tar.gz"
      sha256 "07b7cf8c1250f822acc2357ef459d850a47ad16a3e2af069f7d4b2aabf1ed6b6"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.1/adaptlypost_0.31.1_darwin_x64.tar.gz"
      sha256 "ce7081068f5ac26f37b05fd6a9f5d792a1100aa6d860a7cb1f42f4c7bfadebec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.1/adaptlypost_0.31.1_linux_arm64.tar.gz"
      sha256 "04658ac14c1e584ae079a54f028c3c0b3a6045b2d101e505ed2fdbb4dabcec92"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.1/adaptlypost_0.31.1_linux_x64.tar.gz"
      sha256 "343aae69d78203a06e3fceaf2dae11207bb5917b0c8351d226f1014d8c681349"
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
