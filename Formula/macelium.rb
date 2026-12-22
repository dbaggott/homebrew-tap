class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.10.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.0/macelium_darwin_arm64.tar.gz"
    sha256 "d04ef82b0efd1976adb560ebc226801e16f501bb6fe056929e27a8f11e7f4a2a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.0/macelium_darwin_amd64.tar.gz"
    sha256 "f4f948f2709257b9defcc8803d2b4e9e7e5abba97a5d37d0bd2f479c89a00e3f"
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
    assert_match "macelium 3.10.0", shell_output("#{bin}/macelium --version")
  end
end
