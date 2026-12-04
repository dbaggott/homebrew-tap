class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.21.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.21.0/macelium_darwin_arm64.tar.gz"
    sha256 "d40a19991c044973b794132b4b72700e1906d81c47dcadbc8da12f906a9a9720"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.21.0/macelium_darwin_amd64.tar.gz"
    sha256 "0a64206e71c9989cf0b42b5b58f8f9c7f15850d0e7679fbc6f5cb905c253be8f"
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
    assert_match "macelium 0.21.0", shell_output("#{bin}/macelium --version")
  end
end
