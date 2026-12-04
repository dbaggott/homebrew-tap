class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.15.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.15.0/macelium_darwin_arm64.tar.gz"
    sha256 "c2e52948306ba9f1afba69257ceb9f51a996d14bf197b9ca8a0b76bfbec1d8ed"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.15.0/macelium_darwin_amd64.tar.gz"
    sha256 "f4f0a3049f8a15557987be4615ed96a0a8001aa6aae918e4411d1181b8bb34c6"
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
    assert_match "macelium 0.15.0", shell_output("#{bin}/macelium --version")
  end
end
