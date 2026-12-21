cask "fill" do
  version "1.0.1"
  sha256 "cdbf4f439d0828e1feee5a34fb1a728a638f1d1e90a3d507099beec1b7a22353"

  url "https://github.com/Runezyq/fill/releases/download/v#{version}/Fill-#{version}-macOS-arm64.dmg"
  name "Fill"
  desc "Menu bar tool for AI agent activity, quota resets and API costs"
  homepage "https://runezyq.github.io/fill/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "盏 · Fill.app"

  caveats <<~EOS
    This release is ad hoc signed and has not been notarized by Apple.
    Keep any previous installation and export your ledger before migration.
    See https://github.com/Runezyq/fill/blob/main/docs/MIGRATION.md
  EOS
end
