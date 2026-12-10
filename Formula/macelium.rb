class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.78.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.78.0/macelium_darwin_arm64.tar.gz"
    sha256 "6e074399412ec70e1adb3e55a86906573b7f300bc5cba4e15fa1bf02df2fff2a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.78.0/macelium_darwin_amd64.tar.gz"
    sha256 "149e918afc7b80cd85f7ab11e20aa3c0f2dfd249f025013dcee6782b11572177"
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
    assert_match "macelium 0.78.0", shell_output("#{bin}/macelium --version")
  end
end
