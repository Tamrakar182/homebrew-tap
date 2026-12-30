cask "peephole-app" do
  version "0.5.0"
  sha256 "3b798d1f207e5937c2cbe27ee4e582b98ec0a330b6d875022ac759d0a2f4c144"

  url "https://github.com/Tamrakar182/PeepHole/releases/download/v#{version}/peephole-#{version}-mac-arm64.dmg"
  name "Peephole"
  desc "Network and database inspector for mobile apps"
  homepage "https://github.com/Tamrakar182/PeepHole"

  depends_on arch: :arm64
  depends_on :macos

  app "Peephole.app"

  uninstall quit: "np.com.manjultamrakar.peephole.desktop"

  caveats <<~EOS
    Apple hasn't checked this app, so macOS blocks it the first time. Allow it under
      System Settings > Privacy & Security > Open Anyway
  EOS
end
