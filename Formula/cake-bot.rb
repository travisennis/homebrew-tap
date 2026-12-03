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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.1/cake-bot_0.1.1_darwin_arm64.tar.gz"
      sha256 "45f3ee37dd02ed3d6a2760c38e4d30c6a640a065995360247ea153d34053507b"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.1/cake-bot_0.1.1_darwin_amd64.tar.gz"
      sha256 "d03356e87cb4e4e2bd355791b4c1d5ef1aa8cf2e72706892c84d6b8f85a7c130"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.1/cake-bot_0.1.1_linux_arm64.tar.gz"
      sha256 "7267dd168c77cdcdd58ffba70cfc52d232ee55c1f393633fc4c8ce2f055fdc3f"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.1.1/cake-bot_0.1.1_linux_amd64.tar.gz"
      sha256 "0b58563259e4e293339e148f6238910ac61f796df17138d85f30c9f16c82563b"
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
    assert_match "version: 0.1.1", shell_output("#{bin}/cake-bot -version")
  end
end
