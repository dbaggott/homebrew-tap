class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.16.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.16.0/macelium_darwin_arm64.tar.gz"
    sha256 "38787271f73495d9110ef80d75cfd993633d56debf64f966a4063e7d8fe69363"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.16.0/macelium_darwin_amd64.tar.gz"
    sha256 "a246944b30cc5d7cab21ddcbfca7e43866978d7b4be6b1c7f8528b52627ae550"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "scheduled-check"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 3.16.0", shell_output("#{bin}/macelium --version")
  end
end
