class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.0.4"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.4/macelium_darwin_arm64.tar.gz"
    sha256 "d3cbcb75d6f88b662052144c32b5133dcf8056f973ccc22a3f521e7e0af00fe3"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.4/macelium_darwin_amd64.tar.gz"
    sha256 "e2de573a6fd2d4c0a4e5ac6aec28d8e71c345886adb15e7b3427aec5647ab067"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "scheduled-check"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 3.0.4", shell_output("#{bin}/macelium --version")
  end
end
