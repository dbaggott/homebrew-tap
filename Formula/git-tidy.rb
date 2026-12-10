class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "7a3a6ca914c624ce49192f1187428458ed69d091c2bf32ddafb87efffe6654ac"
  license "MIT"

  def install
    bin.install "git-tidy"
  end

  test do
    assert_match "git-tidy 2.2.0", shell_output("#{bin}/git-tidy --version")
  end
end
