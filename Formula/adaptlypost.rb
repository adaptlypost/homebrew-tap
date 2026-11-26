class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.32.0/adaptlypost_0.32.0_darwin_arm64.tar.gz"
      sha256 "9325477dcd36b6263dc28136a005cfb047e487be1a5dc935073d857166871d3f"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.32.0/adaptlypost_0.32.0_darwin_x64.tar.gz"
      sha256 "68ccc9e85c16dd098556a7bcda7fd15a54d096471cb4e0f2613e75de68e73a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.32.0/adaptlypost_0.32.0_linux_arm64.tar.gz"
      sha256 "5041ec2c5c400958c0b9bbb17e5cd5aa1b6b7668a8cd22d0bf845ce41e08b9f5"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.32.0/adaptlypost_0.32.0_linux_x64.tar.gz"
      sha256 "b0995592fefa2ca7012fd4e6b2a9ba6073a02f577045ea5b872e73c34b07a3b5"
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
