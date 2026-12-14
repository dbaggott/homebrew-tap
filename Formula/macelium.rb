class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.7"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.7/macelium_darwin_arm64.tar.gz"
    sha256 "b204cc60c0040288da9220251e51bb1f514d50df9454749be0d5c092cc7fec85"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.7/macelium_darwin_amd64.tar.gz"
    sha256 "e383346dfb3b1a965f30e87442d1bc8932b9f4d5314acdf855496501c665a3dc"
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
    assert_match "macelium 2.9.7", shell_output("#{bin}/macelium --version")
  end
end
