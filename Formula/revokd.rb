class Revokd < Formula
  desc "Short-lived credentials for agent sessions"
  homepage "https://github.com/itskrishna21/revokd"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itskrishna21/revokd/releases/download/v0.1.0/revokd-darwin-arm64"
      sha256 "1a222864a547c685c9677251e5280a99c4a3854e7696ad81540d152181e45267"
    end
    on_intel do
      url "https://github.com/itskrishna21/revokd/releases/download/v0.1.0/revokd-darwin-amd64"
      sha256 "cf3f1e764357231a7a675c5e2bff89487991501bab2a726aa66f414a4e2f96c7"
    end
  end

  depends_on :macos

  def install
    bin.install Dir["revokd-darwin-*"].first => "revokd"
  end

  def caveats
    <<~EOS
      To finish, run:
        revokd setup

      That starts the background service, adds the Cursor hooks, and connects GitHub.
      After upgrading, run it again.
    EOS
  end

  test do
    assert_match "setup", shell_output("#{bin}/revokd 2>&1", 2)
  end
end
