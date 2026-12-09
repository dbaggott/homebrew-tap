class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.69.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.69.0/macelium_darwin_arm64.tar.gz"
    sha256 "f5510f3ae41de19642cf37ed003f0953eedd19c3f3eecb50edce1a05b4501d68"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.69.0/macelium_darwin_amd64.tar.gz"
    sha256 "866b075cb6edc6bab978bd85adc86f5206070dc9e9fc19a077331fdcd37feb7b"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "diff", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.69.0", shell_output("#{bin}/macelium --version")
  end
end
