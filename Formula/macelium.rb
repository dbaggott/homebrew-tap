class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.63.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.63.0/macelium_darwin_arm64.tar.gz"
    sha256 "7c24c7ee33a970ff6fc88ec540d09a54f4af06c74e70700799f0ba211bf86721"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.63.0/macelium_darwin_amd64.tar.gz"
    sha256 "9d94ccfa6ff71d6bfcf99f4925bd34e72df50389938b00ff1a6dd8b53c34b9a8"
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
    assert_match "macelium 0.63.0", shell_output("#{bin}/macelium --version")
  end
end
