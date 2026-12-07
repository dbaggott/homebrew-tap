class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.51.7"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.7/macelium_darwin_arm64.tar.gz"
    sha256 "f8a3076e34203288869923464be82b7c34899869916ed9fc3a51e97738d9ab2f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.7/macelium_darwin_amd64.tar.gz"
    sha256 "f1f39caaa23dacb66639485ab0f04a2b7292fd9425713f185d2d109bf3d20fb6"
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
    assert_match "macelium 0.51.7", shell_output("#{bin}/macelium --version")
  end
end
