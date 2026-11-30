class CakeCompact < Formula
  desc "Between-turn compaction wrapper for cake sessions"
  homepage "https://github.com/travisennis/cake-compact"

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-compact/releases/download/v0.1.0/cake-compact_0.1.0_darwin_arm64.tar.gz"
      sha256 "56b9e927e3f935905c5f5340ccfed34daa41c3cc804e7f3289e0637ddf7fb0c9"
    end

    on_intel do
      url "https://github.com/travisennis/cake-compact/releases/download/v0.1.0/cake-compact_0.1.0_darwin_amd64.tar.gz"
      sha256 "b10a14a5092d9584932ec240af1c08fa890867e7c56121423bde64d1bb7e0105"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-compact/releases/download/v0.1.0/cake-compact_0.1.0_linux_arm64.tar.gz"
      sha256 "bfcad46638d55d83fa51d49d2ff2ba7a1f575f15654a6a07146ec34c6ac0864e"
    end

    on_intel do
      url "https://github.com/travisennis/cake-compact/releases/download/v0.1.0/cake-compact_0.1.0_linux_amd64.tar.gz"
      sha256 "a53f3f3120572a59095ab96e8c23875a95a65fbe130b7b26d12c4408dec59a52"
    end
  end

  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "cake-compact"
  end

  test do
    assert_match "cake-compact 0.1.0", shell_output("#{bin}/cake-compact --version")
  end
end
