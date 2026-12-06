class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.36.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.36.0/macelium_darwin_arm64.tar.gz"
    sha256 "deb7e6b37f0230ea8e431c162af5a438580910c3fcb035a598ef55ae57007210"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.36.0/macelium_darwin_amd64.tar.gz"
    sha256 "29f967b9fae4ba02029fa2fbd5b8f1da4634775addfc4c19889fddd9b0819ddb"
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
    assert_match "macelium 0.36.0", shell_output("#{bin}/macelium --version")
  end
end
