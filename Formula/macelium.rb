class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.3.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.3.0/macelium_darwin_arm64.tar.gz"
    sha256 "d26419db6b83a7bc3893fb6ddd905ba7ba8f45452135d61836ebd9d988ee994c"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.3.0/macelium_darwin_amd64.tar.gz"
    sha256 "1b03f23ae73959775bcf116f8321612b47483e7c40926e85b65cbfdc578fd747"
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
    assert_match "macelium 3.3.0", shell_output("#{bin}/macelium --version")
  end
end
