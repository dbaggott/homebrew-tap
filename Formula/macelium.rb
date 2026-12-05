class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.24.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.24.0/macelium_darwin_arm64.tar.gz"
    sha256 "a5f52974ad91ad3b6ea2ae9b55f9151075769442c335ec917b22e8f5c107c4dd"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.24.0/macelium_darwin_amd64.tar.gz"
    sha256 "6fc0428f7c1547df26b4a632ef217e0a8e991f5c6ecdff65c5551487a55615ce"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.24.0", shell_output("#{bin}/macelium --version")
  end
end
