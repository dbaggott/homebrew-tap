class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.41.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.41.1/macelium_darwin_arm64.tar.gz"
    sha256 "1477680c37cf8f2800238a84d32de0788817c818f6004345b9989f1e95f10437"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.41.1/macelium_darwin_amd64.tar.gz"
    sha256 "59b33db02904cea9ef83fce4d0d2d2a0db3d0768d5f021e6ece596d6b2dcf9a2"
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
    assert_match "macelium 0.41.1", shell_output("#{bin}/macelium --version")
  end
end
