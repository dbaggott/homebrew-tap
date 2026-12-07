class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.51.4"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.4/macelium_darwin_arm64.tar.gz"
    sha256 "bbba01e8ca797f0653b58d3aad2d29433d108af6e2cb9b671b63393eb9973333"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.4/macelium_darwin_amd64.tar.gz"
    sha256 "225e7f9c6470d3e436873b03796ad9fbf6866e4405107531cf4ecb47313347b6"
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
    assert_match "macelium 0.51.4", shell_output("#{bin}/macelium --version")
  end
end
