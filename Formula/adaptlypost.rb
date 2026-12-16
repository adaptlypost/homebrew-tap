class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.43.0/adaptlypost_0.43.0_darwin_arm64.tar.gz"
      sha256 "5f5566b4acc3767935c48372fcaee3aedc9df63f2db698d16bdf759dd8bd5860"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.43.0/adaptlypost_0.43.0_darwin_x64.tar.gz"
      sha256 "5f563755417b1f6558730e4e03e52aa5de944b5cc3e464cb74267697654b5cf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.43.0/adaptlypost_0.43.0_linux_arm64.tar.gz"
      sha256 "0f3d4647c37dcf1ef6d3d18500a1b69fbb6db0fdd4cd1a23c18c82db2eb16ea1"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.43.0/adaptlypost_0.43.0_linux_x64.tar.gz"
      sha256 "937efa23ed18b4fee0dff8b39afafd83dedad427ba05eff2422a482bfe7e38c4"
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
