class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.18.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.18.0/macelium_darwin_arm64.tar.gz"
    sha256 "54a817c9a77ecb5431d029e2c404567ed29f25b5064df708cb44a74e3fe4e8ce"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.18.0/macelium_darwin_amd64.tar.gz"
    sha256 "a599eb8b95bd243e4fce2a957eda43894c262241d2cd17827d4ade76da54cc79"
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
    assert_match "macelium 3.18.0", shell_output("#{bin}/macelium --version")
  end
end
