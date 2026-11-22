class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.30.0/adaptlypost_0.30.0_darwin_arm64.tar.gz"
      sha256 "897d6914799a0f92e5204e3e1ffc36160893ecbe599160c6bb95e06165bd73d6"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.30.0/adaptlypost_0.30.0_darwin_x64.tar.gz"
      sha256 "06651bac677595f14b91e57359372eb2f969d0df66f15b738c5815c628f256b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.30.0/adaptlypost_0.30.0_linux_arm64.tar.gz"
      sha256 "741758e717be3c100029d57228b703dc9d756737fc0025d48cfa8c46b9e41bfb"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.30.0/adaptlypost_0.30.0_linux_x64.tar.gz"
      sha256 "ac51b975d17a6dedc64518ee13337c4ec71637a4f4dc23b9cfa56047a097e230"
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
