class CakeBot < Formula
  desc "Telegram front end for the cake CLI"
  homepage "https://github.com/travisennis/cake-bot"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.3/cake-bot_0.1.3_darwin_arm64.tar.gz"
      sha256 "3540f7bc929a64fbf1fc6e831e2ea5d6ad63aafafd1c3ba9176e311832f268c0"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.3/cake-bot_0.1.3_darwin_amd64.tar.gz"
      sha256 "b01e429b8c7661e3b27d136f7f7cf57cc1bf2ab4826fa16ca294a1b34558d4ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.3/cake-bot_0.1.3_linux_arm64.tar.gz"
      sha256 "a25532d8e05f5cb502ac24cbe49303445e0758e53c2f8ba804554100dc89c840"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.3/cake-bot_0.1.3_linux_amd64.tar.gz"
      sha256 "d0f71f22705509628c8ed71696c8f6a3c9d6d91dd06a10b0c192df1dd14c80d5"
    end
  end

  def install
    bin.install "cake-bot"
  end

  def caveats
    <<~EOS
      Run `cake-bot setup` to store the bot token, choose a project, and
      install the background service. Do not also enable a `brew services`
      entry for cake-bot.
    EOS
  end

  test do
    assert_match "version: 0.1.3", shell_output("#{bin}/cake-bot -version")
  end
end
