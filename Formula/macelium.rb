class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.10.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.1/macelium_darwin_arm64.tar.gz"
    sha256 "e889a53b20560de2d026b23256065e18018d37d10d0bcd0f34953c76e3bfdbee"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.1/macelium_darwin_amd64.tar.gz"
    sha256 "c35f80d55f7fe6de16542ef07d557b824181ac2032d457e999a2a8b0d483f277"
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
    assert_match "macelium 3.10.1", shell_output("#{bin}/macelium --version")
  end
end
