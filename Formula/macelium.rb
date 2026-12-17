class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.4.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.2/macelium_darwin_arm64.tar.gz"
    sha256 "fb6766ab62028cd17dd9f1d63095e30a5bbe5f0b8540ba72d4badd1911285258"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.2/macelium_darwin_amd64.tar.gz"
    sha256 "e65e9febb397249f74ed330ac67f1ac835cca84d4071ff61e809848b9cedcd92"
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
    assert_match "macelium 3.4.2", shell_output("#{bin}/macelium --version")
  end
end
