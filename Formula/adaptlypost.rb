class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.33.0/adaptlypost_0.33.0_darwin_arm64.tar.gz"
      sha256 "a2e76688bfe1ebc62b6cb633c80e350819dee2c38bbef172c549f30d735d816c"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.33.0/adaptlypost_0.33.0_darwin_x64.tar.gz"
      sha256 "2a79a607a4d81be0dad6cc10cbe856d1ad60409b074459e5da9e24e56e35fc3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.33.0/adaptlypost_0.33.0_linux_arm64.tar.gz"
      sha256 "4c744a7aec1c0959cd6111ddc85208a2badc296a2ae43d86cb770f5efb891c97"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.33.0/adaptlypost_0.33.0_linux_x64.tar.gz"
      sha256 "67b9ffed78040d7c6e5d4c7b282944905535f59957222050793062b67d2d4d68"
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
