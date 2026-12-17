cask "revokd" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "2eeccfea61b0b0a8e344c8782cba78e9d539df7fde1dde77aa18bd43d50877cb",
         intel: "1046ec2b8eef7f43b6b286576af4c29535d7da56f39779142be8047907d3a643"

  url "https://github.com/almostkrishna/revokd/releases/download/v#{version}/revokd-darwin-#{arch}.tar.gz"
  name "revokd"
  desc "Short-lived credentials for agent sessions"
  homepage "https://github.com/almostkrishna/revokd"

  binary "revokd"

  # A downloaded ad-hoc signature is killed while the quarantine flag is set.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", staged_path.to_s],
                   must_succeed: false
    system_command "/usr/bin/xattr",
                   args: ["-d", "com.apple.quarantine", "#{HOMEBREW_PREFIX}/bin/revokd"],
                   must_succeed: false
  end

  caveats <<~EOS
    To finish, run:
      revokd setup

    That starts the background service, adds the Cursor hooks, and connects GitHub.
    After upgrading, run it again.
  EOS
end
