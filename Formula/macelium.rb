class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.22.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.22.0/macelium_darwin_arm64.tar.gz"
    sha256 "060bb37e80088b08ccd3e69d71486f62646aff4e65d86d1b2ff5818e5af93158"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.22.0/macelium_darwin_amd64.tar.gz"
    sha256 "04649b62a138c3241d7964be715df74bf459c189bf6aa1d59a7f9d3ebaab6f4e"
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
    assert_match "macelium 0.22.0", shell_output("#{bin}/macelium --version")
  end
end
