cask "glyphkit-app" do
  version "0.2.0"
  sha256 "a4830f7ea58b95b8e46744dedbc4ed7e105f45b6ceb050b8ccb6d4454f938ef4"

  url "https://github.com/Tamrakar182/GlyphKit/releases/download/v#{version}/glyphkit-#{version}-mac-arm64.dmg"
  name "GlyphKit"
  desc "Analytics and inspector window for GlyphKit"
  homepage "https://github.com/Tamrakar182/GlyphKit"

  depends_on arch: :arm64
  depends_on formula: "tamrakar182/tap/glyphkit"
  depends_on :macos

  app "GlyphKit.app"

  uninstall quit: "np.com.manjultamrakar.glyphkit.window"

  caveats <<~EOS
    Apple hasn't checked this app, so macOS blocks it the first time. Allow it under
      System Settings > Privacy & Security > Open Anyway
  EOS
end
