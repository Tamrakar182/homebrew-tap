class Glyphkit < Formula
  desc "Shows what your development tools are doing on a Nothing Phone's lights"
  homepage "https://github.com/Tamrakar182/GlyphKit"
  url "https://github.com/Tamrakar182/GlyphKit/releases/download/v0.2.1/glyphkit-0.2.1.tar.gz"
  sha256 "86dfa28a87de3c7c3e493160d14ea696beb9343288184a8966bec1e72a158dbe"
  license "MIT"

  depends_on "openjdk@21"

  def install
    (libexec/"bin").install "bin/glyphkit"
    libexec.install "lib"
    bin.install "bin/glyphkit-hook"
    prefix.install "integrations"
    (bin/"glyphkit").write_env_script libexec/"bin/glyphkit",
                                      JAVA_HOME:        Language::Java.java_home("21"),
                                      GLYPHKIT_INSTALL: opt_prefix
    generate_completions_from_executable(bin/"glyphkit", "completions")
  end

  service do
    run [opt_bin/"glyphkit", "daemon"]
    keep_alive successful_exit: false
    environment_variables PATH: std_service_path_env
    log_path var/"log/glyphkit.log"
    error_log_path var/"log/glyphkit.log"
  end

  def caveats
    <<~EOS
      Set everything up, step by step:
        glyphkit setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glyphkit version")
    assert_equal "", pipe_output("#{bin}/glyphkit-hook codex", "{}", 0)
  end
end
