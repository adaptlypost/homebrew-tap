class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.0/adaptlypost_0.29.0_darwin_arm64.tar.gz"
      sha256 "2d864cf6ba22b172d7b4742090b04f6c7a8f4a4ab8b1b9dc946ff1c0d54ca3da"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.0/adaptlypost_0.29.0_darwin_x64.tar.gz"
      sha256 "ebaec1e1ca5139071127ab36da1e51dabad6015b01547405cf0d05f9b37ec980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.0/adaptlypost_0.29.0_linux_arm64.tar.gz"
      sha256 "47bb554951ae2b0f8d404311b9c892105ce07afd4925862733f5c8cc441b5011"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.0/adaptlypost_0.29.0_linux_x64.tar.gz"
      sha256 "6f6a126a256eae5f4c1e09e86d85b92e86448c7abab8c976e204c2aa7f399217"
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
