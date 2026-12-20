cask "fill" do
  version "1.0.0"
  sha256 "43dcb68804f097a8fab74ef8e303517afddae52c6d64a24377bf0e628fdce357"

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
