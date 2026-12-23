class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.13.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.13.0/macelium_darwin_arm64.tar.gz"
    sha256 "5c21581f5cd1996b942fa72ffd0e162a2920631d000a5f68dccf89c337f492cf"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.13.0/macelium_darwin_amd64.tar.gz"
    sha256 "cea9ae117397df714a7f81324c7e06c1869c24fed673418001eb55c6e39bda67"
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
    assert_match "macelium 3.13.0", shell_output("#{bin}/macelium --version")
  end
end
