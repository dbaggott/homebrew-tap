class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.10.4"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.4/macelium_darwin_arm64.tar.gz"
    sha256 "8ca0813f05714b6a4f42457026d8b4137e7a6be3e40bacc40055666ad1426775"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.4/macelium_darwin_amd64.tar.gz"
    sha256 "d1efe8f082b35403053908f07e20bf6f806b282c074182f5a58407b1081e0cde"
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
    assert_match "macelium 3.10.4", shell_output("#{bin}/macelium --version")
  end
end
