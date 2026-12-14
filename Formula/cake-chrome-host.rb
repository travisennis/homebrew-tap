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
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.2.0/cake-chrome-host_0.2.0_darwin_arm64.tar.gz"
      sha256 "73cf8d7db4063438639e8c59cdd7475470119c4eaf8f16855d67a78f7fd3c2cb"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.2.0/cake-chrome-host_0.2.0_darwin_amd64.tar.gz"
      sha256 "912ac7e8e867ff3981b8ece4724b3e24526844c4c56f118b4fd2a12382cd0610"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.2.0/cake-chrome-host_0.2.0_linux_arm64.tar.gz"
      sha256 "b88fc50c7a8407a17e2d1244d9dd2457c05773e44ac4efbecb16d38322982fc8"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.2.0/cake-chrome-host_0.2.0_linux_amd64.tar.gz"
      sha256 "b26e1d6c0c7ef131b1a72a0e7b1196d6e0c991dc932bcbec1f16810a4205f955"
    end
  end

  def install
    bin.install "cake-chrome-host"
    pkgshare.install "extension"
  end

  def caveats
    <<~EOS
      Install the extension from the Chrome Web Store:
        https://chromewebstore.google.com/detail/gaddbngefogempjehahjimdphmedijnb

      Then register the native host for Chrome and restart Chrome:
        cake-chrome-host install --browser chrome

      The command defaults to the key-pinned store extension ID. The 0.2.0
      host pinned the Cellar path; after upgrading from it, run
      `cake-chrome-host install` once to record the stable Homebrew path and
      repair the approval hook. Later upgrades keep that path, and the next
      Chrome connection replaces a daemon from the old build.

      The installed extension source at #{opt_pkgshare}/extension is for
      development only; do not load it unpacked for normal use. For project
      mode, run:
        cake-chrome-host approval install
    EOS
  end

  test do
    assert_match "cake-chrome-host 0.2.0", shell_output("#{bin}/cake-chrome-host version")
    assert_path_exists pkgshare/"extension/manifest.json"
  end
end
