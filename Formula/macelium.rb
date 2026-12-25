class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.7"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.7/macelium_darwin_arm64.tar.gz"
    sha256 "0bcec8a4ca59c795f65ebfada7efb70accc3856f06f62df187cd31c43ecd6c87"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.7/macelium_darwin_amd64.tar.gz"
    sha256 "1e318994c1e680b05055b3dd6bccb10d676a3913df555328964cb2d4630efc3a"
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
    assert_match "macelium 3.17.7", shell_output("#{bin}/macelium --version")
  end
end
