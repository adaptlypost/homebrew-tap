class Adaptlypost < Formula
  desc "Schedule, publish and measure social posts from your terminal"
  homepage "https://adaptlypost.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.1/adaptlypost_0.29.1_darwin_arm64.tar.gz"
      sha256 "37d17fbdab592814a4268a31275601f7d1e130b19516894fee46ee73e48273d1"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.1/adaptlypost_0.29.1_darwin_x64.tar.gz"
      sha256 "81aac54fe5b372fbc115f3cfb58ba7debd2e77d1ca82019e6d74d05ae232609f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.1/adaptlypost_0.29.1_linux_arm64.tar.gz"
      sha256 "8024eb6d74160423562b6569d73756c1f1afb0e3330ca6f2785feb866de6b749"
    end
    on_intel do
      url "https://github.com/adaptlypost/adaptlypost-cli/releases/download/v0.29.1/adaptlypost_0.29.1_linux_x64.tar.gz"
      sha256 "2cb9138bb371f10662dc928fe01407b0b5793319bda96fa3e4e8d83e4d75877b"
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
