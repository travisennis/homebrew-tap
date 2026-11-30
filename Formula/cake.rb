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
      url "https://github.com/travisennis/cake/releases/download/v0.1.0/cake_0.1.0_darwin_arm64.tar.gz"
      sha256 "9ad4503f8fccc70fb6ec30da0b11402bc92cab6c6d89a4207bf969f1dad2fd78"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.0/cake_0.1.0_darwin_amd64.tar.gz"
      sha256 "97715aa50c64b7955d98f505ec3a0e0c27e82f79567b02753d1d57e2500f9bd3"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.0/cake_0.1.0_linux_amd64.tar.gz"
      sha256 "0d886f11eef4d6c90c83491cfc082e18c258ab5e3538cb337072db8af4f3d749"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.1.0", shell_output("#{bin}/cake --version")
  end
end
