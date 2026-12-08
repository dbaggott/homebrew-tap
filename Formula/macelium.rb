class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.62.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.62.0/macelium_darwin_arm64.tar.gz"
    sha256 "b05495231a8de7c0e2dc080a73d8f17c32be8cb26f742c7c3e3abc9b24715b13"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.62.0/macelium_darwin_amd64.tar.gz"
    sha256 "fa1c6be1ba537c1370c44a9e6a83a173e1a40eae9c023d6f1a6d7fd240a95ee1"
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
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.62.0", shell_output("#{bin}/macelium --version")
  end
end
