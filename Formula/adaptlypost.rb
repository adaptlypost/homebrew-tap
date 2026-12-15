class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.42.0/adaptlypost_0.42.0_darwin_arm64.tar.gz"
      sha256 "c16ce0948ddbde89795a884ecf1ce28b9dd0f5257ac7d291fd74b478c82d496c"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.42.0/adaptlypost_0.42.0_darwin_x64.tar.gz"
      sha256 "f3592c108a55f6d80827a6640db24f29c37106bbb132106d4614ce9a0c5e8a3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.42.0/adaptlypost_0.42.0_linux_arm64.tar.gz"
      sha256 "fe39b908e730fb9954bfb5475208e1f35791d0e59c0e429d0cc02a52076a07a6"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.42.0/adaptlypost_0.42.0_linux_x64.tar.gz"
      sha256 "a76c40b64f0c769e03a521f7151e7976a09f49fe23a09f7c33262de6d2ece55f"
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
