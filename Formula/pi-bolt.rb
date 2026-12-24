# Pi-Bolt's release archives, as the installer (https://pi-bolt.opensec.in/install.sh) unpacks them:
# the folder holds the executable `pi` and the files it reads beside it (docs, themes, native modules),
# so it is installed whole into libexec and `pi-bolt` links to `pi` there. Pi-Bolt's release workflow
# rewrites the version, URLs and checksums for each release.
class PiBolt < Formula
  desc "Pi coding agent, compiled ahead of time to native code"
  homepage "https://pi-bolt.opensec.in"
  # macOS: Apple silicon's build. (Not in an on_arm block: an Intel Mac would then find no URL,
  # and fail with a less clear error than the requirement below.)
  url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.1/pi-bolt-darwin-arm64.tar.gz"
  version "1.7.1"
  sha256 "62c25121dad9e9c14de67da2ccdf98149e26f5e88a98b68273fc69fbcbd4ed9e"
  license "MIT"

  on_macos do
    # There is no build for Intel Macs.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      # The default x86-64 build, for CPUs with AVX2.
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.1/pi-bolt-linux-x64.tar.gz"
      sha256 "29e9aa08924b30e5910e76276d67936b1a3303d91ccf8d0923e757a7f7eed3e3"
    end
    on_arm do
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.1/pi-bolt-linux-arm64.tar.gz"
      sha256 "df80c5cb4ee467ab09adaf0dfcf9808e9206e844c4dfd2798213325ed7342b13"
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
