class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.67.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.67.0/macelium_darwin_arm64.tar.gz"
    sha256 "f35a5aa3c140ffad497983096656853505ff6ab80aef93fbff6a469394decaab"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.67.0/macelium_darwin_amd64.tar.gz"
    sha256 "6d48d108f5b0d49a713d2e8832d1913c73a859ad4c93efe68020564b18d82865"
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
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.67.0", shell_output("#{bin}/macelium --version")
  end
end
