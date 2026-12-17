class Wanderer < Formula
  desc "Plan trips, bookings, receipts and flights; connect AI assistants over MCP"
  homepage "https://github.com/yoink-labs/Wanderer/tree/main/cli"
  url "https://github.com/yoink-labs/Wanderer/releases/download/wanderer-cli-v0.3.0/wanderer-cli-0.3.0.tgz"
  sha256 "01841a440df43d7fccead4f82386bbdeaf0cf7fe4da1378d23a75a35f43146cf"
  license "MIT"

  depends_on "node"
  depends_on "poppler"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/wanderer"
  end

  def caveats
    <<~EOS
      Run `wanderer login`, then approve this computer at wanderer.yoinklabs.dev/ai
      or in Wanderer on your iPhone. `wanderer guide` explains the rest.
      For an MCP client: `wanderer mcp install --client claude|claude-code|cursor|codex`.
    EOS
  end

  test do
    assert_equal "wanderer 0.3.0", shell_output("#{bin}/wanderer --version").strip
    assert_match "Usage: wanderer", shell_output("#{bin}/wanderer --help")
  end
end
