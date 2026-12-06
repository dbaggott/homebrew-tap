class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.38.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.38.0/macelium_darwin_arm64.tar.gz"
    sha256 "b97d0084b4c273e486b5876db9c3e14d203ee3c3f0282d0481f5cabfa6d4f23d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.38.0/macelium_darwin_amd64.tar.gz"
    sha256 "9aab7afe912ce28784075f85301969353f41fd606fc47771b2a64149d603c90d"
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
    assert_match "macelium 0.38.0", shell_output("#{bin}/macelium --version")
  end
end
