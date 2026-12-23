# Pi-Bolt's release archives, as the installer (https://pi-bolt.opensec.in/install.sh) unpacks them:
# the folder holds the executable `pi` and the files it reads beside it (docs, themes, native modules),
# so it is installed whole into libexec and `pi-bolt` links to `pi` there. Pi-Bolt's release workflow
# rewrites the version, URLs and checksums for each release.
class PiBolt < Formula
  desc "Pi coding agent, compiled ahead of time to native code"
  homepage "https://pi-bolt.opensec.in"
  # macOS: Apple silicon's build. (Not in an on_arm block: an Intel Mac would then find no URL,
  # and fail with a less clear error than the requirement below.)
  url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.6.0/pi-bolt-darwin-arm64.tar.gz"
  version "1.6.0"
  sha256 "7c8eede27b9900aaac7c4ce394a5717286d550fa9e185dfa13c61196ef8e94b6"
  license "MIT"

  on_macos do
    # There is no build for Intel Macs.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      # The default x86-64 build, for CPUs with AVX2.
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.6.0/pi-bolt-linux-x64.tar.gz"
      sha256 "04d6f9b286ebef98944b4ea66c4d0de2336e6a14d47c43a6da5406fd49962421"
    end
    on_arm do
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.6.0/pi-bolt-linux-arm64.tar.gz"
      sha256 "da5ffcab0086b88157cba9b38a83eff43e9eab293bfaae8d6cfabd2ba11773c9"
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
