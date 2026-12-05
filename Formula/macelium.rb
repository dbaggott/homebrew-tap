class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.30.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.30.0/macelium_darwin_arm64.tar.gz"
    sha256 "9258cee8fdb7334b0417cc098aea54027d63c07fb98b45115acebf3790042722"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.30.0/macelium_darwin_amd64.tar.gz"
    sha256 "fe5e5c0bc71a7052391b6de89b31fb0a4c0de011fa9f0681642c949d8c9cf56a"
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
    assert_match "macelium 0.30.0", shell_output("#{bin}/macelium --version")
  end
end
