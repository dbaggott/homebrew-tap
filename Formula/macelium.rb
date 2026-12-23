class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.12.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.12.0/macelium_darwin_arm64.tar.gz"
    sha256 "64cd29699aaa782ed4e0cbed6a4a0c174d8a00f1f8adf394a3c1785f9b825586"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.12.0/macelium_darwin_amd64.tar.gz"
    sha256 "42c44947548729e8cdf0ffaa7c5472664a7dfadc52592d09b9bfdd1cbad2386c"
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
    assert_match "macelium 3.12.0", shell_output("#{bin}/macelium --version")
  end
end
