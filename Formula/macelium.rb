class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.1/macelium_darwin_arm64.tar.gz"
    sha256 "cbcce5cbe67e58b636575ad9fd8b66dd10422edf043ca755900fd21b0c113063"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.1/macelium_darwin_amd64.tar.gz"
    sha256 "bd07d3334fda985e32013961cc012def239bb2f17e15b714b7c8086310ea6316"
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
    assert_match "macelium 3.17.1", shell_output("#{bin}/macelium --version")
  end
end
