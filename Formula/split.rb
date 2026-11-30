class Split < Formula
  desc "Manage shared expenses and connect MCP clients to Split by Yoink Labs"
  homepage "https://github.com/yoink-labs/homebrew-tap"
  url "https://github.com/yoink-labs/homebrew-tap/releases/download/split-v0.5.0/split-0.5.0.tar.gz"
  sha256 "e8aec328ca4232749a330dc02684f7ad2aecde81345d96271616f3f87cd9367f"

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
    assert_equal "split-finance 0.5.0", shell_output("#{bin}/split-finance --version").strip
    assert_match "Usage: split-finance", shell_output("#{bin}/split-finance --help")
    refute_predicate bin/"split", :exist?
    refute_predicate bin/"split", :symlink?
  end
end
