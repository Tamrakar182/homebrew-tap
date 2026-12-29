cask "peephole-app" do
  version "0.4.0"
  sha256 "0b808cdaf0a9e1c2a165b74db0167e813cb33710b72abd6312628b7345b2482e"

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
