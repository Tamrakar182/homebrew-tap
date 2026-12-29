cask "glyphkit-app" do
  version "0.2.1"
  sha256 "24a26cf4b9e10ecaa5a050e395988dfd1abb451b7e51fb83189ecf101814d625"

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
