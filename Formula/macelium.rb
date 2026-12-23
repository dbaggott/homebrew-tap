class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.15.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.15.1/macelium_darwin_arm64.tar.gz"
    sha256 "4bca695fa12114ede9c034b7f23f899c86396c6bbb06be41ec35b990b4df3207"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.15.1/macelium_darwin_amd64.tar.gz"
    sha256 "374173af6383457685506aaa07ef9788f7122e214d44caa4a853faed4fb57d82"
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
    assert_match "macelium 3.15.1", shell_output("#{bin}/macelium --version")
  end
end
