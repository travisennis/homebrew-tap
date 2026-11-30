class CakeRepl < Formula
  desc "Terminal REPL for the cake AI coding assistant"
  homepage "https://github.com/travisennis/cake-repl"

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.1.0/cake-repl_0.1.0_darwin_arm64.tar.gz"
      sha256 "201b381d18a67017c8ec36ec4c1544167118990375fa661cfb366984950b3a16"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.1.0/cake-repl_0.1.0_darwin_amd64.tar.gz"
      sha256 "a071b1f09a602af5f220bf2bd50e5e51fd9cb9751719f55d2f8c43b37695e6a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.1.0/cake-repl_0.1.0_linux_arm64.tar.gz"
      sha256 "b652d1376d50e06ba4210c7f3fdde4aa567aba0aedd9a2b926843c4517119c98"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.1.0/cake-repl_0.1.0_linux_amd64.tar.gz"
      sha256 "2c0b50c76b702455ef3e99a2aecc1660ef01b215c3821a47304c933c6b7db456"
    end
  end

  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "cake-repl"
  end

  test do
    assert_match "cake-repl 0.1.0", shell_output("#{bin}/cake-repl --version")
  end
end
