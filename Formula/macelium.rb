class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.4.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.0/macelium_darwin_arm64.tar.gz"
    sha256 "b1d82c4982381351d9b54048db96e2e1ab5d87585c005404ac36500e8018d6aa"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.0/macelium_darwin_amd64.tar.gz"
    sha256 "22e60962a2324d2081beed3da46ac2af31143e4d5ac77738f5ee54eadef7730c"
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
    assert_match "macelium 3.4.0", shell_output("#{bin}/macelium --version")
  end
end
