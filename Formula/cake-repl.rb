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
      url "https://github.com/travisennis/cake-repl/releases/download/v0.4.0/cake-repl_0.4.0_darwin_arm64.tar.gz"
      sha256 "01b095d2f264e7f137689e0f43c1357d5196e9b40db956a99e462bd5c6472cca"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.4.0/cake-repl_0.4.0_darwin_amd64.tar.gz"
      sha256 "996f89c51ceeabbcd84038eee9d9e3e7ff7708051a2e4a78b3423edd7876d9af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.4.0/cake-repl_0.4.0_linux_arm64.tar.gz"
      sha256 "4df9fbe6a9d5dbe0688a05ac53757eedeb9cca9a91e7c1db681089e34b1ac1ec"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.4.0/cake-repl_0.4.0_linux_amd64.tar.gz"
      sha256 "ce18b4f16a1ce3d94b1cec2d292ce056c3b4321d262bf531e0a987c2658dd13d"
    end
  end

  def install
    bin.install "cake-repl"
  end

  test do
    assert_match "cake-repl 0.4.0", shell_output("#{bin}/cake-repl --version")
  end
end
