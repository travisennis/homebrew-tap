class Colophon < Formula
  desc "EPUB library server with a browser catalog and OPDS feeds"
  homepage "https://github.com/travisennis/colophon"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.2/colophon-v0.0.2-darwin-arm64.tar.gz"
      sha256 "b4a7e8a58eb1cb055221640116c2439610a2edbac3291853c714169221cde96e"
    end

    on_intel do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.2/colophon-v0.0.2-darwin-amd64.tar.gz"
      sha256 "724997eafbbbc1c524bc8adea22659ae2fce5547f5bc054cf9b16b68afb33f64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.2/colophon-v0.0.2-linux-arm64.tar.gz"
      sha256 "7333a1cb09c5f88524e28b2e7b574154fe31b7e25daf14908c1a19260e9dabce"
    end

    on_intel do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.2/colophon-v0.0.2-linux-amd64.tar.gz"
      sha256 "6f0addd7d9ceca5fea0c1e8624c7f5592ca9f3c32fa68a18f77a23e6c073274f"
    end
  end

  def install
    bin.install "colophon"
    doc.install "THIRD-PARTY.txt", "INSTALL.md"
    pkgshare.install "colophon.example.json", "colophon.service", "io.github.travisennis.colophon.plist"
  end

  test do
    assert_match "colophon v#{version}", shell_output("#{bin}/colophon -version")
    (testpath/"books").mkpath
    assert_match "0 EPUB files", shell_output("#{bin}/colophon -check #{testpath}/books")
  end
end
