class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.14.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.14.0/macelium_darwin_arm64.tar.gz"
    sha256 "96dcb5310c62e59f71d4f64c3af6e9eea6bdc2438ddf626216ed07713518082c"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.14.0/macelium_darwin_amd64.tar.gz"
    sha256 "4a5e37ef24e1c10ea22dfd7e1ededbdfc5abc0e7d7f71a644f0b011b6e78f9ba"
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
    assert_match "macelium 3.14.0", shell_output("#{bin}/macelium --version")
  end
end
