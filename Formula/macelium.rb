class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.21.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.21.1/macelium_darwin_arm64.tar.gz"
    sha256 "1974096e03eb6bd42b0e9052251cc859a9f84bbf11b5e2c199323c5943b1e26b"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.21.1/macelium_darwin_amd64.tar.gz"
    sha256 "2b8dda5a4b4cb086f265e8663bba14fdf736fc11ea58ee436cedfa0ee35bfc3b"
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
    assert_match "macelium 0.21.1", shell_output("#{bin}/macelium --version")
  end
end
