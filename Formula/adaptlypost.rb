class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.28.0/adaptlypost_0.28.0_darwin_arm64.tar.gz"
      sha256 "d8f997ca47eb76790c530ce4ab1d77e6001580b4d4726449531755d87069ef35"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.28.0/adaptlypost_0.28.0_darwin_x64.tar.gz"
      sha256 "251b480a8bd31575cf284c6e15767b64251df16071b1dade1647fc02c580365c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.28.0/adaptlypost_0.28.0_linux_arm64.tar.gz"
      sha256 "0872e52daa3d8e221ba5369dd631ee27c4edf2d58d89f8c66a93547976bc732a"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.28.0/adaptlypost_0.28.0_linux_x64.tar.gz"
      sha256 "feadd961d7fc1ed9bcaa174907525324d4f3ff2444dccbbc7be26119d6bfd8be"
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
