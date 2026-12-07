class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.51.5"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.5/macelium_darwin_arm64.tar.gz"
    sha256 "f7adb5d120d4f2c1c04dbcfa5ec2edff2813f97d437a1922cef2b252527115d6"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.5/macelium_darwin_amd64.tar.gz"
    sha256 "613b12946f9975af81e4a35655b3c00cd8477d6e79185976cfc1eb8696b6e595"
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
    assert_match "macelium 0.51.5", shell_output("#{bin}/macelium --version")
  end
end
