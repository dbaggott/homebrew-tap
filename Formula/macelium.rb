class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.51.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.0/macelium_darwin_arm64.tar.gz"
    sha256 "f7c07d07a36d940946b44238a86701a6828b22b168ae2c45d8eb2f8d7a4f1384"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.51.0/macelium_darwin_amd64.tar.gz"
    sha256 "6c7201cde8ac6960958809700bc9ad4736f0231983190291d201d3f633ee1a39"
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
    assert_match "macelium 0.51.0", shell_output("#{bin}/macelium --version")
  end
end
