class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.17.8"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.8/macelium_darwin_arm64.tar.gz"
    sha256 "f8fa2b304ef3fe61f167a15f22f72f82dc6a100551644bcf74100230d1ded577"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.17.8/macelium_darwin_amd64.tar.gz"
    sha256 "6391dbd8d9844642b2df9a14623f67db3f5f6b9075e71c76bb6d5f8a23de8cdc"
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
    assert_match "macelium 3.17.8", shell_output("#{bin}/macelium --version")
  end
end
