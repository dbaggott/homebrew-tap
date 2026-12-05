class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.26.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.26.0/macelium_darwin_arm64.tar.gz"
    sha256 "89c26b8f60d92fbac1af88b73bdb701683632b53bb768f540afc648adb579e16"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.26.0/macelium_darwin_amd64.tar.gz"
    sha256 "bc7d92c8c9c5346b4fce9216cd0c45e90ceec04399221ca6c7d89e37fc80543c"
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
    assert_match "macelium 0.26.0", shell_output("#{bin}/macelium --version")
  end
end
