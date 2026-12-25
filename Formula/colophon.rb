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
      url "https://github.com/travisennis/colophon/releases/download/v0.0.1/colophon-v0.0.1-darwin-arm64.tar.gz"
      sha256 "7867518931f6934c2931bbab27263af7100525101904647874d40ed6772757e4"
    end

    on_intel do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.1/colophon-v0.0.1-darwin-amd64.tar.gz"
      sha256 "aa11f156ed3a671d24c9b8390c5230b2e82a56f377150eca60c7a0c262bde551"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.1/colophon-v0.0.1-linux-arm64.tar.gz"
      sha256 "2f1a3232c87309b473fe2fee49cf755f9983eff96a8a096fc165ea28e07f6c9b"
    end

    on_intel do
      url "https://github.com/travisennis/colophon/releases/download/v0.0.1/colophon-v0.0.1-linux-amd64.tar.gz"
      sha256 "4a66c0d61410e1d453a3948a83909fd297344ce63b5878910df14d53260ac62d"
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
