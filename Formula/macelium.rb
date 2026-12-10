class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.73.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.73.0/macelium_darwin_arm64.tar.gz"
    sha256 "f97d07ef81fa7d095a2122e31441120e35bac1c9954aa350ac3eb8d0537552fd"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.73.0/macelium_darwin_amd64.tar.gz"
    sha256 "21b3c1e0a6f5356be74e2f8409c90d2ff87b0a6c6a80a2c1a485cffc9c5e0b32"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "diff", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 0.73.0", shell_output("#{bin}/macelium --version")
  end
end
