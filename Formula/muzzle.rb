# Template for muzzle-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Muzzle < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/muzzle-sh/muzzle"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.4/muzzle-universal2-apple-darwin.tar.gz"
    sha256 "35643e404b2997e8d2833c1b42ee6a6d01b97b111d8a96e442e5ef38fb33268b"
  end

  on_linux do
    on_intel do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.4/muzzle-x86_64-unknown-linux-musl.tar.gz"
      sha256 "844f6124463bf1164d00274995abcf29ae32fb12bfbb99c46bc8461db3a5bafe"
    end
    on_arm do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.4/muzzle-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9a962ced6bdb97f316ff1476f3476c1f42ac6604470532796fcfcb95ed359aa1"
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
