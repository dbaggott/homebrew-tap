class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.49.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.49.0/macelium_darwin_arm64.tar.gz"
    sha256 "682627c15c0e93d614abf0a456ba04b8722849b7a53e64252063d8807547de4b"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.49.0/macelium_darwin_amd64.tar.gz"
    sha256 "c4fc5a063127214b397e6ffe916ac3e81e319ea61e0c20410a3fc5379fb505df"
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
    assert_match "macelium 0.49.0", shell_output("#{bin}/macelium --version")
  end
end
