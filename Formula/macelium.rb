class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.55.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.55.0/macelium_darwin_arm64.tar.gz"
    sha256 "72b73a0340c82efedc9ffecd0210aeb407668cafbec36561b0c55e478d16b15d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.55.0/macelium_darwin_amd64.tar.gz"
    sha256 "199660ff1f61617618c2595363460e5cf0925e8cd51c686b3753eaf4831f8bce"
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
    assert_match "macelium 0.55.0", shell_output("#{bin}/macelium --version")
  end
end
