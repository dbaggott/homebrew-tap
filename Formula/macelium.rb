class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.68.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.68.0/macelium_darwin_arm64.tar.gz"
    sha256 "de6ca5142e7fea8e54f2cc35d3e14c4e069905783afe1e51c26d436763f5f2cd"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.68.0/macelium_darwin_amd64.tar.gz"
    sha256 "5ab73b2f74f6764050547baeb968d00e2c7db1f912aa3a53782145a6acaa287a"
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
    assert_match "macelium 0.68.0", shell_output("#{bin}/macelium --version")
  end
end
