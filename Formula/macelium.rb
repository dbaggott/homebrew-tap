class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.19.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.19.0/macelium_darwin_arm64.tar.gz"
    sha256 "d78779761168cb5ceec0407ee720ce8df64b58ce8329752bfaad7f3dadd61f34"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.19.0/macelium_darwin_amd64.tar.gz"
    sha256 "158583414d9ee9c66b5f52427d43e230df0fb67aa492f001cb74f714769d673f"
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
    assert_match "macelium 3.19.0", shell_output("#{bin}/macelium --version")
  end
end
