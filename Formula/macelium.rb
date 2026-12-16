class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.2.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.2.0/macelium_darwin_arm64.tar.gz"
    sha256 "14326c1ddc0a9c7a5cb897f7de0b6faa49090c512573905f74ae91599e6a242e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.2.0/macelium_darwin_amd64.tar.gz"
    sha256 "532a82680e3cfd82b65f5217855dbcd96b42d3979320fb633edd78bdd815a579"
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
    assert_match "macelium 3.2.0", shell_output("#{bin}/macelium --version")
  end
end
