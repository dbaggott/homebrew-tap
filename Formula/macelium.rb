class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.4"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.4/macelium_darwin_arm64.tar.gz"
    sha256 "e26f2da56a66c5733609b88aebcbacc16c16ebbe7e31f1ad66e3089d6e4459a4"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.4/macelium_darwin_amd64.tar.gz"
    sha256 "f992f7c65a1caf873d1fbb2c14b8f90fae1c6c9e84f02826e1f03b89001c920a"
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
    assert_match "macelium 3.17.4", shell_output("#{bin}/macelium --version")
  end
end
