class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.81.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.81.1/macelium_darwin_arm64.tar.gz"
    sha256 "6cda9d7ba1f4dac1bedf831d7e0c8a953b18549e96c1479375336cb4c846d101"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.81.1/macelium_darwin_amd64.tar.gz"
    sha256 "40d670155419e9818b20a308b5e278d6e7e3840c337c9f28173764ab828a284b"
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
    assert_match "macelium 0.81.1", shell_output("#{bin}/macelium --version")
  end
end
