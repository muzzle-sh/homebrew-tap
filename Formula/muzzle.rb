# Template for muzzle-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Muzzle < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/muzzle-sh/muzzle"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.6/muzzle-universal2-apple-darwin.tar.gz"
    sha256 "8d6ebba288f3c4263853be5290bde592763f4196bace5ed4ff8e86a7aa006148"
  end

  on_linux do
    on_intel do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.6/muzzle-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70b83385be664eb1ae29932e29f62586933f7aaf317bde309d5a350138cc9fe6"
    end
    on_arm do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.6/muzzle-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98abcf8bdc0163483974b84869974c4a7e46151cf9df46e00ce281fcdbe8b18f"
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
