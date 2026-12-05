class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.25.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.25.0/macelium_darwin_arm64.tar.gz"
    sha256 "644036b5f1d30e3a68397e45319de8ccf158300499a4298368d445f6b9bcb013"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.25.0/macelium_darwin_amd64.tar.gz"
    sha256 "af5a7a55c83d235c2702b446ab3f17232b01e3224b36e8d59153a5926243c79d"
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
    assert_match "macelium 0.25.0", shell_output("#{bin}/macelium --version")
  end
end
