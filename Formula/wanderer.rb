class Wanderer < Formula
  desc "Plan trips, bookings, receipts and flights; connect AI assistants over MCP"
  homepage "https://github.com/yoink-labs/Wanderer/tree/main/cli"
  url "https://github.com/yoink-labs/Wanderer/releases/download/wanderer-cli-v0.2.0/wanderer-cli-0.2.0.tgz"
  sha256 "42eae177a79d6851d491f5fb0365402b181f05ccc8764df70152f63b8e2cce71"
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
    assert_equal "wanderer 0.2.0", shell_output("#{bin}/wanderer --version").strip
    assert_match "Usage: wanderer", shell_output("#{bin}/wanderer --help")
  end
end
