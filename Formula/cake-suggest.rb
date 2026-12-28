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
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.3/cake-suggest_0.1.3_darwin_arm64.tar.gz"
      sha256 "006efd17135380359f85fe66d11c9463cd39368085de4aee79c0237aaf65e6ee"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.3/cake-suggest_0.1.3_darwin_amd64.tar.gz"
      sha256 "fd5ca972f37460e7c2590cb633fc261b2d5d83f90282b6401596618f3ee262ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.3/cake-suggest_0.1.3_linux_arm64.tar.gz"
      sha256 "58a9e8570631ee347b49facccdf074391c377bb3c72bff7a9c12382d57554ae1"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.3/cake-suggest_0.1.3_linux_amd64.tar.gz"
      sha256 "1a33b4dc02f373c58b4bbae582b5c7eee98a57b37accd9c62dac20ee7059e96a"
    end
  end

  def install
    bin.install "cake-suggest"
  end

  test do
    assert_match "cake-suggest 0.1.3", shell_output("#{bin}/cake-suggest version")
  end
end
