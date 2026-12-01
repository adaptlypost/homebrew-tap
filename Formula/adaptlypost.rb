class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.35.0/adaptlypost_0.35.0_darwin_arm64.tar.gz"
      sha256 "99351744b1b7b3f474a33046d402ecfd4617bcfae7f68802bb82fc85987ef90e"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.35.0/adaptlypost_0.35.0_darwin_x64.tar.gz"
      sha256 "4ef17e7936f2aaf81e6b1c07ab43421c34e369f5de356be4c4caa57696338d1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.35.0/adaptlypost_0.35.0_linux_arm64.tar.gz"
      sha256 "4f976c8d8e9fac9881f7f457662810dc0f81f8254b347eca01600ec4565d5c80"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.35.0/adaptlypost_0.35.0_linux_x64.tar.gz"
      sha256 "812f21b91f490cb4e281e0b1cb74cf75f57c6eee6cac70f8fdfad76d8ef20dd1"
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
