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
      url "https://github.com/travisennis/cake/releases/download/v0.1.1/cake_0.1.1_darwin_arm64.tar.gz"
      sha256 "9bc4530a19564ea72c1dc5b86d876ddcb7e8d51fe430555fa446864d7bbd942b"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.1/cake_0.1.1_darwin_amd64.tar.gz"
      sha256 "1b9bb93a95a6d7dea843d0bb580047bab29d947c1f1037e56aef2575145ffc24"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.1/cake_0.1.1_linux_amd64.tar.gz"
      sha256 "b2961aa8101eb93237d9e3f2826ba5d144868df4caa5f034704945c7adba3f49"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.1.1", shell_output("#{bin}/cake --version")
  end
end
