class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.0/adaptlypost_0.31.0_darwin_arm64.tar.gz"
      sha256 "dec496729d7e0cd98214c438d7c81e1eb6fbe7ecaca5bc0742f65f1e25e15875"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.0/adaptlypost_0.31.0_darwin_x64.tar.gz"
      sha256 "10ce7c2afb422980190adf2b3b0dc554de03c6a846f8e7c8b6af9cee93c292ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.0/adaptlypost_0.31.0_linux_arm64.tar.gz"
      sha256 "0bf2f5297af4e26d9b0653bcd6a91695f9df5e85221ce21bc570bf3932cb6c9f"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.31.0/adaptlypost_0.31.0_linux_x64.tar.gz"
      sha256 "8672d7c127f34b0a0a11040ecba0f05b22066517fe00d59b93870bc255046948"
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
