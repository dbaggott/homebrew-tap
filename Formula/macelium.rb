class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.13.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.13.1/macelium_darwin_arm64.tar.gz"
    sha256 "58c41c9a86fe693cf5d154738e07f5cb6063e9093ccf481f15fb8a44c50a3018"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.13.1/macelium_darwin_amd64.tar.gz"
    sha256 "920c5d0ae72399f4573ce6dc55eaaab3eb9056e1b91be39dda6f755893c149a7"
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
    assert_match "macelium 3.13.1", shell_output("#{bin}/macelium --version")
  end
end
