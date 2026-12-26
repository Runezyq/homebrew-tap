cask "fill" do
  version "1.0.4"
  sha256 "7d7d5a0066e838c2fe23c93291cdc927e1b28cff13d6cc471f7929cf5bea153e"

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
    Keep a copy of the old app and ledger. Restore any JSON backup in the old app before upgrading.
    See https://github.com/Runezyq/fill/blob/main/docs/MIGRATION.md
  EOS
end
