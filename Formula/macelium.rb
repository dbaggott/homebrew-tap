class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.77.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.77.0/macelium_darwin_arm64.tar.gz"
    sha256 "6ec8d80f0b9716424cea171fd6c1bcadb27cc1fa42201324b30664474a6b639b"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.77.0/macelium_darwin_amd64.tar.gz"
    sha256 "eaab2e83d65445fc2dd6200493179fda1bc633786aae4d5f70bcc86533fd9ebf"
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
    assert_match "macelium 0.77.0", shell_output("#{bin}/macelium --version")
  end
end
