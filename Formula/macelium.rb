class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.7.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.7.0/macelium_darwin_arm64.tar.gz"
    sha256 "1dee39aebcdc26d7aa6621cc6b6f204b92025bd454762283c0cd93036328a021"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.7.0/macelium_darwin_amd64.tar.gz"
    sha256 "4a2381d3e13e17e3ab2fa26001162b6e2d94b95f68542434d57fcef54033c9a7"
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
    assert_match "macelium 2.7.0", shell_output("#{bin}/macelium --version")
  end
end
