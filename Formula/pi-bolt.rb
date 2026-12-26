# Pi-Bolt's release archives, as the installer (https://pi-bolt.opensec.in/install.sh) unpacks them:
# the folder holds the executable `pi` and the files it reads beside it (docs, themes, native modules),
# so it is installed whole into libexec and `pi-bolt` links to `pi` there. Pi-Bolt's release workflow
# rewrites the version, URLs and checksums for each release.
class PiBolt < Formula
  desc "Pi coding agent, compiled ahead of time to native code"
  homepage "https://pi-bolt.opensec.in"
  # macOS: Apple silicon's build. (Not in an on_arm block: an Intel Mac would then find no URL,
  # and fail with a less clear error than the requirement below.)
  url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.3/pi-bolt-darwin-arm64.tar.gz"
  version "1.7.3"
  sha256 "1bd45a51fc0dbbab12328415420335dff4d3269ef039002ae9f73acde24a924a"
  license "MIT"

  on_macos do
    # There is no build for Intel Macs.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      # The default x86-64 build, for CPUs with AVX2.
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.3/pi-bolt-linux-x64.tar.gz"
      sha256 "ad0197d75916b2e26e8fa6a00951d3f36d4d821af33f714c37792b784ec69a65"
    end
    on_arm do
      url "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.3/pi-bolt-linux-arm64.tar.gz"
      sha256 "6a04dad426fa96d30d4c9670ee979b6353d217ce38ce5d0901a1c43768105925"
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
