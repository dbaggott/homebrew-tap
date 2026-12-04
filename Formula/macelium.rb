class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.20.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.20.0/macelium_darwin_arm64.tar.gz"
    sha256 "d44a32202b8539d55a05d69b780e2ded0e0fec1c345f3082e2d1f353a468067f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.20.0/macelium_darwin_amd64.tar.gz"
    sha256 "e22a17ca597125b5d63c051194f3bec7be00bad27f459b9b5eda2713599eca95"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.20.0", shell_output("#{bin}/macelium --version")
  end
end
