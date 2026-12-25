class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.6"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.6/macelium_darwin_arm64.tar.gz"
    sha256 "a5c40d8759992539ee2b79340db68d7bd891ba455ea4a61f31531c965aac7c41"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.6/macelium_darwin_amd64.tar.gz"
    sha256 "b9e293b8eb5b3c28baa87e8c8fb282a94e9132a2209de52dfd588f60aa9c4a09"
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
    assert_match "macelium 3.17.6", shell_output("#{bin}/macelium --version")
  end
end
