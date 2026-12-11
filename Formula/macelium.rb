class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.80.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.80.0/macelium_darwin_arm64.tar.gz"
    sha256 "9d2dd528765f3e5cf99a3e675eb322473907b69d3f502cfc4b7b48608730d912"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.80.0/macelium_darwin_amd64.tar.gz"
    sha256 "6f540acb79229bd14789309f5786816f8fc0a79da219b4b018a2e854b92bda9b"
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
    assert_match "macelium 0.80.0", shell_output("#{bin}/macelium --version")
  end
end
