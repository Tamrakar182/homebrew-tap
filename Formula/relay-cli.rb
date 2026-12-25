class RelayCli < Formula
  desc "Sends files, text and the clipboard straight between your own devices"
  homepage "https://github.com/Tamrakar182/Relay"
  url "https://github.com/Tamrakar182/Relay/releases/download/v0.1.0/relay-cli-0.1.0-mac-arm64.zip"
  sha256 "73e8f38c186f3d1b0cd49b89bdd64968faf9286fa2ff79ef5a904f1a6e0d1c03"
  license "Apache-2.0"

  # The networking library inside is only built for these.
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
