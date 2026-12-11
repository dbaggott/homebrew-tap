class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.4.6.tar.gz"
  sha256 "1f290e328e15035ff7c38a5cfc70a4b3b2a58ee2034132d47b680769d4b0ef2d"
  license "MIT"

  def install
    bin.install "git-tidy"
    generate_completions_from_executable(bin/"git-tidy", "--completion", shells: [:bash, :zsh])
    # git's own zsh completion, which Homebrew's git installs, calls _git_tidy.
    zsh_completion.install_symlink "_git-tidy" => "_git_tidy"
  end

  test do
    assert_match "git-tidy 2.4.6", shell_output("#{bin}/git-tidy --version")
  end
end
