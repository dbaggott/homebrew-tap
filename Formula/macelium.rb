class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.0.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.2/macelium_darwin_arm64.tar.gz"
    sha256 "2a6c1713b177180f9c78672f3078198bfaa450bfe024c9a02cb59affc844c9ea"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.2/macelium_darwin_amd64.tar.gz"
    sha256 "779caa30a180ceeb498461947f54ac260a25941787b39d11c92874e14de0553a"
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
    assert_match "macelium 3.0.2", shell_output("#{bin}/macelium --version")
  end
end
