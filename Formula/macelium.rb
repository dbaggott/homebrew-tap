class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.6.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.6.0/macelium_darwin_arm64.tar.gz"
    sha256 "e11f251c6af4378e8df000312b185e05a664b0d4a62b57598bc064362963a37d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.6.0/macelium_darwin_amd64.tar.gz"
    sha256 "a9498588d317bdf123def1c6ed489366f62d8f00b6917fe32cdebef88a897c46"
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
    assert_match "macelium 3.6.0", shell_output("#{bin}/macelium --version")
  end
end
