class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.23.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.23.0/macelium_darwin_arm64.tar.gz"
    sha256 "006981b1ee4f7862e156333c5874505af0cdbf0e0e094101a11ae1f581938961"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.23.0/macelium_darwin_amd64.tar.gz"
    sha256 "dbf0d070caa7b7e0df4f08ea74fc24ef0574221a3f2aae36eabb830f9796ae2b"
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
    assert_match "macelium 0.23.0", shell_output("#{bin}/macelium --version")
  end
end
