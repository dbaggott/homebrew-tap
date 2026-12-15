class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.0.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.3/macelium_darwin_arm64.tar.gz"
    sha256 "f2f1aaffd6a73b0b8f971f67442eb2174815c146e69961df04133407573489a1"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.3/macelium_darwin_amd64.tar.gz"
    sha256 "ca5779f5803e10c640b781e7f7a86fae298a9a5cf790629c1c2ab03818a0708c"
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
    assert_match "macelium 3.0.3", shell_output("#{bin}/macelium --version")
  end
end
