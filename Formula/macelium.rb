class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.29.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.29.0/macelium_darwin_arm64.tar.gz"
    sha256 "177b5427e56b64459b7c78db5926f170687449da25dafd8c55a884f6c945a758"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.29.0/macelium_darwin_amd64.tar.gz"
    sha256 "34a7e0a4e7a0dd445082816b6fa6d76940d8c9f9832f2851bb5e311e19a690fe"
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
    assert_match "macelium 0.29.0", shell_output("#{bin}/macelium --version")
  end
end
