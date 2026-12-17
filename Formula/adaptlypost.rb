class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.46.0/adaptlypost_0.46.0_darwin_arm64.tar.gz"
      sha256 "4ef59f4a896dd9e0fdac6bc689266e553c18f5d151a327c2bbdd0b5da29a5dc4"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.46.0/adaptlypost_0.46.0_darwin_x64.tar.gz"
      sha256 "5f10495fe3343fc94c8273554aef4a6635ed7a7c5802f473c397cc2a70d4955d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.46.0/adaptlypost_0.46.0_linux_arm64.tar.gz"
      sha256 "f7db3c01826f30d74d9c3b52afbe0207a7deff5ad683a4911048b3944178be8c"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.46.0/adaptlypost_0.46.0_linux_x64.tar.gz"
      sha256 "3948b14a41d3269b3ef407cd09de17a1a60bfb352c9a5dbf8ea8a38aba5429ab"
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
