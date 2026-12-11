class GitTidy < Formula
  desc "Clean up git worktrees, stale branches, and pack objects"
  homepage "https://github.com/dbaggott/git-tidy"
  url "https://github.com/dbaggott/git-tidy/archive/refs/tags/v2.4.5.tar.gz"
  sha256 "1946f9a4a358e455f7b91be3c094db9caec53f5ec9c60673abc29fa9be1bfcac"
  license "MIT"

  def install
    bin.install "git-tidy"
    generate_completions_from_executable(bin/"git-tidy", "--completion", shells: [:bash, :zsh])
    # git's own zsh completion, which Homebrew's git installs, calls _git_tidy.
    zsh_completion.install_symlink "_git-tidy" => "_git_tidy"
  end

  test do
    assert_match "git-tidy 2.4.5", shell_output("#{bin}/git-tidy --version")
  end
end
