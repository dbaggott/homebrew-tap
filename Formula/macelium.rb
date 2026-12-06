class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.41.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.41.0/macelium_darwin_arm64.tar.gz"
    sha256 "6d89b5abcd630240233789b6503a801a239b9f399a4c1bc2e70ad277e691e459"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.41.0/macelium_darwin_amd64.tar.gz"
    sha256 "16905ad61189aad9907a3a0d602a72a5ac990eeda9bea097f7e28d0de0122762"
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
    assert_match "macelium 0.41.0", shell_output("#{bin}/macelium --version")
  end
end
