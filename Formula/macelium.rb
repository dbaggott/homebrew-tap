class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.17.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.17.0/macelium_darwin_arm64.tar.gz"
    sha256 "a074b49e35af7d5436b60e585d9c0500b8cb2cd4c8059ba5f1922251e19b388f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.17.0/macelium_darwin_amd64.tar.gz"
    sha256 "27530c0f847a72274fc7b289458a61ff5959a48238249010a0834e5b255de282"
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
    assert_match "macelium 0.17.0", shell_output("#{bin}/macelium --version")
  end
end
