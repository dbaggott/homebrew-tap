class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.71.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.71.0/macelium_darwin_arm64.tar.gz"
    sha256 "7587683f9fa81802207ef857b8dd143e4c7c6d1c6383dd9b3524d3112008a380"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.71.0/macelium_darwin_amd64.tar.gz"
    sha256 "a1989760f679ec2a0df5ae424489aa98d7db6e52b4c667cefab0a091d13c58bd"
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
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 0.71.0", shell_output("#{bin}/macelium --version")
  end
end
