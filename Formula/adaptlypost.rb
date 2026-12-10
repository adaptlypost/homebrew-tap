class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.0/adaptlypost_0.39.0_darwin_arm64.tar.gz"
      sha256 "53246ce7dedc52bc68c7e155a9c2c119c13cad05af4c3e4deb7e686bab3b04bc"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.0/adaptlypost_0.39.0_darwin_x64.tar.gz"
      sha256 "86eb50de559fb1735deeef2f561a8332f05ee706d873be0e6bcffb281521a8a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.0/adaptlypost_0.39.0_linux_arm64.tar.gz"
      sha256 "5954058b7e93bf023637debedb5399f2e121306259610493d17cc676a226b7bf"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.0/adaptlypost_0.39.0_linux_x64.tar.gz"
      sha256 "517e9fc5e39ee1f53060512c82f1d720800ed4920cc38717ac979ff46f679a80"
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
