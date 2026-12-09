class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.66.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.66.0/macelium_darwin_arm64.tar.gz"
    sha256 "5a9d505161dbf5fbc8eab2ca5be603bd140b54649153ceee2e2d64cf350d98ab"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.66.0/macelium_darwin_amd64.tar.gz"
    sha256 "bbfdfb93ec05d41a2e794dcd0ad178eb52dd0aed813a06be83caf158f00e78e1"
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
    assert_match "macelium 0.66.0", shell_output("#{bin}/macelium --version")
  end
end
