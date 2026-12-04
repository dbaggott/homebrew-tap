class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.16.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.16.0/macelium_darwin_arm64.tar.gz"
    sha256 "c5875448629aa341a818f6ccd2cd386fe22104979915f4e16b2abb30b2fcaa0f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.16.0/macelium_darwin_amd64.tar.gz"
    sha256 "8064417d32194ae6f48938909df12114ee7bc13817603ea0f362f61fa0e998ab"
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
    assert_match "macelium 0.16.0", shell_output("#{bin}/macelium --version")
  end
end
