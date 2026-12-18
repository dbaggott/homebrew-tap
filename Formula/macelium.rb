class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.5.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.5.0/macelium_darwin_arm64.tar.gz"
    sha256 "59205c86b6737cf212e68d4c166937752ffff3778c5ff7fc74994b24c0a23094"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.5.0/macelium_darwin_amd64.tar.gz"
    sha256 "09464921f0870cba68758281a1eefeb7c8c0f67cc849632af579fbbb509c582d"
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
    assert_match "macelium 3.5.0", shell_output("#{bin}/macelium --version")
  end
end
