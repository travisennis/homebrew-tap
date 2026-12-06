class CakeRepl < Formula
  desc "Terminal REPL for the cake AI coding assistant"
  homepage "https://github.com/travisennis/cake-repl"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.3.0/cake-repl_0.3.0_darwin_arm64.tar.gz"
      sha256 "efa92a73351f8e598c446b509c23424adb3004d31e8b8ed7210c5bd5de5ddf01"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.3.0/cake-repl_0.3.0_darwin_amd64.tar.gz"
      sha256 "741d0f3240bf9db68b2eac7bc1890b82da5888bd910b5ace43508fa608984a24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.3.0/cake-repl_0.3.0_linux_arm64.tar.gz"
      sha256 "fa1badc271bcb36e9e9cb2a591d3c75c6a633fc47b7c2a5570c30f157d5bdc9b"
    end

    on_intel do
      url "https://github.com/travisennis/cake-repl/releases/download/v0.3.0/cake-repl_0.3.0_linux_amd64.tar.gz"
      sha256 "2a3afd6c91835c6c21fd19fbcb3a5b009652ebfb642deed07a3e6cb965eb37c6"
    end
  end

  def install
    bin.install "cake-repl"
  end

  test do
    assert_match "cake-repl 0.3.0", shell_output("#{bin}/cake-repl --version")
  end
end
