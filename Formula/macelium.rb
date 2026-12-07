class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.51.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.3/macelium_darwin_arm64.tar.gz"
    sha256 "6f953adafe1746e9f921edc52d9e0a8e25965f12030650e58a74688f70caad0e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.3/macelium_darwin_amd64.tar.gz"
    sha256 "41d74ee9b789391b042792070f8472b35d3feb7bc384fd57f8640a6225f19e79"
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
    assert_match "macelium 0.51.3", shell_output("#{bin}/macelium --version")
  end
end
