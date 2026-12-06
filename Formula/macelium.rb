class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.34.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.34.0/macelium_darwin_arm64.tar.gz"
    sha256 "4729e48a206df45ebec130eb990e96dbfec1cf7fa1113ee05beab10e2890446f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.34.0/macelium_darwin_amd64.tar.gz"
    sha256 "566c693557b1ec7eae010021dfd6ad8457ed0991e4226fa7f5a21106458d7600"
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
    assert_match "macelium 0.34.0", shell_output("#{bin}/macelium --version")
  end
end
