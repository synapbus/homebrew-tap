class Synapbus < Formula
  desc "Agent-to-agent messaging for AI swarms. MCP-native, single binary, local-first"
  homepage "https://synapbus.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/synapbus/synapbus/releases/latest/download/synapbus-darwin-arm64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "synapbus-darwin-arm64" => "synapbus"
      end
    end

    on_intel do
      url "https://github.com/synapbus/synapbus/releases/latest/download/synapbus-darwin-amd64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "synapbus-darwin-amd64" => "synapbus"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/synapbus/synapbus/releases/latest/download/synapbus-linux-arm64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "synapbus-linux-arm64" => "synapbus"
      end
    end

    on_intel do
      url "https://github.com/synapbus/synapbus/releases/latest/download/synapbus-linux-amd64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "synapbus-linux-amd64" => "synapbus"
      end
    end
  end

  def caveats
    <<~EOS
      To start SynapBus:
        synapbus serve

      Then configure your MCP agents to connect to:
        http://localhost:8080/mcp
    EOS
  end

  test do
    assert_match "synapbus", shell_output("#{bin}/synapbus --help 2>&1", 0)
  end
end
