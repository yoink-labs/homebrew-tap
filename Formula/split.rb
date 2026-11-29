class Split < Formula
  desc "Manage shared expenses and connect MCP clients to Split by Yoink Labs"
  homepage "https://github.com/yoink-labs/homebrew-tap"
  url "https://github.com/yoink-labs/homebrew-tap/releases/download/split-v0.4.4/split-0.4.4.tar.gz"
  sha256 "48812a5437b57ecd19f55ece336994dda45eae1f8fab64c1690fc7c442ae5959"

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
    assert_equal "split-finance 0.4.4", shell_output("#{bin}/split-finance --version").strip
    assert_match "Usage: split-finance", shell_output("#{bin}/split-finance --help")
    refute_predicate bin/"split", :exist?
    refute_predicate bin/"split", :symlink?
  end
end
