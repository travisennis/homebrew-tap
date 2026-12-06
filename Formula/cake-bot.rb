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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.2.0/cake-bot_0.2.0_darwin_arm64.tar.gz"
      sha256 "e28a397e9f4d3a72c7242821c7e4dd0560c1db534a172d7ba12b4a808342e31f"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.2.0/cake-bot_0.2.0_darwin_amd64.tar.gz"
      sha256 "8c15258f2072e412f15da746306150320ad9f15ac7b9f6dca001baef80eedb10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.2.0/cake-bot_0.2.0_linux_arm64.tar.gz"
      sha256 "154b4edea5f51807510e5bb6b1bdcb0a9c710fbae6f8ebeaba2c0ef76e747031"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.2.0/cake-bot_0.2.0_linux_amd64.tar.gz"
      sha256 "1e87f8c20926788c8201cb870ccef785e30f7ecf3d0cd201bf95702ecbd0506f"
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
    assert_match "version: 0.2.0", shell_output("#{bin}/cake-bot -version")
  end
end
