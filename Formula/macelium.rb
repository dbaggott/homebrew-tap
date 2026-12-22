class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.9.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.9.2/macelium_darwin_arm64.tar.gz"
    sha256 "f35666695348d5fa1d6822dc9b77b7110fc47f15ee99d42bb47974189fca0e1b"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.9.2/macelium_darwin_amd64.tar.gz"
    sha256 "33940e730ea74a1956b5d5792041ba013fe6d099ab0ba75cc06752f3d7f50fbc"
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
    assert_match "macelium 3.9.2", shell_output("#{bin}/macelium --version")
  end
end
