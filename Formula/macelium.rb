class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.1/macelium_darwin_arm64.tar.gz"
    sha256 "8fb9cdabf952c57c688bca46e23aa5b41cf036a65821eec0ac86a47467270d35"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.1/macelium_darwin_amd64.tar.gz"
    sha256 "58f79af40ba5560b3d248025bdcb22f2e16d4bca1ef8449eed2965ecbd581d1b"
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
    assert_match "macelium 2.9.1", shell_output("#{bin}/macelium --version")
  end
end
