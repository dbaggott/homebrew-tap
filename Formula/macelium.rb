class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.80.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.80.1/macelium_darwin_arm64.tar.gz"
    sha256 "9755722c0871f86cd177fd1a5020e4dd69af596c214123270019ac1c3455b51a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.80.1/macelium_darwin_amd64.tar.gz"
    sha256 "3f9f59e5be264297e1974b6b8680bc9dabf301b273ab34306dd63febd3b08d08"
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
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 0.80.1", shell_output("#{bin}/macelium --version")
  end
end
