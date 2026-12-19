class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.8.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.2/macelium_darwin_arm64.tar.gz"
    sha256 "4b9d03f6c60232920e5add4cee48197726fe22c97d5b8b3cceaa29cbcadc9ffa"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.2/macelium_darwin_amd64.tar.gz"
    sha256 "cb244e97fa8c32e024e990e58fca0a57397110e80544592d73ea779fcd3dcf3f"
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
    assert_match "macelium 3.8.2", shell_output("#{bin}/macelium --version")
  end
end
