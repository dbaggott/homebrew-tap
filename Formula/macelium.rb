class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.39.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.39.1/macelium_darwin_arm64.tar.gz"
    sha256 "b7c933a46c950d3eeda59caab30f40f1cc94a06d493f6011d9878ccd25f8df74"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.39.1/macelium_darwin_amd64.tar.gz"
    sha256 "e276afa49323784215d5b3afd979b2502282e67057defc0bc9fcbe9c5247f167"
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
    assert_match "macelium 0.39.1", shell_output("#{bin}/macelium --version")
  end
end
