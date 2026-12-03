class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.14.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.14.0/macelium_darwin_arm64.tar.gz"
    sha256 "97a8951915f3ca964df0a71f35ac9cef644b223bcbfc66782be3521eb47fbb01"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.14.0/macelium_darwin_amd64.tar.gz"
    sha256 "a3a02772cf94dbfa4117071a3b005ca35f32a647752f409e85a0e2f63fb5fade"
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
    assert_match "macelium 0.14.0", shell_output("#{bin}/macelium --version")
  end
end
