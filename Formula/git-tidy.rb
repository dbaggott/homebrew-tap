class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "0090e6d35a4e9778fef6b4c3ca243c2d55cf8d7b538ea1addc69c32414ecfcfc"
  license "MIT"

  def install
    bin.install "git-tidy"
  end

  test do
    assert_match "git-tidy 2.0.0", shell_output("#{bin}/git-tidy --version")
  end
end
