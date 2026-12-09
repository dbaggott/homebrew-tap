class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.65.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.65.0/macelium_darwin_arm64.tar.gz"
    sha256 "1ff5a28aa3d8a6bd4c1d1eea379113f44851e415e7fffcfb27c3fcac45f50ba3"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.65.0/macelium_darwin_amd64.tar.gz"
    sha256 "442b26bfd3506ccdb70877248ba80c5c5891d86a9c7e7a0b1ae672a4adaadc74"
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
    assert_match "macelium 0.65.0", shell_output("#{bin}/macelium --version")
  end
end
