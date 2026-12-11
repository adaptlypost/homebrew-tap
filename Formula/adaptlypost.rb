class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.1/adaptlypost_0.39.1_darwin_arm64.tar.gz"
      sha256 "b915a4554816caf889880970f2d4a92ae0d1fec5ddeb57537ea52f638586751d"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.1/adaptlypost_0.39.1_darwin_x64.tar.gz"
      sha256 "74c163b2a08e52dd3cd2396e910d153231f808c48f0ce8e9239b1107247bb9e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.1/adaptlypost_0.39.1_linux_arm64.tar.gz"
      sha256 "df919e61751a54de1e1288ff105b72d05c982965db9610a4707e60b20c4b855d"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.39.1/adaptlypost_0.39.1_linux_x64.tar.gz"
      sha256 "bce905eb2461a1f320292291e02caf4865d54e29598e523740c15b155619dbb0"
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
