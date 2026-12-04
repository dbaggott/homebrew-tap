class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.19.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.19.0/macelium_darwin_arm64.tar.gz"
    sha256 "af1df83ab4d4403f372dfad81dd3518475bfa355a1025255d1594a3b2b518669"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.19.0/macelium_darwin_amd64.tar.gz"
    sha256 "129ad2f3cc390f8d423072827808b610539211dd059b1633356b53fa94f85bf0"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.19.0", shell_output("#{bin}/macelium --version")
  end
end
