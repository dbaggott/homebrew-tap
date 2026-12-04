class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.18.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.18.0/macelium_darwin_arm64.tar.gz"
    sha256 "5f8c2bbc9d0bd9f43965bca4ff808c63474576f3f50cc85000469d5f38113d16"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.18.0/macelium_darwin_amd64.tar.gz"
    sha256 "2f55b164dfee32178b0f935eba051579c5816ede45de8c4c0eb9eb610f83971f"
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
    assert_match "macelium 0.18.0", shell_output("#{bin}/macelium --version")
  end
end
