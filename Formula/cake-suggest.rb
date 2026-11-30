class CakeSuggest < Formula
  desc "Prompt suggester for cake-repl"
  homepage "https://github.com/travisennis/cake-suggest"

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.0/cake-suggest_0.1.0_darwin_arm64.tar.gz"
      sha256 "60980557ee9d1369820bd6a6e3345d0f1887fcfc04ab0296aa3d3d19825f9363"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.0/cake-suggest_0.1.0_darwin_amd64.tar.gz"
      sha256 "583301fdaaa9fd60cd37b5c311c6fde26898f088efee5614991dbdb03da0cd9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.0/cake-suggest_0.1.0_linux_arm64.tar.gz"
      sha256 "91cf95114a65b2ab5a481358fb1245b307f83a467f457d07310214ac04864945"
    end

    on_intel do
      url "https://github.com/travisennis/cake-suggest/releases/download/v0.1.0/cake-suggest_0.1.0_linux_amd64.tar.gz"
      sha256 "6cc39607d621be327699b40952fa598916dc49c603384354b8171a8b5b5e4f3a"
    end
  end

  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "cake-suggest"
  end

  test do
    assert_match "cake-suggest 0.1.0", shell_output("#{bin}/cake-suggest version")
  end
end
