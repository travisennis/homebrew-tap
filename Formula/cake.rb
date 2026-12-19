class Cake < Formula
  desc "Sandboxed AI coding assistant CLI"
  homepage "https://github.com/travisennis/cake"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake/releases/download/v0.3.0/cake_0.3.0_darwin_arm64.tar.gz"
      sha256 "7517689becec0124a511b617a4d824e04f38ff31109883da321d42c0ed804901"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.3.0/cake_0.3.0_darwin_amd64.tar.gz"
      sha256 "cef5e5232321a22a3ff392bdc1308933f7650dd18b74d35f01339091a892346a"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.3.0/cake_0.3.0_linux_amd64.tar.gz"
      sha256 "e079c1eb5b3032a1d6e3a766a843a934143bfb270dfd83cb1d3955ca27c04790"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.3.0", shell_output("#{bin}/cake --version")
  end
end
