class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.64.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.64.0/macelium_darwin_arm64.tar.gz"
    sha256 "8776123344a5a5f8e45d582e71ea006ef1f4883e8f9f9056709976ec1d993688"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.64.0/macelium_darwin_amd64.tar.gz"
    sha256 "e28d084a4230af72204daf48ae25add5b5e8dac4837884bae4097bf53ca4f538"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "diff", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.64.0", shell_output("#{bin}/macelium --version")
  end
end
