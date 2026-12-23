class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.15.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.15.0/macelium_darwin_arm64.tar.gz"
    sha256 "af28f64b7b91e18ffdb25a49c923a2355465264f3240a03bbe2702731e494709"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.15.0/macelium_darwin_amd64.tar.gz"
    sha256 "64369a96347e0a396b67929143f26d969dfa05c480cfa3dd4b192030d3eec83f"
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
    assert_match "macelium 3.15.0", shell_output("#{bin}/macelium --version")
  end
end
