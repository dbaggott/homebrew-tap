class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.50.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.50.0/macelium_darwin_arm64.tar.gz"
    sha256 "3a7c47495830a2d7d55e3807f930ec16e5fc619de8eef7a587a0451bd037a4f6"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.50.0/macelium_darwin_amd64.tar.gz"
    sha256 "ba912f838e64bc35c115d8563d1f4eda992546eeee69ba29cf298d72295be772"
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
    assert_match "macelium 0.50.0", shell_output("#{bin}/macelium --version")
  end
end
