class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.0/macelium_darwin_arm64.tar.gz"
    sha256 "758574adcd11d95a9cb146eb25e33d721e710c1e4a5f22cd36b494cdc1cbbb0a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.0/macelium_darwin_amd64.tar.gz"
    sha256 "3e876ba7cb6f9e8b7134ddaaae32d69389d6d16576ceacb9f3e0c135488b7fbd"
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
    assert_match "macelium 2.9.0", shell_output("#{bin}/macelium --version")
  end
end
