class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.4.1.tar.gz"
  sha256 "9fa553a2acfb5046330661ae1b61d3241eefe695039a6f68ec7733175e5498d0"
  license "MIT"

  def install
    bin.install "git-tidy"
    generate_completions_from_executable(bin/"git-tidy", "--completion", shells: [:bash, :zsh])
    # git's own zsh completion, which Homebrew's git installs, calls _git_tidy.
    zsh_completion.install_symlink "_git-tidy" => "_git_tidy"
  end

  test do
    assert_match "git-tidy 2.4.1", shell_output("#{bin}/git-tidy --version")
  end
end
