class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.47.0/adaptlypost_0.47.0_darwin_arm64.tar.gz"
      sha256 "057de4f504253f22bbc15051247c3aab3f1e8d0d046b3a05a42ae0bbe492d83e"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.47.0/adaptlypost_0.47.0_darwin_x64.tar.gz"
      sha256 "8c446b620e8ac748d9bd3d4dbd0e24cb1a439aa02d1c89d9befa6eec1a05602a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.47.0/adaptlypost_0.47.0_linux_arm64.tar.gz"
      sha256 "af2f488d15a36d7bda11f4168a7be3b8b91c967ce08227d976758e203d1fb0a7"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.47.0/adaptlypost_0.47.0_linux_x64.tar.gz"
      sha256 "8ef40f137f4de1e6627c87cbb519452cc2584f11df195b7b2c374a02fb79cd37"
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
