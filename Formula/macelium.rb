class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.5"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.5/macelium_darwin_arm64.tar.gz"
    sha256 "c5d74b4874038f15f2ccf39951042903804884cc284abaa35b29808dbbbbc909"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.5/macelium_darwin_amd64.tar.gz"
    sha256 "403256cc512eb211e489ec2fdb76f5ad158338223eeb8fecb8adb7411c491308"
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
    assert_match "macelium 3.17.5", shell_output("#{bin}/macelium --version")
  end
end
