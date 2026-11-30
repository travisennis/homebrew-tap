class CakeProxy < Formula
  desc "Recording proxy and inspector for model API traffic"
  homepage "https://github.com/travisennis/cake-proxy"

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.1.0/cake-proxy_0.1.0_darwin_arm64.tar.gz"
      sha256 "19dd7326507d8d79268f6d291d2b65480c4cdb78876c9ff4566fcf62889e8952"
    end

    on_intel do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.1.0/cake-proxy_0.1.0_darwin_amd64.tar.gz"
      sha256 "b01fa190405dc0785bafc412853d64f0eaac0b71997b9c2394368716536de449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.1.0/cake-proxy_0.1.0_linux_arm64.tar.gz"
      sha256 "ec2577348ae7a3807c810c96f6ce81def266fc24e42b5fcbad870a9a4dbb9750"
    end

    on_intel do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.1.0/cake-proxy_0.1.0_linux_amd64.tar.gz"
      sha256 "2fc43ac96df67a364ce154baaa8a8ab4adbfc8f613f2cefda6c73f7eca26f37e"
    end
  end

  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "cake-proxy"
  end

  test do
    assert_match "cake-proxy 0.1.0", shell_output("#{bin}/cake-proxy -version")
  end
end
