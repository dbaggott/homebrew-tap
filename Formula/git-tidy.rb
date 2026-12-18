class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.5.1.tar.gz"
  sha256 "24748760f295c176c853c7052ba86cd1866d2a50d2d0899a8ffdbf7fb19eb3dc"
  license "MIT"

  def install
    bin.install "git-tidy"
    generate_completions_from_executable(bin/"git-tidy", "--completion", shells: [:bash, :zsh])
    # git's own zsh completion, which Homebrew's git installs, calls _git_tidy.
    zsh_completion.install_symlink "_git-tidy" => "_git_tidy"
  end

  test do
    assert_match "git-tidy 2.5.1", shell_output("#{bin}/git-tidy --version")
  end
end
