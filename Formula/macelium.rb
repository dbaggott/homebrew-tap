class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.39.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.39.0/macelium_darwin_arm64.tar.gz"
    sha256 "9f08bf4b737f84ad4bc2c634a45c30887b2b255a5add0d3c719b5b5b9f08b394"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.39.0/macelium_darwin_amd64.tar.gz"
    sha256 "5e228649a7a194d3da938ce93b16b0acde8d4b169dc4111ee8769a5c8d4cd8be"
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
    assert_match "macelium 0.39.0", shell_output("#{bin}/macelium --version")
  end
end
