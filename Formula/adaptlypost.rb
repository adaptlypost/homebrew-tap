class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.1/adaptlypost_0.40.1_darwin_arm64.tar.gz"
      sha256 "b5aac2d402480333f76c456b9b878ebfccb5d4a6be11350cbe53bca14e0cfd0c"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.1/adaptlypost_0.40.1_darwin_x64.tar.gz"
      sha256 "c0bb756b13dc3ef0746a834a4dcb5e28acdb0105e4c486e0200e5ac8ddc7931d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.1/adaptlypost_0.40.1_linux_arm64.tar.gz"
      sha256 "c4fa94ff13d432a510160822ebe214c29e076887c45adc6b71e7adbe0c5f2264"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.40.1/adaptlypost_0.40.1_linux_x64.tar.gz"
      sha256 "5291e466f7bc9e9c6de7ba4ef337a20735f70f5acc053de41859ff1aa3c55881"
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
