class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.37.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.37.0/macelium_darwin_arm64.tar.gz"
    sha256 "8cb9abafac33b903b81c361175b7d7ce120a0c5a09ff8385d104bc2f379ed85f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.37.0/macelium_darwin_amd64.tar.gz"
    sha256 "d93e9e406ad864acc5830745c2ae1a41c82606fa657c72b4a9fc63459f773931"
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
    assert_match "macelium 0.37.0", shell_output("#{bin}/macelium --version")
  end
end
