# Pi-Bolt's release archives, as the installer (https://pi-bolt.opensec.in/install.sh) unpacks them:
# the folder holds the executable `pi` and the files it reads beside it (docs, themes, native modules),
# so it is installed whole into libexec and `pi-bolt` links to `pi` there. Pi-Bolt's release workflow
# rewrites the version, URLs and checksums for each release.
class PiBolt < Formula
  desc "Pi coding agent, compiled ahead of time to native code"
  homepage "https://pi-bolt.opensec.in"
  # macOS: Apple silicon's build. (Not in an on_arm block: an Intel Mac would then find no URL,
  # and fail with a less clear error than the requirement below.)
  url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.5/pi-bolt-darwin-arm64.tar.gz"
  version "1.7.5"
  sha256 "d07110f1f6da98173d4da67de9e29f8d248432694f86e5174e0e660653d88217"
  license "MIT"

  on_macos do
    # There is no build for Intel Macs.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      # The default x86-64 build, for CPUs with AVX2.
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.5/pi-bolt-linux-x64.tar.gz"
      sha256 "cdacf94aec26a490826930092fde14a77cf52b9c19dd988d0997f9885b7ac631"
    end
    on_arm do
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.5/pi-bolt-linux-arm64.tar.gz"
      sha256 "6350117a031cec0804debd556c674ed8e685ba683d618d6cda7b0c7fae17cba5"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"pi" => "pi-bolt"
  end

  test do
    assert_match "Pi-Bolt #{version},", shell_output("#{bin}/pi-bolt --version")
  end
end
