class Split < Formula
  desc "Manage shared expenses and connect MCP clients to Split by Yoink Labs"
  homepage "https://github.com/yoink-labs/homebrew-tap"
  url "https://github.com/yoink-labs/homebrew-tap/releases/download/split-v0.4.0/split-0.4.0.tar.gz"
  sha256 "787de9db61d6ae8aeea9a08e4655562345043406f2c62de33202d809954fd341"

  depends_on "imagemagick"
  depends_on "node"

  def install
    libexec.install "cli"
    bin.install_symlink libexec/"cli/bin/split-finance"
  end

  def caveats
    <<~EOS
      The command is split-finance. Existing sign-in is preserved when upgrading.
      For a new connection, run split-finance login and approve it in Split.
      Update local MCP clients to run "#{bin}/split-finance" mcp.
    EOS
  end

  test do
    assert_equal "split-finance 0.4.0", shell_output("#{bin}/split-finance --version").strip
    assert_match "Usage: split-finance", shell_output("#{bin}/split-finance --help")
    refute_predicate bin/"split", :exist?
    refute_predicate bin/"split", :symlink?
  end
end
