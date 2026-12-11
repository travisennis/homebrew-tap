class CakeChromeHost < Formula
  desc "Chrome side-panel native host for the Cake CLI"
  homepage "https://github.com/travisennis/cake-chrome"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.0/cake-chrome-host_0.1.0_darwin_arm64.tar.gz"
      sha256 "7159f4e9b9ef08fa3712751cacc5ef44d9e60c560c7bd19e9907e6e7b941c06f"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.0/cake-chrome-host_0.1.0_darwin_amd64.tar.gz"
      sha256 "064bec24fe2b367051b3100424dc8ad2cebb8b3435b8ce32dd4a589ab0b5814c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.0/cake-chrome-host_0.1.0_linux_arm64.tar.gz"
      sha256 "e1d700488b4f1e3c71f74828cfe006efb354ddd990929f2a96eceacc810fa4e6"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.0/cake-chrome-host_0.1.0_linux_amd64.tar.gz"
      sha256 "a0e1c48a8c1d947560a06e814df250fb873bf1e8e09fd33da59dbcbd98e61da2"
    end
  end

  def install
    bin.install "cake-chrome-host"
    pkgshare.install "extension"
  end

  def caveats
    <<~EOS
      The Chrome extension is installed at:
        #{opt_pkgshare}/extension

      Load it unpacked at chrome://extensions, then register the native host
      with the extension ID shown on the card:
        cake-chrome-host install --extension-id <id> --browser chrome

      Restart Chrome after registering the host. For project mode, run:
        cake-chrome-host approval install
    EOS
  end

  test do
    assert_match "cake-chrome-host 0.1.0", shell_output("#{bin}/cake-chrome-host version")
    assert_predicate pkgshare/"extension/manifest.json", :exist?
  end
end
