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
      url "https://github.com/travisennis/cake/releases/download/v0.4.0/cake_0.4.0_darwin_arm64.tar.gz"
      sha256 "8e1c4947ca11d4db8057559e1f3d37e15038a9084e23a3c0d66c4116da9d9492"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.4.0/cake_0.4.0_darwin_amd64.tar.gz"
      sha256 "63665be08ce0922601f78ac4e32e1351208911d82cbbb49b107aa53b3759eb0f"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.4.0/cake_0.4.0_linux_amd64.tar.gz"
      sha256 "1f2f2e4a112d98e85b50802ca51c8b2c78d0faf4426d53be4b39f4924fc32686"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.4.0", shell_output("#{bin}/cake --version")
  end
end
