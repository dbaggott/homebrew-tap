class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.19.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.19.1/macelium_darwin_arm64.tar.gz"
    sha256 "f0816a711694ea52ce3bf6493361be75c6f42b8a57a07be9e26b69dde02d3cce"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.19.1/macelium_darwin_amd64.tar.gz"
    sha256 "4a414a20ef7239eed507fa44d1c66eac38ac662d6ad06e404b45b3aec2c55750"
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
    assert_match "macelium 3.19.1", shell_output("#{bin}/macelium --version")
  end
end
