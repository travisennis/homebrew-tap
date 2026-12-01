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
      url "https://github.com/travisennis/cake/releases/download/v0.1.2/cake_0.1.2_darwin_arm64.tar.gz"
      sha256 "cd5e088067ced555b33177114d6e9177c546494f6a4fb49a3ff8da6054f3d42b"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.2/cake_0.1.2_darwin_amd64.tar.gz"
      sha256 "3c528748604ec86aae65e885bc68ab8b3a4bfb65c68ed148cc3cf9716df51b61"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.1.2/cake_0.1.2_linux_amd64.tar.gz"
      sha256 "3cfe797f825cee462d3d7c9a1de39a1a79eeaf590f5c05d9b4570b367b0be505"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.1.2", shell_output("#{bin}/cake --version")
  end
end
