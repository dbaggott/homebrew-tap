class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.0.5"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.5/macelium_darwin_arm64.tar.gz"
    sha256 "ed066559fbab0a4100ba6158e241192e23fc7c1d826fda27c540ecbd548e9891"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.5/macelium_darwin_amd64.tar.gz"
    sha256 "ff0e0b08cf36bbf498f4f1a2007d091b3de03335c96d41bbb14fe0f88e2288ad"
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
    assert_match "macelium 3.0.5", shell_output("#{bin}/macelium --version")
  end
end
