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
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.0/cake-bot_0.4.0_darwin_arm64.tar.gz"
      sha256 "d1513a65dade8aef608193582dd5d0ff00fce9054a65508e1689c0170f1d74f1"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.0/cake-bot_0.4.0_darwin_amd64.tar.gz"
      sha256 "96065154b77b7decc9a6768aa8900516c38129163ac8b0f5fc817a64b0418302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.0/cake-bot_0.4.0_linux_arm64.tar.gz"
      sha256 "2733405cfa326d990c9304234a63da49d9d8a36341f87e39bbb0d614c7c429db"
    end

    on_intel do
      url "https://github.com/travisennis/cake-bot/releases/download/v0.4.0/cake-bot_0.4.0_linux_amd64.tar.gz"
      sha256 "8f90dc63d30062acbfab6d80cfb816d0d240a8d527092515a0f0360bcaa54e7f"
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
      refresh the service and restart the bridge on the new binary. On Linux,
      run `cake-bot service restart` afterwards if the bridge was already
      running. Configuration, token, env, and state are kept; do not rerun
      `cake-bot setup`.
    EOS
  end

  test do
    assert_match "version: 0.4.0", shell_output("#{bin}/cake-bot -version")
  end
end
