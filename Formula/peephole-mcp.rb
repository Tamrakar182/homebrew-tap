class PeepholeMcp < Formula
  desc "Lets coding agents read the network traffic and databases of mobile apps"
  homepage "https://github.com/Tamrakar182/PeepHole"
  url "https://github.com/Tamrakar182/PeepHole/releases/download/v0.5.0/peephole-mcp-0.5.0.zip"
  sha256 "c4f90bafe84bd182e60b0d15096d2825ad3f7f014a32e42bc7b976c32988ed45"
  license "MIT"

  depends_on "openjdk@21"

  def install
    (libexec/"bin").install "bin/peephole-mcp"
    libexec.install "lib"
    (bin/"peephole-mcp").write_env_script libexec/"bin/peephole-mcp", JAVA_HOME: Language::Java.java_home("21")
  end

  def caveats
    <<~EOS
      Add it to your MCP client. For Claude Code:
        claude mcp add peephole -- #{opt_bin}/peephole-mcp
    EOS
  end

  test do
    request = {
      jsonrpc: "2.0", id: 1, method: "initialize",
      params: { protocolVersion: "2025-06-18", capabilities: {}, clientInfo: { name: "test", version: "1" } }
    }
    assert_match "serverInfo", pipe_output(bin/"peephole-mcp", "#{request.to_json}\n")
  end
end
