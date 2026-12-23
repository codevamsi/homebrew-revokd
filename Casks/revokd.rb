cask "revokd" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "a65711b9f988b8cb5e523911edea1a18d6123ef16b1e9ae7d83c5555292148ef",
         intel: "76c020cea09bcec7d2213f7e84187571977d8b650a36b9d04c055d2e9a06579f"

  url "https://github.com/codevamsi/revokd/releases/download/v#{version}/revokd-darwin-#{arch}.tar.gz"
  name "revokd"
  desc "Short-lived credentials for agent sessions"
  homepage "https://github.com/codevamsi/revokd"

  binary "revokd"

  # A downloaded ad-hoc signature is killed while the quarantine flag is set.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"], must_succeed: false
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{HOMEBREW_PREFIX}}/bin/revokd"], must_succeed: false
  end

  caveats <<~EOS
    To finish, run:
      revokd setup

    That starts the background service, adds the Cursor hooks, and connects GitHub.
    After upgrading, run it again.
  EOS
end
