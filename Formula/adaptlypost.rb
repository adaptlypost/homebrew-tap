class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.34.0/adaptlypost_0.34.0_darwin_arm64.tar.gz"
      sha256 "4213ac40c1f613eb12fd9aca86dcc22c28a38502bde461e824e96f2d5279f39a"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.34.0/adaptlypost_0.34.0_darwin_x64.tar.gz"
      sha256 "a2ade892dc7be7136efac90fda7308ddcfd1f7a17d7e237da279dbe0e0524b13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.34.0/adaptlypost_0.34.0_linux_arm64.tar.gz"
      sha256 "92b6a5a795f32f4288c130efb23d12b98b90e2bb104040104df134662581babb"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.34.0/adaptlypost_0.34.0_linux_x64.tar.gz"
      sha256 "355860869e26d9e4acee09eea25e8a1d639502e2c751058e4b286ae5417c0884"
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
