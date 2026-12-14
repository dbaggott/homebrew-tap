class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.5"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.5/macelium_darwin_arm64.tar.gz"
    sha256 "51031d61c5b37ef78bd69ad98dcdedbd2db369e71afb6bcc37bde61e33556435"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.5/macelium_darwin_amd64.tar.gz"
    sha256 "4a68ac4a40ff776bb254a37489003a7ecb91525a203fb1a951a57a8680fcd855"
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
    assert_match "macelium 2.9.5", shell_output("#{bin}/macelium --version")
  end
end
