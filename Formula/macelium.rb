class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.2/macelium_darwin_arm64.tar.gz"
    sha256 "3cd370cad108052b70187bee1df3db512a3b64e1ea862879757c51804b139127"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.2/macelium_darwin_amd64.tar.gz"
    sha256 "c775f55db7c91123ed1c6ef6a3c1b40911d2b4170ac8809421497f4bc2348ca1"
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
    assert_match "macelium 3.17.2", shell_output("#{bin}/macelium --version")
  end
end
