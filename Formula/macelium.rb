class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.60.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.60.0/macelium_darwin_arm64.tar.gz"
    sha256 "eb6f15e0e41af47fec52d9c6b4296d7a8b6483416fcc309580656a1e224f9cfa"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.60.0/macelium_darwin_amd64.tar.gz"
    sha256 "1f6ba543c9586a06734b340c5a9e1ac0b2ca6c557804d11d4e897d689b781bd6"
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
    assert_match "macelium 0.60.0", shell_output("#{bin}/macelium --version")
  end
end
