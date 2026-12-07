class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.51.6"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.6/macelium_darwin_arm64.tar.gz"
    sha256 "07b8d8d3401531c5bf936d9a85a554d66780403ae543067bcdcabda17bf1e624"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.6/macelium_darwin_amd64.tar.gz"
    sha256 "0b63a24945c5237db62cae174b022eddceca0cf5e646c1b29cb54e744475ddbe"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.51.6", shell_output("#{bin}/macelium --version")
  end
end
