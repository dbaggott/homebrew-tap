class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.74.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.74.0/macelium_darwin_arm64.tar.gz"
    sha256 "efb1be6cb6d268d852ca66645ff4312e825d27efc09e2d12663017e321977fe2"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.74.0/macelium_darwin_amd64.tar.gz"
    sha256 "cbe5f42cc67dca40aa53f671772e71f0213243293d30e63a19670fe8fb218957"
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
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 0.74.0", shell_output("#{bin}/macelium --version")
  end
end
