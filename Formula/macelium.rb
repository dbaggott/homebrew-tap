class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.0.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.0.0/macelium_darwin_arm64.tar.gz"
    sha256 "3e7f8ab8650c26e66457affdf96f48da774ec8a2c6df7e78277fbe4fd147fa22"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.0.0/macelium_darwin_amd64.tar.gz"
    sha256 "8f277b80b05fdbd22ffe94e3eba033d3dea8570838e4e8a7fb6634ad0144b767"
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
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 2.0.0", shell_output("#{bin}/macelium --version")
  end
end
