class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.6.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.6.0/macelium_darwin_arm64.tar.gz"
    sha256 "ff670c2594f17ae6e2af559657c4c41183db544c0f6dfacb7e044cfba1b4633a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.6.0/macelium_darwin_amd64.tar.gz"
    sha256 "e213482a9e6fb8abac338206db0d90107e73cbd427065a2d1adcd40b6630a6f7"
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
    assert_match "macelium 2.6.0", shell_output("#{bin}/macelium --version")
  end
end
