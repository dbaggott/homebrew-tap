class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.9.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.9.0/macelium_darwin_arm64.tar.gz"
    sha256 "68d4a29c55c5b110ce68f20bdd2d6aa1a0b263200dd4d9480a9664343ba26060"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.9.0/macelium_darwin_amd64.tar.gz"
    sha256 "749ab25be56eeceeb98a432c668d3c0e8e1852d96bfe2bde7cce1e7a44a8f843"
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
    assert_match "macelium 3.9.0", shell_output("#{bin}/macelium --version")
  end
end
