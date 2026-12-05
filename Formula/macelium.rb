class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.27.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.27.0/macelium_darwin_arm64.tar.gz"
    sha256 "bcedd0fc2780ae6f529f231b3f7d6fe1a885503b73fff944ff727d31e50d380a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.27.0/macelium_darwin_amd64.tar.gz"
    sha256 "4914b4896946fe3db176e66d82b4e5cbce9dd5d86658641502352a230feab0dd"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.27.0", shell_output("#{bin}/macelium --version")
  end
end
