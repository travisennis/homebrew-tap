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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.0/cake-bot_0.1.0_darwin_arm64.tar.gz"
      sha256 "b61cea94703ef66bd90c4779bcb5b9fec953dcb313ae8c25a8dd0773acf70feb"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.0/cake-bot_0.1.0_darwin_amd64.tar.gz"
      sha256 "9985c6af0d94f6a2eb33503c6a8817d549d9a95d79165f75b4dc990f92b70e38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.0/cake-bot_0.1.0_linux_arm64.tar.gz"
      sha256 "58510105c74f256fb270eb924d21c68d6cf1c689885e8e540c51a30b80a0c251"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.0/cake-bot_0.1.0_linux_amd64.tar.gz"
      sha256 "b5207048ccd9c112fb4f67ce7dc96219ca30d6a71c4b0fe129e38643c872fca0"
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
    assert_match "version: 0.1.0", shell_output("#{bin}/cake-bot -version")
  end
end
