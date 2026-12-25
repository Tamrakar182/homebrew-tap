class RelayMcp < Formula
  desc "MCP server that lets an AI assistant send things to your devices"
  homepage "https://github.com/Tamrakar182/Relay"
  url "https://github.com/Tamrakar182/Relay/releases/download/v0.1.0/relay-mcp-0.1.0-mac-arm64.zip"
  sha256 "a1a915f2f61d701835c471f63ebd0093cc071c090fef5e6b9dd946034a6eb3b2"
  license "Apache-2.0"

  # The networking library inside is only built for these.
  depends_on arch: :arm64
  depends_on :macos
  depends_on "openjdk@21"

  def install
    (libexec/"bin").install "bin/relay-mcp"
    libexec.install "lib"
    prefix.install "THIRD_PARTY_LICENSES.txt"
    (bin/"relay-mcp").write_env_script libexec/"bin/relay-mcp", JAVA_HOME: Language::Java.java_home("21")
  end

  def caveats
    <<~EOS
      Pair it with Relay on your phone or computer:
        relay-mcp pair
      Then add it to your MCP client. For Claude Code:
        claude mcp add relay -- #{opt_bin}/relay-mcp serve --files ~/Shared --text
    EOS
  end

  test do
    ENV["RELAY_MCP_HOME"] = testpath/"home"
    request = {
      jsonrpc: "2.0", id: 1, method: "initialize",
      params: { protocolVersion: "2025-06-18", capabilities: {}, clientInfo: { name: "test", version: "1" } }
    }
    require "open3"
    Open3.popen2(bin/"relay-mcp", "serve") do |input, output, _|
      input.puts request.to_json
      input.flush
      assert_match "serverInfo", output.gets
    end
  end
end
