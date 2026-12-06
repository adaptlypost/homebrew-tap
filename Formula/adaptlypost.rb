class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.38.0/adaptlypost_0.38.0_darwin_arm64.tar.gz"
      sha256 "ce691f3f2fe2f26e0434322262420af3aaa7a3b81ca0576ecc7fd9db2ad688e9"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.38.0/adaptlypost_0.38.0_darwin_x64.tar.gz"
      sha256 "3629b6d92a21bfe5abf5ec1ceff09d8b5276c8b86e90fe102564061db453347d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.38.0/adaptlypost_0.38.0_linux_arm64.tar.gz"
      sha256 "d55332b2f3b7d21a24d9ec1e3644089665098e1b7c85255201887ae8c6d876c3"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.38.0/adaptlypost_0.38.0_linux_x64.tar.gz"
      sha256 "f5cc83e2683a7e55f3e2dc686ae73c606e48608d1cfd598c2b6c4af8e2db77d8"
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
