class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.58.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.58.0/macelium_darwin_arm64.tar.gz"
    sha256 "3cdabcc07d025c57b37c200159983cb51d15df440166b720b9afc43023b8e127"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.58.0/macelium_darwin_amd64.tar.gz"
    sha256 "8e271c8efd695e5c6dec8c1481321599b673ac4987e274a555d9972fd0eff23e"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.58.0", shell_output("#{bin}/macelium --version")
  end
end
