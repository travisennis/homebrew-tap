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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.3.0/cake-bot_0.3.0_darwin_arm64.tar.gz"
      sha256 "8c483bcb13b0631cde27e5336defe0a9644f4ffdfb0eef6ea001eea61bc134e8"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.3.0/cake-bot_0.3.0_darwin_amd64.tar.gz"
      sha256 "66ecd445cc500afb19b560f3c3c36979ab0edddf226db67963b44e409d789a84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.3.0/cake-bot_0.3.0_linux_arm64.tar.gz"
      sha256 "9b2be0db1415063cbaa0b73e1782cf3cf37ceebf921d685b600d2561007c949c"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.3.0/cake-bot_0.3.0_linux_amd64.tar.gz"
      sha256 "7eff8f8d45d7d099ef32b642d35769e69838f5a1092128c741e6be72fa51012b"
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
    assert_match "version: 0.3.0", shell_output("#{bin}/cake-bot -version")
  end
end
