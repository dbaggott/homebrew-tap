class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.44.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.44.0/macelium_darwin_arm64.tar.gz"
    sha256 "a17719d4c774ab76baceef0dae0a164a93ea0a63422302010ec92a2b21f10716"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.44.0/macelium_darwin_amd64.tar.gz"
    sha256 "dda554bd3f9c28d765bd988a53c441fc66cf916b3e942c2d206f641b3e10a23d"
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
    assert_match "macelium 0.44.0", shell_output("#{bin}/macelium --version")
  end
end
