class CakeSuggest < Formula
  desc "Prompt suggester for cake-repl"
  homepage "https://github.com/travisennis/cake-suggest"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.1/cake-suggest_0.1.1_darwin_arm64.tar.gz"
      sha256 "4021c49fdda661f08cd2d436008f045a3bc0752f87ff8988225ce5a9587bbe94"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.1/cake-suggest_0.1.1_darwin_amd64.tar.gz"
      sha256 "08acf9e0b646adc666901fbe2ee8b5e5e2168f564707a6583f06861f359b780c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.1/cake-suggest_0.1.1_linux_arm64.tar.gz"
      sha256 "7eb1c84ab3fe9d23ba36acbd5431057f96860655cbb656b67f5ac741a7fdcda0"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.1/cake-suggest_0.1.1_linux_amd64.tar.gz"
      sha256 "cb667d4ca1e10968ee3bfbb0b91fa4a8b161d02c26e59feafb24c8ff619b93d3"
    end
  end

  def install
    bin.install "cake-suggest"
  end

  test do
    assert_match "cake-suggest 0.1.1", shell_output("#{bin}/cake-suggest version")
  end
end
