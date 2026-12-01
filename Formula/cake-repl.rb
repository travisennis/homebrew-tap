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
      url "https://github.com/travisennis/cake-repl/releases/download/v0.2.0/cake-repl_0.2.0_darwin_arm64.tar.gz"
      sha256 "c601a7a97d59d9fc1dafe7ef6039b37bb4a4d62f6a466c5f01958bfcc30642ae"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.2.0/cake-repl_0.2.0_darwin_amd64.tar.gz"
      sha256 "3062221cf22b18c0efccf2153eb352af5a843b103a95c4e6805f7e3cb5b25134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.2.0/cake-repl_0.2.0_linux_arm64.tar.gz"
      sha256 "49827f59f41bed3c1d3bd7391f6eed4ccacca21df84ba9c0059503fc31475330"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.2.0/cake-repl_0.2.0_linux_amd64.tar.gz"
      sha256 "04e1ba765504e41caa87e5159fc486f9046a5052c681f4e24a48dea2f4368e8a"
    end
  end

  def install
    bin.install "cake-repl"
  end

  test do
    assert_match "cake-repl 0.2.0", shell_output("#{bin}/cake-repl --version")
  end
end
