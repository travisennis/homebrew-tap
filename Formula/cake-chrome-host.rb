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
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.3.0/cake-chrome-host_0.3.0_darwin_arm64.tar.gz"
      sha256 "df016ce67a3bf6c1c979a430ee21546219d738aff0964fa37d46cbcb523412f6"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.3.0/cake-chrome-host_0.3.0_darwin_amd64.tar.gz"
      sha256 "48442c9ccd10e65921d0c4d3f0ba1c59014c997117d6cec42a7671f0b3507619"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.3.0/cake-chrome-host_0.3.0_linux_arm64.tar.gz"
      sha256 "6dda8defd06efc9cfd99ca3ff0af4b67eb612f76b45877f83486f4d8a6c4c9a2"
    end

    on_intel do
      url "https://github.com/travisennis/cake-chrome/releases/download/v0.3.0/cake-chrome-host_0.3.0_linux_amd64.tar.gz"
      sha256 "733b194f1b02a7b10d83092dff9bbbda1aa938372fcc2741a84195b6a7836ab7"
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
    assert_match "cake-chrome-host 0.3.0", shell_output("#{bin}/cake-chrome-host version")
    assert_path_exists pkgshare/"extension/manifest.json"
  end
end
