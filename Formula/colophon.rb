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
      url "https://github.com/travisennis/colophon/releases/download/v0.0.3/colophon-v0.0.3-darwin-arm64.tar.gz"
      sha256 "fd7476a06671e55ef35347a23c0b75d8db34457ea1fb4a6d58ce4ae3aca37834"
    end

    on_intel do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.3/colophon-v0.0.3-darwin-amd64.tar.gz"
      sha256 "952485572888d343c2ccb1cb1a29c5408a2f2ce0145f67b46993dd3645981ab8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.3/colophon-v0.0.3-linux-arm64.tar.gz"
      sha256 "be268b8818666e121d8546fdfcbf37e40f15d2dd918fa7681b033148f376ea4f"
    end

    on_intel do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.3/colophon-v0.0.3-linux-amd64.tar.gz"
      sha256 "a2df1cae45ad743b0638ae03c3052318c85cf257ee6a64c7a55c2eff12ac6ec0"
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
