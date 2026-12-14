class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.9.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.2/macelium_darwin_arm64.tar.gz"
    sha256 "bbf60361aeff23d5476fa4bf573f9415dc1b91e286e6a18b0ad1c5f1d0bdfeef"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.9.2/macelium_darwin_amd64.tar.gz"
    sha256 "a1c7020ff75b36faa644055e02cf9718a3689cb6b57d11f8c72b66c0cc3e7e10"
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
    assert_match "macelium 2.9.2", shell_output("#{bin}/macelium --version")
  end
end
