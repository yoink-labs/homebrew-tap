class Wanderer < Formula
  desc "Plan trips, bookings, receipts and flights; connect AI assistants over MCP"
  homepage "https://github.com/yoink-labs/Wanderer/tree/main/cli"
  url "https://github.com/yoink-labs/Wanderer/releases/download/wanderer-cli-v0.1.0/wanderer-cli-0.1.0.tgz"
  sha256 "0fe0a1822a7250ba2ddee0b1dc3193bd2b832334d9d38f220fdd18d5c205123d"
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
    assert_equal "wanderer 0.1.0", shell_output("#{bin}/wanderer --version").strip
    assert_match "Usage: wanderer", shell_output("#{bin}/wanderer --help")
  end
end
