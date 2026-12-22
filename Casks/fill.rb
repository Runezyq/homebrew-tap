cask "fill" do
  version "1.0.2"
  sha256 "0485d5b87fabaf19ca3c9222ceb318b532ac5949c57bca80cd0bd4a42609343d"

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
