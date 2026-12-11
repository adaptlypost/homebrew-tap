class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.0/adaptlypost_0.40.0_darwin_arm64.tar.gz"
      sha256 "1a49219bd41e39b61eadfa987611896c9a748780807827d940396b7962e666ed"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.0/adaptlypost_0.40.0_darwin_x64.tar.gz"
      sha256 "4b9085b794f438b3a582d4d071710a22b6859356ef96e74c22f032d138026765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.0/adaptlypost_0.40.0_linux_arm64.tar.gz"
      sha256 "3430a4d23352bec842b1008ac2a1ee1c7c6aa47a1de05500985d4ed7f77b8873"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.0/adaptlypost_0.40.0_linux_x64.tar.gz"
      sha256 "af0821096155f5be4be90c7119c6f522534110b62a7180966e244d377bd02ed2"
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
