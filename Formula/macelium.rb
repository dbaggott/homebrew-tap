class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.32.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.32.0/macelium_darwin_arm64.tar.gz"
    sha256 "14c206ac80ec98e2a411e0dce249e85c64646d321a2d473b3988cec663aa923e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.32.0/macelium_darwin_amd64.tar.gz"
    sha256 "8bf7451d453ba52edb3cb00275d7a520252579d4d87945a46f4aad22e294e29f"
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
    assert_match "macelium 0.32.0", shell_output("#{bin}/macelium --version")
  end
end
