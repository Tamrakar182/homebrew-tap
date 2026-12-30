class RelayCli < Formula
  desc "Sends files, text and the clipboard straight between your own devices"
  homepage "https://github.com/Tamrakar182/Relay"
  url "https://github.com/Tamrakar182/Relay/releases/download/v0.4.0/relay-cli-0.4.0-mac-arm64.zip"
  sha256 "0eb2ca6770adbf38cdd9b3de2f6bbc921f7a19850ae938d8bf0defc485a01c56"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "openjdk@21"

  def install
    (libexec/"bin").install "bin/relay"
    libexec.install "lib"
    prefix.install "THIRD_PARTY_LICENSES.txt"
    (bin/"relay").write_env_script libexec/"bin/relay", JAVA_HOME: Language::Java.java_home("21")
  end

  test do
    assert_match "Usage: relay", shell_output("#{bin}/relay help")
  end
end
