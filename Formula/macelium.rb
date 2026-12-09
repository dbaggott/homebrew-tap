class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.72.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.72.0/macelium_darwin_arm64.tar.gz"
    sha256 "8bd70e650917a9904bcd40fd4afac21af77a134af7613e0350050fcc64e61b4e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.72.0/macelium_darwin_amd64.tar.gz"
    sha256 "3b17f5d5ccab4d849a0ac775d1f41694f62db7cb083a7102c32d00cc79543208"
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
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 0.72.0", shell_output("#{bin}/macelium --version")
  end
end
