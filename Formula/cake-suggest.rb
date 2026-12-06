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
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.2/cake-suggest_0.1.2_darwin_arm64.tar.gz"
      sha256 "314f43e462a35f5c07666593c1e136fd4b4a433e634d1439641f9f1e026b1a66"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.2/cake-suggest_0.1.2_darwin_amd64.tar.gz"
      sha256 "f36fbf6079a8e38896721fd2a0decc2703a61895d38ad246a6fc2c5e300f2094"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.2/cake-suggest_0.1.2_linux_arm64.tar.gz"
      sha256 "2dd939ee604aee99cdee18a3b888f5b71edfeefa751488beb20b477154620e7b"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.2/cake-suggest_0.1.2_linux_amd64.tar.gz"
      sha256 "bd739877bcbd12cb40bb69c352d390d418584eba2f77262fac8e720a62dbbd95"
    end
  end

  def install
    bin.install "cake-suggest"
  end

  test do
    assert_match "cake-suggest 0.1.2", shell_output("#{bin}/cake-suggest version")
  end
end
