class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.7.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.7.0/macelium_darwin_arm64.tar.gz"
    sha256 "b1ee8429f4b6e75a9c6afbe253830525e7fd0a6ce20101a037fa8976179457d7"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.7.0/macelium_darwin_amd64.tar.gz"
    sha256 "9f37aaf1a2f72a6659cc77bb8fc26efd28bee33c1c579034006ab05eda6fe151"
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
    assert_match "macelium 3.7.0", shell_output("#{bin}/macelium --version")
  end
end
