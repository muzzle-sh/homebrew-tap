# Template for muzzle-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Muzzle < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/muzzle-sh/muzzle"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/muzzle-sh/muzzle/releases/download/v0.2.0/muzzle-universal2-apple-darwin.tar.gz"
    sha256 "d1b03163e438ec7a06c4b59f1b2c4002bd0b474bb76edba5f533d85d03481591"
  end

  on_linux do
    on_intel do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.2.0/muzzle-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a8d3cf58b33d0355d27f14842492fe2f5c2aa8b991bd2e10f6a766c0cbbbf7f"
    end
    on_arm do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.2.0/muzzle-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3314705718dad02e9e80a6540c4815df6948f4e378fd847f90c4e6e20304643"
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
