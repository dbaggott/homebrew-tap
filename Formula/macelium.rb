class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.75.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.75.0/macelium_darwin_arm64.tar.gz"
    sha256 "2ed56857c5d0212fa1b8ddf8648517a124d111035fe3172ee7fa3fdbea4d0f51"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.75.0/macelium_darwin_amd64.tar.gz"
    sha256 "df9921793098ef2fe5635caaaaed53a50fdab544413dcfd84596a3fe55820055"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "diff", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 0.75.0", shell_output("#{bin}/macelium --version")
  end
end
