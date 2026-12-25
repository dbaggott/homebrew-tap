class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.3/macelium_darwin_arm64.tar.gz"
    sha256 "775a07ab12de1ddd3e0ba67581b7bdce00c4161f99600ff22043714e2ffaf76e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.3/macelium_darwin_amd64.tar.gz"
    sha256 "4106a53f032f2ca2fa3cd5e95b105e68ed6ab710c57abf228ee31a9f3a9f1821"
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
    assert_match "macelium 3.17.3", shell_output("#{bin}/macelium --version")
  end
end
