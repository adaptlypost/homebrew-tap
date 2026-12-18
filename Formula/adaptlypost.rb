class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.48.0/adaptlypost_0.48.0_darwin_arm64.tar.gz"
      sha256 "97001a9099e6adf50393acc82797640fc05d801b5cbe12f8b2e7822310de67d1"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.48.0/adaptlypost_0.48.0_darwin_x64.tar.gz"
      sha256 "f541400808920699393ab1bfb26d6306d0d6e9f7772452d6a2ed91b92beb261e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.48.0/adaptlypost_0.48.0_linux_arm64.tar.gz"
      sha256 "aaa41ab19a5f407335096d70c9eca7ecbec7782cba0cadc9491934a5c4d4cf21"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.48.0/adaptlypost_0.48.0_linux_x64.tar.gz"
      sha256 "d26b3e2b7504f39ad610d2e56f44e185c7e13b85b286334dc3b6a5791f70ca4c"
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
