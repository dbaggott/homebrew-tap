class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.6.0.tar.gz"
  sha256 "f2ea84b9c2a5b5568a47bc9c2fed9c43a3d633af149fb9ceb71184d86fc51371"
  license "MIT"

  def install
    bin.install "git-tidy"
    generate_completions_from_executable(bin/"git-tidy", "--completion", shells: [:bash, :zsh])
    # git's own zsh completion, which Homebrew's git installs, calls _git_tidy.
    zsh_completion.install_symlink "_git-tidy" => "_git_tidy"
  end

  test do
    assert_match "git-tidy 2.6.0", shell_output("#{bin}/git-tidy --version")
  end
end
