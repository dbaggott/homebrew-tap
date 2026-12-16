class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.1.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.1.0/macelium_darwin_arm64.tar.gz"
    sha256 "1676e8c618e65988a9e232d4149ee0e9c776391bbfa972c2ab4c7cbe7f91ec9d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.1.0/macelium_darwin_amd64.tar.gz"
    sha256 "c703402988f94f299b8120a50685521dfb4a4e482fcb2c362b6877df7d75fd41"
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
    assert_match "macelium 3.1.0", shell_output("#{bin}/macelium --version")
  end
end
