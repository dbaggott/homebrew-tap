class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.13.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.13.0/macelium_darwin_arm64.tar.gz"
    sha256 "8852c0dcfdfb2e6b4ee0f43b98f435ea87772dfafbe85ace62ce8960c91ad30e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.13.0/macelium_darwin_amd64.tar.gz"
    sha256 "13ffdced7d5dc54bad276e3a36067a13f6272c8c5d5bb217d38f5880d55420b4"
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
    assert_match "macelium 0.13.0", shell_output("#{bin}/macelium --version")
  end
end
