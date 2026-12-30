cask "peephole-app" do
  version "0.6.0"
  sha256 "4a3f1d92b99577beef816eb9cc90eab26970a986cfcb59b54131e16ef4634352"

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
