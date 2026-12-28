class CakeRepl < Formula
  desc "Terminal REPL for the cake AI coding assistant"
  homepage "https://github.com/travisennis/cake-repl"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.5.0/cake-repl_0.5.0_darwin_arm64.tar.gz"
      sha256 "d31ab1325b730107d0bca7172ac6759c758dd8f0e6d4ead765bb3589d22ed7e5"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.5.0/cake-repl_0.5.0_darwin_amd64.tar.gz"
      sha256 "40c32dccfa14356b33aa6eeb3ffdd9f42d9f244edbc8680f7a81cb6472c39a09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.5.0/cake-repl_0.5.0_linux_arm64.tar.gz"
      sha256 "b13eb75448490185bdf338919fc5b0b3537264881a90c0bb9b5528a98500b648"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.5.0/cake-repl_0.5.0_linux_amd64.tar.gz"
      sha256 "d493f3134c3acc27eec6f781113ef050c0d36853823aa311e69e8fb8214545d9"
    end
  end

  def install
    bin.install "cake-repl"
  end

  test do
    assert_match "cake-repl 0.5.0", shell_output("#{bin}/cake-repl --version")
  end
end
