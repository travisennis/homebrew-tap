class Cake < Formula
  desc "Sandboxed AI coding assistant CLI"
  homepage "https://github.com/travisennis/cake"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake/releases/download/v0.2.0/cake_0.2.0_darwin_arm64.tar.gz"
      sha256 "74ba2ed151f4658b0c88ee092cf81b31da4844d153fd6f534a7dd68e2f9e0c2a"
    end

    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.2.0/cake_0.2.0_darwin_amd64.tar.gz"
      sha256 "b73d872d6a5bdec1c74333aaf3f082d4aa559a20d38ec83eca8560bb5e1ecde6"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/travisennis/cake/releases/download/v0.2.0/cake_0.2.0_linux_amd64.tar.gz"
      sha256 "94a43d68f2b365af8cc75763f21bada2b5869ec40e5a529f92509873504626ab"
    end
  end

  def install
    bin.install "cake"
  end

  test do
    assert_match "cake 0.2.0", shell_output("#{bin}/cake --version")
  end
end
