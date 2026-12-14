class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.0.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.0/macelium_darwin_arm64.tar.gz"
    sha256 "75751366193ab0de296d169a94c5e18cdb1ac566375676c11515f3d513358de6"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.0/macelium_darwin_amd64.tar.gz"
    sha256 "beada691b4f07519ef8d3a6f3d88dd22f5a2fd5376312b9cf4501c41dc5ed8e6"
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
    assert_match "macelium 3.0.0", shell_output("#{bin}/macelium --version")
  end
end
