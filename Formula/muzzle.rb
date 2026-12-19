# Template for muzzle-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Muzzle < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/muzzle-sh/muzzle"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.3/muzzle-universal2-apple-darwin.tar.gz"
    sha256 "5fb7f3e43695140e22416339cd2f779be66042a3f7af028fb9fa73c1b7eee18f"
  end

  on_linux do
    on_intel do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.3/muzzle-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6de8c6482c338d19d49cf0ebf00f8217b9d7a0b8b38aece6f8717dc0244b8b7"
    end
    on_arm do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.3/muzzle-aarch64-unknown-linux-musl.tar.gz"
      sha256 "36a8365e616f4e8bb9ec2b4d02bd8ebe87350ac436115064a6794ebd2d510f3e"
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
