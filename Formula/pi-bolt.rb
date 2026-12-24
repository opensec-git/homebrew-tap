# Pi-Bolt's release archives, as the installer (https://pi-bolt.opensec.in/install.sh) unpacks them:
# the folder holds the executable `pi` and the files it reads beside it (docs, themes, native modules),
# so it is installed whole into libexec and `pi-bolt` links to `pi` there. Pi-Bolt's release workflow
# rewrites the version, URLs and checksums for each release.
class PiBolt < Formula
  desc "Pi coding agent, compiled ahead of time to native code"
  homepage "https://pi-bolt.opensec.in"
  # macOS: Apple silicon's build. (Not in an on_arm block: an Intel Mac would then find no URL,
  # and fail with a less clear error than the requirement below.)
  url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.0/pi-bolt-darwin-arm64.tar.gz"
  version "1.7.0"
  sha256 "28045eb360d0918ddaaed9452ff6aba081860d68e533a2d82fe6acbc44180d93"
  license "MIT"

  on_macos do
    # There is no build for Intel Macs.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      # The default x86-64 build, for CPUs with AVX2.
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.0/pi-bolt-linux-x64.tar.gz"
      sha256 "165d736ffb868fa44b133241d58cbc1129c4085bb39d6c289427b4f9a62a3d53"
    end
    on_arm do
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.0/pi-bolt-linux-arm64.tar.gz"
      sha256 "5fe6ac03dd08fa0525c9338433bfb0975eb42f95598271bb63ad5abda5412742"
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
