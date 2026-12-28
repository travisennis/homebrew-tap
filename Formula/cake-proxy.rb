class CakeProxy < Formula
  desc "Recording proxy and inspector for model API traffic"
  homepage "https://github.com/travisennis/cake-proxy"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.3.0/cake-proxy_0.3.0_darwin_arm64.tar.gz"
      sha256 "dadc42fbe88678da082847f162ec50dc779a58e0bf6b78cec25cc961b9a43ec7"
    end

    on_intel do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.3.0/cake-proxy_0.3.0_darwin_amd64.tar.gz"
      sha256 "1fa3fd63bc2f1235cb0c042c111f54d1518d326a5bfa1d3120a95488720e1c15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.3.0/cake-proxy_0.3.0_linux_arm64.tar.gz"
      sha256 "9ff5f4746e21e5c67f41c8441b8304b43047410259469c2f17eb4c1edf3e6903"
    end

    on_intel do
      url "https://github.com/travisennis/cake-proxy/releases/download/v0.3.0/cake-proxy_0.3.0_linux_amd64.tar.gz"
      sha256 "fad22ff1a559f47fe62e2e58240722e185897fcef9a393d54d85b6a7af10bc22"
    end
  end

  def install
    bin.install "cake-proxy"
  end

  test do
    assert_match "cake-proxy 0.3.0", shell_output("#{bin}/cake-proxy -version")
  end
end
