cask "revokd" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "1a222864a547c685c9677251e5280a99c4a3854e7696ad81540d152181e45267",
         intel: "cf3f1e764357231a7a675c5e2bff89487991501bab2a726aa66f414a4e2f96c7"

  url "https://github.com/itskrishna21/revokd/releases/download/v#{version}/revokd-darwin-#{arch}"
  name "revokd"
  desc "Short-lived credentials for agent sessions"
  homepage "https://github.com/itskrishna21/revokd"

  container type: :naked

  binary "revokd-darwin-#{arch}", target: "revokd"

  caveats <<~EOS
    To finish, run:
      revokd setup

    That starts the background service, adds the Cursor hooks, and connects GitHub.
    After upgrading, run it again.
  EOS
end
