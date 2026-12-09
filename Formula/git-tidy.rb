class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "6b7443aed902a78e013faba094a9c181e36f6ffc676c5b34927efc497672fb26"
  license "MIT"

  def install
    bin.install "git-tidy"
  end

  test do
    assert_match "git-tidy 2.1.0", shell_output("#{bin}/git-tidy --version")
  end
end
