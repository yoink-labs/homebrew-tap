class Split < Formula
  desc "Manage shared expenses and connect MCP clients to Split by Yoink Labs"
  homepage "https://github.com/yoink-labs/homebrew-tap"
  url "https://github.com/yoink-labs/homebrew-tap/releases/download/split-v0.5.3/split-0.5.3.tar.gz"
  sha256 "f58f9e58da425c8d9392d07f1dab01d53ad7a006d24b46874abc92d8f09d090f"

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
    assert_equal "split-finance 0.5.3", shell_output("#{bin}/split-finance --version").strip
    assert_match "Usage: split-finance", shell_output("#{bin}/split-finance --help")
    refute_predicate bin/"split", :exist?
    refute_predicate bin/"split", :symlink?
  end
end
