class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.37.0/adaptlypost_0.37.0_darwin_arm64.tar.gz"
      sha256 "a7a12dfab3104528930833253d78191c338535c16e55c2fffc42cac10a5a3f08"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.37.0/adaptlypost_0.37.0_darwin_x64.tar.gz"
      sha256 "cb6208fd47c9e9d25439ddd5eea30f956d55ca89647094c7e24e629377d6b0ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.37.0/adaptlypost_0.37.0_linux_arm64.tar.gz"
      sha256 "df93f5982412155531bc560ad7f12d2a9ff1ee4dddbad9e3e41f1a8b1b204ee8"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.37.0/adaptlypost_0.37.0_linux_x64.tar.gz"
      sha256 "514fdf336add38cf15c6fefa0386cf08deed546d0d8eb0c20fc37899c376e755"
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
