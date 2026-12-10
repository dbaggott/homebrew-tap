class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "fd8402fc9d4e2cbe0e69641f5913cf314a292cc143b063142bb563caffe1e213"
  license "MIT"

  def install
    bin.install "git-tidy"
  end

  test do
    assert_match "git-tidy 2.3.0", shell_output("#{bin}/git-tidy --version")
  end
end
