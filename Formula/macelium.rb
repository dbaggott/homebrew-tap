class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.4"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.4/macelium_darwin_arm64.tar.gz"
    sha256 "3cf765ee1e8a0e52e857662a6cfdc5f414fdad6797263c2f09399269c033838a"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.4/macelium_darwin_amd64.tar.gz"
    sha256 "f10c3616f22c8928a8f83d226c43173dc376b06b0b735f369c731ad9c75b6a19"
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
    assert_match "macelium 2.9.4", shell_output("#{bin}/macelium --version")
  end
end
