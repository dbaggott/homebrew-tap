class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.9"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.9/macelium_darwin_arm64.tar.gz"
    sha256 "8e0643cea290abc53d8d47511c133588382ea4fe4f2ac4cfe7e543590407cf86"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.9/macelium_darwin_amd64.tar.gz"
    sha256 "0e790ccd39d2fdc39f0d9d95e44267dd544feba71956615aa628b49fc033b659"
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
    assert_match "macelium 3.17.9", shell_output("#{bin}/macelium --version")
  end
end
