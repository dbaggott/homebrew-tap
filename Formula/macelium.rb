class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.6.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.6.1/macelium_darwin_arm64.tar.gz"
    sha256 "4ee3b0d2e6be205d5308db7b651e127abc446d9acbe892efb6eedf4c99127ac7"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.6.1/macelium_darwin_amd64.tar.gz"
    sha256 "2739c399cb4328f0ef8087d022f172d94fb4088fb2b13289c7e16eade392c212"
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
    assert_match "macelium 2.6.1", shell_output("#{bin}/macelium --version")
  end
end
