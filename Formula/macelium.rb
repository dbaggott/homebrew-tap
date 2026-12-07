class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.52.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.52.0/macelium_darwin_arm64.tar.gz"
    sha256 "79b66968645eeb118d1bfd4438bca948320e57ffefce872c58a522636338e42d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.52.0/macelium_darwin_amd64.tar.gz"
    sha256 "ecf9b97cd9baa293c07102d1548544ded04353448a5d5e6e89b7f9432bc000de"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.52.0", shell_output("#{bin}/macelium --version")
  end
end
