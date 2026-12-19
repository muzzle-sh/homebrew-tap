# Template for muzzle-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Muzzle < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/muzzle-sh/muzzle"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.2/muzzle-universal2-apple-darwin.tar.gz"
    sha256 "7147311ce7ea4c3b3290781050f109ed723d086b126d9d6ceb58f7ec1a1535b0"
  end

  on_linux do
    on_intel do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.2/muzzle-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c43718e4666438213ccc491083097e6fc79e3bb124ee861dde1fd5e93cb9539a"
    end
    on_arm do
      url "https://github.com/muzzle-sh/muzzle/releases/download/v0.1.2/muzzle-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f860eb7aa13b23b139ff6dcb95900a2be41fe1d2feb4528aab97f073da761349"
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
