class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.4.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.1/macelium_darwin_arm64.tar.gz"
    sha256 "e50f61e55af0a16e6c28cb60bdb58c15cab0b732ee7d82a43214aff9571afb2f"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.1/macelium_darwin_amd64.tar.gz"
    sha256 "1104348adb155bb28d2d5a9a15753dfe62336289d5aba476510fd22197a52ac1"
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
    assert_match "macelium 3.4.1", shell_output("#{bin}/macelium --version")
  end
end
