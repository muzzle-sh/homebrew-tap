# Template for muzzle-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Muzzle < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/muzzle-sh/muzzle"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.5/muzzle-universal2-apple-darwin.tar.gz"
    sha256 "e7338e7aafef36a2f6d5d9788e4f0030adebf73a3bba0acec0a6989699b5b9bb"
  end

  on_linux do
    on_intel do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.5/muzzle-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8aa34ff8495bbd4f494ee050e5d976f5df8a5e04a3f650d95950f5181b895d8e"
    end
    on_arm do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.5/muzzle-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9656016f2c78ccb0e9ba05a97d714d3813be078aa7ff77a3ca0c63f1b4be9877"
    end
  end

  def install
    bin.install "muzzle"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY_LICENSES.html"
  end

  test do
    assert_match "muzzle #{version}", shell_output("#{bin}/muzzle version")
  end
end
