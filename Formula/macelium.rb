class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.54.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.54.0/macelium_darwin_arm64.tar.gz"
    sha256 "ea7c69a444fa1327db43863df6643f1ddfb242e4b87434c4eda7f4fc575018de"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.54.0/macelium_darwin_amd64.tar.gz"
    sha256 "5c6f52ac270d0184fb11549545f5b9cbd302482839a456d3e601f6a2864a2a78"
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
    assert_match "macelium 0.54.0", shell_output("#{bin}/macelium --version")
  end
end
