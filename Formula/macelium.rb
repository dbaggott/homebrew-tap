class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.42.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.42.0/macelium_darwin_arm64.tar.gz"
    sha256 "bbdf99de743eb9f7bbfbeed2cb50f4eb918ffdf0d11d2b1e4a3b418483a57379"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.42.0/macelium_darwin_amd64.tar.gz"
    sha256 "49465c36e5a3a4296bcaddaac598b5d4d93454b892f810ff58c9e5825ea430d9"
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
    assert_match "macelium 0.42.0", shell_output("#{bin}/macelium --version")
  end
end
