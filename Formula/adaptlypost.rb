class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.41.0/adaptlypost_0.41.0_darwin_arm64.tar.gz"
      sha256 "784c499f8bcad0d9bd338044ea73488fcbb11680ecc1e645c4d94d30abc574ba"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.41.0/adaptlypost_0.41.0_darwin_x64.tar.gz"
      sha256 "bda7101f5417f00194b027c614884794c4c3189bbe51e3a2ebeda649da2094f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.41.0/adaptlypost_0.41.0_linux_arm64.tar.gz"
      sha256 "22b95f887e8866d8d94fd076f439304a7f31bf8e5e1a34a9edef29890ed248cb"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.41.0/adaptlypost_0.41.0_linux_x64.tar.gz"
      sha256 "c79ed627d6d35a5679d9386a33bfec410997dd8ab3db9efdcaf4badd6ebef260"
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
