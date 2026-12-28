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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.1/cake-bot_0.4.1_darwin_arm64.tar.gz"
      sha256 "2878c887f262e58dd0d0565f9826d30db6aff5d562a5f0f790a3358fba6e1be8"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.1/cake-bot_0.4.1_darwin_amd64.tar.gz"
      sha256 "c0a86712ac7bd3daa689d4fad5f355b12f2c2c94e8964b8b617b142983877502"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.1/cake-bot_0.4.1_linux_arm64.tar.gz"
      sha256 "45928afcd60a55a16e4d5481a458334d0bfcfa0b8ac3f0c6e6af53fd609a3d07"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.1/cake-bot_0.4.1_linux_amd64.tar.gz"
      sha256 "24c4e17082cdd9bdc6106a98f93127dd5743f66acfb158cc3340a46d718e720f"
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

      After upgrading with `brew upgrade`, run `cake-bot service install` to
      refresh the service and restart the bridge on the new binary.
      Configuration, token, env, and state are kept; do not rerun
      `cake-bot setup`.
    EOS
  end

  test do
    assert_match "version: 0.4.1", shell_output("#{bin}/cake-bot -version")
  end
end
