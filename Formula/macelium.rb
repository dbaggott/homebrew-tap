class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.56.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.56.0/macelium_darwin_arm64.tar.gz"
    sha256 "b08683861b13a933f1ad79e6225a086797bfcee956e106f28a7030115cad01f0"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.56.0/macelium_darwin_amd64.tar.gz"
    sha256 "3f601caafc395f7b10e1a14ab706fa67ea3edf792f3cf80b485f76f1d4a109fc"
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
    assert_match "macelium 0.56.0", shell_output("#{bin}/macelium --version")
  end
end
