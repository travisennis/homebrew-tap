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
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.1/cake-chrome-host_0.1.1_darwin_arm64.tar.gz"
      sha256 "5c0c0d22dd32341c768d87df102b81f3ae186f4b4a4ca66b515958a9c2a7f387"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.1/cake-chrome-host_0.1.1_darwin_amd64.tar.gz"
      sha256 "ccf1c0bf520cd725d3cdf84c25d69871fa46f99ec4e2bfa2dfa1dfd0ca351fdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.1/cake-chrome-host_0.1.1_linux_arm64.tar.gz"
      sha256 "ce974cfea7e104bf0c1c0465a87e8a7cc63004704d3ae4090f71e382cda315b9"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.1.1/cake-chrome-host_0.1.1_linux_amd64.tar.gz"
      sha256 "7834ad3a64ea419640c6fa377a75430217e8356b4e5ee65305f3e4896c65ef2c"
    end
  end

  def install
    bin.install "cake-chrome-host"
    pkgshare.install "extension"
  end

  def caveats
    <<~EOS
      The Chrome extension source is installed at:
        #{opt_pkgshare}/extension

      Load it unpacked at chrome://extensions, or install the Chrome Web Store
      package. Both use the same key-derived ID. Then register the native host
      for Chrome:
        cake-chrome-host install --browser chrome

      The command uses the Chrome Web Store extension ID by default. Restart
      Chrome after registering. For project mode, run:
        cake-chrome-host approval install
    EOS
  end

  test do
    assert_match "cake-chrome-host 0.1.1", shell_output("#{bin}/cake-chrome-host version")
    assert_path_exists pkgshare/"extension/manifest.json"
  end
end
