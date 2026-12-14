class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.3/macelium_darwin_arm64.tar.gz"
    sha256 "65b25a2d5532925edad3cc5d354543b08463b15c9fb121b314e4f82da7616611"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.3/macelium_darwin_amd64.tar.gz"
    sha256 "e8c9198330eee9bfefde21bba45ed2fdac2f5410e741d970dbc698b86f5a3705"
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
    assert_match "macelium 2.9.3", shell_output("#{bin}/macelium --version")
  end
end
