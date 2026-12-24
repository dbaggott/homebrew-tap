class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.0/macelium_darwin_arm64.tar.gz"
    sha256 "affc650283fd2e64938ffe74846bf4d5594d48dc9c4156c4d83d289720aaefcd"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.0/macelium_darwin_amd64.tar.gz"
    sha256 "f4091da5a23b03001b0426e9307f379ec2eae6733bb428ac0933fd58ed99de84"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "scheduled-check"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 3.17.0", shell_output("#{bin}/macelium --version")
  end
end
