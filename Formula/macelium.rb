class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.8.4"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.4/macelium_darwin_arm64.tar.gz"
    sha256 "c0fed401219df3d6cd61d7d4507d79eab540ff9c632a862c97760168bc4259d5"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.4/macelium_darwin_amd64.tar.gz"
    sha256 "113cadd8077e0f84403936d3c5d27a8dee7d09d0a351c572b53c35ba9fe1579e"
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
    assert_match "macelium 3.8.4", shell_output("#{bin}/macelium --version")
  end
end
