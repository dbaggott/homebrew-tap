class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.6"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.6/macelium_darwin_arm64.tar.gz"
    sha256 "bc7e836ba0ec41fed8230df2920546537611a4238acf21d9c52ca2b7c19dc07d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.6/macelium_darwin_amd64.tar.gz"
    sha256 "beb0a6909a5c651d5abdede14fd9e6355c3aa564551fab5549360924fa976252"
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
    assert_match "macelium 2.9.6", shell_output("#{bin}/macelium --version")
  end
end
