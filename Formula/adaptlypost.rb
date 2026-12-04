class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.36.0/adaptlypost_0.36.0_darwin_arm64.tar.gz"
      sha256 "34feb90836f2ef730a20c514afdbb31571cfea89d76d318da144f784f83a400e"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.36.0/adaptlypost_0.36.0_darwin_x64.tar.gz"
      sha256 "f596db61db66d6aa26ecdc7bf0a70a55829b15e857bcf12e699baf8f27bff917"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.36.0/adaptlypost_0.36.0_linux_arm64.tar.gz"
      sha256 "2e4d963dc0d5d3f84b42139e01d83c888b61e88dc9fcb28fd10c15a18946ca20"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.36.0/adaptlypost_0.36.0_linux_x64.tar.gz"
      sha256 "3c4d0e97d23bd8ca520b11202b832f2191e8d5a5e6a6d3f9c77a9a3d1a5b04f8"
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
