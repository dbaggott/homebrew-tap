class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.11.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.11.0/macelium_darwin_arm64.tar.gz"
    sha256 "840f74095fcef10b8bb696dc4143ae510296966e824cdb00c67b8242e4c11267"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.11.0/macelium_darwin_amd64.tar.gz"
    sha256 "708527a4bd33a054204cbd07cf1cafd8ac14f2f23b81f954fc15f2439021e94b"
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
    assert_match "macelium 3.11.0", shell_output("#{bin}/macelium --version")
  end
end
