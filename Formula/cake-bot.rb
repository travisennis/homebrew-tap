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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.2/cake-bot_0.1.2_darwin_arm64.tar.gz"
      sha256 "41dc1200141a30fdc828e0f93a69cd017188422a2c68e3d2af0dbf18060c268f"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.2/cake-bot_0.1.2_darwin_amd64.tar.gz"
      sha256 "79ee782ff1761ddc1b7bd0a7cc1de3f6a983d212e0e340e91b2a049ce8c7a69c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.2/cake-bot_0.1.2_linux_arm64.tar.gz"
      sha256 "373188f52abbcced14c493e51f0a8562cb347a2e6b78379cde018980fc517581"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.2/cake-bot_0.1.2_linux_amd64.tar.gz"
      sha256 "265d9a8e676930f3613e9672541143d4115f5e88738a8cf00702686e5eb8a95a"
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
    assert_match "version: 0.1.2", shell_output("#{bin}/cake-bot -version")
  end
end
