cask "peephole-app" do
  version "0.3.0"
  sha256 "3a1c57d6fc15e8a8749683defcdd0f3bf95ad9ede23064a114251b004cff9f26"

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
