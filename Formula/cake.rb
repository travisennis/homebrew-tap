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
      url "https://github.com/travisennis/cake/releases/download/v0.1.3/cake_0.1.3_darwin_arm64.tar.gz"
      sha256 "8f3b14c47e825e1f2de794617d98af57a9a1d465fdbda3a2bbb17f5514ba0480"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.3/cake_0.1.3_darwin_amd64.tar.gz"
      sha256 "e1aeba2d8f7e1ca0ae678e0943caf90244db10ebf5130c9ee760a2c298257ccf"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.3/cake_0.1.3_linux_amd64.tar.gz"
      sha256 "0c3a75965da5b3c4d43cc8fd0a1ba64f58ad673686c31530f7166f49f5cda495"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.1.3", shell_output("#{bin}/cake --version")
  end
end
