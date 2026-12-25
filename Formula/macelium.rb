class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.10"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.10/macelium_darwin_arm64.tar.gz"
    sha256 "da33f34eea03c5c5ed3ebe97683ccedf6370a693e3cf181f3c9e2c69c8ffaa68"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.10/macelium_darwin_amd64.tar.gz"
    sha256 "b3f221a83ec9fdc09de3e684d7004ab4df1495768bbad295a96b13b125dee5f4"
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
    assert_match "macelium 3.17.10", shell_output("#{bin}/macelium --version")
  end
end
