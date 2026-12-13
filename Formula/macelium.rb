class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.8.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.8.0/macelium_darwin_arm64.tar.gz"
    sha256 "e184d63e7f0be38e64649f2b2ce1afddf50fe5c6b62452951281aee2bc889c0a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.8.0/macelium_darwin_amd64.tar.gz"
    sha256 "6dcf74843fb2ad0caafc15cef9db9ab0fff95c4b9e959ec70986b07f514379c0"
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
    assert_match "macelium 2.8.0", shell_output("#{bin}/macelium --version")
  end
end
