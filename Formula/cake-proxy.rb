class CakeProxy < Formula
  desc "Recording proxy and inspector for model API traffic"
  homepage "https://github.com/travisennis/cake-proxy"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.2.0/cake-proxy_0.2.0_darwin_arm64.tar.gz"
      sha256 "be294753af736079941e28af63502beaf064934d3921d06120862ff4b7c2d46a"
    end

    on_intel do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.2.0/cake-proxy_0.2.0_darwin_amd64.tar.gz"
      sha256 "f6a89b3cce03191505860c918311cdae221968dd6b907575e80d7c4c856baacc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.2.0/cake-proxy_0.2.0_linux_arm64.tar.gz"
      sha256 "9dbd3d4a9be6d5c41fe451b3e599881c2e82c5409342e6b853b0b11872260690"
    end

    on_intel do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.2.0/cake-proxy_0.2.0_linux_amd64.tar.gz"
      sha256 "545b76472fba8d27bccb0393c78357964ba648c6db52accaee13d8fd0939c60c"
    end
  end

  def install
    bin.install "cake-proxy"
  end

  test do
    assert_match "cake-proxy 0.2.0", shell_output("#{bin}/cake-proxy -version")
  end
end
